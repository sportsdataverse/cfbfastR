#' ESPN play order, as sdv-py orders a game's plays
#'
#' Port of sportsdataverse-py's `_sort_plays_ot_aware()` (cfb_pbp.py) as its final
#' call sees the plays -- in `__add_downs_data()`, after a play with no type has
#' been labeled "Unknown": sort by play id (then game clock), and repair the order
#' ESPN's ids get wrong:
#'
#' * **out-of-scheme ids**: a play filed under a 10-digit `<game_id>0` id among
#'   18-digit ones goes right after the last play before it by period, clock and,
#'   on a clock tie, input (feed) position (`_place_out_of_scheme_plays`);
#' * **late inserts** (2014+): a play ESPN added after the fact with a fresh,
#'   later id but the `sequenceNumber` and clock of its true position moves back
#'   after the play with the greatest smaller sequence in its own drive
#'   (`_reorder_late_inserts`). A block of old plays filed after the "End of 4th
#'   quarter" row counts as late when the game would end on it, and its rows that
#'   repeat a play already in place are listed in the `reissued` attribute;
#' * **drive reunite**: a row filed inside a later drive moves back to its own
#'   drive when its start down-and-distance text continues the end text of its
#'   drive's last earlier row (`_reunite_drive_rows`, sportsdataverse-py #637);
#' * **tries filed after the kickoff** swap back behind their touchdown
#'   (`_place_tries_filed_after_the_kickoff`);
#' * **crossed scoring drives**: two scores of one quarter filed in the wrong
#'   order swap, with their whole drives, when the drive numbers, the clock and
#'   the scoreboard all say so (`_restore_crossed_scoring_drives`);
#' * **late quarter rows** (2025+): a play whose id sorts it into a later quarter
#'   goes back to the one gap of its own quarter that its clock and drive fit
#'   (`_restore_late_quarter_rows`);
#' * **overtime** is ordered separately, by sequence or id -- whichever steps
#'   the score backwards least; from 2025 by id with the sequence numbers and the
#'   timeouts' wall clock merged in (`.merge_ot_sequence`).
#'
#' The engine sorts by the resulting `play_order` instead of `id_play`, so every
#' lead/lag reads the same neighbor sdv-py's does. On a 12-game 2024-2026 sample
#' plain id order differed from sdv-py's in 21 adjacent pairs (late inserts 12,
#' reunite 5).
#'
#' Not ported: `_restore_detached_ot_scores`, which reads the game summary's
#' `scoringPlays` list. The play feed read here has no such list, and the repair is
#' for one game (401404065).
#'
#' @param id,sequence Play id and ESPN `sequenceNumber` (character or numeric).
#' @param period Period number.
#' @param clock Clock display value, `"mm:ss"`.
#' @param drive_id ESPN drive id (rises in drive-list order).
#' @param type Play type text.
#' @param start_text,end_text Start / end down-and-distance texts.
#' @param season Season (the late-insert pass runs from 2014).
#' @param home_score,away_score Scores after the play (overtime order choice).
#' @param wallclock ISO 8601 wall-clock stamps, or `NULL`; they place the
#'   overtime timeouts from 2025 on.
#' @param scoring Whether ESPN marks the play as a score, or `NULL`.
#' @param drive_start_period,drive_end_period Periods the play's drive starts and
#'   ends in, or `NULL`.
#' @param text,down Play text and start down, or `NULL` (the block filed after
#'   regulation).
#' @param finals Home and away final scores; `NA` before the game is final.
#' @return Integer vector: row indices in play order. Rows that repeat a play already
#'   in place come last and are listed in the `reissued` attribute; the other rows of
#'   a block filed after regulation are listed in `refiled`.
#' @keywords internal
#' @noRd
.espn_play_order <- function(id, sequence, period, clock, drive_id, type,
                             start_text, end_text, season, home_score, away_score,
                             wallclock = NULL, scoring = NULL,
                             drive_start_period = NULL, drive_end_period = NULL,
                             text = NULL, down = NULL, finals = c(NA_real_, NA_real_)) {
  n <- length(id)
  if (n < 2L) return(seq_len(n))
  num <- function(x) suppressWarnings(as.numeric(x))
  # 2014+ play ids are 18 digits -- past 2^53, where doubles stop being exact
  # (as.numeric() ordered 401635534101849911 before ...849902). Compare them as
  # digit strings: by length, then byte order, which is numeric order.
  idc <- .id_digits(id); idl <- nchar(idc)
  seqn <- num(sequence); per <- num(period)
  mm <- num(sub(":.*$", "", clock)); ss <- num(sub("^.*:", "", clock))
  # an NA period falls through to 0 like polars' when/otherwise chain
  adj_t <- ifelse(per %in% 1, 2700, ifelse(per %in% 2, 1800, ifelse(per %in% 3, 900, 0))) + 60 * mm + ss
  drv <- num(drive_id)
  # sdv-py labels a typeless play "Unknown" before its final sort, which makes it
  # eligible as a late insert (401752914's re-filed touchdown drive)
  type <- ifelse(is.na(type), "Unknown", as.character(type))

  # polars sorts nulls first; R's order() puts NA last unless told otherwise
  o <- order(idl, idc, adj_t, na.last = FALSE, method = "radix")
  # the input row order (ESPN's feed) breaks a clock tie for an out-of-scheme id
  o <- o[.place_out_of_scheme_plays(idl[o], per[o], adj_t[o], o)]
  season <- suppressWarnings(max(num(season), na.rm = TRUE))
  hs <- num(home_score); as <- num(away_score)
  if (!is.null(scoring)) scoring <- ifelse(is.na(scoring), NA, toupper(as.character(scoring)) %in% c("TRUE", "1"))
  stale <- .stale_after_regulation(seqn[o], adj_t[o], per[o], type[o], scoring[o], hs[o], as[o],
                                   text[o], finals, season)
  reissued <- o[stale$reissued]
  refiled <- o[stale$post & !stale$reissued]
  keep <- which(!stale$reissued)
  o <- o[keep]
  o <- o[.reorder_late_inserts(seqn[o], adj_t[o], drv[o], per[o], type[o], season,
                               post = stale$post[keep], down = num(down[o]))]
  o <- o[.reunite_drive_rows(drv[o], start_text[o], end_text[o], type[o], per[o], id[o])]
  o <- o[.place_tries_after_kickoff(type[o], per[o], adj_t[o])]
  o <- o[.restore_crossed_scoring_drives(scoring[o], hs[o], as[o], drv[o], per[o], adj_t[o])]
  o <- o[.restore_late_quarter_rows(drv[o], per[o], adj_t[o], num(drive_start_period)[o],
                                    num(drive_end_period)[o], season)]
  # a repeated row is still a row: it goes last, for the caller to drop
  finish <- function(rows) {
    if (length(refiled)) attr(rows, "refiled") <- refiled
    if (length(reissued)) rows <- structure(c(rows, reissued), refiled = attr(rows, "refiled"), reissued = reissued)
    rows
  }

  ot <- which(per[o] >= 5)
  if (!length(ot)) return(finish(o))
  non_ot <- o[setdiff(seq_along(o), ot)]
  ot_rows <- o[ot]
  by_seq <- ot_rows[order(seqn[ot_rows], idl[ot_rows], idc[ot_rows], na.last = FALSE, method = "radix")]
  by_id <- ot_rows[order(idl[ot_rows], idc[ot_rows], na.last = FALSE, method = "radix")]
  backsteps <- function(r) {
    h <- diff(num(home_score)[r]); a <- diff(num(away_score)[r])
    sum((h < 0) %in% TRUE | (a < 0) %in% TRUE)
  }
  # sdv-py: (min sequence or 0) >= 1e8, so an all-NA overtime is not the sequence scheme
  mn <- suppressWarnings(min(seqn[ot_rows], na.rm = TRUE))
  seq_scheme <- is.finite(mn) && mn >= 1e8
  s_seq <- backsteps(by_seq); s_id <- backsteps(by_id)
  use_seq <- s_seq < s_id || (s_seq == s_id && seq_scheme)
  ot_order <- if (use_seq) by_seq else by_id
  if (is.finite(season) && season >= 2025 && !(use_seq && seq_scheme)) {
    # scored on the snaps: an admin row's score is stamped when it is entered
    # (401752764's timeout already reads the touchdown it was called before)
    snaps <- function(r) r[!.espn_admin_row(type[r])]
    wall <- if (is.null(wallclock)) rep(NA_character_, n) else as.character(wallclock)
    merged <- by_id[.merge_ot_sequence(seqn[by_id], per[by_id], type[by_id], wall[by_id])]
    if (backsteps(snaps(merged)) <= backsteps(snaps(ot_order))) ot_order <- merged
  }
  finish(c(non_ot, ot_order))
}

#' sdv-py `_flag_stale_post_final` and `_drop_reissued_copies` on vectors in id order
#'
#' ESPN filed blocks of old plays after the "End of 4th quarter" row of 401757303,
#' 401761635 and 401762508, at one clock or at the marker's own 0:00, so the clock test
#' of `.reorder_late_inserts()` finds only the first row of a block, if any, and the game
#' ended on an old score. A non-scoring row after that marker at another score is stale
#' when the game's last scored row is one, off the final score, that the clock test
#' leaves in place. A stale row with the sequence and text of a row in place repeats it.
#' @return List of logical vectors: `post` (stale rows) and `reissued` (those to drop).
#' @keywords internal
#' @noRd
.stale_after_regulation <- function(seqn, adj_t, per, type, scoring, hs, as, text, finals, season) {
  n <- length(seqn)
  none <- list(post = rep(FALSE, n), reissued = rep(FALSE, n))
  if (n < 3L || !is.finite(season) || season < 2014 || is.null(scoring) || anyNA(finals)) return(none)
  reg_end <- per %in% 4 & grepl("^end\\b", type, ignore.case = TRUE, perl = TRUE)
  if (!any(reg_end)) return(none)
  # the score on the last regulation-ending row before each row that has one
  marked <- function(x) {
    at <- cummax(ifelse(reg_end & !is.na(x), seq_len(n), 0L))
    c(NA, ifelse(at > 0L, x[pmax(at, 1L)], NA)[-n])
  }
  after <- c(FALSE, (cumsum(reg_end) > 0L)[-n])
  cand <- .out_of_sequence(seqn, per, type)
  stale <- (after & cand & !scoring & (hs != marked(hs) | as != marked(as))) %in% TRUE
  late <- (cand & adj_t > c(NA, adj_t[-n]) + 5) %in% TRUE
  last <- utils::tail(which(!is.na(hs)), 1L)
  if (!length(last) || !stale[last] || late[last] ||
      isTRUE(hs[last] == finals[1] && as[last] == finals[2])) return(none)
  if (is.null(text)) return(list(post = stale, reissued = rep(FALSE, n)))
  words <- tolower(sub("^\\([0-9]+:[0-9]+\\)\\s*", "", text, perl = TRUE))
  key <- ifelse(is.na(seqn) | is.na(words), NA_character_, paste(seqn, words, sep = "\r"))
  in_place <- key[!(late | stale)]
  list(post = stale, reissued = stale & !is.na(key) & key %in% in_place)
}

#' A row whose sequence drops below the running maximum, in regulation, not a marker
#' @keywords internal
#' @noRd
.out_of_sequence <- function(seqn, per, type) {
  # polars cum_max skips nulls; a null anywhere means "not late"
  cm <- cummax(ifelse(is.na(seqn), -Inf, seqn))
  ((seqn < cm) & (per < 5) & !grepl("timeout|end", type, ignore.case = TRUE)) %in% TRUE
}

#' sdv-py `_merge_ot_sequence` on overtime rows in id order; returns a permutation.
#'
#' The 2025+ feed's sequence is a running count, right for the snaps, but some
#' admin rows carry a number from elsewhere ("Timeout New Mexico" at 76 among
#' snaps at 151-167, 401760426), and `id` misplaces late re-keyed rows instead. A
#' number inside the snaps' range is trusted; any other row keeps its id slot,
#' after the largest trusted number before it. On a shared number the earlier
#' period goes first, then the snap.
#'
#' A timeout with a wall clock goes after the last snap stamped before it,
#' whatever its own number (401757286, 401858496, 401752749, 401862694). A
#' trusted number moves it at most one slot earlier, and never past a snap of
#' that number with no stamp.
#' @param seqn,per,type,wall Sequence number, period, play type and ISO 8601
#'   wall-clock stamp of the overtime rows.
#' @keywords internal
#' @noRd
.merge_ot_sequence <- function(seqn, per, type, wall) {
  n <- length(seqn)
  admin <- .espn_admin_row(type)
  if (all(is.na(seqn[!admin]))) return(seq_len(n))
  lo <- min(seqn[!admin], na.rm = TRUE)
  trusted <- (seqn >= lo & seqn <= max(seqn[!admin], na.rm = TRUE)) %in% TRUE
  anchor <- pmax(cummax(ifelse(trusted, seqn, -Inf)), lo - 1)
  key <- ifelse(trusted, seqn * 2, anchor * 2 + 1)
  snap <- trusted & !admin
  stamped <- which(snap & !is.na(wall))
  if (length(stamped)) {
    # compare the stamps byte by byte, not in the session's collation
    wall <- match(wall, sort(unique(wall), method = "radix"))
    unstamped <- seqn[snap & is.na(wall)]
    for (i in which(type %in% "Timeout" & !is.na(wall))) {
      # a snap stamped in the same second counts only if its number is not past the timeout's own
      before <- wall[stamped] < wall[i] | (wall[stamped] == wall[i] & (seqn[stamped] <= seqn[i]) %in% TRUE)
      after <- max(lo - 1, seqn[stamped][before]) * 2 + 1
      least <- if (!trusted[i]) -Inf else seqn[i] * 2 + if (seqn[i] %in% unstamped) 1 else -1
      key[i] <- max(after, least)
    }
  }
  order(key, per, admin, seq_len(n), na.last = FALSE)
}

.try_types <- c("Extra Point Good", "Extra Point Missed", "Two-Point Conversion Good",
                "Two-Point Conversion Missed", "Two Point Pass", "Two Point Rush",
                "Blocked PAT", "Defensive 2pt Conversion")

#' sdv-py `_place_out_of_scheme_plays` on vectors in id order; returns a permutation.
#'
#' A play filed under an id outside the feed's numbering (401425418's 10-digit
#' `4014254180` among 18-digit ids) sorts to the game's start. A row moves only when
#' its id's width differs from both neighbors' and its period breaks the order there
#' (a 2025+ feed whose ids change width as they count already runs in period order).
#' It goes right after the LAST row that comes before it -- an earlier period, more
#' time left, or the same clock and an earlier `feed` position -- not after a count of
#' them: the id-sorted rest is not always in clock order (sportsdataverse-py #908).
#' @param idl Id widths; `per`, `adj_t` period and seconds remaining; `feed` input row
#'   positions.
#' @keywords internal
#' @noRd
.place_out_of_scheme_plays <- function(idl, per, adj_t, feed) {
  n <- length(idl)
  if (n < 3L) return(seq_len(n))
  lag <- c(NA, per[-n]); lead <- c(per[-1L], NA)
  wlag <- c(NA, idl[-n]); wlead <- c(idl[-1L], NA)
  # polars: Kleene or, a null comparison counts as false; a missing neighbour width differs
  # `lag > per` and the two NA guards are kept for parity with sdv-py's rule; they never fire on the
  # 23,024-game cfb-raw corpus (0 missing period/clock in 3.6M rows), so no fixture can test them
  stray <- ((lag > per) %in% TRUE | (lead < per) %in% TRUE) &
    !((idl == wlag) %in% TRUE) & !((idl == wlead) %in% TRUE) & !is.na(per) & !is.na(adj_t)
  if (!any(stray)) return(seq_len(n))
  rest <- which(!stray)
  for (s in which(stray)) {
    p <- per[rest]; t <- adj_t[rest]
    before <- (p < per[s]) | ((p == per[s]) & ((t > adj_t[s]) | ((t == adj_t[s]) & (feed[rest] < feed[s]))))
    at <- max(c(0L, which(before %in% TRUE)))
    rest <- append(rest, s, after = at)
  }
  rest
}

#' sdv-py `_reorder_late_inserts` on vectors already in id order; returns a permutation.
#' @keywords internal
#' @noRd
.reorder_late_inserts <- function(seqn, adj_t, drv, per, type, season,
                                  post = rep(FALSE, length(seqn)), down = NULL) {
  n <- length(seqn)
  if (n < 3L || !is.finite(season) || season < 2014) return(seq_len(n))
  late <- .out_of_sequence(seqn, per, type) & (adj_t > c(NA, adj_t[-n]) + 5) %in% TRUE
  late <- late | post
  if (!any(late)) return(seq_len(n))
  pos <- seq_len(n)
  fixed <- pos[!late]
  tpos <- rep(NA_integer_, n)
  for (l in pos[late]) {
    cand <- fixed[(seqn[fixed] < seqn[l]) %in% TRUE]
    if (!length(cand)) next
    # greatest sequence below this one; among equals the last-positioned
    best <- cand[seqn[cand] == max(seqn[cand])]
    t <- max(best)
    ndrv <- if (t < n) drv[t + 1L] else NA
    if ((drv[t] == drv[l]) %in% TRUE || (ndrv == drv[l]) %in% TRUE) tpos[l] <- t
  }
  # a try that fails the drive test goes right after the last touchdown sequenced
  # before it in the same period
  for (l in pos[late & is.na(tpos) & type %in% .try_types]) {
    tds <- fixed[grepl("touchdown", type[fixed], ignore.case = TRUE) &
                   (seqn[fixed] < seqn[l]) %in% TRUE & (per[fixed] == per[l]) %in% TRUE]
    if (length(tds)) tpos[l] <- tds[order(seqn[tds], method = "radix")][length(tds)]
  }
  if (all(is.na(tpos))) return(seq_len(n))
  key <- ifelse(is.na(tpos), pos, tpos + 0.5)
  # 401762508 files its 1st-, 2nd- and 3rd-down incompletions under one sequence, 3rd first
  down <- if (length(down)) ifelse(post, down, NA) else rep(NA_real_, n)
  order(key, seqn, down, na.last = TRUE, method = "radix")
}

#' sdv-py `_reunite_drive_rows` on vectors in current order; returns a permutation.
#' @keywords internal
#' @noRd
.reunite_drive_rows <- function(drv, start_text, end_text, type, per, id) {
  n <- length(drv)
  if (n < 3L) return(seq_len(n))
  dd_key <- function(x) {
    x <- as.character(x)
    ok <- !is.na(x) & nzchar(x) & grepl("at (.+)$", x, perl = TRUE)
    out <- rep(NA_character_, length(x))
    out[ok] <- paste(sub(" .*$", "", x[ok]), sub("^.*?at ", "", x[ok], perl = TRUE))
    out
  }
  sk <- dd_key(start_text); ek <- dd_key(end_text)
  admin <- grepl("^(timeout|end period|end of (half|game)|official)", type, ignore.case = TRUE, perl = TRUE)
  per <- ifelse(is.na(per), 0, per)
  id <- as.character(id)
  order_ <- seq_len(n)
  i <- 2L
  while (i <= length(order_)) {
    r <- order_[i]; prev <- order_[i - 1L]; k <- sk[r]
    if (!is.na(drv[r]) && !is.na(drv[prev]) && drv[r] < drv[prev] && per[r] < 5 &&
        !is.na(k) && !admin[r]) {
      j <- NA_integer_
      if (i >= 3L) for (x in seq(i - 2L, 1L)) {
        if ((drv[order_[x]] == drv[r]) %in% TRUE && !admin[order_[x]]) { j <- x; break }
      }
      if (!is.na(j) && (ek[order_[j]] == k) %in% TRUE && !((ek[prev] == k) %in% TRUE)) {
        end <- i + 1L
        while (end <= length(order_) &&
               ((type[order_[end]] %in% .try_types && !((drv[order_[end]] == drv[prev]) %in% TRUE)) ||
                (!is.na(id[r]) && (id[order_[end]] == id[r]) %in% TRUE))) {
          end <- end + 1L
        }
        block <- order_[i:(end - 1L)]
        order_ <- append(order_[-(i:(end - 1L))], block, after = j)
        i <- i + length(block)
        next
      }
    }
    i <- i + 1L
  }
  order_
}

#' sdv-py `_place_tries_filed_after_the_kickoff`; returns a permutation.
#' @keywords internal
#' @noRd
.place_tries_after_kickoff <- function(type, per, adj_t) {
  n <- length(type)
  kickoff <- c("Kickoff", "Kickoff Return (Offense)", "Kickoff Return Touchdown", "Kickoff Touchdown",
               "Kickoff Team Fumble Recovery", "Kickoff Team Fumble Recovery Touchdown",
               "Kickoff (Safety)", "Penalty (Kickoff)")
  if (n < 3L) return(seq_len(n))
  lag1 <- c(NA, type[-n]); lag2 <- c(NA, NA, type[-c(n - 1L, n)])
  per2 <- c(NA, NA, per[-c(n - 1L, n)]); t2 <- c(NA, NA, adj_t[-c(n - 1L, n)])
  misfiled <- (type %in% .try_types & lag1 %in% kickoff & grepl("touchdown", lag2, ignore.case = TRUE) &
                 (per == per2) %in% TRUE & (adj_t == t2) %in% TRUE)
  if (!any(misfiled)) return(seq_len(n))
  key <- ifelse(misfiled, seq_len(n) - 1.5, seq_len(n))
  order(key, method = "radix")
}

#' sdv-py `_restore_crossed_scoring_drives`; returns a permutation.
#'
#' Army's late-entered field goal in 401862844 follows Navy's tying kick in id order. The
#' drives between two such scores are put in drive order, each whole, and only when that
#' leaves no drive starting with more time left than the one before it.
#' @keywords internal
#' @noRd
.restore_crossed_scoring_drives <- function(scoring, hs, as, drv, per, adj_t) {
  n <- length(drv)
  scores <- which(scoring %in% TRUE)
  ord <- seq_len(n)
  for (k in utils::head(seq_along(scores), -1L)) {
    a <- scores[k]; b <- scores[k + 1L]
    if (!((per[a] == per[b]) %in% TRUE && per[a] %in% 1:4)) next
    if (anyNA(c(drv[c(a, b)], adj_t[c(a, b)], hs[c(a, b)], as[c(a, b)]))) next
    if (drv[a] <= drv[b] || adj_t[a] >= adj_t[b]) next
    gain <- c(hs[a] - hs[b], as[a] - as[b])
    if (min(gain) != 0 || !(max(gain) %in% c(3, 6, 7, 8))) next
    span <- which((per[ord] == per[a] & drv[ord] >= drv[b] & drv[ord] <= drv[a]) %in% TRUE)
    at <- seq(min(span), max(span))
    window <- ord[at]
    if (!all((per[window] == per[a]) %in% TRUE) || anyNA(drv[window]) || anyNA(adj_t[window])) next
    window <- window[order(drv[window], method = "radix")]
    i <- window[-length(window)]; j <- window[-1L]
    if (any(drv[i] != drv[j] & adj_t[i] < adj_t[j])) next
    ord[at] <- window
  }
  ord
}

#' sdv-py `_restore_late_quarter_rows`; returns a permutation.
#'
#' 401858206's third-quarter completion has an id among the fourth quarter's. A row goes
#' back only into the one gap of its own quarter where both its clock and its drive fit;
#' a zero clock, or a clock the drive shares with another of its rows, leaves it alone.
#' @keywords internal
#' @noRd
.restore_late_quarter_rows <- function(drv, per, adj_t, start, end, season) {
  n <- length(drv)
  if (!n || !length(start) || !length(end) || !is.finite(season) || season < 2025 ||
      !any(diff(per) < 0, na.rm = TRUE)) return(seq_len(n))
  key <- paste(drv, per, adj_t)
  tied <- duplicated(key) | duplicated(key, fromLast = TRUE)
  ord <- integer(0)
  latest <- 0
  for (i in seq_len(n)) {
    q <- per[i]
    if (q %in% 1:4 && q < latest && latest <= 4 && !tied[i] && start[i] %in% q && end[i] %in% q &&
        !is.na(drv[i]) && !is.na(adj_t[i]) && adj_t[i] > (4 - q) * 900) {
      quarter <- ord[per[ord] %in% q]
      if (length(quarter) && !anyNA(adj_t[quarter]) && !anyNA(drv[quarter])) {
        first <- adj_t[quarter] > adj_t[i] | (adj_t[quarter] == adj_t[i] & drv[quarter] < drv[i])
        before <- quarter[first]
        # as sdv-py takes it: the rows after as many as come first, whichever those are
        after <- quarter[seq_along(quarter) > length(before)]
        if (all(adj_t[before] >= adj_t[i] & drv[before] <= drv[i]) &&
            all(adj_t[after] <= adj_t[i] & drv[after] >= drv[i]) &&
            (length(before) || drv[quarter[1L]] == drv[i]) &&
            (length(after) || drv[quarter[length(quarter)]] == drv[i])) {
          at <- if (length(after)) match(after[1L], ord) - 1L else match(before[length(before)], ord)
          ord <- append(ord, i, after = at)
          next
        }
      }
    }
    latest <- max(latest, q, na.rm = TRUE)
    ord <- c(ord, i)
  }
  ord
}

#' Settle a game whose plays CFBD lists under two id schemes
#'
#' CFBD keeps rows of ESPN's provisional feed beside the final ones in some games
#' (34 of 2025): ids of the game id and one to four digits, among the final ids'
#' nine. Most repeat a final row, so the play counted twice; the rest are plays the
#' final rows lack. By id they all sorted to the front of the game.
#'
#' The final rows stand. A provisional row is a copy when a final row that no other
#' copy has claimed agrees with it, tried from the strictest rule down:
#' 1. the period, clock, offense, down, distance and spot;
#' 2. the same but the clock, no more than two minutes apart;
#' 3. the period, clock and offense, and the gain or a spot within 3 yards (in
#'    overtime, where the clock stands still, the gain and the play type);
#' 4. a timeout or a period's end: the period (and a timeout's clock).
#'
#' A provisional row that is no copy goes after the last final row that comes before
#' it by period and clock, or shares its clock and is of no later drive; in overtime,
#' before the snap that continues it, else after the provisional snap before it. ESPN's own list has none of the provisional ids, and holds
#' the plays that stay (tests/testthat/test-parity_two_id_schemes.R).
#'
#' @param df One game's plays in id order, with the engine's column names.
#' @return Row indices of `df` to keep, in play order.
#' @keywords internal
#' @noRd
.settle_provisional_rows <- function(df) {
  n <- nrow(df)
  need <- c("period", "clock_minutes", "clock_seconds", "offense_play", "down", "distance",
            "yards_to_goal", "yards_gained", "play_type", "drive_number")
  width <- nchar(.id_digits(df$id_play)) - nchar(.id_digits(df$game_id))
  final <- width >= 9
  early <- width %in% 1:8 & startsWith(.id_digits(df$id_play), .id_digits(df$game_id))
  if (!all(need %in% names(df))) return(seq_len(n))
  clock <- df$clock_minutes * 60 + df$clock_seconds
  if (!any(early) || sum(final) <= sum(early)) {
    return(.place_wrong_quarter_rows(df$period, clock, df$drive_number))
  }

  half_end <- df$play_type %in% c("End Period", "End of Half")
  snap <- !(half_end | df$play_type %in% c("Timeout", "placeholder", "End of Game"))
  same <- function(x, i, js) (x[js] == x[i]) %in% TRUE
  open <- final
  copy <- df$play_type %in% "placeholder" & early
  twin <- rep(NA_integer_, n) # the final row a copy repeats
  rules <- list(
    function(i, js) snap[i] & snap[js] & same(clock, i, js) & same(df$offense_play, i, js) &
      same(df$down, i, js) & same(df$distance, i, js) & same(df$yards_to_goal, i, js),
    function(i, js) snap[i] & snap[js] & (abs(clock[js] - clock[i]) <= 120) %in% TRUE &
      same(df$offense_play, i, js) & same(df$down, i, js) & same(df$distance, i, js) &
      same(df$yards_to_goal, i, js),
    function(i, js) snap[i] & snap[js] & same(clock, i, js) & same(df$offense_play, i, js) &
      (if (df$period[i] %in% 1:4) {
        same(df$yards_gained, i, js) | (abs(df$yards_to_goal[js] - df$yards_to_goal[i]) <= 3) %in% TRUE
      } else {
        # the clock stands still in overtime
        same(df$yards_gained, i, js) & same(df$play_type, i, js)
      }),
    function(i, js) (half_end[i] & half_end[js]) |
      (df$play_type[i] %in% "Timeout" & df$play_type[js] %in% "Timeout" & same(clock, i, js))
  )
  for (rule in rules) {
    for (i in which(early & !copy)) {
      js <- which(open & same(df$period, i, seq_len(n)))
      js <- js[rule(i, js) %in% TRUE]
      if (!length(js)) next
      j <- js[which.min(abs(clock[js] - clock[i]))]
      open[j] <- FALSE
      twin[i] <- j
      copy[i] <- TRUE
    }
  }

  keep <- which(!early)
  keep <- keep[.place_wrong_quarter_rows(df$period[keep], clock[keep], df$drive_number[keep])]
  for (i in which(early & !copy)) {
    # the clock stands still in overtime: go before the snap that continues this one, else
    # after the final twin of the provisional snap before it
    if (!(df$period[i] %in% 1:4)) {
      spot <- df$yards_to_goal[i] - df$yards_gained[i]
      goes_on <- snap[i] & snap[keep] & same(df$period, i, keep) & same(df$offense_play, i, keep) &
        df$yards_to_goal[keep] == spot & (df$down[keep] == df$down[i] + 1 | df$down[keep] == 1)
      mates <- which(early & snap & same(df$period, i, seq_len(n)) & seq_len(n) < i)
      twins <- match(ifelse(copy, twin, seq_len(n))[mates], keep)
      at <- if (any(goes_on %in% TRUE)) which(goes_on %in% TRUE)[1L] - 1L else utils::tail(twins[!is.na(twins)], 1L)
      if (length(at)) {
        keep <- append(keep, i, after = at)
        next
      }
    }
    later_drive <- (df$drive_number[keep] > df$drive_number[i]) %in% TRUE
    before <- df$period[keep] < df$period[i] | (df$period[keep] == df$period[i] &
      (clock[keep] > clock[i] | (clock[keep] == clock[i] & !later_drive)))
    keep <- append(keep, i, after = max(0L, which(before %in% TRUE)))
  }
  keep
}

#' Put a play filed in the wrong quarter back into its own
#'
#' A play CFBD (from ESPN) adds late has an id past the game's last, or one among
#' another quarter's: 401752687's first touchdown sorted after the end of the game.
#' The most rows that already run in period order stay; each other one goes after
#' the last row of its own drive and quarter with no less time left, else after the
#' last row of its quarter with no less time left, else to the quarter's start.
#'
#' @param per,clock,drive Period, seconds left in it and drive number of one game's
#'   rows, in the order found.
#' @return A permutation.
#' @keywords internal
#' @noRd
.place_wrong_quarter_rows <- function(per, clock, drive) {
  n <- length(per)
  if (n < 3L || anyNA(per) || !any(diff(per) < 0)) return(seq_len(n))
  # the longest run of rows, in order, whose period never falls
  best <- integer(n)
  prev <- integer(n)
  values <- sort(unique(per))
  len <- integer(length(values))
  end <- integer(length(values))
  for (i in seq_len(n)) {
    v <- match(per[i], values)
    k <- which.max(len[seq_len(v)])
    prev[i] <- if (len[k] > 0L) end[k] else 0L
    best[i] <- len[k] + 1L
    len[v] <- best[i]
    end[v] <- i
  }
  stay <- logical(n)
  i <- end[which.max(len)]
  while (i > 0L) {
    stay[i] <- TRUE
    i <- prev[i]
  }
  ord <- which(stay)
  for (i in which(!stay)) {
    # overtime has one clock, so there the order found decides
    sooner <- if (per[i] >= 5) ord < i else (clock[ord] >= clock[i]) %in% TRUE
    own <- which(per[ord] == per[i] & sooner)
    mates <- if (per[i] >= 5) integer(0) else own[(drive[ord[own]] == drive[i]) %in% TRUE]
    at <- if (length(mates)) max(mates) else if (length(own)) max(own) else sum(per[ord] < per[i])
    ord <- append(ord, i, after = at)
  }
  ord
}

#' Give the engine frame a `play_order` if the adapter did not
#'
#' ESPN adapters set it from `.espn_play_order()`. Elsewhere (the CFBD path, whose
#' plays carry none of the fields the repairs read) it is plain id order, compared
#' as digit strings so 18-digit ids sort exactly. CFBD numbers some plays below
#' zero, larger magnitudes later: every play of 116 games from 2020 to 2024 (44 of
#' them in 2021, 38 in 2022), and only the overtime of 13 games in 2025, so a
#' negative id goes after the game's positive ones. Then `.settle_provisional_rows()`
#' drops second copies of plays and `.place_wrong_quarter_rows()` moves the plays id
#' order files in the wrong quarter.
#' @return `df` with `play_order`; without the copies, when CFBD lists some.
#' @keywords internal
#' @noRd
.pbp_ensure_play_order <- function(df) {
  if ("play_order" %in% names(df) && !anyNA(df$play_order)) return(df)
  idc <- .id_digits(df$id_play)
  by_id <- order(as.character(df$game_id), startsWith(idc, "-"), nchar(idc), idc, method = "radix")
  game <- factor(df$game_id[by_id], unique(df$game_id[by_id]))
  ord <- unlist(lapply(split(by_id, game), function(rows) {
    rows[.settle_provisional_rows(df[rows, , drop = FALSE])]
  }), use.names = FALSE)
  df$play_order <- match(seq_len(nrow(df)), ord)
  df[!is.na(df$play_order), , drop = FALSE]
}

#' [.espn_play_order()] of the ESPN v2 play frame
#' @param df Frame with the v2 play columns.
#' @param season Season.
#' @param finals Home and away final scores; `NA` before the game is final.
#' @keywords internal
#' @noRd
.espn_frame_play_order <- function(df, season, finals = c(NA_real_, NA_real_)) {
  .espn_play_order(df$play_id, df$sequence_number, df$period, df$clock, df$drive_drive_id,
                   df$type_text, df$start_down_distance_text, df$end_down_distance_text,
                   season, df$home_score, df$away_score, wallclock = df[["wallclock"]],
                   scoring = df[["scoring_play"]], drive_start_period = df[["drive_start_period"]],
                   drive_end_period = df[["drive_end_period"]], text = df[["text"]],
                   down = df[["start_down"]], finals = finals)
}

#' Play ids as digit strings; as.character() writes a round double as "4e+17"
#' @keywords internal
#' @noRd
.id_digits <- function(x) if (is.numeric(x)) sprintf("%.0f", x) else as.character(x)

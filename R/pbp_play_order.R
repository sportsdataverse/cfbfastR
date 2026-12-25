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
#'   (`_reorder_late_inserts`);
#' * **drive reunite**: a row filed inside a later drive moves back to its own
#'   drive when its start down-and-distance text continues the end text of its
#'   drive's last earlier row (`_reunite_drive_rows`, sportsdataverse-py #637);
#' * **tries filed after the kickoff** swap back behind their touchdown
#'   (`_place_tries_filed_after_the_kickoff`);
#' * **overtime** is ordered separately, by sequence or id -- whichever steps
#'   the score backwards least; from 2025 by id with the sequence numbers and the
#'   timeouts' wall clock merged in (`.merge_ot_sequence`).
#'
#' The engine sorts by the resulting `play_order` instead of `id_play`, so every
#' lead/lag reads the same neighbor sdv-py's does. On a 12-game 2024-2026 sample
#' plain id order differed from sdv-py's in 21 adjacent pairs (late inserts 12,
#' reunite 5).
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
#' @return Integer vector: row indices in play order.
#' @keywords internal
#' @noRd
.espn_play_order <- function(id, sequence, period, clock, drive_id, type,
                             start_text, end_text, season, home_score, away_score,
                             wallclock = NULL) {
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
  o <- o[.reorder_late_inserts(seqn[o], adj_t[o], drv[o], per[o], type[o], season)]
  o <- o[.reunite_drive_rows(drv[o], start_text[o], end_text[o], type[o], per[o], id[o])]
  o <- o[.place_tries_after_kickoff(type[o], per[o], adj_t[o])]

  ot <- which(per[o] >= 5)
  if (!length(ot)) return(o)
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
  c(non_ot, ot_order)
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
.reorder_late_inserts <- function(seqn, adj_t, drv, per, type, season) {
  n <- length(seqn)
  if (n < 3L || !is.finite(season) || season < 2014) return(seq_len(n))
  # polars cum_max skips nulls; a null anywhere means "not late"
  cm <- cummax(ifelse(is.na(seqn), -Inf, seqn))
  lag_t <- c(NA, adj_t[-n])
  late <- (seqn < cm) & (per < 5) & (adj_t > lag_t + 5) & !grepl("timeout|end", type, ignore.case = TRUE)
  late <- late %in% TRUE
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
  order(key, seqn, na.last = FALSE, method = "radix")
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

#' Give the engine frame a `play_order` if the adapter did not
#'
#' ESPN adapters set it from `.espn_play_order()`. Elsewhere (the CFBD path, whose
#' plays carry none of the fields the repairs read) it is plain id order, compared
#' as digit strings so 18-digit ids sort exactly. CFBD numbers some plays below
#' zero, larger magnitudes later: every play of 116 games from 2020 to 2024 (44 of
#' them in 2021, 38 in 2022), and only the overtime of 13 games in 2025, so a
#' negative id goes after the game's positive ones.
#' @keywords internal
#' @noRd
.pbp_ensure_play_order <- function(df) {
  if ("play_order" %in% names(df) && !anyNA(df$play_order)) return(df)
  idc <- .id_digits(df$id_play)
  df$play_order <- order(order(as.character(df$game_id), startsWith(idc, "-"), nchar(idc), idc,
                               method = "radix"))
  df
}

#' Play ids as digit strings; as.character() writes a round double as "4e+17"
#' @keywords internal
#' @noRd
.id_digits <- function(x) if (is.numeric(x)) sprintf("%.0f", x) else as.character(x)

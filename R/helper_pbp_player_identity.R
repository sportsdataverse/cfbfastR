#' @rdname helpers_pbp
#'
#' @description What ESPN's player box score settles about the ids and passers
#'   a play text leaves open. Ported from sdv-py's `cfb_player_ids.py`.
#'
#' @details `.pbp_attach_player_ids()` matches a text name to an athlete by
#'   name, then by first initial and surname, then by surname alone. The last
#'   two can file one teammate under another: kicker Corey Smith's kickoffs went
#'   to quarterback Geno Smith (323360277), because ESPN lists only Geno in that
#'   game. They also carry real players the text names differently ("Carnell" / "Cadillac"
#'   Williams), so `.pbp_drop_contradicted_ids()` asks the box score which it is.
#'
#'   A nameless "pass incomplete to X" (mostly 2021-24) is filed as `TEAM`;
#'   `.pbp_fill_sole_passer()` names the passer where the box leaves only one.
#'
#' @keywords internal
#' @noRd
NULL

# role -> (box category, the key of its official count).
.box_counts <- list(
  passer         = c("passing", "completions/passingAttempts"),
  rusher         = c("rushing", "rushingAttempts"),
  receiver       = c("receiving", "receptions"),
  interception   = c("interceptions", "interceptions"),
  kickoff_return = c("kickReturns", "kickReturns"),
  punt_return    = c("puntReturns", "puntReturns"),
  fg_kicker      = c("kicking", "fieldGoalsMade/fieldGoalAttempts"),
  punter         = c("punting", "punts")
)

# First names that are one name: the text and the box each use either form. A
# form the other starts or ends with ("Matt" / "Matthew") needs no entry.
# Keep equal to sdv-py's `_SAME_NAMES`.
.same_names <- strsplit(c(
  "alejandro alexander", "alejandro ali", "andres andrew andy drew", "anthony tony",
  "benjamin benny", "bill billy will william", "bob bobby rob robert",
  "charles charlie chuck", "cliff clifton", "dan daniel danny", "dave david",
  "deion deon dion", "ed eddie eddy edward", "emmanuel manny manuel",
  "frank francis frankie", "fred freddie freddy frederick", "gabe gabriel",
  "gerald jerry", "ike isaac", "jack john johnny jon", "jacob jake", "jerome jerry",
  "james jamie jim jimmy", "joe joey joseph", "ken kenneth kenny", "larry lawrence",
  "micheal michael mike mikey", "nate nathan nathanael nathaniel", "nicholas nick",
  "reggie reginald", "richard rick ricky", "ron ronald ronnie", "stephen steve steven",
  "ted teddy theodore", "terrance terrence terry", "thomas tom tommy",
  "vince vincent vinny", "zach zachary zack"
), " ", fixed = TRUE)

# A throw whose text opens on "pass", with no passer. Not "TEAM pass
# incomplete", the credit a scorer gives a spike or a throw away.
.nameless_pass <- "(?i)^\\s*pass (?:incomplete|complete|intercepted)\\b"

# The normalized words of a name; "#12 D.Haughton" (2021+) reads as "d haughton".
.name_parts <- function(name) {
  dotted <- regmatches(name, regexec("^\\s*([A-Za-z])\\.\\s*([A-Za-z'-]{2,})", name))[[1]]
  if (length(dotted)) return(c(tolower(dotted[2]), .norm_player_name(dotted[3])))
  strsplit(.norm_player_name(name), " ", fixed = TRUE)[[1]]
}

# Characters two strings share, as Python's difflib counts them: the longest
# common block (the earliest one), then the same on each side of it.
.shared_chars <- function(a, b) {
  if (!length(a) || !length(b)) return(0L)
  best <- c(size = 0L, i = 1L, j = 1L)
  for (i in seq_along(a)) {
    for (j in seq_along(b)) {
      k <- 0L
      while (i + k <= length(a) && j + k <= length(b) && a[i + k] == b[j + k]) k <- k + 1L
      if (k > best[["size"]]) best <- c(size = k, i = i, j = j)
    }
  }
  k <- best[["size"]]
  if (k == 0L) return(0L)
  i <- best[["i"]]
  j <- best[["j"]]
  k + .shared_chars(a[seq_len(i - 1L)], b[seq_len(j - 1L)]) +
    .shared_chars(utils::tail(a, -(i + k - 1L)), utils::tail(b, -(j + k - 1L)))
}

.name_similarity <- function(a, b) {
  a <- strsplit(a, "")[[1]]
  b <- strsplit(b, "")[[1]]
  2 * .shared_chars(a, b) / (length(a) + length(b))
}

# Initials: "j", or two letters no one is called by, such as "jj", "dt" and "aj".
.is_initials <- function(first) {
  nchar(first) == 1L ||
    (nchar(first) == 2L && (substr(first, 2, 2) == "j" || !grepl("[aeiouy]", first)))
}

# Whether two first names are forms of one: initials, a shortened or cut-off
# form, or a near spelling.
.same_first_name <- function(first, official) {
  same_letter <- substr(first, 1, 1) == substr(official, 1, 1)
  if (.is_initials(first) || .is_initials(official)) return(same_letter)
  if (any(vapply(.same_names, function(forms) all(c(first, official) %in% forms), logical(1)))) return(TRUE)
  if (startsWith(first, official) || endsWith(first, official) ||
      startsWith(official, first) || endsWith(official, first)) return(TRUE)
  same_letter && .name_similarity(first, official) >= 0.75
}

# Whether a text name's first name is not the one in `full_name`, an athlete
# with the same surname. A bare surname does not contradict. His first name
# anywhere before the surname is his; else only the word next to the surname is
# read, so a team code kept in front is passed over ("PnSt Robert Bolden").
.name_contradicts <- function(parts, full_name) {
  official <- strsplit(full_name, " ", fixed = TRUE)[[1]]
  while (length(parts) && length(official) && utils::tail(parts, 1) == utils::tail(official, 1)) {
    parts <- utils::head(parts, -1)
    official <- utils::head(official, -1)
  }
  if (!length(parts) || !length(official)) return(FALSE)
  if (length(official) == 1L && official %in% parts) return(FALSE)
  !any(vapply(official, function(w) .same_first_name(utils::tail(parts, 1), w), logical(1)))
}

# The box category that counts `role` on each play, NA where the box does not.
# College charges a sack to the passer's carries, and a fair catch is no return.
.counted_category <- function(role, df) {
  on <- function(col) if (col %in% names(df)) df[[col]] %in% c(1, TRUE) else rep(FALSE, nrow(df))
  category <- if (role %in% names(.box_counts)) .box_counts[[role]][1] else NA_character_
  switch(
    role,
    passer         = ifelse(on("pass"), ifelse(on("sack"), "rushing", "passing"), NA_character_),
    rusher         = ifelse(on("rush"), category, NA_character_),
    receiver       = ifelse(on("completion"), category, NA_character_),
    punt_return    = ifelse(on("punt_fair_catch"), NA_character_, category),
    kickoff_return = ifelse(on("kickoff_fair_catch"), NA_character_, category),
    rep(category, nrow(df))
  )
}

# Whether the play's own text shows that `name` is what it calls the athlete
# known as `known`. Either ESPN's participants put him in this role and the text
# has this name and not his own, or the capture stopped inside "OSU BOLDEN, Silas".
.text_vouches <- function(text, name, known, on_play) {
  if (is.na(text)) return(FALSE)
  first <- sub(" .*$", "", known)
  has <- function(x, where) vapply(x, function(p) grepl(p, where, fixed = TRUE), logical(1))
  if (any(has(paste0(" ", name, " ", first, " "), paste0(" ", text, " ")))) return(TRUE)
  on_play && has(name, text) && !any(has(known, text))
}

# The ESPN participant that says who is in a role: the same job, or for a fumble
# whoever was carrying the ball. Who recovered it is often the player who lost,
# forced or sacked it loose ("Isaiah Lewis fumbled, recovered by AppSt Isaiah
# Lewis"), and ESPN lists him as that. Another role's athlete is no evidence --
# John Smith throwing the pass does not make "Corey Smith", who caught it, John.
.role_participants <- c(
  passer = "passer", rusher = "rusher", receiver = "receiver", sack = "sacked_by",
  interception = "pass_defender", pass_breakup = "pass_defender", fumble_forced = "forced_by",
  fg_kicker = "kicker", kickoff = "kicker", punter = "punter", kickoff_return = "returner",
  punt_return = "returner", fg_return = "returner", punt_block_return = "returner"
)

# Whether ESPN's participants have `id` in this role (an id column of the map) on row `row` of `play_df`.
.espn_has_him <- function(id, id_col, row, play_df, participants) {
  key <- intersect(c("id", "id_play", "play_id"), names(play_df))
  if (!is.data.frame(participants) || !nrow(participants) || !length(key)) return(FALSE)
  role <- sub("_player_id2?$", "", id_col)
  on <- function(col) col %in% names(play_df) && play_df[[col]][row] %in% c(1, TRUE)
  carrier <- c("rusher", "receiver", "returner", if (on("sack")) "passer", if (on("int")) "pass_defender")
  part <- switch(
    role,
    fumble           = carrier,
    fumble_recovered = c(carrier, "sacked_by", "forced_by"),
    unname(.role_participants[role])
  )
  cols <- intersect(paste0(part, "_player_id"), names(participants))
  at <- match(.as_play_key(play_df[[key[1]]][row]), .as_play_key(participants[["play_id"]]))
  any(vapply(cols, function(col) as.character(participants[[col]])[at] %in% id, logical(1)))
}

# One row per matched role cell: the play, the id, the normalized name, the box
# category that counts it, and whether the name contradicts the athlete's.
.matched_names <- function(play_df, present, recs) {
  known <- split(recs$norm_name, recs$athlete_id)
  cells <- do.call(rbind, lapply(present, function(m) {
    at <- which(!is.na(play_df[[m[2]]]) & !is.na(play_df[[m[1]]]))
    if (!length(at)) return(NULL)
    data.frame(row = at, id_col = m[2], athlete_id = play_df[[m[2]]][at], name = play_df[[m[1]]][at],
               category = .counted_category(sub("_player_name2?$", "", m[1]), play_df)[at],
               stringsAsFactors = FALSE)
  }))
  if (is.null(cells)) return(NULL)
  pairs <- unique(cells[, c("name", "athlete_id")])
  # the matcher may have resolved the name less its narrative tail ("... for 5")
  short <- stringr::str_squish(
    stringr::str_replace(pairs$name, stringr::regex(.player_name_tail, ignore_case = TRUE), "")
  )
  parts <- lapply(ifelse(nzchar(short), short, pairs$name), .name_parts)
  pairs$norm <- vapply(parts, paste, character(1), collapse = " ")
  pairs$contradicts <- vapply(seq_len(nrow(pairs)), function(i) {
    full <- known[[pairs$athlete_id[i]]]
    length(full) > 0L && all(vapply(unique(full), function(f) .name_contradicts(parts[[i]], f), logical(1)))
  }, logical(1))
  at <- match(paste(cells$name, cells$athlete_id, sep = "\r"), paste(pairs$name, pairs$athlete_id, sep = "\r"))
  cells$norm <- pairs$norm[at]
  cells$contradicts <- pairs$contradicts[at]
  cells
}

# Blank the ids matched on a surname whose athlete the box says is someone else.
#
# The plays filed under a contradicting name are the athlete's when they bring
# one of his totals closer to the official one. With no counted play (a
# kicker's kickoffs, a recovered fumble) there is nothing to overrule the name,
# unless some play's own text vouches for it.
#
# recs: normalized roster + box records (norm_name, athlete_id).
# boxscore: `.espn_cfb_pbp_sidecar()$box`, or NULL -- then nothing is counted.
.pbp_drop_contradicted_ids <- function(play_df, present, recs, participants = NULL, boxscore = NULL) {
  cells <- .matched_names(play_df, present, recs)
  if (is.null(cells) || !any(cells$contradicts)) return(play_df)
  texts <- if ("play_text" %in% names(play_df)) play_df$play_text else rep(NA_character_, nrow(play_df))
  counted <- unique(vapply(.box_counts, `[`, character(1), 1))
  box <- boxscore[boxscore$category %in% counted & !is.na(boxscore$athlete_id) & !is.na(boxscore$count), , drop = FALSE]
  categories <- unique(box$category)

  bad <- cells[cells$contradicts, , drop = FALSE]
  for (pair in split(bad, paste(bad$norm, bad$athlete_id, sep = "\r"))) {
    id <- pair$athlete_id[1]
    closer <- vapply(categories, function(k) {
      own <- sum(!cells$contradicts & cells$athlete_id == id & cells$category %in% k)
      added <- sum(pair$category %in% k)
      official <- box$count[box$athlete_id == id & box$category == k]
      gap <- (if (length(official)) utils::tail(official, 1) else 0) - own
      abs(gap - added) < abs(gap)
    }, logical(1))
    if (any(closer)) next
    known <- unique(recs$norm_name[recs$athlete_id == id])
    vouched <- vapply(seq_len(nrow(pair)), function(i) {
      at <- pair$row[i]
      .text_vouches(.norm_player_name(texts[at]), pair$norm[i], known,
                    .espn_has_him(id, pair$id_col[i], at, play_df, participants))
    }, logical(1))
    if (any(vouched)) next
    for (i in seq_len(nrow(pair))) play_df[[pair$id_col[i]]][pair$row[i]] <- NA_character_
  }
  play_df
}

# Fill ESPN's own participant names and ids, where a play has none, with the ones
# the engine resolved. The join keeps the context frame's copy of a column both
# carry, so without this a passer the engine named would come back NA. A name and
# its id are one athlete: beside ESPN's id, the engine's name is taken only when
# its id is the same, and beside ESPN's name, the engine's id only when its name is.
.espn_fill_identity <- function(context_df, epa_df) {
  at <- match(as.character(context_df$play_id), as.character(epa_df$id_play))
  for (m in .pbp_player_id_team_map) {
    cols <- intersect(m[1:2], intersect(names(context_df), names(epa_df)))
    espn <- lapply(stats::setNames(nm = cols), function(col) as.character(context_df[[col]]))
    ours <- lapply(stats::setNames(nm = cols), function(col) as.character(epa_df[[col]])[at])
    if (length(cols) == 2L) {
      other_id <- !is.na(espn[[2]]) & !(ours[[2]] == espn[[2]]) %in% TRUE
      other_name <- !is.na(espn[[1]]) & !(.norm_player_name(ours[[1]]) == .norm_player_name(espn[[1]])) %in% TRUE
      ours[[1]][other_id] <- NA
      ours[[2]][other_name] <- NA
    }
    for (col in cols) context_df[[col]] <- dplyr::coalesce(espn[[col]], ours[[col]])
  }
  context_df
}

# Name the passer of a nameless throw ("pass incomplete to X") where the team's
# box has exactly one passer and the named throws plus these are within his
# official attempts. Otherwise the throw stays TEAM: with two box passers
# nothing says whose it was, and a count over the box means a play filed twice.
.pbp_fill_sole_passer <- function(play_df, boxscore = NULL) {
  need <- c("play_text", "pass", "sack", "pos_team_id", "passer_player_name", "passer_player_id")
  if (is.null(boxscore) || !all(need %in% names(play_df))) return(play_df)
  box <- boxscore[boxscore$category == "passing", , drop = FALSE]
  attempt <- play_df$pass %in% 1 & !(play_df$sack %in% 1)
  named <- !is.na(play_df$passer_player_name) & play_df$passer_player_name != "TEAM"
  # the id replaced is missing or the team's own (negative), never an athlete's
  no_athlete <- is.na(play_df$passer_player_id) | startsWith(play_df$passer_player_id, "-")
  nameless <- attempt & !named & no_athlete & grepl(.nameless_pass, play_df$play_text, perl = TRUE)
  for (team in unique(box$team_id[!is.na(box$team_id)])) {
    one <- box[box$team_id %in% team, , drop = FALSE]
    if (nrow(one) != 1L || is.na(one$athlete_id) || startsWith(one$athlete_id, "-") || is.na(one$display_name)) next
    ours <- as.character(play_df$pos_team_id) %in% team
    if (sum(ours & ((attempt & named) | nameless)) > one$count) next
    play_df$passer_player_name[ours & nameless] <- one$display_name
    play_df$passer_player_id[ours & nameless] <- one$athlete_id
  }
  play_df
}

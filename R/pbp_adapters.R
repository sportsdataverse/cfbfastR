#' Modular PBP -- adapt the CFBD raw plays frame into the modeling input contract
#'
#' Extracts the season/week assignment from the legacy `cfbd_pbp_data()`. The
#' heavier CFBD-side adapter work (join with `clean_drive_df`, `clean_names()`,
#' rename block, `rm_cols` select) stays inline in `cfbd_pbp_data_v2()`
#' because it depends on the betting + drives fetches done there. This adapter
#' exists for symmetry with `.espn_to_epa_input()` and as the single place
#' future CFBD-to-modeling-input drift should land.
#'
#' @param raw_play_df CFBD raw plays + clean_drive joined frame, with
#'   `janitor::clean_names()` already applied (i.e. the `play_df` value as it
#'   exists in `cfbd_pbp_data()` just before the `if (epa_wpa) { ... }` block).
#' @param year Numeric season year (assigned into the `season` column).
#' @param week Numeric week (assigned into the `wk` column).
#' @return `raw_play_df` with `season` and `wk` assigned.
#' @keywords internal
#' @noRd
#' @importFrom rlang .data
#' @importFrom dplyr mutate
.cfbd_to_epa_input <- function(raw_play_df, year, week) {
  raw_play_df |>
    dplyr::mutate(
      season = year,
      wk     = week
    )
}

#' Modular PBP -- attach team identity to CFBD plays
#'
#' CFBD plays carry team NAMES only, but every team-aware stage the modeled path
#' shares with the ESPN path -- possession ids, turnover / penalty / return
#' attribution, air-yard siding, roster matching -- keys on `home_team_id`,
#' `away_team_id`, `offense_play_id` and the team abbreviations. Only the ESPN
#' adapter supplied them, so on this path they all came back NA and, for one, a
#' lost fumble never counted. CFBD's `/games` carries the ids and `/teams` the
#' abbreviations; both are the ids and abbreviations ESPN uses.
#'
#' @param play_df CFBD plays with `game_id`, `home`, `away`, `offense_play` and
#'   `defense_play` (names).
#' @param games [cfbd_game_info()] rows: `game_id`, `home_id`, `away_id`.
#' @param teams Team catalog: `team_id`, `abbreviation`.
#' @return `play_df` plus character `home_team_id`, `away_team_id`,
#'   `home_team_abbreviation`, `away_team_abbreviation`, `offense_play_id` and
#'   `defense_play_id`. Plays whose game is not in `games` keep NA ids.
#' @keywords internal
#' @noRd
.cfbd_team_identity <- function(play_df, games, teams) {
  # match() rather than a join: play order and the integer `game_id` stay as
  # they are, and a duplicated game row cannot fan the plays out. Numeric, not
  # character: as.character(401000000) is "4.01e+08" unless scipen is raised.
  i <- match(as.numeric(play_df$game_id), as.numeric(games$game_id))
  # /plays and /games are both CFBD, but if they ever disagree on the home team
  # the ids would land on the wrong sides; leave that game unknown instead.
  if ("home_team" %in% names(games)) {
    same <- play_df$home == as.character(games$home_team)[i]
    i[is.na(same) | !same] <- NA
  }
  home_id <- as.character(games$home_id)[i]
  away_id <- as.character(games$away_id)[i]
  abbrev <- stats::setNames(as.character(teams$abbreviation), as.character(teams$team_id))
  # Same rule as the ESPN adapter: a name that is neither team stays unknown,
  # never a confirmed away possession that every downstream stage then trusts.
  side <- function(team) {
    dplyr::case_when(
      is.na(team) ~ NA_character_,
      team == play_df$home ~ home_id,
      team == play_df$away ~ away_id
    )
  }
  play_df$home_team_id <- home_id
  play_df$away_team_id <- away_id
  play_df$home_team_abbreviation <- unname(abbrev[home_id])
  play_df$away_team_abbreviation <- unname(abbrev[away_id])
  play_df$offense_play_id <- side(play_df$offense_play)
  play_df$defense_play_id <- side(play_df$defense_play)
  play_df
}

#' CFBD team catalog (`team_id`, `school`, `abbreviation`) for a season
#'
#' Memoized per `year` (see `.espn_memoised_helpers` in `zzz.R`), so repeated
#' pbp calls in a season reuse one `/teams` request. Aborts on an empty
#' response instead of returning it: memoise does not cache errors, and an
#' empty catalog must not stick for the cache's lifetime.
#' @keywords internal
#' @noRd
.cfbd_team_catalog <- function(year) {
  x <- cfbd_team_info(only_fbs = FALSE, year = year)
  if (!is.data.frame(x) || !nrow(x)) {
    cli::cli_abort("CFBD /teams returned no teams for {year}.")
  }
  data.frame(team_id = as.character(x$team_id), school = as.character(x$school),
             abbreviation = as.character(x$abbreviation), stringsAsFactors = FALSE)
}

#' CFBD season-wide roster (`athlete_id`, `first_name`, `last_name`, `team`)
#'
#' One `/roster` request per season, memoized per `year` (see
#' `.espn_memoised_helpers` in `zzz.R`). Aborts on an empty response so a
#' failed request is retried next time rather than cached.
#' @keywords internal
#' @noRd
.cfbd_roster_year <- function(year) {
  r <- cfbd_team_roster(year = year)
  if (!is.data.frame(r) || !nrow(r)) {
    cli::cli_abort("CFBD /roster returned no players for {year}.")
  }
  as.data.frame(r)[c("athlete_id", "first_name", "last_name", "team")]
}

#' CFBD season roster in the engine's roster contract
#'
#' Built from the season-wide `/roster` (about 30,000 rows, roughly 20 s),
#' which `.cfbd_roster_year()` fetches once per season and memoizes. CFBD
#' athlete ids are ESPN athlete ids, so the ids resolved here agree with the
#' ESPN path's.
#' @return `athlete_id`, `display_name`, `team_id` (character), or NULL.
#' @keywords internal
#' @noRd
.cfbd_season_roster <- function(year, teams) {
  r <- tryCatch(.cfbd_roster_year(year), error = function(e) {
    cli::cli_alert_warning("CFBD /roster failed for {year}: {conditionMessage(e)}; player ids will be NA.")
    NULL
  })
  if (is.null(r)) return(NULL)
  out <- data.frame(
    athlete_id   = as.character(r$athlete_id),
    display_name = trimws(paste(dplyr::coalesce(r$first_name, ""), dplyr::coalesce(r$last_name, ""))),
    team_id      = teams$team_id[match(r$team, teams$school)],
    stringsAsFactors = FALSE
  )
  # A player whose school is missing from /teams cannot be scoped to a game,
  # and kept he would join every game that also lacks ids (NA %in% NA is TRUE).
  out[!is.na(out$team_id), , drop = FALSE]
}

#' Goal-to-go distance
#'
#' Some games' feeds send `distance = 0` on goal-to-go downs, where the line
#' to gain is the goal line: ESPN ("1st & Goal at LSU 4") and, more rarely,
#' CFBD. The EP model was trained on sdv-py's ESPN output, which sets those to
#' yards-to-goal (cfb_pbp.py, the `start.distance` goal rewrite), so scoring
#' the raw 0 puts the model outside its training data.
#'
#' ESPN callers pass the down-and-distance `text` and, exactly like sdv-py,
#' only rows reading "Goal" change here; ESPN's "& 0 at" rows are resolved
#' from the previous snap by `.espn_amp0_distance()`. ESPN kickoffs (down 1,
#' distance 0) have no text and never match. CFBD has no text, so without one
#' only rows at the 10 or closer change: there any down at distance 0 is
#' goal-to-go.
#' @return `distance` with those downs set to `yards_to_goal`.
#' @keywords internal
#' @noRd
.goal_to_go_distance <- function(distance, down, yards_to_goal, text = NULL) {
  g2g <- distance %in% 0 & down %in% 1:4 & yards_to_goal %in% 1:99
  g2g <- g2g & if (is.null(text)) yards_to_goal <= 10 else grepl("goal", text, ignore.case = TRUE)
  distance[g2g] <- yards_to_goal[g2g]
  distance
}

#' ESPN "& 0 at" distance, from the previous snap's end state
#'
#' ESPN writes "& 0 at" (no "Goal") for two things: goal-to-go after the ball
#' moved back ("2nd & 0 at LSU 14" follows a sack that ended "2nd & Goal at
#' LSU 14") and a distance it lost ("2nd & 0 at UWA 21" follows "2nd & 18 at
#' UWA 21"). Mirrors sdv-py's `_repair_amp0_distance()` (sportsdataverse-py
#' #636): the previous real snap -- skipping up to two timeout / period-end
#' rows -- must end on the same down at the same "at <spot>" text; an end
#' reading "Goal" gives the yards to the goal, a real end distance gives that
#' distance capped at the yards to the goal, and anything else stays 0. The
#' spot is compared as text because field-goal rows' yards-to-goal run a yard
#' deeper than their text. When the previous snap has no usable end state, a
#' series that started "Goal" for the same `team` (offense id) stays goal-to-go
#' ("1st & 0 at TULN 15" after a penalty on "1st & Goal at TULN 10") while the
#' series is the same one: same `period`, no possession-ending previous snap, no
#' down reset. Without `team` and `period` that branch is skipped. Vectors are one game in ESPN's drive order.
#'
#' sdv-py sorts plays by id, and ESPN sometimes files a drive-ending play with
#' an id past the next drive's plays; since sportsdataverse-py #638 (#637) sdv-py
#' moves such a row back to its drive, so its previous snap agrees with the drive
#' order R reads here (e.g. 400548134 "4th & 0 at KENT 14" -> 14 on both).
#' @return `distance` with those rows resolved.
#' @keywords internal
#' @noRd
.espn_amp0_distance <- function(distance, down, yards_to_goal, text, type,
                                end_down, end_distance, end_text, team = NULL,
                                period = NULL) {
  n <- length(distance)
  if (!n) return(distance)
  admin <- grepl("^(timeout|end period|end of (half|game)|official)", type,
                 ignore.case = TRUE, perl = TRUE)
  i <- seq_len(n)
  lag_admin <- function(k) c(rep(FALSE, k), admin)[i]
  j <- ifelse(lag_admin(1), ifelse(lag_admin(2), i - 3L, i - 2L), i - 1L)
  j[j < 1L] <- NA_integer_
  spot <- function(x) {
    m <- regexpr("at (.+)$", x, perl = TRUE)
    out <- rep(NA_character_, length(x))
    ok <- !is.na(m) & m > 0
    out[ok] <- substring(x[ok], m[ok] + 3L)
    out
  }
  prev_text <- end_text[j]
  base <- distance %in% 0 & grepl("& 0 at", text, fixed = TRUE) &
    down %in% 1:4 & yards_to_goal %in% 1:99 &
    !is.na(type) & !grepl("kickoff|extra point|two[- ]point|2pt", type, ignore.case = TRUE)
  amp0 <- base & (end_down[j] == down) %in% TRUE & (spot(prev_text) == spot(text)) %in% TRUE
  goal <- amp0 & grepl("goal", prev_text, ignore.case = TRUE)
  lost <- amp0 & !goal & (end_distance[j] > 0) %in% TRUE
  # Same series: when the previous snap left no usable end state (a penalty that
  # backs a goal-to-go series up often carries none), a series that started
  # "Goal" for the same offense stays goal-to-go -- sdv-py's third branch.
  # A present, non-goal end text would contradict the series, so it is never
  # overridden; and the series must still be the same one -- same period, no
  # possession-ending previous snap, no down reset -- or a team opening an
  # overtime period would inherit its own goal line (sdv-py #639).
  ends_possession <- grepl(paste0("touchdown|field goal|punt|safety|interception|",
                                  "fumble recovery \\(opponent\\)|turnover|downs|kickoff"),
                           type[j], ignore.case = TRUE)
  series <- if (is.null(team) || is.null(period)) rep(FALSE, n) else
    base & !goal & !lost & grepl("goal", text[j], ignore.case = TRUE) & (team[j] == team) %in% TRUE &
    (is.na(prev_text) | prev_text == "" | grepl("goal", prev_text, ignore.case = TRUE)) &
    (period[j] == period) %in% TRUE & !ends_possession & (down >= down[j]) %in% TRUE
  distance[goal | series] <- yards_to_goal[goal | series]
  distance[lost] <- pmin(end_distance[j][lost], yards_to_goal[lost])
  distance
}

# from this season one timeout covers the third overtime (period 7) and every later one
.OT_SHARED_TIMEOUT_FROM <- 2025
# from this season the clock stops at two minutes in the 2nd and 4th quarters, and neither team is charged
.TWO_MINUTE_TIMEOUT_FROM <- 2024

# TRUE on the row of each 2nd and 4th quarter that is the automatic two-minute timeout. ESPN logs it as
# "Timeout <team>". It stops the clock at the first dead ball at or under 2:00, so it is the quarter's first
# timeout from 2:00 down to 1:50, unless an earlier play already ended inside that window. A snap whose text starts
# at or under 2:00 ("(1:55) ...") at the timeout's own clock shows the stop came before it and the feed left it out.
# Port of sdv-py's `_two_minute_timeout()`.
.two_minute_timeout <- function(period, type, text, clock, season) {
  automatic <- rep(FALSE, length(text))
  if (is.null(clock) || !isTRUE(as.numeric(season) >= .TWO_MINUTE_TIMEOUT_FROM)) return(automatic)
  mmss <- stringr::str_match(clock, "^(\\d+):(\\d+)")
  left <- 60 * as.numeric(mmss[, 2]) + as.numeric(mmss[, 3])
  late_snap <- grepl("^\\(0?(?:1:[0-5]\\d|2:00)\\)", text, perl = TRUE)
  stop_row <- type %in% "Timeout" | grepl("^two[- ]minute timeout", text, ignore.case = TRUE)
  for (q in c(2, 4)) {
    near <- which(period == q & left >= 110 & left <= 120)
    first <- near[left[near] == max(left[near], -Inf) & stop_row[near]][1]
    if (is.na(first)) next
    past_break <- left[first] < 120 && any(left[near[near < first & late_snap[near]]] == left[first])
    automatic[first] <- !past_break
  }
  automatic
}

#' Which team an ESPN Timeout row charges, and the timeouts each team has left
#'
#' @description Port of the timeout block of sdv-py's
#'   `__helper_cfb_pbp_features` (`_timeout_team_token`,
#'   `_timeout_team_match_len`, `_timeout_initials_side`, `_timeout_team_side`).
#'   The team token is the lower-cased text without "timeout" and the clock tail
#'   ("Timeout Indiana, clock 03:30" -> "indiana", 2004's "Huskies timeout;
#'   00:40 remaining 2nd quarter" -> "huskies"). It is charged to the team whose
#'   abbreviation / location / name part is the LONGER literal match (a tie
#'   charges both); a token whose initialism is exactly one team's abbreviation
#'   ("SOUTHERN CAL", USC) outranks a partial match but not a name part that
#'   covers the whole token ("OREGON ST" is not Ohio State's OSU); a token no
#'   part matches ("WESTRN MICHIGAN") goes to the penalty-team resolver, which
#'   charges a strict winner or nobody.
#'
#' @details The text says neither which rows were charged (media and injury
#'   stoppages are logged the same way) nor, in older feeds, which overtime
#'   period a row belongs to, so the count is bounded rather than trusted: an
#'   adjacent repeat of the same text is one timeout, each half allots 3 and
#'   each overtime period 1, and the count never goes below 0. From 2025 (rules
#'   change of April 16, 2025) the third overtime's timeout lasts until the game
#'   ends, so every later overtime shares its window.
#'
#'   The overtime window is `.espn_overtime_period()`: some feeds number every
#'   overtime 5 (401112081), so the period alone cannot say which one a row is in.
#'
#'   From 2024 the automatic two-minute timeout charges neither team
#'   (`.two_minute_timeout()`), whichever team the text names.
#'
#' @param period,type,text Per-play vectors, in play order.
#' @param home_abbr,home_location,home_name,away_abbr,away_location,away_name
#'   The header's team abbreviation, location ("Florida State") and name
#'   ("Seminoles"); scalars or per-play vectors.
#' @param drive_id,drive_start_yard_line,drive_start_period Per-play drive
#'   fields, for the overtime window; `NULL` falls back to the period.
#' @param season Season, for the 2024 two-minute and 2025 overtime rules; `NULL`
#'   or `NA` applies the rules through 2023.
#' @param clock Per-play clock ("1:56"), for the two-minute timeout; `NULL`
#'   leaves that rule out.
#' @param wallclock Per-play ISO 8601 wall-clock stamps, or `NULL`. ESPN can name
#'   one team on the two-minute timeout and again on that team's own timeout
#'   right after it; the second row is a repeat unless two minutes passed.
#' @return A data frame: `home_called`, `away_called` (logical),
#'   `start_home`, `start_away`, `end_home`, `end_away` (timeouts remaining) and
#'   `window` (1 / 2 for the halves, the overtime period after).
#' @keywords internal
#' @noRd
.espn_timeouts <- function(period, type, text,
                           home_abbr, home_location, home_name,
                           away_abbr, away_location, away_name,
                           drive_id = NULL, drive_start_yard_line = NULL,
                           drive_start_period = NULL, season = NULL, clock = NULL,
                           wallclock = NULL) {
  n <- length(text)
  first <- function(x) if (length(x)) as.character(x[[1]]) else NA_character_
  ha <- first(home_abbr); hl <- first(home_location); hn <- first(home_name)
  aa <- first(away_abbr); al <- first(away_location); an <- first(away_name)
  alt <- function(loc) if (is.na(loc)) NA_character_ else sub("Stat(.+)", "St", loc)

  token <- tolower(text)
  token <- sub("(?:[,;]\\s*|\\s+)(?:clock\\b|\\d{1,2}:\\d{2}\\s+remaining\\b).*$", "", token, perl = TRUE)
  token <- sub("\\btimeout\\b", "", token, perl = TRUE)
  token <- trimws(token, whitespace = "[ .,;]")

  match_len <- function(parts) {
    parts <- tolower(trimws(parts[!is.na(parts)]))
    parts <- setdiff(unique(c(parts, gsub("[()]", "", parts))), "")
    vapply(token, function(tk) {
      if (is.na(tk)) return(0L)
      hit <- vapply(parts, function(p) grepl(p, tk, fixed = TRUE), logical(1))
      max(c(0L, nchar(parts)[hit]))
    }, integer(1), USE.NAMES = FALSE)
  }
  hm <- match_len(c(ha, hl, hn, alt(hl)))
  am <- match_len(c(aa, al, an, alt(al)))
  is_to <- !is.na(type) & type == "Timeout"

  # a strict winner on the token's initialism, else NA
  initials_side <- function(tk) {
    words <- strsplit(gsub("[.&]", "", toupper(tk %||% "")), "[\\s\\-]+", perl = TRUE)[[1]]
    words <- words[nzchar(words)]
    if (length(words) < 2L) return(NA_character_)
    ini <- paste(substr(words, 1L, 1L), collapse = "")
    forms <- c(ini, paste0(ini, "U"), paste0("U", ini),
               paste0(paste(substr(utils::head(words, -1L), 1L, 1L), collapse = ""), utils::tail(words, 1L)))
    h <- .squash_team(ha) %in% forms
    a <- .squash_team(aa) %in% forms
    if (h == a) NA_character_ else if (h) "home" else "away"
  }
  nz <- function(x) if (is.na(x)) "" else x
  hc <- c(.squash_team(ha), .squash_team(hl), .squash_team(alt(hl)), .squash_team(paste0(nz(hl), nz(hn))))
  ac <- c(.squash_team(aa), .squash_team(al), .squash_team(alt(al)), .squash_team(paste0(nz(al), nz(an))))
  h_alias <- .team_alias_initialisms(hl)
  a_alias <- .team_alias_initialisms(al)

  short <- rep(NA_character_, n)
  ini <- rep(NA_character_, n)
  for (i in which(is_to & !is.na(token))) {
    if (hm[i] == 0L && am[i] == 0L) {
      short[i] <- .resolve_team_side(.squash_team(token[i]), hc, ac, h_alias, a_alias)
    }
    if (max(hm[i], am[i]) < nchar(token[i])) ini[i] <- initials_side(token[i])
  }
  called <- function(side, m, o) {
    is_to & ifelse(!is.na(ini), ini == side,
                   (m > 0L & m >= o) | (!is.na(short) & short == side))
  }
  home_called <- called("home", hm, am)
  away_called <- called("away", am, hm)
  automatic <- .two_minute_timeout(period, type, text, clock, season)
  home_called <- home_called & !automatic
  away_called <- away_called & !automatic

  ot <- .espn_overtime_period(period, drive_id, drive_start_yard_line, drive_start_period, type)
  if (isTRUE(as.numeric(season) >= .OT_SHARED_TIMEOUT_FROM)) ot <- pmin(ot, 7)
  window <- ifelse(period <= 2, 1, ifelse(period <= 4, 2, ot))
  allotted <- ifelse(period <= 4, 3, 1)
  repeated <- c(FALSE, utils::tail(text, -1L) == utils::head(text, -1L))[seq_len(n)]
  repeated[is.na(repeated)] <- FALSE
  own <- which(automatic) + 1L # the row after a two-minute timeout
  own <- own[own <= n]
  if (length(wallclock) && length(own)) {
    wall <- as.POSIXct(sub("Z$", "", wallclock), format = "%Y-%m-%dT%H:%M:%OS", tz = "UTC")
    waited <- as.numeric(wall[own]) - as.numeric(wall[own - 1L])
    repeated[own[which(waited >= 120 & period[own] == period[own - 1L])]] <- FALSE
  }
  used <- function(called) as.integer(called & !repeated)
  remaining <- function(u, before) {
    spent <- stats::ave(u, window, FUN = cumsum)
    pmax(allotted - (if (before) spent - u else spent), 0)
  }
  hu <- used(home_called)
  au <- used(away_called)
  data.frame(
    home_called = home_called, away_called = away_called,
    start_home = remaining(hu, TRUE), start_away = remaining(au, TRUE),
    end_home = remaining(hu, FALSE), end_away = remaining(au, FALSE),
    window = window
  )
}

#' The overtime period a play belongs to
#'
#' @description Port of sdv-py's `_overtime_period`, for feeds that number
#'   every overtime 5 (401112081, three overtimes; sportsdataverse-py #505).
#'   Each overtime period holds two possessions starting at the 25, so the
#'   overtime drives are paired; a feed that numbers its periods (or its
#'   drives' periods) keeps the larger value.
#'
#' @details Each overtime drive counts once, at its first row: the feed can
#'   interleave two drives (401754372 files California's first-overtime touchdown
#'   between two Virginia Tech rows, and counting every drive-id change paired a
#'   third possession into it). A drive with no overtime snap is not an overtime
#'   possession: ESPN files some timeout and end-of-period rows under a
#'   regulation drive that started at the 25 (401760426's "Timeout New Mexico"
#'   in the second overtime), which would open an overtime nobody played.
#'
#' @param period Per-play period.
#' @param drive_id,drive_start_yard_line,drive_start_period Per-play drive
#'   fields; with `drive_id` or `drive_start_yard_line` missing the period is
#'   returned unchanged.
#' @param type Per-play play type, which tells a snap from a timeout or an
#'   end-of-period row; every row counts as a snap when it is `NULL`.
#' @return The overtime period for rows with `period >= 5`, else `period`.
#' @keywords internal
#' @noRd
.espn_overtime_period <- function(period, drive_id = NULL, drive_start_yard_line = NULL,
                                  drive_start_period = NULL, type = NULL) {
  n <- length(period)
  if (!n || is.null(drive_id) || is.null(drive_start_yard_line) ||
      all(is.na(drive_id)) || all(is.na(drive_start_yard_line))) {
    return(period)
  }
  dsp <- if (is.null(drive_start_period)) rep(NA_real_, n) else as.numeric(drive_start_period)
  drive_id <- as.character(drive_id)
  in_ot <- !is.na(period) & period >= 5
  snap_drives <- drive_id[in_ot & !.espn_admin_row(if (is.null(type)) rep("", n) else type)]
  ot_start <- in_ot & !is.na(drive_id) & drive_id %in% snap_drives &
    as.numeric(drive_start_yard_line) %in% c(25, 75)
  new_ot_drive <- ot_start & !duplicated(ifelse(ot_start, drive_id, NA_character_))
  paired <- 5 + pmax(cumsum(new_ot_drive) - 1, 0) %/% 2
  ot <- pmax(period, ifelse(is.na(dsp), -Inf, dsp), paired)
  ifelse(in_ot, ot, period)
}

#' Rows with no snap of their own: timeouts, period and game ends, officials' notes
#' (sdv-py `_ADMIN_ROW_RE`). A missing type is not one.
#' @keywords internal
#' @noRd
.espn_admin_row <- function(type) {
  grepl("^(?:timeout|end period|end of (?:half|game)|official)", type, ignore.case = TRUE, perl = TRUE)
}

#' Modular PBP -- adapt an ESPN core-v2 plays frame into the modeling input
#'
#' Extracts the rename / mutate / timeout block that's currently duplicated
#' between legacy `espn_cfb_pbp()` (site-v2 path) and `espn_cfb_pbp_v2()`
#' (core-v2 path). Both feeds, once mapped to the canonical `plays_*` /
#' `drive_*` raw-column names, share this exact adapter -- so the same
#' function serves both.
#'
#' The caller supplies `df` already conforming to the `plays_*` / `drive_*`
#' raw column names. For the core-v2 path that comes from a `transmute()`
#' onto `espn_cfb_game_drives(plays = "expand")` output; for the site-v2
#' path it comes from the unnested summary feed.
#'
#' @param df Frame keyed by `plays_*` and `drive_*` raw columns plus
#'   `home_team` / `away_team` / `home_team_id` / `away_team_id` /
#'   `home_team_abbreviation` / `away_team_abbreviation`.
#' @param game_id ESPN game identifier (assigned into the `game_id` column).
#' @param season Season, for the overtime timeout allotment.
#' @return The modeling input frame.
#' @keywords internal
#' @noRd
#' @importFrom rlang .data
#' @importFrom dplyr rename mutate group_by ungroup case_when
#' @importFrom stringr str_extract str_remove regex
.espn_to_epa_input <- function(df, game_id, season = NULL) {
  df |>
    dplyr::rename(
      "play_text"     = "plays_text",
      "play_type"     = "plays_type_text",
      "down"          = "plays_start_down",
      "distance"      = "plays_start_distance",
      "period"        = "plays_period_number",
      "id_play"       = "plays_id",
      "home"          = "home_team",
      "away"          = "away_team",
      "yards_to_goal" = "plays_start_yards_to_endzone",
      "yards_gained"  = "plays_stat_yardage",
      "yard_line"     = "plays_start_yard_line"
    ) |>
    # end-of-play yardline for the air-yards side vote; tolerated absent
    dplyr::rename(dplyr::any_of(c(end_yards_to_endzone = "plays_end_yards_to_endzone"))) |>
    dplyr::mutate(
      game_id = game_id,
      clock_minutes = as.numeric(stringr::str_extract(
        .data$plays_clock_display_value, ".*(?=:)"
      )),
      clock_seconds = as.numeric(stringr::str_extract(
        .data$plays_clock_display_value, "(?<=:).*"
      )),
      # The is.na() arm mirrors the id columns below: without it an unknown
      # start team is reported as a CONFIRMED away possession, and
      # .pbp_add_play_counts() then emits a named pos_team/def_pos_team that
      # contradicts the NA ids -- the worst outcome, because the frame looks
      # authoritative.
      offense_play = dplyr::case_when(
        is.na(.data$plays_start_team_id) ~ NA_character_,
        .data$plays_start_team_id == .data$home_team_id ~ .data$home,
        TRUE ~ .data$away
      ),
      # This was a copy of `offense_play` -- both branches returned `home` --
      # so `defense_play` named the team with the ball on every ESPN play.
      defense_play = dplyr::case_when(
        is.na(.data$plays_start_team_id) ~ NA_character_,
        .data$plays_start_team_id == .data$home_team_id ~ .data$away,
        TRUE ~ .data$home
      ),
      # Id-keyed twins of the two columns above. `home`/`away` are team NAMES
      # resolved through the ESPN teams catalog, and that catalog can come back
      # empty -- `espn_cfb_teams()` currently returns zero rows, which makes
      # `home`/`away` NA and takes `pos_team`, `def_pos_team`, `offense_play`
      # and `defense_play` down with them. The ids come straight off the play
      # and are always present, so anything that needs to know WHICH TEAM
      # (roster matching, team attribution) keys on these instead of the names.
      # The is.na() arm is explicit on purpose: a bare `TRUE ~ away_team_id`
      # turns an unknown start team into a CONFIRMED away possession, and every
      # team-aware stage downstream then trusts it. Unknown must stay unknown.
      offense_play_id = dplyr::case_when(
        is.na(.data$plays_start_team_id) ~ NA_character_,
        .data$plays_start_team_id == .data$home_team_id ~ .data$home_team_id,
        TRUE ~ .data$away_team_id
      ),
      defense_play_id = dplyr::case_when(
        is.na(.data$plays_start_team_id) ~ NA_character_,
        .data$plays_start_team_id == .data$home_team_id ~ .data$away_team_id,
        TRUE ~ .data$home_team_id
      ),
      # Scores follow possession: if we do not know who had the ball we cannot
      # say which score is the offence's.
      offense_score = dplyr::case_when(
        is.na(.data$offense_play) ~ NA_integer_,
        .data$offense_play == .data$home ~ .data$plays_home_score,
        TRUE ~ .data$plays_away_score
      ),
      defense_score = dplyr::case_when(
        is.na(.data$offense_play) ~ NA_integer_,
        .data$offense_play == .data$home ~ .data$plays_away_score,
        TRUE ~ .data$plays_home_score
      ),
      half = dplyr::case_when(
        .data$period <= 2 ~ 1,
        .data$period <= 4 ~ 2,
        TRUE              ~ .data$period - 2
      ),
      drive_start_field_side    = stringr::str_remove(
        .data$drive_start_text, " [0-9]{1,2}"
      ),
      drive_start_yards_to_goal = ifelse(
        .data$drive_start_field_side == .data$home_team_abbreviation,
        100 - .data$drive_start_yard_line,
        .data$drive_start_yard_line
      ),
      drive_end_field_side      = stringr::str_remove(
        .data$drive_end_text, " [0-9]{1,2}"
      ),
      drive_end_yards_to_goal   = ifelse(
        .data$drive_end_field_side == .data$home_team_abbreviation,
        100 - .data$drive_end_yard_line,
        .data$drive_end_yard_line
      ),
      drive_number = cumsum(!duplicated(.data$drive_id)),
      # ppa is a CFBD-only column referenced inside the modeling pipeline;
      # placeholder so the chain's selects do not error.
      ppa = NA_real_
    ) |>
    .espn_add_timeouts(season = season)
}

#' Timeouts remaining after each play, charged as sdv-py charges them
#'
#' Runs `.espn_timeouts()` in play order and maps the home / away counts onto
#' the offense and defense. `home_timeouts` / `away_timeouts` /
#' `offense_timeouts` / `defense_timeouts` are AFTER the play, which is what
#' `.pbp_add_play_counts()` lags into `*_timeouts_rem_before`.
#' @param df The adapter frame (`play_text`, `play_type`, `period`,
#'   `offense_play`, `home`, `away`, `home_team_abbreviation`,
#'   `away_team_abbreviation`; `home_team_mascot` / `away_team_mascot` (ESPN
#'   team name, "Seminoles"), `drive_id` / `drive_start_yard_line` /
#'   `drive_start_period`, `clock_minutes` / `clock_seconds` and `play_order`
#'   when present).
#' @return `df` with `timeout_team` (the charged team's abbreviation),
#'   `home_timeouts`, `away_timeouts`, `offense_timeouts`, `defense_timeouts`,
#'   and `timeout_window`, which `.pbp_add_play_counts()` reads to open each
#'   overtime period and then drops. A play with no known offense
#'   (`offense_play` is `NA`) gets the away team's counts as
#'   `offense_timeouts` and the home team's as `defense_timeouts`, not `NA`.
#'   This is deliberate: sdv-py's `start.posTeamTimeouts` /
#'   `end.posTeamTimeouts` take the `otherwise()` (away) branch on a null
#'   `pos_team.id` the same way (`cfb_pbp.py`), and the two engines are held to
#'   parity (#203). `home_timeouts` / `away_timeouts` are exact either way.
#' @param season Season, for the overtime allotment (see `.espn_timeouts()`).
#' @param legacy Carry the feed-order overtime balances through the legacy clock sort.
#' @keywords internal
#' @noRd
.espn_add_timeouts <- function(df, season = NULL, legacy = FALSE) {
  ord <- if ("play_order" %in% names(df)) order(df$play_order) else seq_len(nrow(df))
  col <- function(nm) if (nm %in% names(df)) df[[nm]][ord] else NA_character_
  opt <- function(nm) if (nm %in% names(df)) df[[nm]][ord] else NULL
  to <- .espn_timeouts(
    period = df$period[ord], type = df$play_type[ord], text = df$play_text[ord],
    home_abbr = col("home_team_abbreviation"), home_location = col("home"),
    home_name = col("home_team_mascot"),
    away_abbr = col("away_team_abbreviation"), away_location = col("away"),
    away_name = col("away_team_mascot"),
    drive_id = opt("drive_id"), drive_start_yard_line = opt("drive_start_yard_line"),
    drive_start_period = opt("drive_start_period"), season = season,
    clock = if (all(c("clock_minutes", "clock_seconds") %in% names(df))) {
      paste0(df$clock_minutes[ord], ":", df$clock_seconds[ord])
    },
    wallclock = opt("wallclock") %||% opt("plays_wallclock")
  )
  to[ord, ] <- to
  df$timeout_window <- to$window
  df$timeout_team <- ifelse(to$home_called, df$home_team_abbreviation,
                            ifelse(to$away_called, df$away_team_abbreviation, NA_character_))
  df$home_timeouts <- to$end_home
  df$away_timeouts <- to$end_away
  # An unknown offense counts as away, as in sdv-py; see the note above.
  home_off <- !is.na(df$offense_play) & df$offense_play == df$home
  df$offense_timeouts <- ifelse(home_off, df$home_timeouts, df$away_timeouts)
  df$defense_timeouts <- ifelse(home_off, df$away_timeouts, df$home_timeouts)
  # The legacy path later sorts tied OT clocks by play ID. Carry the
  # start balances calculated in feed order through that sort.
  if (legacy) {
    df$.ot_start_off <- ifelse(home_off, to$start_home, to$start_away)
    df$.ot_start_def <- ifelse(home_off, to$start_away, to$start_home)
  }
  df
}

#' Modular PBP -- game-meta bridge for ESPN PBP wrappers
#'
#' Returns the reconciled union of game-meta fields for a single ESPN game.
#' Replaces the existing `.espn_cfb_game_meta()` (which carried only
#' season/week/neutral/date and had an empty silent error handler) and adds
#' the 8 flat columns the legacy `espn_cfb_pbp()` carries but
#' `espn_cfb_pbp_v2()` currently drops: `home_team_name`, `home_team_color`,
#' `home_team_alternate_color`, `home_team_rank` (and `away_*`).
#'
#' Sources season/season_type/week from the core-v2 event's `week.$ref` path;
#' neutral_site / conference_competition / game_date from the first
#' competition; home/away team info from that competition's `competitors[]`
#' (id, location, abbreviation, name, color, alternate_color, rank).
#'
#' @param game_id ESPN game identifier.
#' @return A named list with elements `season`, `season_type`, `week`,
#'   `neutral_site`, `conference_competition`, `game_date`,
#'   `home_team_id` / `home_team` / `home_team_name` /
#'   `home_team_abbreviation` / `home_team_color` /
#'   `home_team_alternate_color` / `home_team_rank` (and `away_*`).
#'   Missing fields degrade to `NA` (typed appropriately); the function
#'   never errors on transient ESPN failures -- it emits a `cli` warning
#'   and returns the partially populated list.
#' @keywords internal
#' @noRd
#' @importFrom httr2 request req_headers req_retry req_error req_perform resp_body_string
#' @importFrom jsonlite fromJSON
#' @importFrom rlang "%||%"
#' @importFrom glue glue
#' @importFrom cli cli_alert_warning
.espn_pbp_game_meta <- function(game_id) {
  `%||%` <- rlang::`%||%`

  meta <- list(
    season                 = NA_integer_,
    season_type            = NA_integer_,
    week                   = NA_integer_,
    neutral_site           = NA,
    conference_competition = NA,
    game_date              = NA_character_,
    home_team_id              = NA_character_,
    home_team                 = NA_character_,
    home_team_name            = NA_character_,
    home_team_abbreviation    = NA_character_,
    home_team_color           = NA_character_,
    home_team_alternate_color = NA_character_,
    home_team_rank            = NA_integer_,
    away_team_id              = NA_character_,
    away_team                 = NA_character_,
    away_team_name            = NA_character_,
    away_team_abbreviation    = NA_character_,
    away_team_color           = NA_character_,
    away_team_alternate_color = NA_character_,
    away_team_rank            = NA_integer_,
    # the header's score (the final, once the game is over): sdv-py's score repairs read it
    home_final_score          = NA_real_,
    away_final_score          = NA_real_
  )

  headers <- c(
    `User-Agent` = paste0(
      "Mozilla/5.0 (Windows NT 10.0; Win64; x64) ",
      "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36"
    ),
    `Accept`   = "application/json, text/plain, */*",
    `Origin`   = "https://www.espn.com",
    `Referer`  = "https://www.espn.com/"
  )

  tryCatch(
    expr = .cfb_with_warnings(".espn_pbp_game_meta", {
      # The event resource carries the week $ref + season $ref + competition[]
      # array with competitors[]; one HTTP call covers all fields.
      url <- glue::glue(
        "https://sports.core.api.espn.com/v2/sports/football/leagues/",
        "college-football/events/{game_id}?lang=en&region=us"
      )
      res <- httr2::request(url) |>
        httr2::req_headers(!!!headers) |>
        httr2::req_retry(max_tries = 3) |>
        httr2::req_error(is_error = function(resp) FALSE) |>
        httr2::req_perform()
      check_status(res)
      raw <- res |>
        httr2::resp_body_string(encoding = "UTF-8") |>
        jsonlite::fromJSON(simplifyVector = FALSE)

      # --- season / season_type / week from week.$ref ---------------------
      week_ref <- if (is.list(raw[["week"]])) {
        raw[["week"]][["$ref"]] %||% NA_character_
      } else NA_character_
      if (!is.na(week_ref)) {
        yr <- suppressWarnings(as.integer(
          sub(".*/seasons/([0-9]+)/.*", "\\1", week_ref)
        ))
        ty <- suppressWarnings(as.integer(
          sub(".*/types/([0-9]+)/.*", "\\1", week_ref)
        ))
        wk <- suppressWarnings(as.integer(
          sub(".*/weeks/([0-9]+).*", "\\1", week_ref)
        ))
        if (!is.na(yr)) meta$season <- yr
        if (!is.na(ty)) meta$season_type <- ty
        if (!is.na(wk)) meta$week <- wk
      }
      if (is.na(meta$season) && is.list(raw[["season"]])) {
        sref <- raw[["season"]][["$ref"]] %||% NA_character_
        if (!is.na(sref)) {
          meta$season <- suppressWarnings(as.integer(
            sub(".*/seasons/([0-9]+).*", "\\1", sref)
          ))
        }
      }

      # --- competition-level meta ---------------------------------------
      comp  <- raw[["competitions"]]
      comp1 <- if (is.list(comp) && length(comp) > 0) comp[[1]] else NULL
      if (is.list(comp1)) {
        meta$neutral_site           <- as.logical(comp1[["neutralSite"]] %||% NA)
        meta$conference_competition <- as.logical(
          comp1[["conferenceCompetition"]] %||% NA
        )
        meta$game_date <- as.character(
          comp1[["date"]] %||% raw[["date"]] %||% NA
        )

        # --- competitors[] -> home/away flat columns ---------------------
        # The core-v2 events endpoint returns each competitor's `team` as a
        # `{"$ref": "..."}` reference rather than the inlined team object,
        # so the inline name/location/abbreviation/color fields are absent.
        # When that happens we fall back to the package's memoised ESPN
        # team lookup (keyed by team_id) so the WP/EPA pipeline downstream
        # has the team identifiers it needs to populate
        # `offense_play`/`defense_play`/`pos_team` and, via those,
        # `pos_team_timeouts_rem_before` which feeds the `wp_model`. The
        # lookup is fetched at most once per call and cached by memoise.
        team_lookup <- NULL
        competitors <- comp1[["competitors"]] %||% list()
        # before the end the feed's score is the score so far, not a final one
        final <- tryCatch(isTRUE(.espn_cfb_game_state(game_id)[["completed"]]), error = function(e) FALSE)
        for (c in competitors) {
          side    <- if (isTRUE(c[["homeAway"]] == "home")) "home" else "away"
          team    <- c[["team"]] %||% list()
          team_id <- as.character(c[["id"]] %||% team[["id"]] %||% NA)
          loc     <- as.character(team[["location"]] %||% NA)
          name    <- as.character(team[["name"]] %||% NA)
          abbr    <- as.character(team[["abbreviation"]] %||% NA)
          colr    <- as.character(team[["color"]] %||% NA)
          altc    <- as.character(team[["alternateColor"]] %||% NA)
          rank    <- suppressWarnings(as.integer(c[["curatedRank"]][["current"]]
                       %||% c[["rank"]] %||% NA))

          # Fallback path: hydrate missing inline fields from the team lookup.
          if ((is.na(name) || is.na(loc) || is.na(abbr)) &&
              !is.na(team_id) && nzchar(team_id)) {
            if (is.null(team_lookup)) {
              team_lookup <- tryCatch(
                .espn_cfb_team_lookup(),
                error = function(e) list()
              )
            }
            ent <- team_lookup[[team_id]]
            if (!is.null(ent)) {
              if (is.na(loc))  loc  <- as.character(ent$location        %||% NA)
              if (is.na(name)) name <- as.character(ent$name            %||% NA)
              if (is.na(abbr)) abbr <- as.character(ent$abbreviation    %||% NA)
              if (is.na(colr)) colr <- as.character(ent$color           %||% NA)
              if (is.na(altc)) altc <- as.character(ent$alternate_color %||% NA)
            }
          }

          meta[[paste0(side, "_team_id")]]              <- team_id
          meta[[paste0(side, "_team")]]                 <- loc
          meta[[paste0(side, "_team_name")]]            <- name
          meta[[paste0(side, "_team_abbreviation")]]    <- abbr
          meta[[paste0(side, "_team_color")]]           <- colr
          meta[[paste0(side, "_team_alternate_color")]] <- altc
          meta[[paste0(side, "_team_rank")]]            <- rank
          meta[[paste0(side, "_final_score")]] <- if (final) .espn_core_score(c[["score"]], headers) else NA_real_
        }
      } else {
        meta$game_date <- as.character(raw[["date"]] %||% NA)
      }
    }),
    error = function(e) {
      cli::cli_alert_warning(
        "ESPN meta unavailable for game {game_id}: {conditionMessage(e)}"
      )
    }
  )

  meta
}

#' A core-v2 competitor's score: the value, or one small request for its `$ref`.
#' `NA` when it is missing or the request fails.
#' @keywords internal
#' @noRd
.espn_core_score <- function(score, headers = list()) {
  if (is.list(score) && is.null(score[["value"]]) && !is.null(score[["$ref"]])) {
    score <- tryCatch({
      httr2::request(score[["$ref"]]) |>
        httr2::req_headers(!!!headers) |>
        httr2::req_retry(max_tries = 3) |>
        httr2::req_perform() |>
        httr2::resp_body_json()
    }, error = function(e) NULL)
  }
  suppressWarnings(as.numeric((if (is.list(score)) score[["value"]]) %||% NA))
}

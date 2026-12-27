# cfbfastR's side of the timeout fixture (tests/testthat/fixtures/parity/timeout_next_play_feed.parquet):
# the frame espn_cfb_pbp_v2(epa_wpa = TRUE) hands to .run_epa_wpa(), read offline from the banked ESPN
# summaries. sdv-py's side is parity_timeout_next_play_oracle.py.
#
# Env: CFB_RAW_JSON (cfbfastR-cfb-raw/cfb/json/raw). Run from the package root.
games <- c("401860914", "401864518", "401856679")
suppressMessages(devtools::load_all(".", quiet = TRUE))

pick <- function(x, ...) {
  for (k in c(...)) x <- if (is.null(x)) NULL else x[[k]]
  if (is.null(x) || !length(x)) NA else x
}
drives <- function(s) {
  rows <- list()
  for (d in s$drives$previous) for (p in d$plays) {
    rows[[length(rows) + 1]] <- data.frame(
      play_id = as.character(pick(p, "id")), sequence_number = as.character(pick(p, "sequenceNumber")),
      type_id = as.character(pick(p, "type", "id")), type_text = as.character(pick(p, "type", "text")),
      text = as.character(pick(p, "text")), period = as.integer(pick(p, "period", "number")),
      clock = as.character(pick(p, "clock", "displayValue")), scoring_play = as.logical(pick(p, "scoringPlay")),
      wallclock = as.character(pick(p, "wallclock")),
      home_score = as.integer(pick(p, "homeScore")), away_score = as.integer(pick(p, "awayScore")),
      stat_yardage = as.numeric(pick(p, "statYardage")),
      scoring_type_name = as.character(pick(p, "scoringType", "name")),
      scoring_type_display_name = as.character(pick(p, "scoringType", "displayName")),
      start_down = as.integer(pick(p, "start", "down")), start_distance = as.numeric(pick(p, "start", "distance")),
      start_yard_line = as.numeric(pick(p, "start", "yardLine")),
      start_yards_to_endzone = as.numeric(pick(p, "start", "yardsToEndzone")),
      start_team_id = as.character(pick(p, "start", "team", "id")),
      start_down_distance_text = as.character(pick(p, "start", "downDistanceText")),
      end_down = as.integer(pick(p, "end", "down")), end_distance = as.numeric(pick(p, "end", "distance")),
      end_yard_line = as.numeric(pick(p, "end", "yardLine")),
      end_yards_to_endzone = as.numeric(pick(p, "end", "yardsToEndzone")),
      end_team_id = as.character(pick(p, "end", "team", "id")),
      end_down_distance_text = as.character(pick(p, "end", "downDistanceText")), is_turnover = FALSE,
      drive_drive_id = as.character(pick(d, "id")), drive_start_text = as.character(pick(d, "start", "text")),
      drive_start_yard_line = as.numeric(pick(d, "start", "yardLine")),
      drive_start_period = as.integer(pick(d, "start", "period", "number")),
      drive_end_text = as.character(pick(d, "end", "text")),
      drive_end_yard_line = as.numeric(pick(d, "end", "yardLine")), drive_yards = as.numeric(pick(d, "yards")),
      drive_result = as.character(pick(d, "result")), drive_team_id = as.character(pick(d, "team", "id"))
    )
  }
  do.call(rbind, rows)
}
meta <- function(s) {
  comp <- s$header$competitions[[1]]
  team <- function(side) {
    t <- Filter(function(x) x$homeAway == side, comp$competitors)[[1]]
    stats::setNames(
      list(t$team$id, t$team$location, t$team$name, t$team$abbreviation, NA, NA, NA, as.integer(t$score)),
      paste0(side, c("_team_id", "_team", "_team_name", "_team_abbreviation", "_team_color",
                     "_team_alternate_color", "_team_rank", "_final_score")))
  }
  c(list(season = s$header$season$year, season_type = 2L, week = s$header$week, neutral_site = FALSE,
         conference_competition = NA, game_date = substr(comp$date, 1, 10)), team("home"), team("away"))
}

feed <- lapply(games, function(g) {
  s <- jsonlite::fromJSON(file.path(Sys.getenv("CFB_RAW_JSON"), paste0(g, ".json")),
                          simplifyVector = FALSE, bigint_as_char = TRUE)
  got <- NULL
  run <- .run_epa_wpa
  testthat::with_mocked_bindings(
    espn_cfb_pbp_v2(as.integer(g), epa_wpa = TRUE, output = "full"),
    espn_cfb_game_drives = function(...) drives(s), .espn_pbp_game_meta = function(...) meta(s),
    .espn_cfb_pbp_sidecar = function(...) NULL,
    .espn_cfb_roster_frame = function(...) data.frame(athlete_id = character(), display_name = character(),
                                                      team_id = character()),
    .espn_cfb_pbp_line = function(...) list(spread = NA_real_, over_under = NA_real_),
    .run_epa_wpa = function(df, ...) {
      got <<- df
      run(df, ...)
    }, .package = "cfbfastR")
  got
})
arrow::write_parquet(as.data.frame(dplyr::bind_rows(feed)),
                     "tests/testthat/fixtures/parity/timeout_next_play_feed.parquet")

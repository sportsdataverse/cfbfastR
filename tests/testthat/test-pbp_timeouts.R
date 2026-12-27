### Parity oracle: sdv-py's timeout block (`homeTimeoutCalled` / `awayTimeoutCalled`,
### `start.*TeamTimeouts`, `_overtime_period`) -> .espn_timeouts() /
### .espn_overtime_period() / .espn_add_timeouts() / .pbp_add_play_counts().
###
### `timeouts_oracle.csv.gz` is every play of 31 real games (2004-2026), each
### picked so one charging or counting rule decides at least one row: name
### parts, the 2004 mascot form, ties, initialisms, the shortened-name resolver,
### media stoppages charged to nobody, an adjacent repeat, and ten overtime
### games, two of whose feeds number every overtime 5 (401112081, 323152633) so
### the window comes from pairing the overtime drives. The engine's old matcher
### compared up to ten characters after "Timeout " with the abbreviation and
### charged 8 of the first 16 games' 116 Timeout rows.

oracle_path <- testthat::test_path("fixtures", "parity", "timeouts_oracle.csv.gz")

read_oracle <- function() {
  skip_if_not(file.exists(oracle_path), "timeouts oracle not present")
  o <- utils::read.csv(oracle_path, colClasses = "character", na.strings = "")
  o$period <- as.integer(o$period)
  for (k in c("sdvpy_home_called", "sdvpy_away_called", "start_is_home")) o[[k]] <- o[[k]] == "true"
  for (k in c("season", grep("^sdvpy_(start|end)_", names(o), value = TRUE),
              "drive_start_yard_line", "drive_start_period")) o[[k]] <- as.numeric(o[[k]])
  split(o, factor(o$game_id, unique(o$game_id)))
}

replay <- function(g) {
  .espn_timeouts(g$period, g$type, g$text,
                 g$home_abbr, g$home_location, g$home_name,
                 g$away_abbr, g$away_location, g$away_name,
                 drive_id = g$drive_id, drive_start_yard_line = g$drive_start_yard_line,
                 drive_start_period = g$drive_start_period, season = g$season[1], clock = g$clock,
                 wallclock = g$wallclock)
}

test_that("Timeout rows are charged and counted as sdv-py does", {
  testthat::skip_on_cran()
  for (g in read_oracle()) {
    r <- replay(g)
    expect_identical(r$home_called, g$sdvpy_home_called, label = g$game_id[1])
    expect_identical(r$away_called, g$sdvpy_away_called, label = g$game_id[1])
    for (k in c("start_home", "start_away", "end_home", "end_away")) {
      expect_equal(r[[k]], g[[paste0("sdvpy_", k)]], label = paste(g$game_id[1], k))
    }
  }
})

test_that("the automatic two-minute timeout charges neither team from 2024", {
  testthat::skip_on_cran()
  o <- read_oracle()
  # ESPN names a team on each; 401628455's first stop is at 1:56, after a play ran through 2:00
  stops <- list("401628455" = c("401628455102984301", "401628455104979901"),
                "401856682" = c("401856682315", "401856682799"),
                "401858426" = c("401858426368", "401858426740"))
  for (id in names(stops)) {
    g <- o[[id]]
    row <- g$id_play %in% stops[[id]]
    expect_equal(sum(row), 2L)
    expect_identical(which(.two_minute_timeout(g$period, g$type, g$text, g$clock, g$season[1])), which(row))
    r <- replay(g)
    expect_false(any(r$home_called[row] | r$away_called[row]))
    # the rule is not older than 2024, and needs the clock
    expect_false(any(.two_minute_timeout(g$period, g$type, g$text, g$clock, 2023)))
    expect_false(any(.two_minute_timeout(g$period, g$type, g$text, NULL, g$season[1])))
  }
  # 401856742: snaps that start at 1:58 and 1:59 show the stop had passed, so both timeouts are a team's
  g <- o[["401856742"]]
  expect_false(any(.two_minute_timeout(g$period, g$type, g$text, g$clock, g$season[1])[
    g$id_play %in% c("401856742310", "401856742717")]))
  # the same words twice at 2:00: a team's own timeout after minutes, one row filed twice after 12 seconds
  spent <- function(id, play, ...) {
    g <- o[[id]]
    r <- .espn_timeouts(g$period, g$type, g$text, g$home_abbr, g$home_location, g$home_name,
                        g$away_abbr, g$away_location, g$away_name, season = g$season[1], clock = g$clock, ...)
    i <- which(g$id_play == play)
    c(r$start_home[i] - r$end_home[i], r$start_away[i] - r$end_away[i])
  }
  expect_equal(spent("401856759", "401856759729", wallclock = o[["401856759"]]$wallclock), c(0, 1))
  expect_equal(spent("401862776", "401862776789", wallclock = o[["401862776"]]$wallclock), c(0, 1))
  expect_equal(spent("401866408", "401866408799", wallclock = o[["401866408"]]$wallclock), c(0, 0))
  expect_equal(spent("401856759", "401856759729"), c(0, 0)) # no wall clock: a repeat
  # Texas's own timeout at 1:54 still counts, and its last one is no longer lost
  g <- o[["401856682"]]
  r <- replay(g)
  expect_true(r$home_called[g$id_play == "401856682320"])
  expect_equal(r$end_home[g$id_play == "401856682847"], 0)
  expect_equal(r$start_home[g$id_play == "401856682847"], 1)
})

test_that("overtime windows pair the overtime drives, as sdv-py's _overtime_period does", {
  testthat::skip_on_cran()
  o <- read_oracle()
  # 401112081 (2019, 3OT, all numbered 5; sportsdataverse-py #505)
  g <- o[["401112081"]]
  expect_identical(sort(unique(replay(g)$window[g$period >= 5])), c(5, 6, 7))
  # 401754372's first overtime is three rows filed under drives 37, 36, 37. Drive 37
  # is one possession, so Virginia Tech's timeout at "clock 00:11" of the second
  # overtime is still spent on the rows after it.
  g <- o[["401754372"]]
  r <- replay(g)
  expect_identical(sort(unique(r$window[g$period >= 5])), c(5, 6))
  after <- seq_len(nrow(g)) > max(which(g$period == 6 & grepl("^Timeout Virginia Tech", g$text)))
  expect_gt(sum(after), 0L)
  expect_equal(r$start_home[after], rep(0, sum(after)))
  # 401760426 files a second-overtime timeout under a second-quarter drive that
  # started at the 25: with no overtime snap of its own it is no possession
  g <- o[["401760426"]]
  ot <- .espn_overtime_period(g$period, g$drive_id, g$drive_start_yard_line, g$drive_start_period, g$type)
  expect_identical(ot, as.numeric(g$period))
  expect_gt(max(.espn_overtime_period(g$period, g$drive_id, g$drive_start_yard_line, g$drive_start_period)), max(ot))
  # without drive fields the period is the window
  expect_identical(.espn_overtime_period(c(1, 5, 5, 6)), c(1, 5, 5, 6))
})

test_that("from 2025 one timeout covers the third overtime and every later one", {
  testthat::skip_on_cran()
  # 401236005 (2020) and 401866418 (2026) went to four overtimes
  new <- read_oracle()[["401866418"]]
  expect_equal(max(new$period), 8)
  expect_identical(sort(unique(replay(new)$window[new$period >= 5])), c(5, 6, 7))
  g <- read_oracle()[["401236005"]]
  windows <- function(season) {
    g$season <- season
    sort(unique(replay(g)$window[g$period >= 5]))
  }
  expect_identical(windows(2024), c(5, 6, 7, 8))
  expect_identical(windows(NA), c(5, 6, 7, 8))
  expect_identical(windows(2025), c(5, 6, 7))
})

test_that("timeouts remaining before a play match sdv-py through the engine", {
  testthat::skip_on_cran()
  mism <- 0L
  n_na <- 0L
  for (g in read_oracle()) {
    n <- nrow(g)
    home <- g$start_is_home
    df <- data.frame(
      game_id = 1L, id_play = g$id_play, play_type = g$type, play_text = g$text,
      period = g$period, half = ifelse(g$period <= 2, 1, ifelse(g$period <= 4, 2, g$period - 2)),
      # shuffled rows: the count must follow play_order, not row order
      play_order = seq_len(n),
      drive_id = g$drive_id, drive_start_yard_line = g$drive_start_yard_line,
      drive_start_period = g$drive_start_period,
      home = g$home_location, away = g$away_location,
      home_team_abbreviation = g$home_abbr, away_team_abbreviation = g$away_abbr,
      home_team_mascot = g$home_name, away_team_mascot = g$away_name,
      home_team_id = "1", away_team_id = "2",
      offense_play_id = ifelse(home, "1", "2"), defense_play_id = ifelse(home, "2", "1"),
      down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0,
      clock_minutes = as.numeric(sub(":.*", "", g$clock)), clock_seconds = as.numeric(sub(".*:", "", g$clock)), offense_score = 0, defense_score = 0,
      wallclock = g$wallclock, stringsAsFactors = FALSE
    )
    df$offense_play <- ifelse(home, df$home, df$away)
    df$defense_play <- ifelse(home, df$away, df$home)
    shuffled <- rev(seq_len(n))
    r <- .pbp_add_play_counts(.espn_add_timeouts(df[shuffled, ], season = g$season[1]))
    r <- r[order(r$play_order), ]
    expect_false("timeout_window" %in% names(r))
    py_off <- ifelse(home, g$sdvpy_start_home, g$sdvpy_start_away)
    py_def <- ifelse(home, g$sdvpy_start_away, g$sdvpy_start_home)
    if (any(g$period >= 5)) {
      legacy <- add_play_counts(.espn_add_timeouts(df, season = g$season[1], legacy = TRUE))
      legacy <- legacy[order(legacy$play_order), ]
      ot <- g$period >= 5
      expect_false(any(c("timeout_window", ".ot_start_off", ".ot_start_def") %in% names(legacy)))
      expect_equal(legacy$off_timeouts_rem_before[ot], py_off[ot])
      expect_equal(legacy$def_timeouts_rem_before[ot], py_def[ot])
      expect_equal(legacy$off_timeout_called[ot], r$off_timeout_called[ot])
      expect_equal(legacy$def_timeout_called[ot], r$def_timeout_called[ot])
    }
    is_na <- is.na(r$off_timeouts_rem_before) | is.na(r$def_timeouts_rem_before)
    n_na <- n_na + sum(is_na)
    mism <- mism + sum(!is_na & (r$off_timeouts_rem_before != py_off | r$def_timeouts_rem_before != py_def))
  }
  expect_identical(mism, 0L)
  # The NA rows are the engine's own lag boundary (a half's first row is a
  # Penalty before any snap, e.g. 283332199), not a count. Counted so the NA
  # exemption cannot swallow more rows.
  expect_identical(n_na, 1L)
})

test_that("espn_cfb_pbp_v2() hands the timeout charger the wall clock", {
  testthat::skip_on_cran()
  # 401856759 and 401862776 file a team's own timeout under the same text as the
  # two-minute stop before it; only the wall clock tells it from a repeated row
  for (game in c("401856759", "401862776")) {
    g <- read_oracle()[[game]]
    n <- nrow(g)
    feed <- data.frame(
      play_id = as.character(g$id_play), type_text = g$type, text = g$text, period = g$period,
      clock = g$clock, wallclock = g$wallclock, home_score = 0L, away_score = 0L, stat_yardage = 0L,
      drive_drive_id = as.character(g$drive_id), drive_start_text = NA_character_,
      drive_start_yard_line = g$drive_start_yard_line, drive_start_period = g$drive_start_period,
      drive_end_text = NA_character_, drive_end_yard_line = NA_integer_, drive_yards = NA_integer_,
      start_team_id = ifelse(g$start_is_home, "1", "2"), start_down = 1L, start_distance = 10L,
      start_yard_line = 50L, start_yards_to_endzone = 50L, start_down_distance_text = NA_character_,
      end_team_id = NA_character_, end_down = NA_integer_, end_distance = NA_integer_,
      end_yards_to_endzone = NA_integer_,
      end_down_distance_text = NA_character_, scoring_play = FALSE, scoring_type_display_name = NA_character_,
      stringsAsFactors = FALSE
    )
    side <- function(p, id, k) {
      stats::setNames(list(id, g[[paste0(k, "_location")]][1], g[[paste0(k, "_name")]][1], g[[paste0(k, "_abbr")]][1]),
                      paste0(p, c("_team_id", "_team", "_team_name", "_team_abbreviation")))
    }
    meta <- c(list(season = g$season[1], season_type = 2L, week = 1L, neutral_site = FALSE,
                   conference_competition = FALSE, game_date = NA_character_),
              side("home", "1", "home"), side("away", "2", "away"))
    got <- NULL
    local_mocked_bindings(
      espn_cfb_game_drives = function(...) feed,
      .espn_pbp_game_meta = function(...) meta,
      # the oracle's rows are sdv-py's: its copies dropped, in its play order
      .espn_drop_play_copies = function(df, ...) df,
      .espn_frame_play_order = function(df, ...) seq_len(nrow(df)),
      .pbp_corrupt_check = function(...) FALSE,
      .espn_cfb_pbp_line = function(...) list(spread = NA_real_, over_under = NA_real_),
      .espn_cfb_roster_frame = function(...) NULL,
      .cfb_model = function(...) NULL,
      .run_epa_wpa = function(raw_df, ...) {
        got <<- raw_df
        stop("captured")
      }
    )
    expect_error(espn_cfb_pbp_v2(game, epa_wpa = TRUE, resolve_names = FALSE), "captured")
    at <- match(as.character(g$id_play), got$id_play)
    expect_false(anyNA(at))
    expect_equal(got$home_timeouts[at], g$sdvpy_end_home)
    expect_equal(got$away_timeouts[at], g$sdvpy_end_away)
  }
})

test_that("the overtime reset leaves CFBD-shaped placeholder counts consistent", {
  testthat::skip_on_cran()
  # CFBD frames carry their own after-play counts and no `timeout_window`;
  # with the counts wholly missing they become 3 placeholders. Resetting the
  # before-count to 1 at overtime would then book a timeout call on the first
  # overtime row of every game. 302540119 (2010, two overtimes).
  g <- read_oracle()[["302540119"]]
  home <- g$start_is_home
  df <- data.frame(
    game_id = 1L, id_play = g$id_play, play_type = g$type, play_text = g$text,
    period = g$period, half = ifelse(g$period <= 2, 1, ifelse(g$period <= 4, 2, g$period - 2)),
    play_order = seq_len(nrow(g)),
    home = g$home_location, away = g$away_location,
    home_team_id = "1", away_team_id = "2",
    offense_play_id = ifelse(home, "1", "2"), defense_play_id = ifelse(home, "2", "1"),
    down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0,
    clock_minutes = 5, clock_seconds = 0, offense_score = 0, defense_score = 0,
    offense_timeouts = NA_real_, defense_timeouts = NA_real_,
    stringsAsFactors = FALSE
  )
  df$offense_play <- ifelse(home, df$home, df$away)
  df$defense_play <- ifelse(home, df$away, df$home)
  r <- .pbp_add_play_counts(df)
  ot <- r$period >= 5
  expect_true(any(ot))
  expect_identical(sum(r$off_timeout_called[ot] == 1, na.rm = TRUE), 0L)
  expect_identical(sum(r$def_timeout_called[ot] == 1, na.rm = TRUE), 0L)
  expect_false("timeout_window" %in% names(r))
})

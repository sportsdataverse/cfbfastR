### Parity oracle: sdv-py's overtime WP stage, its Timeout boards and air-yards CP on real games
###
### fixtures/parity/wp_overtime_oracle.csv.gz (provenance in fixtures/parity/README.md) holds every
### game of 2023-2025 that reached overtime: per game every overtime row, every regulation Timeout
### row and the row after it that is not a Timeout. Per row: the start state sdv-py scored its WP
### boosters on, the boosters' raw output and that output through sdv-py's
### cfb_wp_overtime.adjust_wp (`wp_*_adj`, with sdv-py's possession order, first-team-scored flag
### and forced-try flag), sdv-py's published wp_before_naive / wp_before, and its published
### cp / cp_model / cp_game_state with their inputs. Both languages load the same booster bytes,
### so a gap is a port divergence.
###
### Allow-list: sdv-py's published wp_before_naive / wp_before are not compared on overtime
### snaps -- its end-of-possession and shootout stages rewrite them, and cfbfastR has not ported
### those. They are used as the boards a Timeout row takes (.wp_timeout_takes_next()).

ot_path <- testthat::test_path("fixtures", "parity", "wp_overtime_oracle.csv.gz")
tol <- 1e-5

skip_if_no_ot_models <- function() {
  testthat::skip_on_cran()
  testthat::skip_if_not_installed("xgboost", "3.1.0")
  testthat::skip_if_not(inherits(.cfb_model("wp_model"), "xgb.Booster"),
                        "WP booster unavailable (bundle not fetched)")
  testthat::skip_if(is.null(.cfb_wp_spread_model()), "spread WP booster unavailable")
  testthat::skip_if(is.null(.cfb_wp_ot_model()), "wp_ot_reach unavailable")
}

read_ot_oracle <- function() {
  o <- utils::read.csv(ot_path, colClasses = c(game_id = "character",
                       id_play = "character", home_id = "character",
                       pos_team_id = "character"), na.strings = c("", "NA"))
  for (c in c("is_home", "pos_team_receives_2H_kickoff", "ot_second", "ot_forced",
              "ot_first_scored", "pass", "rush", "completion", "qb_hurry", "passing_down")) {
    o[[c]] <- as.integer(as.logical(o[[c]]))
  }
  o
}

# The oracle's start state under cfbfastR's names (team ids for pos_team / home).
r_ot_state <- function(o) {
  data.frame(
    game_id = o$game_id, play_order = o$play_order, play_type = o$play_type,
    season = o$season,
    pos_team = o$pos_team_id, home = o$home_id,
    pos_team_receives_2H_kickoff = o$pos_team_receives_2H_kickoff,
    TimeSecsRem = o$TimeSecsRem, adj_TimeSecsRem = o$adj_TimeSecsRem,
    ExpScoreDiff_Time_Ratio = o$ExpScoreDiff_Time_Ratio,
    pos_score_diff_start = o$pos_score_diff_start,
    down = o$down, distance = o$distance, yards_to_goal = o$yards_to_goal,
    pos_team_timeouts_rem_before = o$pos_team_timeouts_rem_before,
    def_pos_team_timeouts_rem_before = o$def_pos_team_timeouts_rem_before,
    period = o$period, half = o$half,
    spread = ifelse(o$is_home == 1, -o$pos_team_spread, o$pos_team_spread),
    pass = o$pass, rush = o$rush, completion = o$completion,
    air_yards = o$air_yards, pass_direction = o$pass_direction, qb_hurry = o$qb_hurry,
    stringsAsFactors = FALSE
  )
}

expect_close_ot <- function(got, want, what) {
  d <- abs(as.numeric(got) - as.numeric(want))
  testthat::expect_false(anyNA(d), info = paste(what, "has NA"))
  testthat::expect_lt(max(d, na.rm = TRUE), tol, label = paste(what, "max |R - sdv-py|"))
}

test_that("the overtime oracle covers what it claims", {
  o <- read_ot_oracle()
  expect_gte(length(unique(o$game_id)), 100L)
  expect_setequal(unique(o$season), 2023:2025)
  expect_true(any(o$period >= 6))
  expect_true(any(o$ot_forced == 1))
  expect_true(any(o$ot_second == 1, na.rm = TRUE))
  expect_true(any(o$ot_first_scored == 1))
  expect_true(any(o$cp_model == "air_yards", na.rm = TRUE))
  # regulation Timeout rows whose own (adjusted) board sat more than 0.10 off sdv-py's final one
  reg_to <- o$play_type == "Timeout" & o$period <= 4
  expect_gte(sum(reg_to), 500L)
  expect_gte(sum(reg_to & abs(o$wp_before - o$wp_spread_adj) > 0.10, na.rm = TRUE), 10L)
})

test_that("the forced two-point rule, possession order and first-team score match sdv-py", {
  o <- read_ot_oracle()
  st <- r_ot_state(o)
  expect_identical(as.integer(.ot_forced_two_point(o$season, o$period)), o$ot_forced)
  expect_identical(as.integer(.ot_second_possession(st)), o$ot_second)
  expect_identical(as.integer(.ot_first_scored(st)), o$ot_first_scored)
  expect_identical(.ot_forced_two_point(c(2018, 2020, 2021, 2021, NA), c(6, 7, 6, 5, 7)),
                   c(FALSE, TRUE, TRUE, FALSE, FALSE))
})

test_that("a period filed as scoring rows at down 0 names its first team", {
  # Published rows: 401634108 (2024) OT1, a field goal then the other team's touchdown, both at
  # down 0/1; 401525464 (2023) OT1, the scoring rows filed ahead of the drives; 401677087 (2024)
  # OT3, a shootout period at down 0. Reading downs 1-4 only named the touchdown team first.
  d <- data.frame(
    game_id = c(rep("401634108", 2), rep("401525464", 4), rep("401677087", 2)),
    period = c(5, 5, 5, 5, 5, 5, 7, 7), down = c(0, 1, 0, 0, 1, 1, 0, 0),
    play_type = c("Field Goal Good", "Passing Touchdown", "Timeout", "Field Goal Good",
                  "Rushing Touchdown", "Rush", "Two Point Pass", "Two Point Pass"),
    pos_team = c("16", "304", "103", "103", "2459", "103", "58", "58"),
    stringsAsFactors = FALSE
  )
  expect_identical(.ot_first_team(d), c("16", "16", "103", "103", "103", "103", "58", "58"))
  expect_identical(.ot_second_possession(d), c(FALSE, TRUE, FALSE, FALSE, TRUE, FALSE, FALSE, FALSE))
  expect_identical(.ot_first_scored(d), c(FALSE, TRUE, FALSE, FALSE, TRUE, TRUE, FALSE, FALSE))
  expect_identical(.ot_first_scored(d, inclusive = TRUE)[1:2], c(TRUE, TRUE))
})

test_that("impossible overtime states by rule match sdv-py", {
  # first level, first behind, second ahead, second level, same after a first score, second behind
  margin <- c(0, -3, 7, 0, 0, -7)
  second <- c(FALSE, FALSE, TRUE, TRUE, TRUE, TRUE)
  scored <- c(FALSE, FALSE, FALSE, FALSE, TRUE, TRUE)
  expect_identical(.ot_state_impossible(margin, second, scored),
                   c(FALSE, TRUE, TRUE, FALSE, TRUE, FALSE))
  expect_identical(.ot_state_impossible(margin, second),
                   c(FALSE, TRUE, TRUE, FALSE, FALSE, FALSE))
  expect_false(.ot_state_impossible(NA_real_, FALSE))
})

test_that("a factor season or period is read by label, not by level code", {
  o <- read_ot_oracle()
  # Overtime rows only, so that level codes (1, 2, ...) differ from the labels.
  num <- r_ot_state(o)[o$period >= 5, ]
  fct <- num
  fct$period <- factor(fct$period)
  expect_true(any(.ot_second_possession(num), na.rm = TRUE))
  expect_identical(.ot_second_possession(fct), .ot_second_possession(num))
  expect_identical(.ot_forced_two_point(factor(o$season), factor(o$period)),
                   .ot_forced_two_point(o$season, o$period))
})

test_that("overtime-adjusted naive WP (wp_before) matches sdv-py adjust_wp", {
  skip_if_no_ot_models()
  o <- read_ot_oracle()
  st <- r_ot_state(o)
  raw <- .wp_predict(.cfb_model("wp_model"), st, adjust = FALSE)
  expect_close_ot(raw, o$wp_naive_raw, "naive WP raw")
  got <- .wp_predict(.cfb_model("wp_model"), st, second = .ot_second_possession(st),
                     first_scored = .ot_first_scored(st))
  expect_close_ot(got, o$wp_naive_adj, "naive WP adjusted")
  ot <- o$period >= 5
  # the stage moves overtime a long way, regulation a little
  expect_gt(max(abs(got - raw)[ot]), 0.05)
})

test_that("overtime-adjusted spread WP (vegas_wp) matches sdv-py adjust_wp", {
  skip_if_no_ot_models()
  o <- read_ot_oracle()
  got <- .pbp_add_vegas_wp(r_ot_state(o))$vegas_wp
  expect_close_ot(got, o$wp_spread_adj, "spread WP adjusted")
})

test_that("Timeout rows take the next real play's board as sdv-py's do", {
  o <- read_ot_oracle()
  st <- r_ot_state(o)
  to <- o$play_type == "Timeout"
  for (col in c("wp_before_naive", "wp_before")) {
    adj <- if (col == "wp_before") o$wp_spread_adj else o$wp_naive_adj
    # sdv-py's final boards on the real rows; a Timeout row starts from its own adjusted value
    w <- ifelse(to, adj, o[[col]])
    got <- w
    for (i in split(seq_len(nrow(o)), o$game_id)) got[i] <- .wp_timeout_takes_next(st[i, ], w[i])
    expect_close_ot(got[to], o[[col]][to], paste(col, "on Timeout rows"))
    expect_identical(got[!to], w[!to])
  }
})

test_that("in the WPA stage a Timeout row has no WPA and the play before it reads the next snap", {
  # One game: A runs; B calls a Timeout (filed with A's stale state); the quarter ends; A runs
  # again in the same half. A second Timeout, by A, comes before a play of B's.
  df <- data.frame(
    game_id = "1", period = c(1, 1, 1, 2, 2, 2), half = 1,
    play_type = c("Rush", "Timeout", "End Period", "Rush", "Timeout", "Pass Reception"),
    pos_team = c("A", "B", "A", "A", "A", "B"), home = "A",
    wp_before = c(0.60, 0.10, 0.62, 0.63, 0.90, 0.30),
    vegas_wp = c(0.55, 0.20, 0.58, 0.59, 0.95, 0.35),
    end_of_half = 0, pos_team_receives_2H_kickoff = 0, change_of_pos_team = c(0, 0, 0, 0, 0, 0),
    stringsAsFactors = FALSE
  )
  # the engine's leads, which never land on a Timeout (.pbp_add_play_counts())
  df$lead_pos_team <- .lead_play(df$pos_team, df$play_type)
  df$lead_pos_team2 <- .lead_play(df$pos_team, df$play_type, 2)
  df$lead_play_type <- .lead_play(df$play_type, df$play_type)
  out <- .pbp_wpa_calcs_naive(.pbp_timeouts_take_next(df))
  # B's Timeout reads past the End Period marker to A's next snap, restated for B
  expect_equal(out$wp_before[2], 1 - 0.63)
  expect_equal(out$vegas_wp[2], 1 - 0.59)
  # A's Timeout takes B's next snap restated for A
  expect_equal(out$wp_before[5], 1 - 0.30)
  expect_equal(out$wpa[c(2, 5)], c(0, 0))
  expect_equal(out$vegas_wpa[c(2, 5)], c(0, 0))
  expect_equal(out$wp_after[c(2, 5)], out$wp_before[c(2, 5)])
  # the run before B's Timeout is differenced against the next snap's board, not the stale 0.10
  expect_equal(out$wpa[1], 0.63 - 0.60)
})

test_that("a Timeout reads past a play with no team, keeps its value with no next play, and never ends a period's first team", {
  df <- data.frame(
    game_id = "1", period = 2, half = 1,
    play_type = c("Timeout", "Rush", "Rush", "Timeout", "End of Half"),
    pos_team = c("B", NA, "A", "A", "A"),
    stringsAsFactors = FALSE
  )
  # the next play has no team: its board is restated for the team of the play after it (sdv-py's _next)
  expect_equal(.wp_timeout_takes_next(df, c(0.9, 0.3, 0.35, 0.8, 0.5)), c(0.7, 0.3, 0.35, 0.8, 0.5))
  # an overtime period opened by an "End of Game" marker filed under the other team
  ot <- data.frame(game_id = "1", period = 5, play_type = c("End of Game", "Rush"),
                   pos_team = c("183", "153"), stringsAsFactors = FALSE)
  expect_identical(.ot_first_team(ot), c("153", "153"))
})

test_that("the bundle's card is the 2026-12-15 refit (spread drive column, fitted bound)", {
  skip_if_no_ot_models()
  m <- .cfb_wp_ot_model()
  expect_identical(dim(m$coef), c(3L, length(.OT_DRIVE_DESIGN_COLUMNS)))
  expect_true(any(m$coef[, 8] != 0))
  expect_gt(m$bound, 0)
})

test_that("a card without the spread column is the model it was fitted as", {
  card <- list(features = "x", overtime = list(
    spread_slope = 0.2, p_extra_point = 0.98, p_two_point = 0.45, live_bound = 0,
    drive_model = list(coef = matrix(seq_len(21) / 10, nrow = 3), intercept = c(0.1, 0.2, 0))
  ))
  m <- .cfb_wp_ot_params(card, NULL)
  expect_identical(dim(m$coef), c(3L, 8L))
  expect_true(all(m$coef[, 8] == 0))
  expect_equal(.ot_drive_probs(m, c(25, 3), c(1, 3), c(10, 3), c(14, -14)),
               .ot_drive_probs(m, c(25, 3), c(1, 3), c(10, 3)))
})

test_that("cp, cp_model and cp_game_state match sdv-py, air-yards arm included", {
  skip_if_no_ot_models()
  skip_if(is.null(.cfb_cp_model()) || is.null(.cfb_cp_air_yards_model()),
          "CP boosters unavailable")
  o <- read_ot_oracle()
  st <- r_ot_state(o)
  # cfbfastR derives passing_down itself; sdv-py's own column must agree on the plays CP
  # scores. Allow-list: 3 rushes (2nd and 9+) where sdv-py's column reads its down dummies,
  # which disagree with its own start.down there; CP never scores a rush.
  expect_identical(as.integer(.cp_passing_down(st))[o$pass == 1], o$passing_down[o$pass == 1])
  expect_lte(sum(as.integer(.cp_passing_down(st)) != o$passing_down), 3L)
  got <- .pbp_add_cp_cpoe(st)
  expect_identical(got$cp_model, o$cp_model)
  pass <- o$pass == 1
  expect_close_ot(got$cp[pass], o$cp[pass], "cp")
  expect_close_ot(got$cp_game_state[pass], o$cp_game_state[pass], "cp_game_state")
  expect_true(all(is.na(got$cp[!pass])))
})

test_that("a card naming a feature the WP frame lacks leaves WP at the booster's value", {
  m <- list(features = "not_a_feature", q_model = NULL)
  local_mocked_bindings(.cfb_wp_ot_model = function() m)
  x <- cbind(period = 1, adj_TimeSecsRem = 1000)
  expect_identical(.cfb_adjust_wp(0.4, x), 0.4)
})

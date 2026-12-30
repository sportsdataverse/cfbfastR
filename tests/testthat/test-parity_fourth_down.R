### Parity oracle: sdv-py's fourth-down decision surface on real plays
###
### fixtures/parity/sdvpy_fourth_down_2023_slice.csv (provenance in
### fixtures/parity/README.md): sdv-py's cfb4th oracle slice -- 302 real 2023
### fourth downs -- under cfbfastR's play-by-play names, with sdv-py's
### get_4th_down_probs() output as sdvpy_*. .pbp_add_fourth_down() scores the
### same plays with the same models.
###
### Allow-list -- what is deliberately NOT compared, and why:
###   * the 9 plays cfbfastR does not score (.fourth_down_decision_rows(): the
###     last 30 seconds of a half); sdv-py scores every row it is handed.

oracle_path <- testthat::test_path("fixtures", "parity",
                                   "sdvpy_fourth_down_2023_slice.csv")
tol <- 1e-6

# The md5 of the fourth-down model the oracle was scored with: sdv-py's bundled
# cfb/models/fd_model.ubj (sha256 12b55633...). A cached or published copy that
# is not that model fails here by name instead of in the value checks below.
oracle_fd_md5 <- "fe791dc28ad5471c088eed3c3f35ed54"
# The same pin for the field-goal model (the 2026-12-12 refit, sha256
# 77518927...): fg_make_prob feeds fg_wp and go_boost, so a stale cached FG
# model would otherwise surface only as value mismatches.
oracle_fg_md5 <- "2ce0d4835a834d5b51c535cfa27bf2be"
# And for the punt table (the 2026-12-30 fit, sha256 beb26279...), which
# punt_wp, go_boost and the recommendation read.
oracle_punt_md5 <- "fe8bd2036bdcb4ef246c9bc74dae6a64"

read_oracle <- function() {
  utils::read.csv(oracle_path, colClasses = c(id = "character", game_id = "character"))
}

skip_if_no_models <- function() {
  testthat::skip_on_cran()
  testthat::skip_if_not_installed("xgboost", "3.1.0")
  testthat::skip_if_not_installed("arrow")
  testthat::skip_if(is.null(.cfb_fd_model()), "fourth-down model unavailable")
  testthat::skip_if(is.null(.cfb_wp_spread_model()), "spread WP booster unavailable")
  testthat::skip_if(is.null(.cfb_model_file("fg_model.ubj")), "field-goal model unavailable")
}

test_that("the fourth-down model is the one the oracle was scored with", {
  skip_if_no_models()
  withr::local_options(cfbfastR.cache_duration = Inf)
  expect_identical(unname(tools::md5sum(.cfb_model_file("fd_model.ubj"))), oracle_fd_md5)
})

test_that("the field-goal model is the one the oracle was scored with", {
  skip_if_no_models()
  withr::local_options(cfbfastR.cache_duration = Inf)
  expect_identical(unname(tools::md5sum(.cfb_model_file("fg_model.ubj"))), oracle_fg_md5)
})

test_that("the punt table is the one the oracle was scored with", {
  skip_if_no_models()
  .cfb_punt_distribution() # what scoring reads, refetched here if the cached copy is a day old
  withr::local_options(cfbfastR.cache_duration = Inf) # so the file hashed is the one just loaded
  punt_file <- .cfb_model_file("punt_distribution.parquet")
  testthat::skip_if(is.null(punt_file), "punt table unavailable")
  expect_identical(unname(tools::md5sum(punt_file)), oracle_punt_md5)
})

test_that("the oracle's inputs are what cfbfastR's play-by-play carries", {
  o <- read_oracle()
  expect_equal(nrow(o), 302L)
  expect_true(all(o$down == 4))
  expect_equal(.wp_pos_team_spread(o), o$sdvpy_pos_team_spread)
  # the published flag: first half only
  expect_true(all(o$pos_team_receives_2H_kickoff[o$period > 2] == 0))
})

test_that("go / field-goal / punt win probabilities match sdv-py on real plays", {
  skip_if_no_models()
  o <- read_oracle()
  got <- .pbp_add_fourth_down(o, season = 2023)
  got$fg_make_prob <- got$fourth_down_fg_make_prob
  scored <- .fourth_down_decision_rows(o)
  expect_equal(sum(scored), 293L)
  expect_true(all(is.na(got$go_wp[!scored])))

  check <- function(col) {
    want <- o[[paste0("sdvpy_", col)]][scored]
    have <- got[[col]][scored]
    expect_identical(is.na(have), is.na(want), label = col)
    expect_lt(max(abs(have - want), na.rm = TRUE), tol, label = paste(col, "max |R - sdv-py|"))
  }
  for (col in c("first_down_prob", "go_wp", "wp_succeed", "wp_fail", "fg_make_prob",
                "make_fg_wp", "miss_fg_wp", "fg_wp", "punt_wp")) {
    check(col)
  }
  expect_identical(got$fourth_down_recommendation[scored],
                   o$sdvpy_fourth_down_recommendation[scored])

  # go_boost is in percentage points, held to the same 1e-6. The oracle was
  # generated on x86-64; on arm64 xgboost's float32 output differs by ~1e-8 WP,
  # which go_boost multiplies by 100 (1.05e-6 on macOS arm64). The WP columns
  # above stay asserted on every platform.
  skip_if(R.version$arch != "x86_64", "go_boost oracle is x86-64 (xgboost float32 output differs on arm64)")
  check("go_boost")
})

test_that("cfb_fourth_down_decisions() is the surface .pbp_add_fourth_down() appends", {
  skip_if_no_models()
  o <- read_oracle()
  res <- cfb_fourth_down_decisions(o, season = 2023)
  expect_identical(res, .pbp_add_fourth_down(o, season = 2023))
  expect_gt(sum(!is.na(res$go_wp)), 0)
  # a factor season is the year, not its level code
  expect_identical(cfb_fourth_down_decisions(o, season = factor("2023")), res)
  # season as a string is the same year
  expect_identical(cfb_fourth_down_decisions(o, season = "2023"),
                   .pbp_add_fourth_down(o, season = 2023))
  # the season is passed on: another rule era scores differently
  r10 <- cfb_fourth_down_decisions(o, season = 2010)
  expect_identical(r10, .pbp_add_fourth_down(o, season = 2010))
  expect_false(isTRUE(all.equal(r10$go_wp, res$go_wp)))
})

test_that("cfb_fourth_down_decisions() rejects a non-frame and a bad season", {
  # argument checks only: no models, no network
  o <- data.frame(down = 4)
  expect_error(cfb_fourth_down_decisions(list(a = 1), season = 2023), "data frame")
  expect_error(cfb_fourth_down_decisions(o, season = c(2023, 2024)), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = "x"), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = NA), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = TRUE), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = 2023.5), "one year")
  expect_error(cfb_fourth_down_decisions(o), "required")
  expect_error(cfb_fourth_down_decisions(o, season = Inf), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = 1e9), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = -1), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = 1800), "one year")
  expect_error(cfb_fourth_down_decisions(o, season = list(2023)), "one year")
})

test_that("cfb_fourth_down_decisions() warns when the expected-points booster is missing", {
  skip_if_not_installed("xgboost", "3.1.0")
  ep_calls <- 0
  ep_value <- NULL
  local_mocked_bindings(
    .cfb_ep_model_or_null = function() {
      ep_calls <<- ep_calls + 1
      ep_value
    },
    .pbp_add_fourth_down = function(df, ...) df
  )
  play <- data.frame(down = 4, yards_to_goal = 40, distance = 3,
                     TimeSecsRem = 600, adj_TimeSecsRem = 1500, period = 2,
                     pos_team = "A", home = "A", spread = -3, over_under = 50,
                     pos_score_diff_start = 0, pos_team_receives_2H_kickoff = 1,
                     pos_team_timeouts_rem_before = 3,
                     def_pos_team_timeouts_rem_before = 3)
  expect_warning(cfb_fourth_down_decisions(play, season = 2023),
                 "expected-points model")
  # the retired fallback model cannot score these states either
  ep_value <- structure(list(), class = "multinom")
  expect_warning(cfb_fourth_down_decisions(play, season = 2023),
                 "expected-points model")
  # no scorable fourth down: nothing is loaded and nothing warns
  ep_calls <- 0
  third <- play
  third$down <- 3
  expect_no_warning(cfb_fourth_down_decisions(third, season = 2023))
  # a fourth down with no scoring state (no line): nothing is scored or loaded
  no_line <- play
  no_line$spread <- NULL
  expect_no_warning(cfb_fourth_down_decisions(no_line, season = 2023))
  expect_no_warning(cfb_fourth_down_decisions(data.frame(down = numeric(0)), season = 2023))
  expect_equal(ep_calls, 0)
})

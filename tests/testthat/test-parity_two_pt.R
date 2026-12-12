### Parity oracle: sdv-py's two-point conversion probability on a real game
###
### fixtures/parity/sdvpy_two_pt_oracle.csv and two_pt_model_457.ubj (provenance in
### fixtures/parity/README.md): every offensive touchdown, and every row sdv-py scores a two-point
### try on, in two real games (home favored by 7.5; home underdog by 7), under cfbfastR's
### play-by-play names, with sdv-py's prob_2pt as sdvpy_prob_2pt (NA where sdv-py does not
### score), and the refit booster (sportsdataverse-py #457) it scored them with.
### .pbp_add_two_pt_prob() scores the same plays with the same booster (cfbfastR #237).
###
### Allow-list -- known differences these games do not exercise, and what is NOT compared:
###   * rows: sdv-py scores try rows (pointAfterAttempt / a try play type), cfbfastR scores
###     offensive touchdowns. They differ on a try after a defensive touchdown and on the
###     separate try rows of pre-2014 games (sdv-py scores, cfbfastR NA), and on an offensive
###     touchdown with no try (cfbfastR scores, sdv-py NA).
###   * no pre-game line: cfbfastR returns NA; sdv-py scores a default line.
###   * sdvpy_two_pt_wp: kept for reference only. cfbfastR's two_pt_wp also scores the WP
###     boosters, which this oracle does not pin.

oracle_path <- testthat::test_path("fixtures", "parity", "sdvpy_two_pt_oracle.csv")
booster_path <- testthat::test_path("fixtures", "parity", "two_pt_model_457.ubj")
tol <- 1e-6

# md5 of sdv-py's bundled cfb/models/two_pt_model.ubj (sha256 503c8f17...) at capture.
oracle_two_pt_md5 <- "102d861672962f61bdd85de53568d0cf"

read_oracle <- function() {
  utils::read.csv(oracle_path, colClasses = c(game_id = "character", id = "character"))
}

local_oracle_booster <- function(env = parent.frame()) {
  testthat::skip_on_cran()
  testthat::skip_if_not_installed("xgboost", "3.1.0")
  old <- .cfb_model_env$two_pt
  .cfb_model_env$two_pt <- xgboost::xgb.load(booster_path)
  withr::defer(.cfb_model_env$two_pt <- old, envir = env)
}

test_that("the vendored booster is the refit the oracle was scored with", {
  expect_identical(unname(tools::md5sum(booster_path)), oracle_two_pt_md5)
  local_oracle_booster()
  fn <- .booster_feature_names(.cfb_model_env$two_pt)
  skip_if(!length(fn), "this xgboost loads no feature names; the card fallback test covers it")
  expect_identical(fn, c("posteam_spread", "posteam_total", "pos_score_diff"))
})

test_that("the oracle's rows are offensive touchdowns with a line, in two games", {
  o <- read_oracle()
  expect_equal(nrow(o), 19L)
  expect_equal(sort(unique(o$spread)), c(-7.5, 7))  # home favored, then home underdog
  expect_true(all(.two_pt_decision_rows(o)))
  expect_false(anyNA(.wp_pos_team_spread(o)))
  expect_false(anyNA(.cfb_posteam_total(o)))
})

test_that("prob_2pt matches sdv-py on every try of two real games", {
  local_oracle_booster()
  # read only where xgboost loads no feature names (1.7): keeps this offline there
  local_mocked_bindings(
    cfb_card_features = function(model) c("posteam_spread", "posteam_total", "pos_score_diff")
  )
  o <- read_oracle()
  # no season: the refit has no era feature, so none is needed
  out <- .pbp_add_two_pt_prob(o, season = NULL)
  # the same rows scored on both sides, then the same values
  expect_identical(is.na(out$prob_2pt), is.na(o$sdvpy_prob_2pt))
  expect_false(anyNA(out$prob_2pt))
  expect_equal(out$prob_2pt, o$sdvpy_prob_2pt, tolerance = tol)
  expect_equal(.pbp_add_two_pt_prob(o, season = 2025)$prob_2pt, out$prob_2pt)
})

test_that("a booster without feature names (xgboost 1.7) is scored by its card's list", {
  local_oracle_booster()
  o <- read_oracle()
  local_mocked_bindings(
    .booster_feature_names = function(model) character(),
    cfb_card_features = function(model) c("posteam_spread", "posteam_total", "pos_score_diff")
  )
  expect_equal(.pbp_add_two_pt_prob(o)$prob_2pt, o$sdvpy_prob_2pt, tolerance = tol)

  # no card either: the pre-#457 four, which this refit booster rejects, so NA
  local_mocked_bindings(cfb_card_features = function(model) stop("no card"))
  expect_true(all(is.na(.pbp_add_two_pt_prob(o)$prob_2pt)))
})

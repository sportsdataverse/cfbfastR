### Parity oracle: sdv-py's two-point conversion probability on a real game
###
### fixtures/parity/sdvpy_two_pt_401762856.csv and two_pt_model_457.ubj (provenance in
### fixtures/parity/README.md): the ten offensive touchdowns sdv-py scores a two-point try on
### in game 401762856, under cfbfastR's play-by-play names, with sdv-py's prob_2pt as
### sdvpy_prob_2pt, and the refit booster (sportsdataverse-py #457) it scored them with.
### .pbp_add_two_pt_prob() scores the same plays with the same booster (cfbfastR #237).
###
### Allow-list -- what is deliberately NOT compared, and why:
###   * sdvpy_two_pt_wp: kept for reference only. cfbfastR's two_pt_wp also scores the WP
###     boosters, which this oracle does not pin.

oracle_path <- testthat::test_path("fixtures", "parity", "sdvpy_two_pt_401762856.csv")
booster_path <- testthat::test_path("fixtures", "parity", "two_pt_model_457.ubj")
tol <- 1e-6

# md5 of sdv-py's bundled cfb/models/two_pt_model.ubj (sha256 503c8f17...) at capture.
oracle_two_pt_md5 <- "102d861672962f61bdd85de53568d0cf"

read_oracle <- function() {
  utils::read.csv(oracle_path, colClasses = c(id = "character"))
}

local_oracle_booster <- function(env = parent.frame()) {
  testthat::skip_on_cran()
  testthat::skip_if_not_installed("xgboost")
  old <- .cfb_model_env$two_pt
  .cfb_model_env$two_pt <- xgboost::xgb.load(booster_path)
  withr::defer(.cfb_model_env$two_pt <- old, envir = env)
}

test_that("the vendored booster is the refit the oracle was scored with", {
  expect_identical(unname(tools::md5sum(booster_path)), oracle_two_pt_md5)
  local_oracle_booster()
  expect_identical(.booster_feature_names(.cfb_model_env$two_pt),
                   c("posteam_spread", "posteam_total", "pos_score_diff"))
})

test_that("the oracle's rows are offensive touchdowns with a line", {
  o <- read_oracle()
  expect_equal(nrow(o), 10L)
  expect_true(all(.two_pt_decision_rows(o)))
  expect_false(anyNA(.wp_pos_team_spread(o)))
  expect_false(anyNA(.cfb_posteam_total(o)))
})

test_that("prob_2pt matches sdv-py on every try of a real game", {
  local_oracle_booster()
  o <- read_oracle()
  # no season: the refit has no era feature, so none is needed
  out <- .pbp_add_two_pt_prob(o, season = NULL)
  expect_false(anyNA(out$prob_2pt))
  expect_equal(out$prob_2pt, o$sdvpy_prob_2pt, tolerance = tol)
  expect_equal(.pbp_add_two_pt_prob(o, season = 2025)$prob_2pt, out$prob_2pt)
})

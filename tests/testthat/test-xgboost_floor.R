# xgboost before 3.1.0 reads the vector `base_score` of every bundle booster as
# 0.5 and scores wrong values without an error (#239).

test_that(".XGB_MIN matches the DESCRIPTION floor", {
  d <- read.dcf(system.file("DESCRIPTION", package = "cfbfastR"), fields = "Suggests")
  floor <- regmatches(d, regexpr("xgboost \\(>= [0-9.]+\\)", d))
  expect_identical(floor, paste0("xgboost (>= ", .XGB_MIN, ")"))
})

test_that("the installed xgboost reads the bundle's vector base_score, or is refused", {
  skip_if_not_installed("xgboost")
  if (.xgb_version() < .XGB_MIN) {
    expect_false(.has_xgboost())
    return(invisible())
  }
  expect_true(.has_xgboost())
  b <- xgboost::xgb.load(test_path("fixtures", "parity", "two_pt_model_457.ubj"))
  x <- matrix(c(-7, 28.5, 6), 1,
              dimnames = list(NULL, c("posteam_spread", "posteam_total", "pos_score_diff")))
  # xgboost 3.2 scores -0.1661; 1.7 through 3.0 score +0.1183 (base_score read as 0.5)
  expect_equal(stats::predict(b, x, outputmargin = TRUE), -0.1661038, tolerance = 1e-6)
})

test_that("a too-old xgboost leaves the boosters unloaded and stops direct scoring", {
  local_mocked_bindings(.has_xgboost = function() FALSE)
  expect_identical(.cfb_bundle_booster("ep_model.ubj"), "no_xgboost")
  skip_if_not_installed("xgboost")
  expect_error(.check_xgboost("to score the bundled EP model."), "3.1.0 or newer")
})

test_that(".has_xgboost() refuses xgboost 3.0.5 and accepts 3.1.0", {
  skip_if_not_installed("xgboost")
  local({
    local_mocked_bindings(.xgb_version = function() package_version("3.0.5"))
    expect_false(.has_xgboost())
  })
  local({
    local_mocked_bindings(.xgb_version = function() package_version("3.1.0"))
    expect_true(.has_xgboost())
  })
})

test_that("every direct booster scorer stops on a too-old xgboost", {
  skip_if_not_installed("xgboost")
  local_mocked_bindings(
    .has_xgboost = function() FALSE,
    .cfb_model_file = function(asset) stop("fetched before the version check")
  )
  stub <- structure(list(), class = "xgb.Booster")
  expect_error(.wp_predict(stub, data.frame()), "3.1.0 or newer")
  expect_error(.ep_predict(stub, data.frame()), "3.1.0 or newer")
  expect_error(.fg_make_prob(stub, data.frame()), "3.1.0 or newer")
  expect_error(.cfb_booster_for("xpass_model"), "3.1.0 or newer")
})

test_that("the fallback warning names the xgboost floor", {
  rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned)
  withr::defer(rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned))
  local_mocked_bindings(
    .cfb_bundle_booster = function(asset) "no_xgboost",
    .load_legacy_fg_model = function() structure(list(), class = "bam")
  )
  expect_warning(load_fg_model(), "3.1.0 or newer", class = "cfbfastR_legacy_model")
})

test_that("every lazy booster loader returns NULL on a too-old xgboost, without a fetch", {
  old <- as.list(.cfb_model_env, all.names = TRUE)
  rm(list = ls(.cfb_model_env, all.names = TRUE), envir = .cfb_model_env)
  withr::defer({
    rm(list = ls(.cfb_model_env, all.names = TRUE), envir = .cfb_model_env)
    list2env(old, envir = .cfb_model_env)
  })
  local_mocked_bindings(
    .has_xgboost = function() FALSE,
    .cfb_model_file = function(asset) stop("fetched before the version check")
  )
  loaders <- list(.cfb_fd_model, .cfb_qbr_model, .cfb_xpass_model, .cfb_two_pt_model,
                  .cfb_wp_spread_model, .cfb_cp_model, .cfb_cp_air_yards_model)
  for (f in loaders) expect_null(f())
})

test_that("create_qbr() does not score a caller's booster on a too-old xgboost", {
  skip_if_not_installed("xgboost", "3.1.0")
  b <- xgboost::xgb.load(test_path("fixtures", "parity", "two_pt_model_457.ubj"))
  agg <- data.frame(posteam_spread = -7, posteam_total = 28.5, pos_score_diff = 6)
  expect_false(is.na(.qbr_predict(agg, qbr_model = b)))
  local_mocked_bindings(.has_xgboost = function() FALSE)
  expect_true(is.na(.qbr_predict(agg, qbr_model = b)))
})

test_that("cfb_fourth_down_decisions() warns when the installed xgboost is too old", {
  skip_if_not_installed("xgboost")
  local_mocked_bindings(
    .has_xgboost = function() FALSE,
    .fourth_down_decision_rows = function(df) rep(TRUE, nrow(df)),
    .pbp_add_fourth_down = function(df, ...) df
  )
  expect_warning(cfb_fourth_down_decisions(data.frame(x = 1), season = 2024), "3.1.0 or newer")
})

test_that(".pbp_add_fourth_down() leaves every column NA on a too-old xgboost", {
  scored <- function(st, ...) {
    out <- as.data.frame(stats::setNames(
      replicate(length(.FD_NUMERIC_COLS), rep(0.5, nrow(st)), simplify = FALSE),
      .FD_NUMERIC_COLS
    ))
    out$fourth_down_recommendation <- rep("go", nrow(st))
    out
  }
  local_mocked_bindings(
    .has_xgboost = function() FALSE,
    .fourth_down_decision_rows = function(df) rep(TRUE, nrow(df)),
    .cfb_state_from_pbp = function(df, ...) df,
    .fd_probs = scored
  )
  got <- .pbp_add_fourth_down(data.frame(x = 1:2), season = 2024)
  expect_true(all(is.na(unlist(got[.FD_NUMERIC_COLS]))))
  expect_true(all(is.na(got$fourth_down_recommendation)))
  # the same columns as above the floor
  expect_identical(names(got), c("x", .FD_NUMERIC_COLS, "fourth_down_recommendation"))
  expect_identical(nrow(got), 2L)
})

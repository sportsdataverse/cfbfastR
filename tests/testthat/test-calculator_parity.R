# The md5 of each model the fixture moved with the 2026-12-12 refits, as bundled
# in sdv-py at the fixture's commit and published to cfb_model_artifacts. A
# stale cached copy fails here by name instead of as a value mismatch below.
fixture_model_md5 <- c(
  fg_model.ubj = "2ce0d4835a834d5b51c535cfa27bf2be",
  two_pt_model.ubj = "d8434ec5587991c21bbd9ec3447b2ed1"
)

test_that("the FG and two-point models are the ones the fixture was scored with", {
  skip_on_cran()
  withr::local_options(cfbfastR.cache_duration = Inf)
  for (asset in names(fixture_model_md5)) {
    path <- tryCatch(.cfb_model_file(asset), error = function(e) NULL)
    skip_if(is.null(path) || !file.exists(path), paste(asset, "unavailable"))
    expect_identical(unname(tools::md5sum(path)), fixture_model_md5[[asset]],
                     info = paste("model file:", asset))
  }
})

test_that("R and Python calculators agree on the committed fixture", {
  # Both languages read the SAME model cards, so a divergence here means one of
  # them derives features differently -- the class of bug the card contract
  # exists to prevent, and the reason cfbfastR-cfb-data#70 went unnoticed across
  # two consumers. Regenerate the fixture only from the sdv-py commit recorded
  # in fixtures/calculators/README.md.
  skip_on_cran()
  dir <- testthat::test_path("fixtures", "calculators")
  skip_if_not(file.exists(file.path(dir, "python_outputs.csv")))
  skip_if_not_installed("xgboost")
  for (model in c("fg_model", "xpass_model", "two_pt_model", "cfb_cp_model",
                  "fd_model", "qbr_model", "ep_model")) {
    path <- tryCatch(.cfb_model_file(paste0(model, ".ubj")), error = function(e) NULL)
    skip_if(is.null(path), paste(model, "unavailable"))
  }

  inputs <- utils::read.csv(file.path(dir, "inputs.csv"))
  expected <- utils::read.csv(file.path(dir, "python_outputs.csv"))

  got <- calculate_field_goal_probability(inputs)
  got <- calculate_xpass(got)
  got <- calculate_two_point_probability(got)
  got <- calculate_completion_probability(got)
  got <- calculate_fourth_down(got)
  got <- calculate_qbr(got)
  got <- calculate_expected_points(got)

  # Every output column the fixture carries, not a chosen few: an omitted one
  # can diverge silently, which is the failure this test exists to prevent.
  cols <- setdiff(names(expected), "season")
  expect_gt(length(cols), 10L)
  for (col in cols) {
    expect_equal(
      as.numeric(got[[col]]), as.numeric(expected[[col]]),
      tolerance = 1e-5, info = paste("calculator output column:", col)
    )
  }
})

test_that(".cfb_model() loads on first use, keeps a model, and retries after a failed load", {
  rm(list = ls(.cfb_models), envir = .cfb_models)
  withr::defer(rm(list = ls(.cfb_models), envir = .cfb_models))

  calls <- 0L
  result <- NULL
  local_mocked_bindings(load_ep_model = function() {
    calls <<- calls + 1L
    result
  })

  expect_null(.cfb_model("ep_model"))
  expect_null(.cfb_model("ep_model"))
  expect_identical(calls, 2L)

  result <- structure(list(), class = "fake_booster")
  expect_s3_class(.cfb_model("ep_model"), "fake_booster")
  expect_s3_class(.cfb_model("ep_model"), "fake_booster")
  expect_identical(calls, 3L)

  expect_error(.cfb_model("qbr_model"), "Unknown model")
})

test_that(".cfb_model_dir() caches in tempdir() under R CMD check, the user cache otherwise", {
  withr::local_envvar(c("_R_CHECK_PACKAGE_NAME_" = "cfbfastR"))
  expect_identical(.cfb_model_dir(), file.path(tempdir(), "cfbfastR", "models"))
  withr::local_envvar(c("_R_CHECK_PACKAGE_NAME_" = ""))
  expect_identical(
    .cfb_model_dir(),
    file.path(tools::R_user_dir("cfbfastR", which = "cache"), "models")
  )
})

test_that("cfb_clear_model_cache() deletes the cache dir and forgets loaded models", {
  dir <- withr::local_tempdir()
  local_mocked_bindings(.cfb_model_dir = function() dir)
  writeLines("x", file.path(dir, "ep_model.ubj"))
  assign("toy_booster", 1, envir = .cfb_model_env)
  .cfb_model_env$unavailable$wp_naive <- TRUE
  expect_identical(cfb_clear_model_cache(), dir)
  expect_false(dir.exists(dir))
  expect_null(.cfb_model_env$toy_booster)
  expect_identical(.cfb_model_env$unavailable, list())
  # Already gone: clearing again is a no-op, not an error.
  expect_no_error(cfb_clear_model_cache())
})

test_that("a download with a non-zero status is not cached, and the error says why", {
  withr::defer(.cfb_model_env$fetch_error <- list())
  dir <- withr::local_tempdir()
  local_mocked_bindings(.cfb_model_dir = function() dir)
  local_mocked_bindings(
    download.file = function(url, destfile, ...) {
      writeLines("partial", destfile)
      warning("downloaded length 8 != reported length 100")
      1L
    },
    .package = "utils"
  )
  expect_null(.cfb_model_file("xpass_model.ubj"))
  expect_false(file.exists(file.path(dir, "xpass_model.ubj")))
  expect_length(list.files(dir), 0)
  err <- expect_error(.cfb_booster_for("xpass_model"), "reported length 100")
  expect_match(conditionMessage(err), "returned status 1", fixed = TRUE)
  expect_match(conditionMessage(err), "check the connection", fixed = TRUE)
})

test_that("a download that warns with status 0 keeps the cached copy", {
  withr::defer(.cfb_model_env$fetch_error <- list())
  dir <- withr::local_tempdir()
  cached <- file.path(dir, "xpass_model.ubj")
  writeLines("cached", cached)
  Sys.setFileTime(cached, Sys.time() - 10 * 86400) # expired, so a refresh is tried
  local_mocked_bindings(.cfb_model_dir = function() dir)
  local_mocked_bindings(
    download.file = function(url, destfile, ...) {
      writeLines("partial", destfile)
      warning("downloaded length 8 != reported length 100")
      0L
    },
    .package = "utils"
  )
  expect_identical(.cfb_model_file("xpass_model.ubj"), cached)
  expect_identical(readLines(cached), "cached")
  expect_identical(list.files(dir), "xpass_model.ubj")
})

test_that("two sessions downloading one model at once do not touch each other's file", {
  withr::defer(.cfb_model_env$fetch_error <- list())
  dir <- withr::local_tempdir()
  local_mocked_bindings(.cfb_model_dir = function() dir)
  parts <- character()
  local_mocked_bindings(
    download.file = function(url, destfile, ...) {
      parts <<- c(parts, destfile)
      writeLines(paste("session", length(parts)), destfile)
      # The second session starts and finishes while the first is still writing.
      if (length(parts) == 1L) {
        expect_identical(readLines(.cfb_model_file("xpass_model.ubj")), "session 2")
        expect_identical(readLines(destfile), "session 1")
      }
      0L
    },
    .package = "utils"
  )
  f <- .cfb_model_file("xpass_model.ubj")
  expect_identical(anyDuplicated(parts), 0L)
  # Another R process can't pick the same name: it has another process id.
  expect_match(basename(parts), paste0("xpass_model.ubj.", Sys.getpid(), "-"), fixed = TRUE)
  expect_null(.cfb_model_env$fetch_error[["xpass_model.ubj"]])
  expect_identical(readLines(f), "session 1")
  expect_identical(list.files(dir), "xpass_model.ubj")
})

test_that("a download removes temporary files a killed session left, not one in progress", {
  dir <- withr::local_tempdir()
  local_mocked_bindings(.cfb_model_dir = function() dir)
  left <- file.path(dir, c("ep_model.ubj.part", "ep_model.ubj.1a2b.part", "ep_model.ubj"))
  for (f in left) writeLines("x", f)
  Sys.setFileTime(left[c(1, 3)], Sys.time() - 2 * 86400)
  local_mocked_bindings(
    download.file = function(url, destfile, ...) {
      writeLines("new", destfile)
      0L
    },
    .package = "utils"
  )
  .cfb_model_file("xpass_model.ubj")
  expect_setequal(list.files(dir), c("ep_model.ubj", "ep_model.ubj.1a2b.part", "xpass_model.ubj"))
})

test_that("scoring with a model that failed to load stops with a clear message", {
  expect_error(.ep_predict(NULL, data.frame()), "expected points model could not be loaded")
  expect_error(.wp_predict(NULL, data.frame()), "win probability model could not be loaded")
  expect_error(.fg_make_prob(NULL, data.frame()), "field goal model could not be loaded")
})

test_that("a failed bundle load falls back to the legacy model with one warning per session", {
  rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned)
  withr::defer(rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned))
  legacy <- structure(list(lev = .EP_LEV), class = "nnet")
  local_mocked_bindings(
    .cfb_model_file = function(asset) NULL,
    .load_legacy_ep_model = function() legacy,
    .load_legacy_wp_model = function() legacy
  )
  skip_if_not_installed("xgboost", "3.1.0")

  w <- expect_warning(m <- load_ep_model(), class = "cfbfastR_legacy_model")
  expect_identical(m, legacy)
  msg <- conditionMessage(w)
  expect_match(msg, "retired nnet expected points model")
  expect_match(msg, "ep_model.ubj")
  expect_match(msg, "network connection")

  # once per session: the second fallback is silent
  expect_no_warning(load_ep_model())
  # a different model warns on its own
  expect_warning(load_wp_model(), "win probability", class = "cfbfastR_legacy_model")
})

test_that("the warning says to install xgboost when that is the reason", {
  rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned)
  withr::defer(rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned))
  local_mocked_bindings(
    .cfb_bundle_booster = function(asset) "no_xgboost",
    .load_legacy_fg_model = function() structure(list(), class = "bam")
  )
  expect_warning(load_fg_model(), "install.packages", class = "cfbfastR_legacy_model")
})

test_that("no fallback warning when the legacy model did not load either", {
  rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned)
  withr::defer(rm(list = ls(.cfb_fallback_warned), envir = .cfb_fallback_warned))
  local_mocked_bindings(
    .cfb_bundle_booster = function(asset) "download_failed",
    .load_legacy_ep_model = function() NULL
  )
  expect_no_warning(expect_null(load_ep_model()))
})

# Offline: how the cfbd_*() wrappers classify a failed request. A non-2xx
# status raises a `cfbfastR_error` (parent `cfbfastR_http_error`); HTTP 204 and
# an empty `[]` body are "no data": a message and the wrapper's empty frame.

.local_cfbd_status <- function(status, body = "", env = parent.frame()) {
  local_mocked_bindings(
    validate_api_key = function() invisible(TRUE),
    get_req = function(full_url, proxy = NULL) {
      httr2::response(status_code = status, body = charToRaw(body))
    },
    .env = env
  )
}

# One wrapper per file, covering the .cfb_with_warnings() path (coaches,
# betting), the plain tryCatch path, and the shared punting helper.
.error_handling_calls <- list(
  cfbd_coaches        = function() cfbd_coaches(first = "Nick", last = "Saban"),
  cfbd_betting_lines  = function() cfbd_betting_lines(year = 2024, week = 1),
  cfbd_game_info      = function() cfbd_game_info(2024, week = 1),
  cfbd_drives         = function() cfbd_drives(2024, week = 1),
  cfbd_ratings_sp     = function() cfbd_ratings_sp(year = 2024),
  cfbd_teams_fbs      = function() cfbd_teams_fbs(2024),
  cfbd_punting_plays  = function() cfbd_punting_plays(year = 2024, week = 1)
)

test_that("check_status() passes 200 only, and classes 204 and the rest", {
  ok <- httr2::response(status_code = 200)
  expect_null(check_status(ok))
  # A 2xx other than 200 must not pass silently.
  expect_error(check_status(httr2::response(status_code = 201)), class = "cfbfastR_http_error")

  expect_error(check_status(httr2::response(status_code = 204)), class = "cfbfastR_no_data")

  e <- expect_error(check_status(httr2::response(status_code = 500)), class = "cfbfastR_http_error")
  expect_identical(e$status, 500L)
  expect_match(conditionMessage(e), "HTTP 500 (Internal Server Error)", fixed = TRUE)
  expect_false(inherits(e, "cfbfastR_no_data"))

  e <- expect_error(check_status(httr2::response(status_code = 401)), class = "cfbfastR_http_error")
  expect_identical(e$status, 401L)
  expect_match(conditionMessage(e), "HTTP 401 (Unauthorized)", fixed = TRUE)
})

test_that(".cfb_handle_error() informs on no data and rethrows everything else", {
  no_data <- rlang::catch_cnd(check_status(httr2::response(status_code = 204)))
  expect_message(out <- .cfb_handle_error("cfbd_x", no_data), "cfbd_x\\(\\): no data returned")
  expect_null(out)

  e <- expect_error(.cfb_handle_error("cfbd_x", simpleError("boom")), class = "cfbfastR_error")
  expect_identical(conditionMessage(e$parent), "boom")
  expect_false(inherits(e, "cfbfastR_http_error"))
  expect_null(e$status)

  # An HTTP failure keeps its class and status on the outer condition.
  http <- rlang::catch_cnd(check_status(httr2::response(status_code = 503)))
  got <- tryCatch(.cfb_handle_error("cfbd_x", http), cfbfastR_http_error = function(e) e)
  expect_s3_class(got, "cfbfastR_error")
  expect_identical(got$status, 503L)
})

test_that(".cfbd_check_empty() treats empty bodies as no data, BOM included", {
  resp <- function(body) httr2::response(status_code = 200, body = body)
  for (body in list(raw(0), charToRaw("[]"), charToRaw(" {} \n"), charToRaw("null"),
                    c(as.raw(c(0xef, 0xbb, 0xbf)), charToRaw("[]")))) {
    expect_error(.cfbd_check_empty(resp(body)), class = "cfbfastR_no_data")
  }
  expect_null(.cfbd_check_empty(resp(charToRaw('[{"id":1}]'))))
  expect_null(.cfbd_check_empty(resp(charToRaw(strrep(" ", 40)))))  # long bodies are not inspected
})

test_that("a testthat skip passes through the wrappers' error handlers", {
  # The test-session get_req() wrapper (setup-cfbd-throttle.R) skips on a CFBD
  # outage; that only works if tryCatch(error = ) does not swallow the skip.
  local_mocked_bindings(
    validate_api_key = function() invisible(TRUE),
    get_req = function(full_url, proxy = NULL) testthat::skip("passes through")
  )
  cnd <- tryCatch(cfbd_drives(2024, week = 1), skip = function(s) s, error = function(e) e)
  expect_s3_class(cnd, "skip")
  expect_false(inherits(cnd, "error"))
})

test_that("the test-session get_req() skips on outages and fails on auth errors", {
  wrap <- function(status) {
    cfbd_test_get_req(function(full_url, proxy = NULL) httr2::response(status_code = status))
  }
  withr::local_options(cfbfastR.test_request_delay = 0)
  for (status in c(429L, 500L, 502L, 503L)) {
    expect_condition(wrap(status)("u"), class = "skip")
  }
  for (status in c(200L, 204L, 401L, 403L)) {
    expect_identical(httr2::resp_status(wrap(status)("u")), status)
  }
  expect_error(check_status(wrap(401L)("u")), class = "cfbfastR_http_error")
  down <- cfbd_test_get_req(function(full_url, proxy = NULL) {
    rlang::abort("could not connect", class = c("httr2_failure", "httr2_error"))
  })
  expect_condition(down("u"), class = "skip")
})

for (nm in names(.error_handling_calls)) {
  test_that(paste(nm, "raises cfbfastR_error on HTTP 500 and 401"), {
    call <- .error_handling_calls[[nm]]
    for (status in c(500L, 401L)) {
      .local_cfbd_status(status, '{"message":"nope"}')
      e <- expect_error(call(), class = "cfbfastR_error")
      expect_s3_class(e$parent, "cfbfastR_http_error")
      expect_identical(e$parent$status, status)
      expect_match(conditionMessage(e), nm, fixed = TRUE)
    }
  })

  test_that(paste(nm, "returns its empty value with a message on HTTP 204"), {
    .local_cfbd_status(204L)
    expect_no_error(expect_message(out <- .error_handling_calls[[nm]](), "no data returned"))
    expect_s3_class(out, "data.frame")
    expect_equal(NROW(out), 0L)
  })
}

test_that("an empty [] body is 'no data', not a parser failure", {
  # These parse with clean_names()/rename() and aborted on `[]` before the
  # empty-payload guard.
  .local_cfbd_status(200L, "[]")
  for (nm in c("cfbd_coaches", "cfbd_game_info", "cfbd_drives", "cfbd_teams_fbs")) {
    expect_no_error(expect_message(out <- .error_handling_calls[[nm]](), "no data returned"))
    expect_s3_class(out, "data.frame")
    expect_equal(NROW(out), 0L)
  }
})

test_that("cfbd_pbp_data_v2() treats HTTP 204 on /plays as an empty result", {
  .local_cfbd_status(204L)
  expect_no_error(expect_message(out <- cfbd_pbp_data_v2(2024, week = 1), "bye week"))
  expect_null(out)
})

test_that("cfbd_pbp_data_v2() raises on a failed /plays request", {
  .local_cfbd_status(500L)
  e <- expect_error(cfbd_pbp_data_v2(2024, week = 1), class = "cfbfastR_http_error")
  expect_s3_class(e, "cfbfastR_error")
  expect_match(conditionMessage(e), "cfbd_pbp_data_v2", fixed = TRUE)
})

test_that("every cfbd wrapper on .cfb_handle_error() raises a request failure", {
  ns <- asNamespace("cfbfastR")
  uses_handler <- function(nm) {
    f <- get(nm, envir = ns)
    is.function(f) && !is.primitive(f) &&
      grepl(".cfb_handle_error(", paste(deparse(body(f)), collapse = "\n"), fixed = TRUE)
  }
  fns <- Filter(uses_handler, ls(ns, all.names = TRUE))
  expect_gte(length(fns), 85L)
  # The shared punting helper is checked through the five wrappers that name it.
  expect_true(".cfbd_punting_fetch" %in% fns)
  fns <- c(setdiff(fns, ".cfbd_punting_fetch"),
           grep("^cfbd_punting_", ls(ns), value = TRUE))
  # The pbp builders raise their own failures; test them separately above.
  fns <- setdiff(fns, c("cfbd_pbp_data", "cfbd_pbp_data_v2"))

  args <- list(
    year = 2024L, game_id = 401628374L, team = "Texas", week = 1L,
    season_type = "regular", coach_id = 1L, athlete_id = 1L, down = 1L,
    distance = 10L, search_term = "Ewers", team1 = "Texas", team2 = "Oklahoma",
    label = "punting",
    full_url = "https://api.collegefootballdata.com/punting/players/season?year=2024"
  )
  local_mocked_bindings(
    validate_api_key = function() invisible(TRUE),
    get_req = function(full_url, proxy = NULL) stop("mock outage")
  )
  silent <- character()
  for (nm in fns) {
    f <- get(nm, envir = ns)
    e <- tryCatch(
      suppressWarnings(do.call(f, args[intersect(names(formals(f)), names(args))])),
      cfbfastR_error = function(e) e
    )
    if (!inherits(e, "cfbfastR_error") || !identical(conditionMessage(e$parent), "mock outage") ||
        !grepl(nm, conditionMessage(e), fixed = TRUE)) {
      silent <- c(silent, nm)
    }
  }
  expect_identical(silent, character())
})

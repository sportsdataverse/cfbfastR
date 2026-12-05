# Offline: how the espn_*() wrappers classify a failed request. A 4xx/5xx
# raises a `cfbfastR_error` (class and `status` of a `cfbfastR_http_error`);
# HTTP 204, an empty body, a core-v2 empty page and a game not played yet are
# "no data": a message and the wrapper's empty value. Real bodies are in
# fixtures/espn (see its README).

.espn_fixture <- function(f) {
  con <- gzfile(test_path("fixtures", "espn", f), "rb")
  on.exit(close(con))
  paste(readLines(con, warn = FALSE), collapse = "\n")
}

# Answer every request with `status` and `body`. Like the real req_perform(), a
# 4xx/5xx raises `httr2_http_<status>` unless the request set req_error().
# `route(url)` may return list(status, body) to answer some URLs differently.
.local_espn <- function(status, body = "", route = NULL, env = parent.frame()) {
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache(), envir = env)
  local_mocked_bindings(
    req_perform = function(req, ...) {
      ans <- if (is.null(route)) NULL else route(req$url)
      resp <- httr2::response(
        status_code = ans$status %||% status, url = req$url,
        headers = list(`Content-Type` = "application/json"),
        body = charToRaw(ans$body %||% body)
      )
      is_error <- req$policies$error_is_error %||% function(resp) httr2::resp_status(resp) >= 400L
      if (is_error(resp)) httr2::resp_check_status(resp)
      resp
    },
    .package = "httr2",
    .env = env
  )
}

# One wrapper per file. The catalog one sets req_error(is_error = FALSE) and
# reads the status with check_status(); the rest keep httr2's default error.
.espn_calls <- list(
  espn_cfb_positions   = function() espn_cfb_positions(),
  espn_cfb_game_teams  = function() espn_cfb_game_teams(game_id = 401628331),
  espn_cfb_player      = function() espn_cfb_player(athlete_id = 4432577, year = 2024),
  espn_cfb_powerindex  = function() espn_cfb_powerindex(year = 2024),
  espn_cfb_calendar    = function() espn_cfb_calendar(year = 2024),
  espn_cfb_season_info = function() espn_cfb_season_info(year = 2024),
  espn_cfb_team        = function() espn_cfb_team(team_id = 251, year = 2024)
)

for (nm in names(.espn_calls)) {
  test_that(paste(nm, "raises cfbfastR_error on HTTP 404 and 500"), {
    for (status in c(404L, 500L)) {
      .local_espn(status, '{"error":{"message":"nope","code":0}}')
      e <- expect_error(.espn_calls[[nm]](), class = "cfbfastR_error")
      expect_s3_class(e, "cfbfastR_http_error")
      expect_identical(e$status, status)
      expect_match(conditionMessage(e), nm, fixed = TRUE)
    }
  })

  test_that(paste(nm, "returns its empty value with a message on no data"), {
    empty_page <- .espn_fixture("core_drives_401862844_empty_page.json.gz")
    for (case in list(c(204L, ""), c(200L, "{}"), c(200L, empty_page))) {
      .local_espn(as.integer(case[[1]]), case[[2]])
      expect_no_error(expect_message(out <- .espn_calls[[nm]](), "no data returned"))
      expect_equal(NROW(out), 0L)
    }
  })
}

test_that(".cfb_handle_error() classes httr2 HTTP errors like check_status()'s", {
  e404 <- rlang::catch_cnd(httr2::resp_check_status(httr2::response(404L)))
  e <- expect_error(.cfb_handle_error("espn_x", e404), class = "cfbfastR_http_error")
  expect_s3_class(e, "cfbfastR_error")
  expect_identical(e$status, 404L)
  expect_s3_class(e$parent, "httr2_http_404")
  # A connection failure is a plain cfbfastR_error.
  down <- rlang::catch_cnd(rlang::abort("could not connect", class = c("httr2_failure", "httr2_error")))
  e <- expect_error(.cfb_handle_error("espn_x", down), class = "cfbfastR_error")
  expect_false(inherits(e, "cfbfastR_http_error"))
  expect_null(e$status)
})

test_that(".cfbd_check_empty() reads an ESPN core-v2 empty page as no data", {
  resp <- function(body) httr2::response(status_code = 200, body = charToRaw(body))
  expect_error(.cfbd_check_empty(resp(.espn_fixture("core_drives_401862844_empty_page.json.gz"))),
               class = "cfbfastR_no_data")
  expect_error(.cfbd_check_empty(resp('{"count":0,"items":[]}')), class = "cfbfastR_no_data")
  # A page with items, a non-zero count, or no items key is data.
  expect_null(.cfbd_check_empty(resp('{"count":1,"pageCount":1,"items":[{"$ref":"x"}]}')))
  expect_null(.cfbd_check_empty(resp('{"count":2,"items":[]}')))
  expect_null(.cfbd_check_empty(resp('{"count":0,"teams":[]}')))
  expect_null(.cfbd_check_empty(resp('{"count":"0","items":[]}')))
  # CFBD's no-games matchup body keeps its own message (test-error_handling.R).
  expect_null(.cfbd_check_empty(resp('{"team1Wins":0,"team2Wins":0,"ties":0,"games":[]}')))
})

test_that("a catalog item request that fails raises instead of parsing the error page", {
  # The positions list answers; the one position it lists is a 500.
  page <- '{"count":1,"pageIndex":1,"pageSize":25,"pageCount":1,"items":[{"$ref":"https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/positions/1"}]}'
  .local_espn(200L, page, route = function(url) {
    if (grepl("/positions/1", url, fixed = TRUE)) list(status = 500L, body = '{"error":{"code":500}}')
  })
  e <- expect_error(espn_cfb_positions(), class = "cfbfastR_http_error")
  expect_identical(e$status, 500L)
})

# Regressions: before this change these empty answers hit an R error inside
# the wrapper, which the old handler turned into NULL and a message. They are
# now explicit "no data" paths.
test_that("espn_cfb_scoreboard() and espn_cfb_schedule() are no data for a date with no games", {
  .local_espn(200L, .espn_fixture("scoreboard_20240701_offseason.json.gz"))
  expect_no_error(expect_message(out <- espn_cfb_scoreboard(20240701), "no games on this date"))
  expect_equal(NROW(out), 0L)
  expect_no_error(expect_message(out <- espn_cfb_schedule(2024, week = 15), "no games"))
  expect_equal(NROW(out), 0L)
})

test_that("espn_metrics_wp() is no data for a game not played yet", {
  .local_espn(200L, .espn_fixture("summary_401862844_scheduled.json.gz"))
  expect_no_error(expect_message(out <- espn_metrics_wp(401862844), "no win probability"))
  expect_equal(NROW(out), 0L)
})

test_that("espn_cfb_calendar() and espn_ratings_fpi() are no data on an empty envelope", {
  .local_espn(200L, '{"leagues":[],"events":[]}')
  expect_no_error(expect_message(out <- espn_cfb_calendar(2024), "no calendar"))
  expect_equal(NROW(out), 0L)
  .local_espn(200L, '{"pagination":{"count":0},"teams":[]}')
  expect_no_error(expect_message(out <- espn_ratings_fpi(2024), "no FPI ratings"))
  expect_equal(NROW(out), 0L)
})

test_that("espn_cfb_player_stats() and espn_cfb_team_stats() are no data without splits", {
  .local_espn(200L, '{"$ref":"https://sports.core.api.espn.com/x"}')
  expect_no_error(expect_message(out <- espn_cfb_player_stats(4432577, 2024), "no statistics"))
  expect_equal(NROW(out), 0L)
  expect_no_error(expect_message(out <- espn_cfb_team_stats(251, 2024), "no statistics"))
  expect_equal(NROW(out), 0L)
})

test_that("a game not played yet is no data; an unknown game still raises", {
  calls <- list(
    "core_competitor_statistics_401862844_404.json.gz" = c("espn_cfb_game_team_statistics", "espn_cfb_game_player_box"),
    "core_competitor_leaders_401862844_404.json.gz"    = "espn_cfb_game_team_leaders",
    "core_competitor_records_401862844_404.json.gz"    = "espn_cfb_game_team_records",
    "core_competitor_roster_401862844_404.json.gz"     = "espn_cfb_game_team_roster",
    "core_probabilities_401862844_400.json.gz"         = "espn_cfb_game_probabilities"
  )
  for (f in names(calls)) {
    body <- .espn_fixture(f)
    status <- if (grepl("_400", f)) 400L else 404L
    .local_espn(status, body)
    for (nm in calls[[f]]) {
      expect_no_error(expect_message(out <- get(nm)(game_id = 401862844), "no data for this game yet"))
      expect_equal(NROW(out), 0L)
    }
  }
  .local_espn(404L, .espn_fixture("core_competitor_statistics_unknown_event_404.json.gz"))
  e <- expect_error(espn_cfb_game_team_statistics(game_id = 1), class = "cfbfastR_http_error")
  expect_identical(e$status, 404L)
})

test_that("every espn wrapper on .cfb_handle_error() raises a request failure", {
  ns <- asNamespace("cfbfastR")
  uses_handler <- function(nm) {
    f <- get(nm, envir = ns)
    is.function(f) && !is.primitive(f) &&
      grepl(".cfb_handle_error(", paste(deparse(body(f)), collapse = "\n"), fixed = TRUE)
  }
  fns <- Filter(uses_handler, grep("^espn_", ls(ns), value = TRUE))
  expect_gte(length(fns), 72L)

  args <- list(
    award_id = 1L, year = 2024L, coach_id = 1L, franchise_id = 1L, position_id = 1L,
    venue_id = 1L, game_id = 401628331L, drive_id = "1", play_id = "1",
    athlete_id = 4432577L, team_id = 251L, week = 1L, date = 20240907L,
    # espn_cfb_pbp() hands the default engine to espn_cfb_pbp_v2(), which warns
    # on a failed feed (kept on purpose); its own request is the legacy one.
    engine = "legacy", epa_wpa = FALSE
  )
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache())
  local_mocked_bindings(req_perform = function(...) stop("mock outage"), .package = "httr2")
  silent <- character()
  for (nm in fns) {
    f <- get(nm, envir = ns)
    e <- tryCatch(
      suppressWarnings(suppressMessages(do.call(f, args[intersect(names(formals(f)), names(args))]))),
      cfbfastR_error = function(e) e
    )
    if (!inherits(e, "cfbfastR_error") || !identical(conditionMessage(e$parent), "mock outage") ||
        !grepl(nm, conditionMessage(e), fixed = TRUE)) {
      silent <- c(silent, nm)
    }
  }
  expect_identical(silent, character())
})

test_that("the test-session req_perform() skips on ESPN outages only", {
  wrap <- function(status) {
    espn_test_req_perform(function(req, ...) {
      resp <- httr2::response(status_code = status, url = req$url)
      if (status >= 400L) httr2::resp_check_status(resp)
      resp
    })
  }
  got <- function(f, url) tryCatch(f(httr2::request(url)), skip = function(s) s)
  espn <- "https://site.api.espn.com/apis/site/v2/sports/football/college-football/scoreboard"
  for (status in c(403L, 429L, 500L, 503L)) {
    expect_s3_class(got(wrap(status), espn), "skip")
  }
  expect_identical(httr2::resp_status(got(wrap(200L), espn)), 200L)
  expect_error(got(wrap(404L), espn), class = "httr2_http_404")
  # Not an ESPN host: untouched.
  expect_error(got(wrap(503L), "https://api.collegefootballdata.com/games"), class = "httr2_http_503")
  # A req_error(is_error = FALSE) request returns the response; still skips.
  quiet <- espn_test_req_perform(function(req, ...) httr2::response(status_code = 403L, url = req$url))
  expect_s3_class(got(quiet, espn), "skip")

  withr::local_options(cfbfastR.proxy = NULL)
  withr::local_envvar(c(https_proxy = NA, HTTPS_PROXY = NA))
  down <- espn_test_req_perform(function(req, ...) {
    rlang::abort("could not connect", class = c("httr2_failure", "httr2_error"))
  })
  expect_s3_class(got(down, espn), "skip")
  # Through a proxy, a connection failure is our bug.
  withr::with_options(list(cfbfastR.proxy = "http://127.0.0.1:9"),
                      expect_error(got(down, espn), class = "httr2_failure"))
})

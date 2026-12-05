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
  # Padding of any length is still empty; one real value is not.
  for (body in c(strrep(" ", 40), paste0(strrep(" ", 100), "[", strrep("\n", 100), "]"))) {
    expect_error(.cfbd_check_empty(resp(charToRaw(body))), class = "cfbfastR_no_data")
  }
  expect_error(.cfbd_check_empty(resp(charToRaw(" null\n"))), class = "cfbfastR_no_data")
  expect_null(.cfbd_check_empty(resp(charToRaw("n ull"))))  # malformed: left to the parser
  expect_null(.cfbd_check_empty(resp(charToRaw('[{"id":1}]'))))
  expect_null(.cfbd_check_empty(resp(charToRaw(paste0(strrep(" ", 100), "[1]")))))
  expect_null(.cfbd_check_empty(resp(charToRaw(paste0("[", strrep(" ", 100), '{"a":1}]')))))
})

test_that("cfbd_betting_lines(line_provider = ) keeps the provider's rows", {
  # Shape of a CFBD /lines body: one game, two providers.
  .local_cfbd_status(200L, paste0(
    '[{"id":401628331,"season":2024,"week":1,"homeTeam":"Texas","awayTeam":"Colorado State",',
    '"lines":[{"provider":"Bovada","spread":-37.5,"formattedSpread":"Texas -37.5","overUnder":58},',
    '{"provider":"DraftKings","spread":-38,"formattedSpread":"Texas -38","overUnder":57.5}]}]'
  ))
  out <- cfbd_betting_lines(year = 2024, week = 1, line_provider = "Bovada")
  expect_equal(NROW(out), 1L)
  expect_identical(out$game_id, 401628331L)
  expect_identical(out$provider, "Bovada")
  expect_equal(NROW(cfbd_betting_lines(year = 2024, week = 1)), 2L)
})

test_that("the pbp builders raise cfbfastR_error on a connection failure", {
  local_mocked_bindings(
    validate_api_key = function() invisible(TRUE),
    get_req = function(full_url, proxy = NULL) {
      rlang::abort("Timeout was reached", class = c("httr2_failure", "httr2_error"))
    }
  )
  # cfbd_pbp_data() delegates to v2 by default; pin the legacy request path.
  legacy <- function(...) cfbd_pbp_data(..., engine = "legacy")
  for (f in list(legacy, cfbd_pbp_data_v2)) {
    e <- expect_error(f(2024, week = 1), class = "cfbfastR_error")
    expect_s3_class(e$parent, "httr2_failure")
  }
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
  # Catch the skip as a value: a skip raised inside this test would skip the
  # test itself and hide the regression it guards against.
  got <- function(f, ...) tryCatch(f(...), skip = function(s) s)
  for (status in c(429L, 500L, 502L, 503L)) {
    expect_s3_class(got(wrap(status), "u"), "skip")
  }
  for (status in c(200L, 204L, 401L, 403L)) {
    res <- got(wrap(status), "u")
    expect_false(inherits(res, "skip"))
    expect_identical(httr2::resp_status(res), status)
  }
  expect_error(check_status(got(wrap(401L), "u")), class = "cfbfastR_http_error")

  # The direct-request control must not inherit a developer's proxy settings.
  withr::local_options(cfbfastR.proxy = NULL)
  withr::local_envvar(c(https_proxy = NA, HTTPS_PROXY = NA))
  down <- cfbd_test_get_req(function(full_url, proxy = NULL) {
    rlang::abort("could not connect", class = c("httr2_failure", "httr2_error"))
  })
  cfbd <- "https://api.collegefootballdata.com/games?year=2024"
  expect_s3_class(got(down, cfbd), "skip")
  # Our own bugs fail: a wrong host, or a proxy that cannot connect.
  expect_error(got(down, "https://api.collegefootballdata.invalid/games"), class = "httr2_failure")
  expect_error(got(down, cfbd, proxy = "http://127.0.0.1:9"), class = "httr2_failure")
  withr::with_options(list(cfbfastR.proxy = "http://127.0.0.1:9"),
                      expect_error(got(down, cfbd), class = "httr2_failure"))
  withr::with_envvar(c(https_proxy = "http://127.0.0.1:9"),
                     expect_error(got(down, cfbd), class = "httr2_failure"))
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
  calls <- c(.error_handling_calls[c("cfbd_coaches", "cfbd_game_info", "cfbd_drives",
                                     "cfbd_teams_fbs", "cfbd_punting_plays")],
             cfbd_passing_players_season = function() cfbd_passing_players_season(2024, team = "Texas"))
  for (body in c("[]", "[ ]", "[\n]", "")) {
    .local_cfbd_status(200L, body)
    for (nm in names(calls)) {
      expect_no_error(expect_message(out <- calls[[nm]](), "no data returned"))
      expect_s3_class(out, "data.frame")
      expect_equal(NROW(out), 0L)
    }
  }
})

test_that("cfbd_team_matchup*() return no data for teams that never met", {
  # Real CFBD body for /teams/matchup?team1=Texas&team2=Hawaii (2026-12-05).
  .local_cfbd_status(200L, '{"team1Wins":0,"team2Wins":0,"ties":0,"games":[]}')
  expect_no_error(expect_message(out <- cfbd_team_matchup_records("Texas", "Hawaii"), "no games"))
  expect_s3_class(out, "data.frame")
  expect_equal(NROW(out), 0L)
  expect_no_error(expect_message(out <- cfbd_team_matchup("Texas", "Hawaii"), "no games"))
  expect_equal(NROW(out), 0L)
})

test_that("cfbd_live_plays() is 'no data' before kickoff", {
  # CFBD answers a scheduled game with HTTP 400 and this body (game 401862844).
  .local_cfbd_status(400L, '{"message":"No plays found for game."}')
  expect_no_error(expect_message(out <- cfbd_live_plays(401862844), "no plays yet"))
  # Any other 400 is still a failure.
  .local_cfbd_status(400L, '{"message":"Invalid gameId"}')
  expect_error(cfbd_live_plays(1), class = "cfbfastR_http_error")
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
  # The espn_*() wrappers are checked in test-error_handling_espn.R.
  fns <- Filter(uses_handler, grep("cfbd_", ls(ns, all.names = TRUE), value = TRUE))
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

# cfbd_pbp_data_v2() requires /drives and /games: plays without them come back
# with wrong possession and drive results, so an empty answer raises. Real 2024
# week 1 bodies for game 401628331 (first two drives), see fixtures/cfbd/README.md.
.local_cfbd_pbp <- function(drives = NULL, games = NULL, env = parent.frame()) {
  fx <- function(f) {
    con <- gzfile(test_path("fixtures", "cfbd", f), "rb")
    on.exit(close(con))
    paste(readLines(con, warn = FALSE), collapse = "\n")
  }
  bodies <- list(
    plays  = fx("plays_2024_w1_401628331_2drives.json.gz"),
    drives = drives %||% fx("drives_2024_w1_401628331_2drives.json.gz"),
    games  = games %||% fx("games_2024_w1_401628331.json.gz")
  )
  local_mocked_bindings(
    validate_api_key = function() invisible(TRUE),
    get_req = function(full_url, proxy = NULL) {
      path <- httr2::url_parse(full_url)$path
      body <- if (path %in% c("/plays", "/drives", "/games")) bodies[[sub("/", "", path)]] else "[]"
      httr2::response(status_code = 200L, body = charToRaw(body),
                      headers = list(`Content-Type` = "application/json"))
    },
    .env = env
  )
}

test_that("cfbd_pbp_data_v2() raises when CFBD has plays but no drives or games", {
  v2 <- function() suppressMessages(cfbd_pbp_data_v2(2024, week = 1, team = "Texas", epa_wpa = FALSE))
  .local_cfbd_pbp()
  expect_gt(NROW(v2()), 0L)  # the fixtures build without the empty answers

  .local_cfbd_pbp(drives = "[]")
  expect_error(v2(), "no drives", class = "cfbfastR_error")
  .local_cfbd_pbp(games = "[]")
  expect_error(v2(), "no games", class = "cfbfastR_error")
})

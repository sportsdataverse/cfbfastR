# Offline: how the espn_*() wrappers classify a failed request. A 4xx/5xx
# raises a `cfbfastR_error` (class and `status` of a `cfbfastR_http_error`);
# HTTP 204, an empty body, a core-v2 empty page, a wrapper's own empty answer
# and (in the six game wrappers only) a game ESPN reports as not started are
# "no data": a message and the wrapper's empty value. Real bodies are in
# fixtures/espn (see its README).

# The caching tests need the memoised bindings .onLoad() installs; with
# options(cfbfastR.cache = "off") set before load they are plain functions.
.skip_if_not_memoised <- function(fn = ".espn_cfb_team_lookup_fetch") {
  skip_if_not_installed("memoise")
  skip_if_not(memoise::is.memoised(get(fn, envir = asNamespace("cfbfastR"))),
              "ESPN lookups are not memoised (cfbfastR.cache = \"off\")")
}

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
  expect_s3_class(out, "data.frame") # NROW(NULL) is 0 too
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
  # splits present, no categories: the stats unnest would fail on it.
  .local_espn(200L, '{"$ref":"https://sports.core.api.espn.com/x","splits":{"id":"0","name":"All Splits","categories":[]}}')
  expect_no_error(expect_message(out <- espn_cfb_player_stats(4432577, 2024), "no statistics"))
  expect_s3_class(out, "data.frame")
  expect_equal(NROW(out), 0L)
  expect_no_error(expect_message(out <- espn_cfb_team_stats(251, 2024), "no statistics"))
  expect_s3_class(out, "data.frame")
  expect_equal(NROW(out), 0L)
})

# The five game wrappers whose per-competitor request 404s before kickoff. Only
# a "pre" state (or a canceled or postponed game) from the competition status
# makes that no data; the same 404 for a played game is a failure.
.pre_game_calls <- list(
  "core_competitor_statistics_401862844_404.json.gz" = c("espn_cfb_game_team_statistics", "espn_cfb_game_player_box"),
  "core_competitor_leaders_401862844_404.json.gz"    = "espn_cfb_game_team_leaders",
  "core_competitor_records_401862844_404.json.gz"    = "espn_cfb_game_team_records",
  "core_competitor_roster_401862844_404.json.gz"     = "espn_cfb_game_team_roster"
)

.local_game_state <- function(miss_file, state, env = parent.frame(), name = NULL, miss_status = NULL) {
  status_body <- sub('"state":"pre"', sprintf('"state":"%s"', state),
                     .espn_fixture("core_status_401862844_scheduled.json.gz"), fixed = TRUE)
  if (!is.null(name)) status_body <- sub("STATUS_SCHEDULED", name, status_body, fixed = TRUE)
  competitors <- .espn_fixture("core_competitors_401862844.json.gz")
  miss_status <- miss_status %||% if (grepl("_400", miss_file)) 400L else 404L
  .local_espn(miss_status, .espn_fixture(miss_file), env = env, route = function(url) {
    path <- httr2::url_parse(url)$path
    if (grepl("/status$", path)) return(list(status = 200L, body = status_body))
    if (grepl("/competitors$", path)) return(list(status = 200L, body = competitors))
    # Enrichment catalogs (positions, rosters): an empty page.
    if (!grepl("/(statistics|leaders|records|roster|probabilities)$", path) ||
        grepl("/teams/", path)) {
      return(list(status = 200L, body = '{"count":0,"items":[]}'))
    }
    NULL
  })
}

test_that("a game ESPN reports as not started is no data in the six game wrappers", {
  for (f in names(.pre_game_calls)) {
    .local_game_state(f, "pre")
    for (nm in .pre_game_calls[[f]]) {
      expect_no_error(expect_message(out <- get(nm)(game_id = 401862844), "game 401862844 has not started"))
      expect_equal(NROW(out), 0L)
    }
  }
})

test_that("a competitor 400 raises even before kickoff", {
  # 400 is a malformed request (e.g. a bad competitor id), not a missing
  # resource; only /probabilities uses 400 for "none for this game".
  for (f in names(.pre_game_calls)) {
    .local_game_state(f, "pre", miss_status = 400L)
    for (nm in .pre_game_calls[[f]]) {
      e <- expect_error(suppressMessages(get(nm)(game_id = 401862844)), class = "cfbfastR_http_error")
      expect_identical(e$status, 400L)
    }
  }
})

test_that("a canceled or postponed game is no data too", {
  for (name in c("STATUS_CANCELED", "STATUS_POSTPONED")) {
    .local_game_state("core_competitor_records_401862844_404.json.gz", "post", name = name)
    expect_no_error(expect_message(out <- espn_cfb_game_team_records(game_id = 401862844),
                                   tolower(sub("STATUS_", "", name))))
    expect_s3_class(out, "data.frame")
    expect_equal(NROW(out), 0L)
  }
})

test_that("the same 404 for a played game raises", {
  for (f in names(.pre_game_calls)) {
    .local_game_state(f, "post")
    for (nm in .pre_game_calls[[f]]) {
      e <- expect_error(suppressMessages(get(nm)(game_id = 401862844)), class = "cfbfastR_http_error")
      expect_identical(e$status, 404L)
    }
  }
  .local_espn(404L, .espn_fixture("core_competitor_statistics_unknown_event_404.json.gz"))
  e <- expect_error(espn_cfb_game_team_statistics(game_id = 1), class = "cfbfastR_http_error")
  expect_identical(e$status, 404L)
})

test_that("espn_cfb_game_probabilities() reads ESPN's 400 as no data, played or not", {
  # ESPN 400s /probabilities for a real game without them (live: 252530194,
  # state "post"); an unknown event is a 404 on the same path.
  for (state in c("pre", "post")) {
    .local_game_state("core_probabilities_401862844_400.json.gz", state)
    expect_no_error(expect_message(out <- espn_cfb_game_probabilities(game_id = 401862844),
                                   "ESPN has no win probabilities for game 401862844"))
    expect_s3_class(out, "data.frame")
    expect_equal(NROW(out), 0L)
  }
  .local_espn(404L, .espn_fixture("core_competitor_statistics_unknown_event_404.json.gz"))
  e <- expect_error(espn_cfb_game_probabilities(game_id = 1), class = "cfbfastR_http_error")
  expect_identical(e$status, 404L)
})

test_that("the game status request has a timeout", {
  got <- NULL
  local_mocked_bindings(
    req_perform = function(req, ...) {
      got <<- req
      httr2::response(200L, url = req$url, body = charToRaw(.espn_fixture("core_status_401862844_scheduled.json.gz")))
    },
    .package = "httr2"
  )
  expect_identical(.espn_cfb_game_state(401862844)[["state"]], "pre")
  expect_equal(got$options$timeout_ms, 30000)
})

test_that("the not-started check is only for the ESPN core API, not the shared handler", {
  body <- .espn_fixture("core_competitor_statistics_401862844_404.json.gz")
  path <- "/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors/349/statistics"
  miss <- function(host) {
    rlang::catch_cnd(httr2::resp_check_status(httr2::response(
      404L, url = paste0("https://", host, path), body = charToRaw(body)
    )))
  }
  e <- expect_error(.cfb_handle_error("espn_x", miss("example.com")), class = "cfbfastR_http_error")
  expect_identical(e$status, 404L)
  # The shared handler never reads the body, even from ESPN.
  expect_error(.cfb_handle_error("espn_x", miss("sports.core.api.espn.com")), class = "cfbfastR_http_error")
  expect_true(.espn_game_subresource_miss(miss("sports.core.api.espn.com"), 401862844))
  expect_false(.espn_game_subresource_miss(miss("example.com"), 401862844))
  expect_false(.espn_game_subresource_miss(miss("sports.core.api.espn.com"), 1))
  # 400: only /probabilities counts.
  bad <- function(p) rlang::catch_cnd(httr2::resp_check_status(httr2::response(
    400L, url = paste0("https://sports.core.api.espn.com", p), body = charToRaw("{}")
  )))
  expect_false(.espn_game_subresource_miss(bad(path), 401862844))
  expect_true(.espn_game_subresource_miss(
    bad(sub("competitors/349/statistics", "probabilities", path, fixed = TRUE)), 401862844))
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
    epa_wpa = FALSE
  )
  root_cause <- function(e) {
    while (inherits(e$parent, "condition")) e <- e$parent
    conditionMessage(e)
  }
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
    if (!inherits(e, "cfbfastR_error") || !identical(root_cause(e), "mock outage") ||
        !grepl(nm, conditionMessage(e), fixed = TRUE)) {
      silent <- c(silent, nm)
    }
  }
  expect_identical(silent, character())
})

test_that("the test-session req_perform() skips on ESPN outages only", {
  wrap <- function(status, server = "AkamaiGHost") {
    espn_test_req_perform(function(req, ...) {
      resp <- httr2::response(status_code = status, url = req$url, headers = list(server = server))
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
  # A 403 that Akamai did not serve is ours (a bad header, a moved endpoint).
  expect_error(got(wrap(403L, server = "nginx"), espn), class = "httr2_http_403")
  # Not one of the ESPN hosts the package requests: untouched.
  expect_error(got(wrap(503L), "https://api.collegefootballdata.com/games"), class = "httr2_http_503")
  expect_error(got(wrap(503L), "https://site.apii.espn.com/apis/site/v2"), class = "httr2_http_503")
  # A req_error(is_error = FALSE) request returns the response; still skips.
  quiet <- espn_test_req_perform(function(req, ...) {
    httr2::response(status_code = 403L, url = req$url, headers = list(server = "AkamaiGHost"))
  })
  expect_s3_class(got(quiet, espn), "skip")
  # Under httr2's own mocking the session wrapper steps aside: a mocked 503
  # reaches the test as an error, not a skip.
  local({
    httr2::local_mocked_responses(function(req) httr2::response(503L, headers = list(server = "AkamaiGHost")))
    expect_error(got(httr2::req_perform, espn), class = "httr2_http_503")
  })

  withr::local_options(cfbfastR.proxy = NULL)
  withr::local_envvar(c(https_proxy = NA, HTTPS_PROXY = NA, all_proxy = NA, ALL_PROXY = NA))
  down <- espn_test_req_perform(function(req, ...) {
    rlang::abort("could not connect", class = c("httr2_failure", "httr2_error"))
  })
  expect_s3_class(got(down, espn), "skip")
  # Through a proxy, a connection failure is our bug.
  withr::with_options(list(cfbfastR.proxy = "http://127.0.0.1:9"),
                      expect_error(got(down, espn), class = "httr2_failure"))
  withr::with_envvar(c(ALL_PROXY = "http://127.0.0.1:9"),
                     expect_error(got(down, espn), class = "httr2_failure"))
  withr::with_envvar(c(https_proxy = "", HTTPS_PROXY = "http://127.0.0.1:9"),
                     expect_error(got(down, espn), class = "httr2_failure"))
})

test_that("a failed enrichment lookup is not cached: the next call retries", {
  .skip_if_not_memoised()
  skip_if_not_installed("cachem")
  ns <- asNamespace("cfbfastR")
  for (fn in c(".espn_cfb_team_lookup_fetch", ".espn_cfb_position_lookup_fetch",
               ".espn_cfb_participant_roster_fetch", ".espn_cfb_pbp_sidecar_fetch")) {
    expect_true(memoise::is.memoised(get(fn, envir = ns)), label = fn)
  }
  calls <- list(
    .espn_cfb_team_lookup        = function() .espn_cfb_team_lookup(),
    .espn_cfb_position_lookup    = function() .espn_cfb_position_lookup(),
    .espn_cfb_participant_roster = function() .espn_cfb_participant_roster(401862844),
    .espn_cfb_pbp_sidecar        = function() .espn_cfb_pbp_sidecar(401862844)
  )
  for (nm in names(calls)) {
    n <- 0L
    .local_espn(500L, '{"error":{"code":500}}')
    local_mocked_bindings(
      req_perform = function(req, ...) {
        n <<- n + 1L
        httr2::resp_check_status(httr2::response(500L, url = req$url))
      },
      .package = "httr2"
    )
    suppressMessages(calls[[nm]]())
    first <- n
    expect_gt(first, 0L)
    suppressMessages(calls[[nm]]())
    expect_gt(n, first, label = paste(nm, "requests after a second call"))
  }
})

test_that("no converted espn wrapper returns early from inside its handled tryCatch", {
  # A `return()` inside the expr of a tryCatch(error = .cfb_handle_error(...))
  # is how a wrapper used to hand back an empty frame without a message. The
  # three left are success returns: the odds line history and espn_cfb_pbp_v2()
  # without EPA/WPA or on a corrupt feed.
  allowed <- c(espn_cfb_game_odds = 1L, espn_cfb_pbp_v2 = 2L)
  ns <- asNamespace("cfbfastR")
  count_returns <- function(x, in_expr = FALSE) {
    if (!is.call(x)) return(0L)
    head <- x[[1]]
    if (identical(head, as.name("function"))) return(0L)
    n <- if (in_expr && (identical(head, as.name("return")) || identical(head, quote(base::return)))) 1L else 0L
    args <- as.list(x)[-1]
    if (identical(head, as.name("tryCatch")) && !is.null(args[["error"]]) &&
        grepl(".cfb_handle_error", paste(deparse(args[["error"]]), collapse = ""), fixed = TRUE)) {
      ex <- if (!is.null(args[["expr"]])) args[["expr"]] else args[[1]]
      return(n + count_returns(ex, TRUE))
    }
    for (i in seq_along(args)) {
      if (!identical(args[[i]], quote(expr = ))) n <- n + count_returns(args[[i]], in_expr)
    }
    n
  }
  fns <- grep("^espn_", ls(ns), value = TRUE)
  counts <- vapply(fns, function(nm) count_returns(body(get(nm, envir = ns))), integer(1))
  counts <- counts[counts > 0L]
  expect_identical(counts[order(names(counts))], allowed)
})

test_that("espn_cfb_game_player_box() warns on some failed athlete refs and raises on all", {
  competitors <- .espn_fixture("core_competitors_401862844.json.gz")
  ath <- "https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/seasons/2026/athletes/%s"
  team_stats <- function(team) {
    a <- if (team == "349") "111" else "222"
    sprintf('{"splits":{"categories":[{"name":"passing","athletes":[{"athlete":{"$ref":"%s"},"statistics":{"$ref":"%s/statistics/0"}}]}]}}',
            sprintf(ath, a), sprintf(ath, a))
  }
  ath_body <- '{"splits":{"categories":[{"name":"passing","displayName":"Passing","stats":[{"name":"passingYards","value":10,"displayValue":"10"}]}]}}'
  route_for <- function(failing) function(url) {
    path <- httr2::url_parse(url)$path
    if (grepl("/athletes/[0-9]+/statistics", path)) {
      id <- sub(".*/athletes/([0-9]+)/.*", "\\1", path)
      if (id %in% failing) return(list(status = 500L, body = '{"error":{"code":500}}'))
      return(list(status = 200L, body = ath_body))
    }
    if (grepl("/competitors$", path)) return(list(status = 200L, body = competitors))
    if (grepl("/competitors/[0-9]+/statistics$", path)) {
      return(list(status = 200L, body = team_stats(sub(".*/competitors/([0-9]+)/.*", "\\1", path))))
    }
    list(status = 200L, body = '{"count":0,"items":[]}')
  }
  .local_espn(200L, route = route_for("222"))
  w <- expect_warning(out <- suppressMessages(espn_cfb_game_player_box(401862844)), class = "cfbfastR_warning")
  expect_match(conditionMessage(w), "1 of 2 athlete")
  expect_match(conditionMessage(w), "HTTP 500", fixed = TRUE)
  expect_identical(unique(out$athlete_id), "111")

  .local_espn(200L, route = route_for(c("111", "222")))
  e <- expect_error(suppressMessages(espn_cfb_game_player_box(401862844)), class = "cfbfastR_http_error")
  expect_identical(e$status, 500L)
})

test_that("espn_cfb_coach() raises when its one league request fails", {
  .local_espn(200L, '{"id":"1","firstName":"A","lastName":"B"}', route = function(url) {
    if (!grepl("/seasons/", url, fixed = TRUE)) list(status = 500L, body = '{"error":{"code":500}}')
  })
  e <- expect_error(espn_cfb_coach(coach_id = 1, year = 2024), class = "cfbfastR_http_error")
  expect_identical(e$status, 500L)
})

test_that("espn_cfb_pbp(engine = 'legacy') is no data for a game not played yet", {
  .local_espn(200L, .espn_fixture("summary_401862844_scheduled.json.gz"))
  expect_no_error(expect_message(out <- espn_cfb_pbp(401862844, engine = "legacy"),
                                 "no play-by-play for this game yet"))
  expect_s3_class(out, "data.frame")
  expect_equal(NROW(out), 0L)
})

test_that("espn_cfb_game_drives(plays = 'expand') returns no rows when the drives have no plays", {
  drives <- '{"count":2,"pageIndex":1,"pageSize":25,"pageCount":1,"items":[{"id":"1","sequenceNumber":"1"},{"id":"2","sequenceNumber":"2"}]}'
  .local_espn(200L, route = function(url) {
    path <- httr2::url_parse(url)$path
    if (grepl("/drives$", path)) return(list(status = 200L, body = drives))
    list(status = 200L, body = '{"count":0,"pageIndex":0,"pageSize":25,"pageCount":0,"items":[]}')
  })
  expect_no_error(expect_message(
    out <- espn_cfb_game_drives(401862844, plays = "expand"),
    "no plays for the drives of game 401862844"
  ))
  expect_s3_class(out, "data.frame")
  expect_equal(NROW(out), 0L)
})

test_that("a zero-byte first response is no data, not a parse error", {
  for (call in list(function() espn_cfb_game_team_statistics(game_id = 401862844),
                    function() espn_cfb_players(year = 2024))) {
    .local_espn(200L, "")
    expect_no_error(expect_message(out <- call(), "no data returned"))
    expect_s3_class(out, "data.frame")
  }
})

test_that(".cfbd_check_empty() reads a padded core-v2 empty page as no data", {
  page <- paste0('{"count":0,"pageIndex":0,"pageSize":25,"pageCount":0,"items":[]}', strrep(" ", 600))
  expect_gt(nchar(page), 512L)
  expect_error(.cfbd_check_empty(httr2::response(200L, body = charToRaw(page))), class = "cfbfastR_no_data")
  # A large page with items is data.
  full <- paste0('{"count":1,"items":[{"$ref":"x"}]}', strrep(" ", 600))
  expect_null(.cfbd_check_empty(httr2::response(200L, body = charToRaw(full))))
})

test_that("the cached roster holds no position detail; a failed position catalog is retried", {
  .skip_if_not_memoised()
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache())
  roster_calls <- 0L
  pos_ok <- FALSE
  local_mocked_bindings(
    espn_cfb_game_team_roster = function(...) {
      roster_calls <<- roster_calls + 1L
      data.frame(athlete_id = "7", display_name = "A B", jersey = "1", position_id = "8", team_id = "2426")
    },
    espn_cfb_positions = function(...) {
      if (!pos_ok) stop("positions down")
      data.frame(position_id = "8", name = "Quarterback", display_name = "Quarterback",
                 abbreviation = "QB", leaf = TRUE, parent_id = NA)
    }
  )
  lk <- suppressMessages(.espn_cfb_participant_roster(401862844, position_detail = TRUE))
  expect_identical(lk[["7"]]$position_abbreviation, NA_character_)
  pos_ok <- TRUE
  lk <- .espn_cfb_participant_roster(401862844, position_detail = TRUE)
  expect_identical(lk[["7"]]$position_abbreviation, "QB")
  expect_identical(roster_calls, 1L) # the roster itself stayed cached
})

test_that("an empty team or position catalog is not cached", {
  skip_if_not_installed("memoise")
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache())
  n <- c(teams = 0L, positions = 0L)
  local_mocked_bindings(
    espn_cfb_teams = function(...) { n[["teams"]] <<- n[["teams"]] + 1L; data.frame() },
    espn_cfb_positions = function(...) { n[["positions"]] <<- n[["positions"]] + 1L; data.frame() }
  )
  for (i in 1:2) {
    expect_message(expect_identical(.espn_cfb_team_lookup(), list()), "empty team catalog")
    expect_message(expect_identical(.espn_cfb_position_lookup(), list()), "empty position catalog")
  }
  expect_identical(n, c(teams = 2L, positions = 2L))
})

# The empty-payload sweep: every espn_* export on .cfb_handle_error(), fed each
# empty shape, gives a message and an empty data frame, never an error or NULL.
.espn_sweep_fns <- function() {
  ns <- asNamespace("cfbfastR")
  uses_handler <- function(nm) {
    f <- get(nm, envir = ns)
    is.function(f) && grepl(".cfb_handle_error(", paste(deparse(body(f)), collapse = "\n"), fixed = TRUE)
  }
  setdiff(Filter(uses_handler, intersect(getNamespaceExports(ns), ls(ns, pattern = "^espn_"))),
          "espn_cfb_clear_cache")
}

# Call every wrapper against one mocked body; return each one's outcome:
# "ok" (a message and a data frame), "silent" (a data frame, no message),
# "not a data frame", or the error message.
.espn_sweep <- function(fns, body, env = parent.frame()) {
  ns <- asNamespace("cfbfastR")
  vals <- list(athlete_id = 4432577, award_id = 3, coach_id = 1, date = 20240901, drive_id = "1",
               franchise_id = 251, game_id = 401628331, play_id = "1", position_id = 8, team_id = 251,
               venue_id = 3958, year = 2024, week = 1)
  .local_espn(200L, body, env = env)
  vapply(fns, function(nm) {
    f <- get(nm, envir = ns)
    fm <- formals(f)
    args <- list()
    for (a in names(fm)) {
      if ((identical(fm[[a]], quote(expr = )) || is.null(fm[[a]])) && !is.null(vals[[a]])) args[[a]] <- vals[[a]]
    }
    msgs <- character()
    out <- tryCatch(
      withCallingHandlers(
        list(v = do.call(f, args)),
        message = function(m) { msgs <<- c(msgs, conditionMessage(m)); invokeRestart("muffleMessage") },
        warning = function(w) invokeRestart("muffleWarning")
      ),
      error = function(e) list(err = conditionMessage(e))
    )
    espn_cfb_clear_cache()
    if (!is.null(out$err)) out$err
    else if (!is.data.frame(out$v)) "not a data frame"
    else if (!length(msgs)) "silent"
    else "ok"
  }, character(1))
}

test_that("every espn wrapper answers an empty response with a message and a data frame", {
  fns <- .espn_sweep_fns()
  expect_gte(length(fns), 72L)
  shapes <- list(obj = "{}", arr = "[]", zero = "",
                 page = .espn_fixture("core_drives_401862844_empty_page.json.gz"))
  for (sh in names(shapes)) {
    out <- .espn_sweep(fns, shapes[[sh]])
    expect_identical(out[out != "ok"], setNames(character(), character()), label = sh)
  }
})

test_that("every espn wrapper's own empty check fires on a page with no items", {
  # A non-zero count gets past .cfbd_check_empty(), so each wrapper's own guard
  # ("ESPN has no <thing> for ...") has to say no data. The single-item
  # wrappers build one all-NA row from any object, as on main.
  single_item <- c("espn_cfb_award", "espn_cfb_coach", "espn_cfb_franchise", "espn_cfb_game_situation",
                   "espn_cfb_game_status", "espn_cfb_position", "espn_cfb_season_info", "espn_cfb_venue")
  out <- .espn_sweep(.espn_sweep_fns(), '{"count":1,"pageIndex":1,"pageCount":1,"items":[]}')
  expect_identical(out[out != "ok" & !names(out) %in% single_item], setNames(character(), character()))
  expect_true(all(out[single_item] == "silent"))
})

test_that("an empty participant roster is not cached: the next call re-fetches", {
  .skip_if_not_memoised()
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache())
  roster_calls <- 0L
  started <- FALSE
  local_mocked_bindings(
    espn_cfb_game_team_roster = function(...) {
      roster_calls <<- roster_calls + 1L
      if (!started) return(data.frame())
      data.frame(athlete_id = "7", display_name = "A B", jersey = "1", position_id = "8", team_id = "2426")
    }
  )
  # Before kickoff: empty, and quietly so (no alert).
  expect_silent(lk <- .espn_cfb_participant_roster(401862844))
  expect_identical(lk, list())
  started <- TRUE
  lk <- .espn_cfb_participant_roster(401862844)
  expect_identical(lk[["7"]]$name, "A B")
  expect_identical(roster_calls, 2L)
  # Now cached.
  .espn_cfb_participant_roster(401862844)
  expect_identical(roster_calls, 2L)
})

test_that("a page whose one item is a bare $ref never errors", {
  # Every follow-up request answers the same page, so each wrapper walks its
  # sub-requests and meets items without the fields it reads: it returns a
  # data frame (no data, or rows of NA) instead of a parse error.
  ref <- "https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/x/1"
  out <- .espn_sweep(.espn_sweep_fns(),
                     sprintf('{"count":1,"pageIndex":1,"pageCount":1,"items":[{"$ref":"%s"}]}', ref))
  expect_identical(out[!out %in% c("ok", "silent")], setNames(character(), character()))
  # Wrappers with a per-competitor or per-item level reach their second guard.
  expect_identical(unname(out[c("espn_cfb_game_team_statistics", "espn_cfb_game_team_leaders",
                                "espn_cfb_game_player_box")]), rep("ok", 3))
})

test_that("the play-by-play header has a final score only once the game is over", {
  # ESPN files a 0-0 score for a game that has not started, and the score so far during one
  serve <- function(id, state) {
    function(url) {
      f <- if (grepl("/status", url)) {
        paste0("core_status_", id, "_", state)
      } else if (grepl("/score", url)) {
        ids <- vapply(event[["competitions"]][[1]][["competitors"]], function(c) c[["id"]], "")
        side <- vapply(event[["competitions"]][[1]][["competitors"]], function(c) c[["homeAway"]], "")
        paste0("core_score_", id, "_", side[ids == sub(".*/competitors/([0-9]+)/.*", "\\1", url)])
      } else if (grepl(paste0("/events/", id, "[?]"), url)) {
        paste0("core_event_", id)
      }
      if (!is.null(f)) list(status = 200L, body = .espn_fixture(paste0(f, ".json.gz")))
    }
  }
  event <- jsonlite::fromJSON(.espn_fixture("core_event_401757303.json.gz"), simplifyVector = FALSE)
  .local_espn(404L, "{}", route = serve("401757303", "final"))
  meta <- suppressMessages(.espn_pbp_game_meta(401757303))
  expect_identical(c(meta$home_final_score, meta$away_final_score), c(42, 26))
  expect_identical(meta$season, 2025L)

  event <- jsonlite::fromJSON(.espn_fixture("core_event_401874417.json.gz"), simplifyVector = FALSE)
  .local_espn(404L, "{}", route = serve("401874417", "scheduled"))
  meta <- suppressMessages(.espn_pbp_game_meta(401874417))
  expect_identical(c(meta$home_final_score, meta$away_final_score), c(NA_real_, NA_real_))
  expect_identical(meta$season, 2026L)
  expect_identical(.espn_core_score(event[["competitions"]][[1]][["competitors"]][[1]][["score"]]), 0)
  expect_identical(.espn_core_score(NULL), NA_real_)

  # a status or score that cannot be read leaves the score unknown
  .local_espn(404L, "{}")
  expect_identical(.espn_core_score(list(`$ref` = "https://sports.core.api.espn.com/x/score")), NA_real_)
})

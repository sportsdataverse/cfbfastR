# Offline: the fox_cfb_*() and yahoo_cfb_*() wrappers raise a
# `cfbfastR_http_error` (with `status`) on a 4xx/5xx instead of returning an
# empty frame, and still return an empty frame for an empty payload.

.fox_calls <- list(
  fox_cfb_pbp = function() fox_cfb_pbp("1"),
  fox_cfb_team_roster = function() fox_cfb_team_roster("1"),
  fox_cfb_boxscore = function() fox_cfb_boxscore("1"),
  fox_cfb_standings = function() fox_cfb_standings("1"),
  fox_cfb_team_stats = function() fox_cfb_team_stats("1"),
  fox_cfb_team_gamelog = function() fox_cfb_team_gamelog("1"),
  fox_cfb_league_leaders = function() fox_cfb_league_leaders("passing"),
  fox_cfb_odds = function() fox_cfb_odds("1")
)
.yahoo_calls <- list(
  yahoo_cfb_player_season_stats = function() yahoo_cfb_player_season_stats(2024),
  yahoo_cfb_team_season_stats = function() yahoo_cfb_team_season_stats(2024),
  yahoo_cfb_player_season_stats_legacy = function() yahoo_cfb_player_season_stats_legacy(2024),
  yahoo_cfb_team_season_stats_legacy = function() yahoo_cfb_team_season_stats_legacy(2024),
  yahoo_cfb_scoreboard = function() yahoo_cfb_scoreboard(2024, 1),
  yahoo_cfb_boxscore = function() yahoo_cfb_boxscore("ncaaf.g.1")
)

.local_status <- function(status, body = "{}", env = parent.frame()) {
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = status, url = req$url,
                    headers = list(`Content-Type` = "application/json"),
                    body = charToRaw(body))
  }, env = env)
}

test_that("a 404 or 500 raises a cfbfastR_http_error naming the wrapper", {
  for (status in c(404L, 500L)) {
    .local_status(status)
    for (fn in names(c(.fox_calls, .yahoo_calls))) {
      call <- c(.fox_calls, .yahoo_calls)[[fn]]
      e <- expect_error(call(), class = "cfbfastR_http_error", info = fn)
      expect_s3_class(e, "cfbfastR_error")
      expect_identical(e$status, status, info = fn)
      expect_match(conditionMessage(e), fn, fixed = TRUE, info = fn)
      expect_s3_class(e$parent, paste0("httr2_http_", status))
    }
  }
})

test_that("a failed scoreboardGame call raises: HTTP errors keep class and status", {
  # leagueGameIdsByDate answers; only scoreboardGame fails, so this goes
  # through the inner no-data handler in yahoo_cfb_scoreboard().
  ids <- readBin(test_path("fixtures", "yahoo", "shangrila_league_game_ids_by_date_ncaaf_2025_w5.json"),
                 "raw", n = 1e6)
  for (status in c(404L, 500L)) {
    httr2::local_mocked_responses(function(req) {
      ok <- grepl("leagueGameIdsByDate", req$url, fixed = TRUE)
      httr2::response(if (ok) 200L else status, url = req$url,
                      headers = list(`Content-Type` = "application/json"),
                      body = if (ok) ids else charToRaw("{}"))
    })
    e <- expect_error(yahoo_cfb_scoreboard(2025, 5), class = "cfbfastR_http_error")
    expect_identical(e$status, status)
    expect_s3_class(e$parent, paste0("httr2_http_", status))
  }
  # a 204 or an empty 200 for listed games is a failed fetch, not an empty week
  for (status in c(204L, 200L)) {
    httr2::local_mocked_responses(function(req) {
      ok <- grepl("leagueGameIdsByDate", req$url, fixed = TRUE)
      httr2::response(if (ok) 200L else status, url = req$url,
                      headers = list(`Content-Type` = "application/json"),
                      body = if (ok) ids else raw())
    })
    e <- expect_error(yahoo_cfb_scoreboard(2025, 5), class = "cfbfastR_error")
    expect_false(inherits(e, "cfbfastR_no_data"))
    expect_false(inherits(e, "cfbfastR_http_error"))
  }
})

test_that("a real empty payload reaches the parser and is an empty frame", {
  # Live shapes (2026-12-05): Fox's answer for an event with no odds market,
  # Yahoo shangrila's for a season it has no stats for. Both get past
  # .cfbd_check_empty(), so each wrapper's own parser must cope.
  bodies <- c(
    `api.foxsports.com` = '{"sectionList":[]}',
    `graphite-secure.sports.yahoo.com` = '{"data":{"leagues":[{"footballStats":[]}]},"extensions":{}}'
  )
  httr2::local_mocked_responses(function(req) {
    httr2::response(200L, url = req$url,
                    headers = list(`Content-Type` = "application/json"),
                    body = charToRaw(bodies[[httr2::url_parse(req$url)$hostname]]))
  })
  # The scoreboard and box score signal no data for an empty week or game
  # themselves; test-yahoo_cfb.R covers them.
  quiet <- setdiff(names(c(.fox_calls, .yahoo_calls)), c("yahoo_cfb_scoreboard", "yahoo_cfb_boxscore"))
  for (fn in quiet) {
    expect_no_message(out <- c(.fox_calls, .yahoo_calls)[[fn]](), message = "no data")
    expect_s3_class(out, "cfbfastR_data")
    expect_equal(nrow(out), 0L, info = fn)
  }
})

test_that("a 204 or an empty body is no data: a message and an empty frame", {
  for (status in c(204L, 200L)) {
    .local_status(status, "")
    expect_message(out <- fox_cfb_pbp("1"), "no data")
    expect_equal(nrow(out), 0L)
    expect_message(out <- yahoo_cfb_player_season_stats(2024), "no data")
    expect_equal(nrow(out), 0L)
    expect_message(expect_null(yahoo_cfb_boxscore("ncaaf.g.1")), "no data")
  }
})

test_that("a 200 that is not JSON raises a cfbfastR_error without an HTTP class", {
  .local_status(200L, "<html>maintenance</html>")
  for (fn in names(c(.fox_calls, .yahoo_calls))) {
    e <- expect_error(c(.fox_calls, .yahoo_calls)[[fn]](), class = "cfbfastR_error", info = fn)
    expect_false(inherits(e, "cfbfastR_http_error"), info = fn)
  }
})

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

test_that("an empty payload is an empty frame, not an error", {
  .local_status(200L, "{}")
  for (fn in setdiff(names(c(.fox_calls, .yahoo_calls)), "yahoo_cfb_boxscore")) {
    out <- expect_no_error(c(.fox_calls, .yahoo_calls)[[fn]]())
    expect_s3_class(out, "data.frame")
    expect_equal(nrow(out), 0L, info = fn)
  }
  expect_length(yahoo_cfb_boxscore("ncaaf.g.1"), 0L)
})

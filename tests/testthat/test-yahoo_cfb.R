.yahoo_fixture <- function(f) {
  jsonlite::fromJSON(test_path("fixtures", "yahoo", f),
                     simplifyDataFrame = FALSE, simplifyVector = FALSE, simplifyMatrix = FALSE)
}

test_that("yahoo_cfb_scoreboard lists the week's ids, then flattens scoreboardGame", {
  # Real shangrila payloads (fixtures/yahoo/README.md): 2025 week 5, 3 games.
  seen <- list()
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    seen[[path]] <<- query
    switch(path,
      leagueGameIdsByDate = .yahoo_fixture("shangrila_league_game_ids_by_date_ncaaf_2025_w5.json"),
      scoreboardGame = .yahoo_fixture("shangrila_scoreboard_game_ncaaf_2025_w5.json"),
      stop("unexpected path ", path))
  })
  out <- yahoo_cfb_scoreboard(season = 2025, week = 5)
  expect_s3_class(out, "cfbfastR_data")
  expect_equal(nrow(out), 3L)
  expect_equal(seen$leagueGameIdsByDate[c("leagues", "season", "week")],
               list(leagues = "ncaaf", season = 2025, week = 5))
  expect_equal(seen$scoreboardGame$gameId,
               "ncaaf.g.202509250099,ncaaf.g.202509260008,ncaaf.g.202509260058")
  expect_in(c("game_id", "home_team", "away_team", "home_score", "away_score",
              "season", "week", "status", "venue"), colnames(out))
  fsu <- out[out$game_id == "ncaaf.g.202509260008", ]
  expect_equal(fsu$away_team, "Florida State Seminoles")
  expect_equal(fsu$away_score, 38L)
  expect_equal(fsu$home_team, "Virginia Cavaliers")
  expect_equal(fsu$home_score, 46L)
  expect_equal(fsu$venue, "Scott Stadium")
  expect_equal(unique(out$week), 5L)
})

test_that("yahoo_cfb_scoreboard chunks the id list and treats an empty week as no data", {
  ids <- sprintf("ncaaf.g.%03d", 1:151)
  calls <- 0L
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(list(data = list(leagues = list(list(games = lapply(ids, function(i) list(gameId = i)))))))
    }
    calls <<- calls + 1L
    got <- strsplit(query$gameId, ",")[[1]]
    list(data = list(games = lapply(got, function(i) list(gameId = i))))
  })
  out <- yahoo_cfb_scoreboard(season = 2025, week = 5)
  expect_equal(calls, 2L)
  expect_equal(out$game_id, ids)

  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    list(data = list(leagues = list(list(games = list()))))
  })
  expect_message(out <- yahoo_cfb_scoreboard(season = 2024, week = 30), "no games for 2024 week 30")
  expect_equal(nrow(out), 0L)
})

test_that("yahoo_cfb_scoreboard raises when scoreboardGame drops every listed game", {
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(.yahoo_fixture("shangrila_league_game_ids_by_date_ncaaf_2025_w5.json"))
    }
    list(data = list(games = list()))
  })
  expect_error(yahoo_cfb_scoreboard(season = 2025, week = 5), class = "cfbfastR_error")
})

test_that("yahoo_cfb_boxscore returns the playbookBoxscore payload; an unknown id is no data", {
  box <- .yahoo_fixture("shangrila_playbook_boxscore_ncaaf.json")
  seen <- NULL
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    seen <<- c(path = path, query)
    box
  })
  out <- yahoo_cfb_boxscore("ncaaf.g.202509270116")
  expect_identical(out, box)
  expect_equal(seen[["path"]], "playbookBoxscore")
  expect_equal(seen[["gameId"]], "ncaaf.g.202509270116")
  expect_equal(seen[["isFootball"]], "true")

  # Yahoo answers an unknown id with 200, the lookup tables and no game.
  box$data$games <- list()
  expect_message(out <- yahoo_cfb_boxscore("ncaaf.g.999"), "no box score for game ncaaf.g.999")
  expect_null(out)
})

test_that("legacy wrappers validate category and flatten leaders", {
  testthat::skip_on_cran()
  fake <- list(data = list(leagues = list(list(leaders = list(
    list(player = list(playerId = "ncaaf.p.9", displayName = "RB Nine",
                       team = list(displayName = "Team C", abbreviation = "TC")),
         stats = list(list(statId = "RUSHING_YARDS", value = "1500"))))))))
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) fake)
  out <- yahoo_cfb_player_season_stats_legacy(season = 2024, category = "Rushing",
                                              sort_stat = "RUSHING_YARDS")
  expect_equal(out$rushing_yards[1], "1500")
  expect_equal(out$category[1], "Rushing")
  expect_error(
    yahoo_cfb_player_season_stats_legacy(season = 2024, category = "Bogus", sort_stat = "X"),
    "category"
  )
})

test_that("yahoo_cfb_player_season_stats flattens modern payload + is self-describing", {
  testthat::skip_on_cran()
  fake <- list(data = list(leagues = list(list(footballStats = list(
    list(player = list(playerId = "ncaaf.p.1", displayName = "QB One",
                       team = list(displayName = "Team A", abbreviation = "TA")),
         stats = list(list(statId = "PASSING_YARDS", value = "4000"))))))))
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) fake)
  out <- yahoo_cfb_player_season_stats(season = 2024)
  expect_s3_class(out, "data.frame")
  expect_true(all(c("player_id", "display_name", "team", "passing_yards", "season") %in% colnames(out)))
  expect_equal(out$season[1], 2024)
})

test_that(".yahoo_modern_rows pivots stats wide with entity columns", {
  testthat::skip_on_cran()
  payload <- list(data = list(leagues = list(list(footballStats = list(
    list(
      player = list(playerId = "ncaaf.p.1", displayName = "QB One",
                    team = list(displayName = "Team A", abbreviation = "TA")),
      stats = list(list(statId = "PASSING_YARDS", value = "4000"),
                   list(statId = "PASSING_TOUCHDOWNS", value = "40"))
    )
  )))))
  rows <- cfbfastR:::.yahoo_modern_rows(payload, "footballStats")
  expect_equal(length(rows), 1)
  expect_equal(rows[[1]][["player_id"]], "ncaaf.p.1")
  expect_equal(rows[[1]][["display_name"]], "QB One")
  expect_equal(rows[[1]][["team"]], "Team A")
  expect_equal(rows[[1]][["passing_yards"]], "4000")
  expect_equal(rows[[1]][["passing_touchdowns"]], "40")
})

test_that("yahoo_cfb_team_season_stats flattens modern team payload + is self-describing", {
  testthat::skip_on_cran()
  fake <- list(data = list(leagues = list(list(footballStats = list(
    list(team = list(displayName = "Team A", abbreviation = "TA"),
         stats = list(list(statId = "PASSING_YARDS", value = "4000"))))))))
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) fake)
  out <- yahoo_cfb_team_season_stats(season = 2024)
  expect_s3_class(out, "data.frame")
  expect_true(all(c("team", "team_abbreviation", "passing_yards", "season") %in% colnames(out)))
  expect_equal(out$team[1], "Team A")
  expect_equal(out$team_abbreviation[1], "TA")
  expect_equal(out$season[1], 2024)
})

test_that("yahoo_cfb_team_season_stats_legacy validates category and flattens team leaders", {
  testthat::skip_on_cran()
  fake <- list(data = list(leagues = list(list(leaders = list(
    list(team = list(displayName = "Team B", abbreviation = "TB"),
         stats = list(list(statId = "RUSHING_YARDS", value = "2000"))))))))
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) fake)
  out <- yahoo_cfb_team_season_stats_legacy(season = 2024, category = "Rushing",
                                            sort_stat = "RUSHING_YARDS")
  expect_s3_class(out, "data.frame")
  expect_true(all(c("team", "team_abbreviation", "rushing_yards", "season", "category") %in% colnames(out)))
  expect_equal(out$team[1], "Team B")
  expect_equal(out$team_abbreviation[1], "TB")
  expect_equal(out$category[1], "Rushing")
  expect_error(
    yahoo_cfb_team_season_stats_legacy(season = 2024, category = "Bogus", sort_stat = "X"),
    "category"
  )
})

test_that(".yahoo_entity_cols returns empty list for NULL entity", {
  testthat::skip_on_cran()
  row_no_player_no_team <- list()
  result <- cfbfastR:::.yahoo_entity_cols(row_no_player_no_team)
  expect_equal(result, list())
})

test_that("LIVE: yahoo_cfb_player_season_stats returns rows", {
  skip_on_cran()
  skip_on_ci()
  if (Sys.getenv("YAHOO_TESTS") != "1") skip("set YAHOO_TESTS=1 to run live Yahoo tests")
  x <- yahoo_cfb_player_season_stats(season = 2024)
  if (!is.data.frame(x) || nrow(x) == 0) skip("No rows returned at test time")
  core <- c("player_id", "display_name", "team", "season")
  expect_in(sort(core), sort(colnames(x)))   # subset direction: Yahoo adds columns
  expect_s3_class(x, "data.frame")
  Sys.sleep(2)
})

test_that(".clean_name() matches janitor::make_clean_names() one string at a time", {
  ids <- c("RUSHING_YARDS", "sackedBy", "FIELD_GOALS_40_TO_49", "passDefender",
           "RUSHING_YARDS", "x", "", "Yds/Att", "1st downs")
  expect_identical(
    vapply(ids, cfbfastR:::.clean_name, character(1), USE.NAMES = FALSE),
    vapply(ids, janitor::make_clean_names, character(1), USE.NAMES = FALSE)
  )
  expect_identical(cfbfastR:::.espn_cfb_snake(NA_character_), NA_character_)
  expect_identical(cfbfastR:::.espn_cfb_snake("sackedBy"), "sacked_by")
})

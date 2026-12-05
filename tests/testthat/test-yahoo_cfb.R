.yahoo_scoreboard_cols <- c(
  "game_id", "display_name", "start_time", "start_date", "status", "status_display_name",
  "season", "season_phase", "week", "home_team_id", "home_team", "home_abbreviation",
  "home_score", "away_team_id", "away_team", "away_abbreviation", "away_score",
  "winning_team_id", "display_result", "venue"
)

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
  out <- yahoo_cfb_scoreboard(season = 2025, week = 5, count = 10)
  expect_s3_class(out, "cfbfastR_data")
  expect_equal(nrow(out), 3L)
  # count is ignored: it never reaches the query
  expect_equal(seen$leagueGameIdsByDate,
               list(leagues = "ncaaf", season = 2025, week = 5))
  expect_equal(seen$scoreboardGame$gameId,
               "ncaaf.g.202509250099,ncaaf.g.202509260008,ncaaf.g.202509260058")
  # sportsdataverse-py's _SCOREBOARD_SCHEMA, in order
  expect_named(out, .yahoo_scoreboard_cols)
  for (col in c("season", "week", "home_score", "away_score")) expect_type(out[[col]], "integer")
  for (col in setdiff(.yahoo_scoreboard_cols, c("season", "week", "home_score", "away_score"))) {
    expect_type(out[[col]], "character")
  }
  expect_identical(out$game_id, c("ncaaf.g.202509250099", "ncaaf.g.202509260008", "ncaaf.g.202509260058"))
  expect_identical(out$away_team, c("Army Black Knights", "Florida State Seminoles", "TCU Horned Frogs"))
  expect_identical(out$away_score, c(6L, 38L, 24L))
  expect_identical(out$home_team, c("East Carolina Pirates", "Virginia Cavaliers", "Arizona State Sun Devils"))
  expect_identical(out$home_score, c(28L, 46L, 27L))
  expect_identical(out$venue, c("Bagwell Field at Dowdy-Ficklen Stadium", "Scott Stadium", "Mountain America Stadium"))
  expect_identical(unique(out$week), 5L)
  expect_identical(unique(out$season), 2025L)
})

test_that("yahoo_cfb_scoreboard keeps pregame and TBD games with typed NAs", {
  # Real 2026 week-15 capture: Navy @ Army before kickoff, and an unscheduled
  # postseason slot with no teams, scores or venue.
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    switch(path,
      leagueGameIdsByDate = .yahoo_fixture("shangrila_league_game_ids_by_date_ncaaf_2026_w15_pregame.json"),
      scoreboardGame = .yahoo_fixture("shangrila_scoreboard_game_ncaaf_2026_w15_pregame.json"))
  })
  out <- yahoo_cfb_scoreboard(season = 2026, week = 15)
  expect_named(out, .yahoo_scoreboard_cols)
  expect_identical(out$game_id, c("ncaaf.g.202612120097", "ncaaf.g.202612129900"))
  expect_identical(out$away_team, c("Navy Midshipmen", "TBD TBD"))
  expect_identical(out$home_team, c("Army Black Knights", "TBD TBD"))
  expect_identical(out$status, c("PREGAME", "PREGAME"))
  expect_identical(out$home_score, c(NA_integer_, NA_integer_))
  expect_identical(out$away_score, c(NA_integer_, NA_integer_))
  expect_identical(out$winning_team_id, c(NA_character_, NA_character_))
  expect_identical(out$venue, c("MetLife Stadium", NA_character_))
  expect_identical(out$home_team_id[2], "ncaaf.t.0")
})

test_that("yahoo_cfb_scoreboard row builder sets types and name fallbacks", {
  row <- cfbfastR:::.yahoo_scoreboard_row(list(
    gameId = "g", homeScore = "24", awayScore = 17.0, season = "2025", week = 3,
    homeTeam = list(fullName = "", displayName = "Home"), awayTeam = list(fullName = "Away FC"),
    venue = list(displayName = list("odd"))
  ))
  expect_identical(row$home_score, 24L)
  expect_identical(row$away_score, 17L)
  expect_identical(row$season, 2025L)
  expect_identical(row$home_team, "Home")
  expect_identical(row$away_team, "Away FC")
  expect_identical(row$venue, NA_character_)
  expect_named(row, .yahoo_scoreboard_cols)
})

test_that("yahoo_cfb_scoreboard chunks the id list and treats an empty week as no data", {
  ids <- sprintf("ncaaf.g.%03d", 1:151)
  sizes <- integer()
  queries <- character()
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      # an empty id is dropped, as sdv-py's `if g.get("gameId")` does
      return(list(data = list(leagues = list(list(games = c(
        lapply(ids, function(i) list(gameId = i)), list(list(gameId = ""))))))))
    }
    queries <<- c(queries, query$gameId)
    got <- strsplit(query$gameId, ",")[[1]]
    sizes <<- c(sizes, length(got))
    list(data = list(games = lapply(got, function(i) list(gameId = i))))
  })
  out <- yahoo_cfb_scoreboard(season = 2025, week = 5)
  expect_identical(sizes, c(150L, 1L))
  expect_identical(queries[2], "ncaaf.g.151")
  expect_equal(out$game_id, ids)

  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    list(data = list(leagues = list(list(games = list()))))
  })
  expect_message(out <- yahoo_cfb_scoreboard(season = 2024, week = 30), "no games for 2024 week 30")
  expect_equal(nrow(out), 0L)
  # same schema as a real week, so it binds with one
  expect_s3_class(out, "cfbfastR_data")
  expect_identical(names(out), .yahoo_scoreboard_cols)
  expect_type(out$season, "integer")
  expect_type(out$home_score, "integer")
})

test_that("yahoo_cfb_scoreboard warns when scoreboardGame returns only some listed games", {
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(list(data = list(leagues = list(list(games = lapply(c("ncaaf.g.1", "ncaaf.g.2", "ncaaf.g.3"),
                                                                    function(i) list(gameId = i)))))))
    }
    list(data = list(games = list(list(gameId = "ncaaf.g.2"))))
  })
  expect_warning(out <- yahoo_cfb_scoreboard(2025, 5), "1 of 3 listed games; missing: ncaaf.g.1, ncaaf.g.3",
                 class = "cfbfastR_warning")
  expect_equal(out$game_id, "ncaaf.g.2")
})

test_that("yahoo_cfb_scoreboard keeps only requested games, once, and counts a repeated listing once", {
  listed <- c("a", "a", "b", "c", "d", "e")  # "a" listed twice
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(list(data = list(leagues = list(list(games = lapply(listed, function(i) list(gameId = i)))))))
    }
    # a duplicate, a null id and an unrequested id alongside one real game
    list(data = list(games = list(list(gameId = "a"), list(gameId = "a"), list(gameId = NULL),
                                  list(gameId = "zzz"))))
  })
  expect_warning(out <- yahoo_cfb_scoreboard(2025, 5),
                 "1 of 5 listed games; missing: b, c, d \\(\\+1 more\\)", class = "cfbfastR_warning")
  expect_equal(out$game_id, "a")

  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(list(data = list(leagues = list(list(games = list(list(gameId = "a")))))))
    }
    list(data = list(games = list(list(gameId = "zzz"))))  # only junk came back
  })
  e <- expect_error(yahoo_cfb_scoreboard(2025, 5), class = "cfbfastR_error")
  expect_match(conditionMessage(e$parent), "none of the 1 listed game (a)", fixed = TRUE)
})

test_that("yahoo_cfb_scoreboard raises when one chunk of several comes back empty", {
  ids <- sprintf("ncaaf.g.%03d", 1:151)
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(list(data = list(leagues = list(list(games = lapply(ids, function(i) list(gameId = i)))))))
    }
    got <- strsplit(query$gameId, ",")[[1]]
    if (length(got) == 1L) return(list(data = list(games = list())))
    list(data = list(games = lapply(got, function(i) list(gameId = i))))
  })
  e <- expect_error(yahoo_cfb_scoreboard(2025, 5), class = "cfbfastR_error")
  expect_match(conditionMessage(e$parent), "none of the 1 listed game")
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

test_that("yahoo_cfb_scoreboard raises when scoreboardGame answers no data for listed games", {
  testthat::local_mocked_bindings(.yahoo_get = function(base, path, query = list()) {
    if (path == "leagueGameIdsByDate") {
      return(.yahoo_fixture("shangrila_league_game_ids_by_date_ncaaf_2025_w5.json"))
    }
    .cfbd_abort_no_data() # what .yahoo_get() raises on a 204 or an empty body
  })
  e <- expect_error(yahoo_cfb_scoreboard(season = 2025, week = 5), class = "cfbfastR_error")
  expect_false(inherits(e, "cfbfastR_no_data"))
  expect_match(conditionMessage(e$parent), "no body for 3 listed games")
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

test_that("yahoo_cfb_player_season_stats stops before any request unless qualified = FALSE", {
  called <- FALSE
  testthat::local_mocked_bindings(.yahoo_get = function(...) { called <<- TRUE; list() })
  for (q in list(TRUE, NA, "TRUE", 1, c(TRUE, FALSE))) {
    expect_error(yahoo_cfb_player_season_stats(2024, qualified = q), "must be", info = format(q))
  }
  expect_false(called)
})

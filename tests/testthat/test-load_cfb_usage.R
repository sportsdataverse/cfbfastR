# ESPN college football injury and usage release loaders. The offline tests mock
# the release read (real sdv-py slices, see fixtures/parity/README.md); the live
# test reads each tag's first published season and 2024.

# The unmocked reader, captured before any test mocks it (mocks stack within a test).
real_parquet_from_url <- parquet_from_url

fixture_url <- function(name) {
  paste0("file:///", normalizePath(test_path("fixtures", "parity", name), winslash = "/"))
}

# Serve fixtures/parity/<stem>_<season>_slice.parquet for a ..._<season>.parquet URL.
serve_slices <- function(stem, edit = function(df, season) df, env = parent.frame()) {
  local_mocked_bindings(parquet_from_url = function(url) {
    season <- sub(".*_(\\d{4})\\.parquet$", "\\1", url)
    edit(real_parquet_from_url(fixture_url(paste0(stem, "_", season, "_slice.parquet"))), season)
  }, .env = env)
}

split_cols <- c("rush_epa", "target_epa", "epa_per_rush", "epa_per_target")

test_that("each loader reads its tag's files and enforces the published season floor", {
  urls <- character()
  local_mocked_bindings(parquet_from_url = function(url) {
    urls <<- c(urls, url)
    data.table::data.table(season = 1L)
  })
  floors <- c(load_cfb_injuries = 2026, load_cfb_usage_players = 2004,
              load_cfb_usage_position_groups = 2014, load_cfb_usage_tackles = 2014,
              load_cfb_usage_position_group_tackles = 2014, load_cfb_usage_teams = 2004,
              load_cfb_usage_drive_scripting = 2004, load_cfb_usage_st_kickers = 2004,
              load_cfb_usage_st_punters = 2004, load_cfb_usage_st_returners = 2004,
              load_cfb_usage_st_blocks = 2008, load_cfb_usage_st_team = 2004)
  for (fn in names(floors)) {
    stem <- sub("^load_cfb_", "", fn)
    urls <- character()
    expect_s3_class(get(fn)(floors[[fn]]), "cfbfastR_data")
    expect_equal(urls, paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                              "espn_cfb_", stem, "/", stem, "_", floors[[fn]], ".parquet"))
    expect_error(get(fn)(floors[[fn]] - 1))
    expect_error(get(fn)(most_recent_cfb_season() + 1))
    urls <- character()
    get(fn)(TRUE)
    expect_equal(basename(urls), paste0(stem, "_", floors[[fn]]:most_recent_cfb_season(), ".parquet"))
  }
})

test_that("a pre-split usage_players season alone still has the split columns, NA and double", {
  skip_if_not_installed("arrow")
  serve_slices("usage_players")
  out <- load_cfb_usage_players(2026)
  expect_equal(nrow(out), 3L)
  for (col in split_cols) {
    expect_type(out[[col]], "double")
    expect_true(all(is.na(out[[col]])))
  }
  expect_named(out, names(.load_cfb_usage_players_cols))
})

test_that("a mixed usage_players load keeps the documented order whichever season comes first", {
  skip_if_not_installed("arrow")
  serve_slices("usage_players")
  for (seasons in list(c(2025, 2026), c(2026, 2025))) {
    out <- load_cfb_usage_players(seasons)
    expect_named(out, names(.load_cfb_usage_players_cols))
    expect_true(all(is.na(out$target_epa[out$season == 2026])))
    # 2025's values pass through untouched: Germie Bernard's 102 targets, 42.46 target EPA
    bernard <- out[out$season == 2025 & out$player_name == "Germie Bernard", ]
    expect_equal(bernard$targets, 102L)
    expect_equal(bernard$target_epa, 42.462035, tolerance = 1e-6)
    expect_equal(bernard$epa_per_target, 42.462035 / 102, tolerance = 1e-6)
  }
})

test_that("usage_position_groups gets the same split", {
  skip_if_not_installed("arrow")
  serve_slices("usage_position_groups")
  out <- load_cfb_usage_position_groups(c(2026, 2025))
  expect_named(out, names(.load_cfb_usage_position_groups_cols))
  expect_true(all(is.na(out$rush_epa[out$season == 2026])))
  expect_false(anyNA(out$rush_epa[out$season == 2025]))
})

test_that("files built before aDOT, the red-zone shares and the team touches get them as NA", {
  skip_if_not_installed("arrow")
  late <- .load_cfb_usage_players_cols[c("air_yards", "air_yards_targets", "adot", "team_rz_touches",
                                         "team_rz_targets", "rz_touch_share", "rz_target_share")]
  serve_slices("usage_players")
  out <- load_cfb_usage_players(2025)
  expect_identical(vapply(out[names(late)], typeof, ""), late)
  expect_true(all(is.na(unlist(out[names(late)]))))

  # a team row and a 2004 kicker row without the columns their files can lack
  row_without <- function(fn, drop) {
    cols <- .cfb_espn_cols[[fn]]
    data.table::as.data.table(lapply(cols[setdiff(names(cols), drop)], function(t) as(1, t)))
  }
  touches <- c("touches", "rz_touches", "so_touches")
  local_mocked_bindings(parquet_from_url = function(url) row_without("load_cfb_usage_teams", touches))
  out <- load_cfb_usage_teams(2013)
  expect_named(out, names(.cfb_espn_cols$load_cfb_usage_teams))
  expect_identical(unlist(out[touches], use.names = FALSE), rep(NA_integer_, 3))

  kickoffs <- c("kickoff_onside", "kickoff_out_of_bounds", "kickoff_return_tds_allowed", "kickoff_epa")
  local_mocked_bindings(parquet_from_url = function(url) row_without("load_cfb_usage_st_kickers", kickoffs))
  out <- load_cfb_usage_st_kickers(2004)
  expect_named(out, names(.cfb_espn_cols$load_cfb_usage_st_kickers))
  expect_true(all(is.na(unlist(out[kickoffs]))))
  expect_type(out$kickoff_onside, "integer")
  expect_type(out$kickoff_epa, "double")
})

test_that("the split hook types untyped columns, keeps dropped ones missing, puts extras last", {
  skip_if_not_installed("arrow")
  documented <- names(.load_cfb_usage_players_cols)

  # 2004-2013's assets store position_group as an all-null column with no type
  serve_slices("usage_players", function(df, season) {
    data.table::set(df, j = "position_group", value = NA)
    df
  })
  out <- load_cfb_usage_players(2026)
  expect_type(out$position_group, "character")

  # only the split columns are filled: a column a release drops stays missing
  serve_slices("usage_players", function(df, season) df[, !"rz_touches"])
  expect_named(load_cfb_usage_players(2026), setdiff(documented, "rz_touches"))

  serve_slices("usage_players", function(df, season) {
    if (season == "2026") data.table::set(df, j = "new_in_release", value = 1L)
    df
  })
  expect_named(load_cfb_usage_players(c(2026, 2025)), c(documented, "new_in_release"))
})

test_that("a usage_players load with no file read is the documented empty frame", {
  local_mocked_bindings(parquet_from_url = function(url) data.table::data.table())
  out <- load_cfb_usage_players(2026)
  expect_equal(nrow(out), 0L)
  expect_named(out, names(.load_cfb_usage_players_cols))
  expect_type(out$rush_epa, "double")
  expect_type(out$player_name, "character")
})

first_seasons <- c(
  load_cfb_injuries = 2026, load_cfb_usage_tackles = 2014,
  load_cfb_usage_position_group_tackles = 2014, load_cfb_usage_teams = 2004,
  load_cfb_usage_drive_scripting = 2004, load_cfb_usage_st_kickers = 2004,
  load_cfb_usage_st_punters = 2004, load_cfb_usage_st_returners = 2004,
  load_cfb_usage_st_blocks = 2008, load_cfb_usage_st_team = 2004
)

test_that("every loader returns its documented columns, typed, when no file is read", {
  expect_setequal(names(first_seasons), names(.cfb_espn_cols))
  local_mocked_bindings(parquet_from_url = function(url) data.table::data.table())
  for (fn in names(.cfb_espn_cols)) {
    out <- get(fn)(first_seasons[[fn]])
    expect_equal(nrow(out), 0L, label = fn)
    expect_named(out, names(.cfb_espn_cols[[fn]]))
    expect_identical(
      vapply(out, function(x) class(x)[1], ""),
      gsub("^double$", "numeric", .cfb_espn_cols[[fn]]),
      label = fn
    )
  }
})

test_that("columns come back in the documented order whatever order a file lists them in", {
  documented <- names(.cfb_espn_cols$load_cfb_usage_st_team)
  local_mocked_bindings(parquet_from_url = function(url) {
    df <- data.table::as.data.table(lapply(.cfb_espn_cols$load_cfb_usage_st_team, function(t) {
      if (t == "character") "x" else if (t == "integer") 1L else 1
    }))
    data.table::setcolorder(df, rev(documented))
    df
  })
  expect_named(load_cfb_usage_st_team(2013), documented)
})

test_that("load_cfb_injuries returns integer team and athlete ids, whatever the file stores", {
  skip_if_not_installed("arrow")
  local_mocked_bindings(parquet_from_url = function(url) real_parquet_from_url(fixture_url("injuries_2026_head.parquet")))
  out <- load_cfb_injuries(2026)
  expect_equal(dim(out), c(3L, 27L))
  expect_type(out$team_id, "integer")
  expect_type(out$athlete_id, "integer")
  expect_s3_class(out$as_of_date, "Date")

  local_mocked_bindings(parquet_from_url = function(url) {
    df <- real_parquet_from_url(fixture_url("injuries_2026_head.parquet"))
    data.table::set(df, j = "team_id", value = as.character(df$team_id))
    data.table::set(df, j = "athlete_id", value = as.double(df$athlete_id))
    df
  })
  as_str <- load_cfb_injuries(2026)
  expect_type(as_str$team_id, "integer")
  expect_type(as_str$athlete_id, "integer")
  expect_identical(as_str$team_id, out$team_id)
  expect_identical(as_str$athlete_id, out$athlete_id)

  # a value that is not a whole number leaves the column as stored
  local_mocked_bindings(parquet_from_url = function(url) {
    df <- real_parquet_from_url(fixture_url("injuries_2026_head.parquet"))
    data.table::set(df, j = "team_id", value = c("abc", as.character(df$team_id[-1])))
    data.table::set(df, j = "athlete_id", value = c("", as.character(df$athlete_id[-1])))
    df
  })
  odd <- load_cfb_injuries(2026)
  expect_type(odd$team_id, "character")
  expect_identical(odd$athlete_id, c(NA_integer_, out$athlete_id[-1]))
})

test_that("load_cfb_usage_players appends to a database", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("RSQLite")
  serve_slices("usage_players")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  expect_null(load_cfb_usage_players(c(2025, 2026), dbConnection = con, tablename = "usage"))
  expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM usage")$n, 6)
})

test_that("a database load writes nothing when one season's file cannot be read", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("RSQLite")
  serve_slices("usage_players", edit = function(df, season) if (season == "2026") data.table::data.table() else df)
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  expect_error(load_cfb_usage_players(c(2025, 2026), dbConnection = con, tablename = "usage"),
               "season 2026")
  expect_false(DBI::dbExistsTable(con, "usage"))
})

test_that("a default database load skips the current season while its file is unpublished", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("RSQLite")
  # 2027 is the current season but has no file yet (the read fails with a 404,
  # reported by the real .read_release_asset()); 2026 is published.
  failure <- "HTTP status was '404 Not Found'"
  local_mocked_bindings(
    most_recent_cfb_season = function() 2027,
    parquet_from_url = function(url) {
      if (grepl("_2027\\.parquet$", url)) return(fail_release_read(url, failure))
      real_parquet_from_url(fixture_url("injuries_2026_head.parquet"))
    }
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)

  suppressWarnings({
    expect_message(expect_null(load_cfb_injuries(TRUE, dbConnection = con, tablename = "inj")),
                   "Season 2027 .* not published yet")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM inj")$n, 3)

    # the default season alone: skipped, nothing appended
    expect_message(load_cfb_injuries(dbConnection = con, tablename = "inj"), "Season 2027")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM inj")$n, 3)
    # ... and no empty table is created when that skipped season was all there was
    expect_message(load_cfb_injuries(dbConnection = con, tablename = "inj_new"), "Season 2027")
    expect_false(DBI::dbExistsTable(con, "inj_new"))

    # a season the caller named still stops the load
    expect_error(load_cfb_injuries(c(2026, 2027), dbConnection = con, tablename = "inj"), "season 2027")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM inj")$n, 3)

    # a French session translates R's text but not the quoted status
    failure <- "le statut HTTP \u00e9tait '404 Not Found'"
    expect_message(load_cfb_injuries(TRUE, dbConnection = con, tablename = "inj"), "Season 2027")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM inj")$n, 6)

    # a published current-season file that fails for another reason stops a default load too
    failure <- "Timeout was reached"
    expect_error(load_cfb_injuries(TRUE, dbConnection = con, tablename = "inj"), "season 2027")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM inj")$n, 6)
  })
})

test_that("an empty seasons vector reads no file and returns the documented empty frame", {
  local_mocked_bindings(parquet_from_url = function(url) stop("no read expected: ", url))
  out <- load_cfb_usage_teams(integer())
  expect_equal(nrow(out), 0L)
  expect_named(out, names(.cfb_espn_cols$load_cfb_usage_teams))
})

# Rows in each tag's first season and in 2024, and the column names every season
# carries: published 2026-12-14; the special-teams counts are those of the
# 2026-12-28 rebuild, which stopped listing team nicknames as players.
usage_expected <- list(
  load_cfb_injuries = list(first = 2026, n_first = 294L, n_2024 = NA,
    names = c("as_of_date", "league", "season", "team_id", "team_display_name", "injury_id", "athlete_id",
      "athlete_display_name", "athlete_short_name", "athlete_position", "athlete_position_name",
      "status", "injury_date", "type_id", "type_name", "type_abbreviation", "type_description",
      "detail_type", "detail_location", "detail_detail", "detail_side", "detail_return_date",
      "detail_fantasy_status", "short_comment", "long_comment", "source_id",
      "source_description")),
  load_cfb_usage_drive_scripting = list(first = 2004, n_first = 278L, n_2024 = 470L,
    names = c("season", "pos_team_id", "pos_team", "script", "drives", "plays", "epa", "successes",
      "yards", "points", "touchdowns", "scoring_opps", "games", "epa_per_play", "success_rate",
      "yards_per_play", "points_per_drive", "touchdown_rate", "scoring_opp_rate")),
  load_cfb_usage_players = list(first = 2004, n_first = 2282L, n_2024 = 4151L,
    names = c("season", "pos_team_id", "pos_team", "player_id", "player_name", "position_group", "rushes",
      "targets", "receptions", "touches", "opportunities", "rush_yards", "receiving_yards",
      "first_downs", "touchdowns", "fd_or_td", "explosive_plays", "successful_plays", "epa",
      "rush_epa", "target_epa", "rz_rushes", "rz_targets", "rz_touches", "rz_touchdowns",
      "so_rushes", "so_targets", "so_touches", "so_touchdowns", "third_down_opportunities",
      "third_down_conversions", "third_down_expected", "team_targets", "team_first_downs",
      "team_touches", "games", "fd_td_rate", "explosive_rate", "success_rate",
      "epa_per_opportunity", "rz_touchdown_rate", "so_touchdown_rate", "third_down_rate",
      "third_down_over_expected", "epa_per_rush", "epa_per_target", "target_share",
      "first_down_share", "touch_share",
      "air_yards", "air_yards_targets",
      "team_rz_touches", "team_rz_targets", "adot", "rz_touch_share", "rz_target_share")),
  load_cfb_usage_position_group_tackles = list(first = 2014, n_first = 1107L, n_2024 = 1420L,
    names = c("season", "def_pos_team_id", "def_pos_team", "position_group", "tackles", "assists",
      "scrimmage_tackle_points", "tackle_points", "games", "team_tackle_points",
      "team_scrimmage_tackle_points", "tackle_share")),
  load_cfb_usage_position_groups = list(first = 2014, n_first = 984L, n_2024 = 1050L,
    names = c("season", "pos_team_id", "pos_team", "position_group", "rushes", "targets", "receptions",
      "touches", "opportunities", "rush_yards", "receiving_yards", "first_downs", "touchdowns",
      "fd_or_td", "explosive_plays", "successful_plays", "epa", "rush_epa", "target_epa",
      "rz_rushes", "rz_targets", "rz_touches", "rz_touchdowns", "so_rushes", "so_targets",
      "so_touches", "so_touchdowns", "third_down_opportunities", "third_down_conversions",
      "third_down_expected", "team_targets", "team_first_downs", "team_touches", "games",
      "fd_td_rate", "explosive_rate", "success_rate", "epa_per_opportunity", "rz_touchdown_rate",
      "so_touchdown_rate", "third_down_rate", "third_down_over_expected", "epa_per_rush",
      "epa_per_target", "target_share", "first_down_share", "touch_share",
      "air_yards", "air_yards_targets",
      "team_rz_touches", "team_rz_targets", "adot", "rz_touch_share", "rz_target_share")),
  load_cfb_usage_st_blocks = list(first = 2008, n_first = 64L, n_2024 = 80L,
    names = c("season", "def_pos_team_id", "def_pos_team", "player_id", "player_name", "punt_blocks",
      "fg_blocks", "blocks", "games")),
  load_cfb_usage_st_kickers = list(first = 2004, n_first = 335L, n_2024 = 494L,
    names = c("season", "pos_team_id", "pos_team", "player_id", "player_name", "kickoffs",
      "kickoff_yards", "kickoff_touchbacks", "kickoff_onside", "kickoff_out_of_bounds",
      "kickoff_returns_allowed", "kickoff_return_yards_allowed", "kickoff_return_tds_allowed",
      "kickoff_epa", "fg_attempts", "fg_made", "fg_blocked", "fg_0_39_attempts", "fg_0_39_made",
      "fg_40_49_attempts", "fg_40_49_made", "fg_50_plus_attempts", "fg_50_plus_made", "fg_epa",
      "xp_attempts", "xp_made", "fg_long", "games", "kickoff_avg", "kickoff_touchback_rate",
      "kickoff_return_avg_allowed", "fg_pct", "xp_pct")),
  load_cfb_usage_st_punters = list(first = 2004, n_first = 235L, n_2024 = 332L,
    names = c("season", "pos_team_id", "pos_team", "player_id", "player_name", "punts", "punt_yards",
      "punt_touchbacks", "punt_inside_20", "punt_fair_catches", "punt_downed",
      "punt_out_of_bounds", "punt_blocked", "punt_returns_allowed", "punt_return_yards_allowed",
      "punt_return_tds_allowed", "punt_epa", "punt_long", "games", "punt_net_yards", "punt_avg",
      "punt_net_avg", "punt_inside_20_rate", "punt_return_avg_allowed")),
  load_cfb_usage_st_returners = list(first = 2004, n_first = 816L, n_2024 = 1082L,
    names = c("season", "pos_team_id", "pos_team", "player_id", "player_name", "kick_returns",
      "kick_return_yards", "kick_return_tds", "kick_return_epa", "punt_returns",
      "punt_return_yards", "punt_return_tds", "punt_return_epa", "kick_return_long",
      "punt_return_long", "games", "kick_return_avg", "punt_return_avg")),
  load_cfb_usage_st_team = list(first = 2004, n_first = 139L, n_2024 = 235L,
    names = c("season", "pos_team_id", "pos_team", "kickoffs", "kickoff_touchbacks",
      "kickoff_returns_allowed", "kickoff_return_yards_allowed", "kickoff_return_tds_allowed",
      "kickoff_epa", "kick_returns", "kick_return_yards", "kick_return_tds", "kick_return_epa",
      "punts", "punt_yards", "punt_touchbacks", "punts_blocked", "punt_returns_allowed",
      "punt_return_yards_allowed", "punt_return_tds_allowed", "punt_epa", "punt_returns",
      "punt_return_yards", "punt_return_tds", "punt_return_epa", "fg_attempts", "fg_made",
      "fgs_blocked", "fg_epa", "punt_blocks_by", "fg_blocks_by", "games", "punt_net_yards",
      "kickoff_touchback_rate", "kickoff_return_avg_allowed", "fg_pct", "punt_avg",
      "punt_net_avg", "punt_return_avg_allowed", "kick_return_avg", "punt_return_avg")),
  load_cfb_usage_tackles = list(first = 2014, n_first = 5831L, n_2024 = 8254L,
    names = c("season", "def_pos_team_id", "def_pos_team", "player_id", "player_name", "position_group",
      "tackles", "assists", "scrimmage_tackle_points", "tackle_points", "games",
      "team_tackle_points", "team_scrimmage_tackle_points", "tackle_share")),
  load_cfb_usage_teams = list(first = 2004, n_first = 139L, n_2024 = 235L,
    names = c("season", "pos_team_id", "pos_team", "plays", "rushes", "targets", "completions",
      "first_downs", "touchdowns", "explosive_plays", "successful_plays", "epa",
      "third_down_opportunities", "third_down_conversions", "third_down_expected", "rz_plays",
      "rz_successes", "rz_epa", "rz_touchdowns", "rz_targets", "rz_rushes", "rz_trips",
      "rz_points", "so_plays", "so_successes", "so_epa", "so_touchdowns", "so_targets",
      "so_rushes", "so_trips", "so_points", "games", "success_rate", "explosive_rate",
      "epa_per_play", "third_down_rate", "third_down_over_expected", "rz_touchdown_rate",
      "rz_points_per_trip", "rz_success_rate", "rz_epa_per_play", "so_touchdown_rate",
      "so_points_per_trip", "so_success_rate", "so_epa_per_play", "touches", "rz_touches",
      "so_touches")))

test_that("the injury and usage loaders read the published files (live)", {
  skip_on_cran()
  skip_if_offline("github.com")
  skip_if_not_installed("arrow")

  for (fn in names(usage_expected)) {
    e <- usage_expected[[fn]]
    seasons <- c(first = e$first, `2024` = if (!is.na(e$n_2024)) 2024)
    for (i in seq_along(seasons)) {
      x <- get(fn)(seasons[[i]])
      expect_s3_class(x, "cfbfastR_data")
      expect_named(x, e$names)
      n <- if (names(seasons)[i] == "first") e$n_first else e$n_2024
      # The injury file gains a snapshot a day through the season; a producer
      # rebuild can move the others a little, so allow 10%.
      lab <- paste(fn, seasons[[i]])
      if (fn == "load_cfb_injuries") {
        expect_gte(nrow(x), n)
      } else {
        expect_gte(nrow(x), floor(0.9 * n), label = lab)
        expect_lte(nrow(x), ceiling(1.1 * n), label = lab)
      }
    }
  }
  # the 2013 and 2023 st_team files list columns 22-31 in another order
  expect_named(load_cfb_usage_st_team(2013), usage_expected$load_cfb_usage_st_team$names)
})

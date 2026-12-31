# College football release loaders added after the usage family. The offline tests
# mock the release read with real rows of the published files (see
# fixtures/parity/README.md); the live test compares each loader's first, a middle
# and the last season with the file read directly.

# The unmocked reader, captured before any test mocks it (mocks stack within a test).
real_parquet_from_url <- parquet_from_url

slice_path <- function(stem, season) test_path("fixtures", "parity", paste0(stem, "_", season, "_slice.parquet"))

# Serve fixtures/parity/<stem>_<season>_slice.parquet for a ..._<season>.parquet URL.
serve_release_slices <- function(edit = function(df, season) df, env = parent.frame()) {
  local_mocked_bindings(parquet_from_url = function(url) {
    season <- sub(".*_(\\d{4})\\.parquet$", "\\1", url)
    stem <- sub("_\\d{4}\\.parquet$", "", basename(url))
    path <- normalizePath(slice_path(stem, season), winslash = "/")
    edit(real_parquet_from_url(paste0("file:///", path)), season)
  }, .env = env)
}

releases <- list(
  load_cfb_schedules_release = list(tag = "cfb_schedules", floor = 2001, ncol = 43L, slices = c(2001, 2025)),
  load_cfb_player_war = list(tag = "cfb_player_war", floor = 2004, ncol = 28L, slices = c(2013, 2026)),
  load_espn_cfb_adv_player_usage = list(tag = "espn_cfb_adv_player_usage", floor = 2004, ncol = 57L,
                                        slices = c(2012, 2022, 2026)),
  load_espn_cfb_adv_team_usage = list(tag = "espn_cfb_adv_team_usage", floor = 2004, ncol = 49L,
                                      slices = c(2004, 2026)),
  load_cfb_matchup_line = list(tag = "cfb_matchup_line", floor = 2004, ncol = 268L, slices = c(2004, 2025)),
  load_cfb_team_portal = list(tag = "cfb_team_portal", floor = 2015, ncol = 9L, slices = c(2015, 2026))
)
stem_of <- function(tag) sub("^espn_cfb_", "", tag)

r_types <- function(df) vapply(df, function(x) if (inherits(x, "Date")) "Date" else typeof(x), "")

# The R type of the named columns of a parquet file; NA for a column stored with no type.
stored_types <- function(path, columns = names(schema)) {
  schema <- arrow::open_dataset(path)$schema
  types <- vapply(columns, function(col) schema$GetFieldByName(col)$type$ToString(), "")
  known <- c(int64 = "integer", int32 = "integer", double = "double", string = "character",
             large_string = "character", bool = "logical", "date32[day]" = "Date", null = NA)
  stopifnot(all(types %in% names(known)))
  stats::setNames(unname(known[types]), columns)
}

# A loaded frame holds the file's rows: same columns, order, types and values.
# `new_columns = TRUE` accepts columns published after these docs were written
# (kept after the documented ones), so a new column does not fail the live test.
expect_matches_file <- function(out, path, documented, label, new_columns = FALSE) {
  file <- as.data.frame(arrow::read_parquet(path))
  if (new_columns) {
    expect_setequal(names(out), names(file))
    out <- as.data.frame(out)[intersect(names(out), names(documented))]
    file <- file[intersect(names(file), names(documented))]
  }
  expect_equal(names(out), names(file), label = paste(label, "names"))
  expect_equal(nrow(out), nrow(file), label = paste(label, "rows"))
  expect_identical(r_types(out), documented, label = paste(label, "types"))
  stored <- stored_types(path, names(file))
  typed <- names(stored)[!is.na(stored)]
  expect_identical(stored[typed], documented[typed], label = paste(label, "stored types"))
  same <- vapply(typed, function(col) identical(out[[col]], file[[col]]), logical(1))
  expect_equal(typed[!same], character(), label = paste(label, "columns that differ"))
  untyped <- setdiff(names(stored), typed)
  expect_true(all(vapply(untyped, function(col) all(is.na(out[[col]])), logical(1))), label = paste(label, "untyped"))
}

test_that("each loader reads its tag's files and enforces the published season floor", {
  expect_setequal(names(releases), names(.cfb_release_cols))
  urls <- character()
  local_mocked_bindings(parquet_from_url = function(url) {
    urls <<- c(urls, url)
    data.table::data.table(season = 1L)
  })
  for (fn in names(releases)) {
    r <- releases[[fn]]
    stem <- stem_of(r$tag)
    urls <- character()
    expect_s3_class(get(fn)(r$floor), "cfbfastR_data")
    expect_equal(urls, paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                              r$tag, "/", stem, "_", r$floor, ".parquet"))
    expect_error(get(fn)(r$floor - 1))
    expect_error(get(fn)(most_recent_cfb_season() + 1))
    urls <- character()
    get(fn)(TRUE)
    expect_equal(basename(urls), paste0(stem, "_", r$floor:most_recent_cfb_season(), ".parquet"))
    urls <- character()
    get(fn)()
    expect_equal(basename(urls), paste0(stem, "_", most_recent_cfb_season(), ".parquet"))
  }
})

test_that("each loader returns the published rows with the documented columns and types", {
  skip_if_not_installed("arrow")
  serve_release_slices()
  for (fn in names(releases)) {
    r <- releases[[fn]]
    expect_length(.cfb_release_cols[[fn]], r$ncol)
    for (season in r$slices) {
      expect_matches_file(get(fn)(season), slice_path(stem_of(r$tag), season), .cfb_release_cols[[fn]],
                          paste(fn, season))
    }
  }
})

test_that("seasons bind in either order, with adot and position_group typed where a file leaves them untyped", {
  skip_if_not_installed("arrow")
  # the fixtures really hold untyped columns, so the test exercises the typing
  untyped <- function(season) {
    stored <- stored_types(slice_path("adv_player_usage", season))
    names(stored)[is.na(stored)]
  }
  expect_setequal(untyped(2012), c("adot", "position_group"))
  expect_equal(untyped(2022), "adot")
  expect_length(untyped(2026), 0L)

  serve_release_slices()
  documented <- .cfb_release_cols$load_espn_cfb_adv_player_usage
  alone <- load_espn_cfb_adv_player_usage(2012)
  expect_type(alone$adot, "double")
  expect_type(alone$position_group, "character")
  for (seasons in list(c(2012, 2022, 2026), c(2026, 2022, 2012))) {
    out <- load_espn_cfb_adv_player_usage(seasons)
    expect_equal(nrow(out), 9L)
    expect_identical(r_types(out), documented)
    expect_true(all(is.na(out$adot[out$season < 2026])))
    expect_equal(out$adot[out$season == 2026], c(2, 29, 17))
    expect_equal(out$position_group[out$season == 2026], c("TE", "WR", "WR"))
  }

  for (fn in setdiff(names(releases), "load_espn_cfb_adv_player_usage")) {
    out <- get(fn)(rev(releases[[fn]]$slices))
    expect_identical(r_types(out), .cfb_release_cols[[fn]], label = fn)
  }
})

test_that("every loader returns its documented columns, typed, when no file is read", {
  local_mocked_bindings(parquet_from_url = function(url) data.table::data.table())
  for (fn in names(releases)) {
    for (seasons in list(releases[[fn]]$floor, integer())) {
      out <- get(fn)(seasons)
      expect_equal(nrow(out), 0L, label = fn)
      expect_identical(r_types(out), .cfb_release_cols[[fn]], label = fn)
    }
  }
})

test_that("the help page of each loader names every column", {
  rd_dir <- test_path("..", "..", "man")
  skip_if_not(dir.exists(rd_dir), "man/ is not beside the tests")
  # the first cell of each table row, by the section the table is in
  col_names <- function(section) {
    rows <- regmatches(section, gregexpr("(?m)^\\s*([0-9a-z_\\\\]+) \\\\tab ", section, perl = TRUE))[[1]]
    setdiff(gsub("\\\\tab|\\\\|\\s", "", rows), "col_name")
  }
  for (fn in setdiff(names(releases), "load_cfb_matchup_line")) {
    rd <- paste(readLines(file.path(rd_dir, paste0(fn, ".Rd"))), collapse = "\n")
    expect_equal(col_names(rd), names(.cfb_release_cols[[fn]]), label = fn)
  }

  rd <- paste(readLines(file.path(rd_dir, "load_cfb_matchup_line.Rd")), collapse = "\n")
  section <- function(name) sub("\n\\}\n\n?\\\\(section|examples|seealso).*", "", sub(paste0(".*\\\\section\\{", name, "\\}"), "", rd))
  value <- sub("\n\\}\n\\\\description.*", "", sub(".*\\\\value\\{", "", rd))
  team <- col_names(section("The team block"))
  form <- col_names(section("The form block"))
  sides <- c("home_off_", "home_def_", "away_off_", "away_def_")
  season_form <- setdiff(form, c("sec_per_play_mean", "sec_per_play_median"))
  expect_setequal(
    c(col_names(value), outer(c("home_", "away_"), team, paste0), outer(sides, form, paste0),
      outer(paste0("prev_", sides), season_form, paste0)),
    names(.cfb_release_cols$load_cfb_matchup_line)
  )
})

test_that("a loader names its source in the data type", {
  local_mocked_bindings(parquet_from_url = function(url) data.table::data.table(season = 2024L))
  type <- function(x) attr(x, "cfbfastR_type")
  expect_equal(type(load_cfb_schedules_release(2024)),
               "College football schedules from the SportsDataverse data repo")
  expect_equal(type(load_espn_cfb_adv_team_usage(2024)),
               "ESPN college football team usage by game from the SportsDataverse data repo")
  # the loaders that do not pass a source keep theirs
  expect_match(type(load_cfb_usage_teams(2024)), "^ESPN college football ")
})

test_that("the loaders append to a database, and write nothing but an error naming the source when a season cannot be read", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  serve_release_slices()
  for (fn in names(releases)) {
    r <- releases[[fn]]
    expect_null(get(fn)(r$slices, dbConnection = con, tablename = fn))
    rows <- sum(vapply(r$slices, function(s) nrow(arrow::read_parquet(slice_path(stem_of(r$tag), s))), 1L))
    expect_equal(DBI::dbGetQuery(con, paste0("SELECT COUNT(*) AS n FROM ", fn))$n, rows, label = fn)
  }

  serve_release_slices(edit = function(df, season) if (season == "2026") data.table::data.table() else df)
  expect_error(load_cfb_team_portal(c(2015, 2026), dbConnection = con, tablename = "portal"),
               "season 2026[[:space:]]+of[[:space:]]+the[[:space:]]+College football team transfer portal counts")
  expect_false(DBI::dbExistsTable(con, "portal"))
})

test_that("the loaders match the published files read directly (live)", {
  skip_on_cran()
  skip_if_offline("github.com")
  skip_if_not_installed("arrow")

  last <- 2026
  for (fn in names(releases)) {
    r <- releases[[fn]]
    for (season in c(r$floor, 2018, last)) {
      url <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                    r$tag, "/", stem_of(r$tag), "_", season, ".parquet")
      path <- withr::local_tempfile(fileext = ".parquet")
      utils::download.file(url, path, mode = "wb", quiet = TRUE)
      out <- get(fn)(season)
      if (!is.data.frame(out) || nrow(out) == 0) skip(paste("No rows read by", fn, "at test time"))
      expect_gt(nrow(out), 100L)
      expect_matches_file(out, path, .cfb_release_cols[[fn]], paste(fn, season), new_columns = TRUE)
    }
  }

  # 2022 publishes adot with no type, 2023 with values
  both <- load_espn_cfb_adv_player_usage(2022:2023)
  if (!is.data.frame(both) || nrow(both) == 0) skip("No rows read by load_espn_cfb_adv_player_usage at test time")
  expect_type(both$adot, "double")
  expect_true(all(is.na(both$adot[both$season == 2022])))
  expect_false(all(is.na(both$adot[both$season == 2023])))
})

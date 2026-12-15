# Every release loader with a database mode reads all its files before writing
# (.read_release_files()). The injury and usage loaders have their own tests in
# test-load_cfb_usage.R.

db_loaders <- function(with_seasons) {
  ns <- asNamespace("cfbfastR")
  fns <- grep("^load_", getNamespaceExports("cfbfastR"), value = TRUE)
  fns <- grep("^load_cfb_(injuries|usage_)", fns, value = TRUE, invert = TRUE)
  keep <- vapply(fns, function(f) {
    args <- names(formals(get(f, envir = ns)))
    "dbConnection" %in% args && ("seasons" %in% args) == with_seasons
  }, logical(1))
  sort(fns[keep])
}

# Serves one row per file; a url matching `bad` fails with the reason `warn`,
# reported as the real .read_release_asset() reports it (helper-release.R).
local_release_reads <- function(bad = "^$", warn = "Timeout was reached", env = parent.frame()) {
  read <- function(url) {
    if (grepl(bad, url)) return(fail_release_read(url, warn))
    data.table::data.table(season = 2024L, x = 1L)
  }
  local_mocked_bindings(most_recent_cfb_season = function() 2025,
                        rds_from_url = read, parquet_from_url = read, .env = env)
}

not_found <- "HTTP status was '404 Not Found'"

test_that("the guard covers every season and single-file release loader", {
  expect_gte(length(db_loaders(TRUE)), 50)
  expect_setequal(db_loaders(FALSE), c("load_cfb_groups", "load_cfb_group_seasons",
                                       "load_cfb_group_aliases", "load_cfb_team_aliases",
                                       "load_cfb_player_aliases", "load_cfb_rosters_crosswalk"))
})

test_that("a database load writes nothing when a named season's file cannot be read", {
  skip_if_not_installed("RSQLite")
  local_release_reads(bad = "2025\\.(rds|parquet)$", warn = not_found)
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  for (f in db_loaders(TRUE)) {
    fn <- getExportedValue("cfbfastR", f)
    # a named season stops the load even when its file is not published
    expect_error(suppressWarnings(fn(c(2024, 2025), dbConnection = con, tablename = "t")),
                 "season 2025", info = f)
    expect_false(DBI::dbExistsTable(con, "t"), info = f)
  }
})

test_that("a single-file database load writes nothing when its file cannot be read", {
  skip_if_not_installed("RSQLite")
  local_release_reads(bad = ".", warn = "Timeout was reached")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  for (f in db_loaders(FALSE)) {
    fn <- getExportedValue("cfbfastR", f)
    expect_error(suppressWarnings(fn(dbConnection = con, tablename = "t")), "Could not read file", info = f)
    expect_false(DBI::dbExistsTable(con, "t"), info = f)
  }
})

test_that("a default database load skips the current season while its file is unpublished", {
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  for (f in db_loaders(TRUE)) {
    fn <- getExportedValue("cfbfastR", f)
    local({
      local_release_reads(bad = "2025\\.(rds|parquet)$", warn = not_found)
      expect_message(expect_null(expect_no_warning(fn(dbConnection = con, tablename = "t"))),
                     "Season 2025 .* not published yet", info = f)
    })
    expect_false(DBI::dbExistsTable(con, "t"), info = f)
    # any other failure of the current season's file stops a default load
    local({
      local_release_reads(bad = "2025\\.(rds|parquet)$", warn = "Timeout was reached")
      expect_error(suppressWarnings(fn(dbConnection = con, tablename = "t")), "season 2025", info = f)
    })
  }

  # seasons = TRUE is a default load too: it writes every published season and
  # skips the current one
  local({
    local_release_reads(bad = "2025\\.(rds|parquet)$", warn = not_found)
    for (f in setdiff(db_loaders(TRUE), "load_cfb_team_group_seasons")) {
      fn <- getExportedValue("cfbfastR", f)
      expect_message(expect_no_warning(fn(TRUE, dbConnection = con, tablename = "s")),
                     "Season 2025 .* not published yet", info = f)
      expect_gt(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM s")$n, 0, label = f)
      DBI::dbRemoveTable(con, "s")
    }
    expect_message(load_espn_cfb_schedules(TRUE, dbConnection = con, tablename = "s"), "Season 2025")
    expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM s")$n, length(2004:2024))
  })
  # load_cfb_team_group_seasons(TRUE) reads one all-seasons file, which is never skipped
  local_release_reads(bad = ".", warn = not_found)
  expect_error(suppressWarnings(load_cfb_team_group_seasons(TRUE, dbConnection = con, tablename = "g")),
               "Could not read file")
  expect_false(DBI::dbExistsTable(con, "g"))
})

test_that("loading into memory still returns the seasons that were read", {
  local_release_reads(bad = "2025\\.(rds|parquet)$", warn = "Timeout was reached")
  expect_warning(out <- load_espn_cfb_schedules(c(2024, 2025)), "Timeout")
  expect_equal(nrow(out), 1)
})

test_that("a 404 in any session language is neither retried, written, nor warned about", {
  skip_if_not_installed("RSQLite")
  calls <- 0L
  failure <- NULL
  local_mocked_bindings(
    most_recent_cfb_season = function() 2025,
    .read_rds_url = function(url) {
      if (!endsWith(url, "_2025.rds")) return(data.frame(season = 2024L, x = 1L))
      calls <<- calls + 1L
      warning("cannot open URL '", url, "': ", failure, call. = FALSE)
      stop("cannot open the connection")
    }
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  # R's text is translated, the quoted status is not; an English UTF-8
  # session (en@quot) curls the quotes.
  for (failure in c("HTTP status was '404 Not Found'",
                    "HTTP status was \u2018404 Not Found\u2019",
                    "le statut HTTP \u00e9tait '404 Not Found'")) {
    calls <- 0L
    expect_no_warning(
      expect_message(load_cfb_pbp(TRUE, dbConnection = con, tablename = "pbp"), "Season 2025")
    )
    expect_equal(calls, 1L, info = failure)
  }
  expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM pbp")$n, 3 * length(2014:2024))
})

test_that("an empty seasons vector reads no file in either mode", {
  skip_if_not_installed("RSQLite")
  local_mocked_bindings(
    rds_from_url = function(url) stop("no read expected: ", url),
    parquet_from_url = function(url) stop("no read expected: ", url)
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  for (f in db_loaders(TRUE)) {
    fn <- getExportedValue("cfbfastR", f)
    expect_equal(nrow(fn(numeric(0))), 0L, info = f)
    expect_null(fn(numeric(0), dbConnection = con, tablename = "t"), info = f)
    expect_false(DBI::dbExistsTable(con, "t"), info = f)
  }
})

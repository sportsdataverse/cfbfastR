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

# Serves one row per file; a url matching `bad` fails, warning `warn` first.
local_release_reads <- function(bad = "^$", warn = NULL, env = parent.frame()) {
  read <- function(url) {
    if (grepl(bad, url)) {
      if (!is.null(warn)) warning("cannot open URL '", url, "': ", warn, call. = FALSE)
      return(data.table::data.table())
    }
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
      expect_message(expect_null(suppressWarnings(fn(dbConnection = con, tablename = "t"))),
                     "Season 2025 .* not published yet", info = f)
    })
    expect_false(DBI::dbExistsTable(con, "t"), info = f)
    # any other failure of the current season's file stops a default load
    local({
      local_release_reads(bad = "2025\\.(rds|parquet)$", warn = "Timeout was reached")
      expect_error(suppressWarnings(fn(dbConnection = con, tablename = "t")), "season 2025", info = f)
    })
  }

  # seasons = TRUE writes every published season and skips the current one
  local_release_reads(bad = "2025\\.(rds|parquet)$", warn = not_found)
  expect_message(suppressWarnings(load_espn_cfb_schedules(TRUE, dbConnection = con, tablename = "s")),
                 "Season 2025")
  expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM s")$n, length(2004:2024))
})

test_that("loading into memory still returns the seasons that were read", {
  local_release_reads(bad = "2025\\.(rds|parquet)$", warn = "Timeout was reached")
  expect_warning(out <- load_espn_cfb_schedules(c(2024, 2025)), "Timeout")
  expect_equal(nrow(out), 1)
})

test_that("a 404 in a non-English session is neither retried nor written", {
  skip_if_not_installed("RSQLite")
  calls <- 0L
  local_mocked_bindings(
    most_recent_cfb_season = function() 2025,
    .read_rds_url = function(url) {
      if (!endsWith(url, "_2025.rds")) return(data.frame(season = 2024L, x = 1L))
      calls <<- calls + 1L
      # R's text is translated, the quoted status is not
      warning("impossible d'ouvrir l'URL '", url, "' : le statut HTTP était '404 Not Found'",
              call. = FALSE)
      stop("impossible d'ouvrir la connexion")
    }
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)
  suppressWarnings(
    expect_message(load_cfb_pbp(TRUE, dbConnection = con, tablename = "pbp"), "Season 2025")
  )
  expect_equal(calls, 1L)
  expect_equal(DBI::dbGetQuery(con, "SELECT COUNT(*) AS n FROM pbp")$n, length(2014:2024))
})

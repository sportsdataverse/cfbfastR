#' @title
#' **Load cleaned play-by-play from the data repo**
#' @description helper that loads multiple seasons from the data repo either into memory
#' or writes it into a db using some forwarded arguments in the dots
#'
#' This is the classic cfbfastR EPA/WPA play-by-play (CFBD-sourced, 2014+).
#' Every season carries games with an FBS team in them. From 2022 on the
#' release also carries the FCS games CFBD covers -- FCS vs FCS and FCS vs
#' Division II/III -- 36-43% of 2022-2025 plays. Filter on
#' `home_team_division` / `away_team_division` (`"fbs"`, `"fcs"`, `"ii"`,
#' `"iii"`) to keep only FBS games:
#' `dplyr::filter(pbp, home_team_division == "fbs" | away_team_division == "fbs")`.
#' A few games per season have `NA` divisions.
#'
#' In the 2014-2025 files `id_play` is a double, too short for CFBD's 18-digit ids,
#' so different plays can share one. Use `game_id` with `new_id` to tell plays
#' apart. In the 2025 file, 750 games (most from week 9 on) were scored with plays
#' out of order (play 100 before play 14), so their EPA, WPA and `game_play_number`
#' are unreliable until that season is rebuilt.
#'
#' This is not the release sportsdataverse-py reads: Python's
#' `sportsdataverse.cfb.load_cfb_pbp()` reads the ESPN-derived `espn_cfb_pbp`
#' release (the one [load_espn_cfb_pbp()] reads), so the two languages' default
#' CFB pbp differ in rows, column set and column types. cfbfastR keeps the
#' CFBD-derived release as its default
#' ([cfbfastR#212](https://github.com/sportsdataverse/cfbfastR/issues/212)); to
#' match Python, use that function. From Python,
#' `sportsdataverse.cfb.load_cfb_pbp_r()` reads this
#' function's release.
#'
#' For the ESPN-derived pbp with deeper history (2004+) see [load_espn_cfb_pbp()];
#' for stats.ncaa.org pbp covering FCS and lower divisions (2013+) see
#' [load_ncaa_mfb_pbp()].
#' @param seasons A vector of 4-digit years associated with given College Football seasons.
#' @param ... Additional arguments passed to an underlying function that writes
#' the season data into a database (used by [`update_cfb_db()`][update_cfb_db])
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the play by play data table within the database
#' @return Returns a tibble with play-by-play data
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#' @seealso Issues with this data should be filed here: <https://github.com/sportsdataverse/cfbfastR-data>
#' @seealso [update_cfb_db()]
#' @source CFB Play-by-Play Data releases can be found here: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfbfastR_cfb_pbp>
#' @family loaders
#' @export
#' @examplesIf interactive()
#' # One season is about 160,000 plays and 400 MB in memory.
#' try(load_cfb_pbp(2024))
load_cfb_pbp <- function(seasons = most_recent_cfb_season(), ...,
                         dbConnection = NULL, tablename = NULL) {

  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)

  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2014:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            seasons >= 2014,
            seasons <= most_recent_cfb_season())

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/cfbfastR_cfb_pbp/play_by_play_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data","tbl_df","tbl","data.frame")
    if (is.null(attr(out,"cfbfastR_timestamp"))) {
      out <- out |>
        make_cfbfastR_data("PBP from data repo and CollegeFootballData.com",Sys.time())
    }
  }
  return(out)
}


# load games file
.cfb_games_index_url <- "https://raw.githubusercontent.com/sportsdataverse/cfbfastR-data/main/data/games_in_data_repo.csv"
load_games <- function(strict = FALSE) {
  .release_csv_from_url(.cfb_games_index_url, strict = strict)
}

#' @title
#' **Update or create a cfbfastR play-by-play database**
#' @description `update_cfb_db()` updates or creates a database with `cfbfastR`
#' play by play data of all completed games since 2014.
#'
#' @details This function creates and updates a data table with the name `tblname`
#' within a SQLite database (other drivers via `db_connection`) located in
#' `dbdir` and named `dbname`.
#' The data table combines all play by play data for every available game back
#' to the 2014 season and adds the most recent completed games as soon as they
#' are available for `cfbfastR`.
#'
#' The argument `force_rebuild` is of hybrid type. It can rebuild the play
#' by play data table either for the whole cfbfastR era (with `force_rebuild = TRUE`)
#' or just for specified seasons (e.g. `force_rebuild = c(2019, 2020)`).
#' Please note the following behavior:
#' \describe{
#'  \item{`force_rebuild = TRUE`}{: The data table with the name `tblname`
#'   will be removed completely and rebuilt from scratch. This is helpful when
#'   new columns are added during the Off-Season, and needed once for a table that
#'   stores `id_play` as a number, which rounds 18-digit ids. Ids come back exact
#'   for the seasons whose release file stores them as text.}
#'  \item{`force_rebuild = c(2019, 2020)`}{: The data table with the name `tblname`
#'  will be preserved and only rows from the 2019 and 2020 seasons will be
#'  deleted and re-added. This is intended to be used for ongoing seasons because
#'  ESPN's data provider can make changes to the underlying data during the week.}
#' }
#'
#' The parameter `db_connection` is intended for advanced users who want
#' to use other DBI drivers, such as MariaDB, Postgres or odbc. Please note that
#' the arguments `dbdir` and `dbname` are dropped in case a `db_connection`
#' is provided but the argument `tblname` will still be used to write the
#' data table into the database.
#'
#' @param dbdir Directory in which the database is or shall be located. Can also
#'   be set globally with `options(cfbfastR.dbdirectory)`.
#' @param dbname File name of an existing or desired SQLite database within `dbdir`
#' @param tblname The name of the play by play data table within the database
#' @param force_rebuild Hybrid parameter (logical or numeric) to rebuild parts
#' of or the complete play by play data table within the database (please see details for further information)
#' @param db_connection A `DBIConnection` object, as returned by
#' [DBI::dbConnect()] (please see details for further information)
#' @return Invisibly returns `NULL`. The function is called for its side effects.
#' @family loaders
#' @export
#' @examplesIf interactive()
#' # Builds every season from 2014 on, several GB, in a SQLite file.
#' try(update_cfb_db(dbdir = tempdir()))
update_cfb_db <- function(dbdir = getOption("cfbfastR.dbdirectory", default = "."),
                          dbname = "cfb_pbp_db",
                          tblname = "cfbfastR_pbp",
                          force_rebuild = FALSE,
                          db_connection = NULL) {

  rule_header("Update cfbfastR Play-by-Play Database")

  if (!is_installed("DBI") | !is_installed("purrr") ) {
    cli::cli_abort("{my_time()} | Packages {.val DBI}, {.val RSQLite} and {.val purrr} required for database communication. Please install them.")
  }

  if (any(force_rebuild == "NEW")) {
    cli::cli_abort("{my_time()} | The argument {.val 'force_rebuild = NEW'} is only for internal usage!")
  }

  if (!(is.logical(force_rebuild) | is.numeric(force_rebuild))) {
    cli::cli_abort("{my_time()} | The argument {.val 'force_rebuild'} has to be either logical or numeric!")
  }

  if (!dir.exists(dbdir) & is.null(db_connection)) {
    cli::cli_alert_danger("{my_time()} | Directory {.file {dbdir}} doesn't exist yet. Try creating...")
    dir.create(dbdir)
  }

  if (is.null(db_connection)) {
    connection <- DBI::dbConnect(RSQLite::SQLite(), glue::glue("{dbdir}/{dbname}"))
  } else {
    connection <- db_connection
  }

  # create db if it doesn't exist or user forces rebuild
  if (!DBI::dbExistsTable(connection, tblname)) {
    build_cfb_db(tblname, connection, rebuild = "NEW")
  } else if (DBI::dbExistsTable(connection, tblname) & all(force_rebuild != FALSE)) {
    build_cfb_db(tblname, connection, rebuild = force_rebuild)
  }

  # get completed games using Lee's file (thanks Lee!)
  user_message("Checking for missing completed games...", "todo")
  completed_games <- load_games() |>
    # completed games since 2014, excluding the broken games
    dplyr::filter(.data$season >= 2014) |>
    dplyr::arrange(.data$week) |>
    dplyr::select("game_id", "season")

  # function below
  missing <- get_missing_cfb_games(completed_games, connection, tblname)

  # rebuild db always because below code block is commented out
  if (length(missing) > 0) {
    seasons_to_rebuild <- completed_games |>
      dplyr::filter(.data$game_id %in% missing) |>
      dplyr::pull(.data$season) |>
      unique()
    build_cfb_db(tblname, connection, show_message = FALSE, rebuild = seasons_to_rebuild)
    missing <- get_missing_cfb_games(completed_games, connection, tblname)
    if (length(missing) > 0) {
      cli::cli_alert_info("{my_time()} | There {cli::qty(length(missing))}{?is/are} still {length(missing)} missing game{?s} because the data repo isn't ready. Please try again later.")
    }
  }

  # # if there's missing games, scrape and write to db
  # if (length(missing) > 0) {
  #   new_pbp <- build_cfbfastR_pbp(missing, rules = FALSE)
  #
  #   if (nrow(new_pbp) == 0) {
  #     user_message("Raw data of new games are not yet ready. Please try again in about 10 minutes.", "oops")
  #   } else {
  #     user_message("Appending new data to database...", "todo")
  #     DBI::dbWriteTable(connection, tblname, new_pbp, append = TRUE)
  #   }
  # }

  message_completed("Database update completed", in_builder = TRUE)
  cli::cli_alert_info("{my_time()} | Path to your db: {.file {DBI::dbGetInfo(connection)$dbname}}")
  if (is.null(db_connection)) DBI::dbDisconnect(connection)
  rule_footer("DONE")
}
# this is a helper function to build cfbfastR database from Scratch
build_cfb_db <- function(tblname = "cfbfastR_pbp", db_conn, rebuild = FALSE, show_message = TRUE) {

  # The index decides which seasons are rebuilt after the purge below, so it is
  # read strictly and before anything is dropped: a partial index would lose
  # the missing seasons from the user's table.
  games <- tryCatch(
    load_games(strict = TRUE),
    error = function(e) {
      index_url <- .cfb_games_index_url
      cli::cli_abort(c(
        "{my_time()} | Could not read the games index {.url {index_url}}.",
        "i" = "The data table {.val {tblname}} was left unchanged."
      ), call = NULL, parent = e)
    }
  )
  valid_seasons <- games |>
    dplyr::filter(.data$season >= 2014) |>
    dplyr::group_by(.data$season) |>
    dplyr::summarise() |>
    dplyr::ungroup()

  index_url <- .cfb_games_index_url
  unchanged <- c("i" = "The data table {.val {tblname}} was left unchanged.")
  if (nrow(valid_seasons) == 0L) {
    cli::cli_abort(c(
      "{my_time()} | The games index {.url {index_url}} has no seasons from 2014 onward.",
      unchanged
    ), call = NULL)
  }

  purge <- function() NULL
  if (all(rebuild == TRUE)) {
    # The table is dropped and only the index's seasons come back, so a season
    # the table holds but the index lacks would be lost.
    held <- DBI::dbGetQuery(db_conn, glue::glue_sql("SELECT DISTINCT season FROM {`tblname`}", .con = db_conn))$season
    lost <- sort(setdiff(held, valid_seasons$season))
    if (length(lost) > 0) {
      cli::cli_abort(c(
        "{my_time()} | The games index {.url {index_url}} lacks {cli::qty(length(lost))}season{?s} {lost}, which the data table holds.",
        unchanged
      ), call = NULL)
    }
    seasons <- valid_seasons |> dplyr::pull("season")
    cli::cli_ul("{my_time()} | Starting download of {length(seasons)} seasons between {min(seasons)} and {max(seasons)}...")
    purge <- function() {
      cli::cli_ul("{my_time()} | Purging the complete data table {.val {tblname}} in your connected database...")
      DBI::dbRemoveTable(db_conn, tblname)
    }
  } else if (is.numeric(rebuild) & all(rebuild %in% valid_seasons$season)) {
    seasons <- valid_seasons |> dplyr::filter(.data$season %in% rebuild) |> dplyr::pull("season")
    cli::cli_ul("{my_time()} | Starting download of the {cli::qty(length(rebuild))}season{?s} {rebuild}...")
    purge <- function() {
      if (show_message) {cli::cli_ul("{my_time()} | Purging {cli::qty(length(rebuild))}season{?s} {rebuild} from the data table {.val {tblname}} in your connected database...")}
      DBI::dbExecute(db_conn, glue::glue_sql("DELETE FROM {`tblname`} WHERE season IN ({vals*})", vals = rebuild, .con = db_conn))
    }
  } else if (all(rebuild == "NEW")) {
    cli::cli_alert_info("{my_time()} | Can't find the data table {.val {tblname}} in your database. Will load the play by play data from scratch.")
    seasons <- valid_seasons |> dplyr::pull("season")
    cli::cli_ul("{my_time()} | Starting download of {length(seasons)} season{?s} between {min(seasons)} and {max(seasons)}...")
  } else {
    seasons <- NULL
    cli::cli_alert_danger("{my_time()} | At least one invalid value passed to argument {.val force_rebuild}. Please try again with valid input.")
  }

  if (!is.null(seasons)) {
    # Every season is downloaded before anything is removed: rds_from_url()
    # turns a failed download into zero rows and a warning, and the purge
    # would then lose that season from the table.
    pbp <- load_cfb_pbp(seasons, qs = FALSE)
    failed <- sort(setdiff(seasons, pbp[["season"]]))
    if (length(failed) > 0) {
      cli::cli_abort(c(
        "{my_time()} | Could not download {cli::qty(length(failed))}season{?s} {failed}.",
        unchanged
      ), call = NULL)
    }
    if (is.numeric(rebuild) && "id_play" %in% intersect(names(pbp), DBI::dbListFields(db_conn, tblname))) {
      # no LIMIT (SQL Server has none); an empty table still answers with the column's type
      res <- DBI::dbSendQuery(db_conn, glue::glue_sql(
        "SELECT id_play FROM {`tblname`} WHERE id_play IS NOT NULL", .con = db_conn))
      held_id <- DBI::dbFetch(res, n = 1L)[["id_play"]]
      DBI::dbClearResult(res)
      # a season not yet republished holds doubles; written to a text column as they are, they read "4.01e+17"
      if (is.character(held_id) && is.numeric(pbp[["id_play"]])) {
        pbp[["id_play"]] <- ifelse(is.na(pbp[["id_play"]]), NA_character_, .id_digits(pbp[["id_play"]]))
      }
      if (is.numeric(held_id) && is.character(pbp[["id_play"]])) {
        cli::cli_warn(c(
          "{.val {tblname}} stores {.field id_play} as a number, which rounds the 18-digit ids of the seasons being written.",
          "i" = "Run {.code update_cfb_db(force_rebuild = TRUE)} once to store them exactly."
        ))
      }
    }
    # One transaction, so a failed write puts the purged rows back.
    DBI::dbWithTransaction(db_conn, {
      purge()
      DBI::dbWriteTable(db_conn, tblname, as.data.frame(pbp), append = TRUE)
    })
  }
}

# this is a helper function to check a list of completed games
# against the games that exist in a database connection
get_missing_cfb_games <- function(completed_games, dbConnection, tablename) {
  db_ids <- dplyr::tbl(dbConnection, tablename) |>
    dplyr::select("game_id") |>
    dplyr::distinct() |>
    dplyr::collect() |>
    dplyr::pull("game_id")

  need_scrape <- completed_games$game_id[!completed_games$game_id %in% db_ids]

  cli::cli_alert_info("{my_time()} | You have {length(db_ids)} games and are missing {length(need_scrape)}.")
  return(need_scrape)
}

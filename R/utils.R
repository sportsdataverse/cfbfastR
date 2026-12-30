.datatable.aware <- TRUE

# Evaluate a wrapper's body, re-raising each warning as a classed
# `cfbfastR_warning` that names the wrapper, and carry on. A
# `tryCatch(warning =)` handler would instead stop the body at the first
# warning and return the empty or half-built frame with no message.
# `expr` is a promise, so its assignments land in the caller's frame.
.cfb_with_warnings <- function(fn, expr) {
  withCallingHandlers(
    expr,
    warning = function(w) {
      if (inherits(w, "cfbfastR_warning")) return() # already named by an inner wrapper
      msg <- conditionMessage(w)
      # keep the original classes, so suppressWarnings(classes = <original>) still matches
      orig <- setdiff(class(w), c("simpleWarning", "warning", "condition"))
      cli::cli_warn(c("!" = "{fn}(): {msg}"), class = c("cfbfastR_warning", orig), call = NULL)
      invokeRestart("muffleWarning")
    }
  )
}

# 204 is "no data for this query"; any other status but 200 is a failure. Both
# raise classed conditions so `.cfb_handle_error()` can tell them apart. Shared
# by the CFBD and ESPN wrappers, so the wording names no provider.
#' @keywords internal
#' @importFrom httr2 resp_status resp_status_desc
#'
check_status <- function(res) {

    x <- httr2::resp_status(res)

    if (x == 204L) {
      .cfbd_abort_no_data("no data returned for this query (HTTP 204).", status = x)
    }
    if (x != 200L) {
      desc <- tryCatch(
        httr2::resp_status_desc(res),
        error = function(e) ""
      )
      if (is.na(desc)) desc <- ""
      cli::cli_abort(
        sprintf("HTTP %s%s", x, if (nzchar(desc)) paste0(" (", desc, ")") else ""),
        class = "cfbfastR_http_error", status = x, call = NULL
      )
    }

}

# Raise "no data": `.cfb_handle_error()` reports `msg` and the wrapper returns
# its empty fallback.
.cfbd_abort_no_data <- function(msg = "no data returned for this query.", ...) {
  cli::cli_abort("{msg}", class = "cfbfastR_no_data", call = NULL, ...)
}

# CFBD answers a query that matched nothing with HTTP 200 and an empty JSON body
# (`[]`), ESPN core-v2 with an empty page (`.espn_empty_page()`). Every cfbd_*()
# and espn_*() wrapper calls this right after check_status(), so an empty
# result reads as "no data" instead of a parser failure (clean_names(),
# rename() or unnest() on a column that is not there).
.cfbd_check_empty <- function(res, msg = "no data returned for this query.") {
  raw <- if (httr2::resp_has_body(res)) httr2::resp_body_raw(res) else raw(0)
  if (length(raw) >= 3L && identical(raw[1:3], as.raw(c(0xef, 0xbb, 0xbf)))) raw <- raw[-(1:3)]
  # A core-v2 empty page: parse small bodies, and any body that opens with
  # {"count":0 (an empty page padded past 512 bytes still counts).
  head <- raw[seq_len(min(length(raw), 64L))]
  head <- rawToChar(head[head != as.raw(0)])
  if ((length(raw) <= 512L || grepl('^[[:space:]]*\\{"count":0[^.0-9]', head, useBytes = TRUE)) &&
      .espn_empty_page(raw)) {
    .cfbd_abort_no_data(msg)
  }
  # Empty means at most 4 bytes ("null") once JSON whitespace is dropped, so a
  # padded "[ ]" counts. Real payloads are rejected on their first 64 bytes;
  # only a near-blank head pays for the full scan (%in% on a 5 MB body ~1 s).
  ws <- as.raw(c(0x09, 0x0a, 0x0d, 0x20))
  if (sum(!raw[seq_len(min(length(raw), 64L))] %in% ws) > 4L) return(invisible())
  keep <- raw[!raw %in% ws]
  if (length(keep) > 4L) return(invisible())
  # Whitespace may sit inside "[ ]" or "{ }", but not inside "null": a
  # malformed "n ull" goes on to the parser and fails there.
  if (rawToChar(keep) %in% c("", "[]", "{}") || trimws(rawToChar(raw)) == "null") {
    .cfbd_abort_no_data(msg)
  }
  invisible()
}

# An ESPN core-v2 list endpoint answers a query that matched nothing with HTTP
# 200 and `{"count":0,"pageIndex":0,"pageSize":25,"pageCount":0,"items":[]}`.
# Only called on small bodies, so parsing is cheap.
.espn_empty_page <- function(raw) {
  j <- tryCatch(jsonlite::fromJSON(rawToChar(raw), simplifyVector = FALSE), error = function(e) NULL)
  is.list(j) && "items" %in% names(j) && length(j[["items"]]) == 0L &&
    is.numeric(j[["count"]]) && length(j[["count"]]) == 1L && j[["count"]] == 0
}

# Shared `error =` handler for the cfbd_*(), espn_*(), fox_*() and yahoo_*() wrappers. "No data"
# (HTTP 204, an empty body, a `.cfbd_abort_no_data()`) is a routine outcome:
# say so and return NULL, so the wrapper returns its empty fallback. Anything
# else -- a bad key, a 5xx, a parse bug -- is re-raised as a `cfbfastR_error`
# that names the wrapper and keeps the original as its parent. An HTTP failure keeps its class and `status` on the
# outer condition, so `tryCatch(cfbfastR_http_error = )` matches it.
.cfb_handle_error <- function(fn, e) {
  if (inherits(e, "cfbfastR_no_data")) {
    cli::cli_inform(c("i" = "{fn}(): {conditionMessage(e)}"))
    return(invisible(NULL))
  }
  # ESPN, Fox and Yahoo requests mostly keep httr2's error-on-4xx/5xx, so their failures
  # arrive as `httr2_http_<code>`; classify them like check_status()'s.
  status <- if (inherits(e, "cfbfastR_http_error")) {
    e$status
  } else if (inherits(e, "httr2_http")) {
    httr2::resp_status(e$resp)
  }
  http <- !is.null(status)
  cli::cli_abort(
    c("x" = "{.fn {fn}} failed."),
    parent = e,
    class = c(if (http) "cfbfastR_http_error", "cfbfastR_error"),
    status = status,
    call = NULL
  )
}




# Progressively
#
# This function helps add progress-reporting to any function - given function `f()` and progressor `p()`, it will return a new function that calls `f()` and then (on-exiting) will call `p()` after every iteration.
#
# This is inspired by purrr's `safely`, `quietly`, and `possibly` function decorators.
# Taken from nflreadr
progressively <- function(f, p = NULL){
  if(!is.null(p) && !inherits(p, "progressor")) stop("`p` must be a progressor function!")
  if(is.null(p)) p <- function(...) NULL
  force(f)

  function(...){
    on.exit(p("loading..."))
    f(...)
  }

}


#' @title
#' **Load .csv / .csv.gz file from a remote connection**
#' @description
#' This is a thin wrapper on data.table::fread
#' @param ... passed to data.table::fread
#' @return A `data.table` of the file's contents.
#' @keywords internal
#' @importFrom data.table fread
csv_from_url <- function(...){
  data.table::fread(...)
}

# Read a sportsdataverse release / data-repo csv through `.read_release_asset()`
# (raised timeout, retries). Live third-party csv endpoints keep calling
# `csv_from_url()` directly. These are single files (games index, manifests),
# so when every try fails the last error is raised, as before, after the
# warning that names the url.
#
# The file is downloaded with libcurl first and fread() reads the local copy:
# fread(url) under `download.file.method = "curl"` shells out to curl, which
# ignores R's `timeout` and saves an HTTP 503 error page as if it were the csv.
# With `strict = TRUE` a fread() warning (it stops early on a malformed row and
# returns the rows before it) is an error, so a partial table never passes.
.release_csv_from_url <- function(url, ..., strict = FALSE) {
  read <- function(u) {
    tmp <- tempfile(fileext = if (grepl("\\.gz$", u)) ".csv.gz" else ".csv")
    on.exit(unlink(tmp), add = TRUE)
    .download_url(u, tmp, method = "libcurl")
    if (!strict) return(csv_from_url(file = tmp, ...))
    # Collect the warnings and raise after fread() returns: stopping inside
    # its handler skips fread()'s cleanup, and the next fread() call warns.
    warned <- character()
    out <- withCallingHandlers(
      csv_from_url(file = tmp, ...),
      warning = function(w) {
        warned <<- c(warned, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    )
    if (length(warned)) {
      # classed, so .read_release_asset() does not retry it: the file is the same on every try
      stop(errorCondition(
        paste0("fread() warned, so the table may be partial: ", paste(warned, collapse = "; ")),
        class = "release_csv_partial", call = NULL
      ))
    }
    out
  }
  load <- .read_release_asset(url, read)
  if (inherits(load, "try-error")) stop(attr(load, "condition"))
  load
}


#' Load .rds file from a remote connection
#'
#' @param url a character url
#'
#' @return a dataframe as created by [`readRDS()`]
#' @importFrom data.table data.table setDT
rds_from_url <- function(url) {
  load <- .read_release_asset(url, .read_rds_url)
  if (inherits(load, "try-error")) return(data.table::data.table())

  data.table::setDT(load)
  return(load)
}

#' Load .parquet file from a remote connection
#'
#' @param url a character url
#'
#' @return a dataframe as created by [`arrow::read_parquet()`]; a zero-row
#'   `data.table` when the download or read fails.
#' @keywords internal
#' @importFrom data.table data.table setDT
parquet_from_url <- function(url) {
  rlang::check_installed("arrow")
  tmp <- tempfile(fileext = ".parquet")
  on.exit(unlink(tmp), add = TRUE)
  # The parquet read is inside the retry: a truncated download fails to parse.
  load <- .read_release_asset(url, function(u) {
    .download_url(u, tmp)
    arrow::read_parquet(tmp)
  })
  if (inherits(load, "try-error")) return(data.table::data.table())
  data.table::setDT(load)
  # An all-null parquet column arrives as `vctrs_unspecified`; rbindlist()
  # refuses to stack it onto a season where the same column is logical.
  for (col in names(load)[vapply(load, inherits, logical(1), "vctrs_unspecified")]) {
    data.table::set(load, j = col, value = as.logical(unclass(load[[col]])))
  }
  return(load)
}

# Read one release asset with `read(url)`, retrying a failed read.
#
# A slow asset used to hit R's default 60 s `timeout`, and the loader dropped
# that season from a multi-season load with a vague warning. The timeout is
# raised to at least 150 s for the read (a larger user setting is kept), and a
# failed read is tried again after 1 s and 2 s. A 404 and a partial strict csv
# read (class `release_csv_partial`) are not retried. Warnings
# from a read that then succeeds are passed on. When every try fails, it warns
# that the file is missing from the result and returns the `try-error`.
.read_release_asset <- function(url, read, tries = 3L) {
  old <- options(timeout = max(150, getOption("timeout", 60)))
  on.exit(options(old), add = TRUE)
  for (i in seq_len(tries)) {
    warns <- list()
    out <- withCallingHandlers(
      try(read(url), silent = TRUE),
      warning = function(w) {
        warns[[length(warns) + 1L]] <<- w
        invokeRestart("muffleWarning")
      }
    )
    if (!inherits(out, "try-error")) {
      # Re-raised with cli, keeping the reader's own warning classes.
      for (w in warns) {
        cli::cli_warn("{conditionMessage(w)}",
                      class = setdiff(class(w), c("rlang_warning", "simpleWarning", "warning", "condition")))
      }
      return(out)
    }
    why <- unique(c(conditionMessage(attr(out, "condition")),
                    vapply(warns, conditionMessage, character(1))))
    # Match the quoted status ('404 Not Found'), not R's "HTTP status was" text,
    # which a non-English session translates. The quotes are straight, or
    # curly (U+2018/U+2019) in a UTF-8 session's English (en@quot) messages.
    not_found <- any(grepl("['\u2018]404[ '\u2019]", why))
    if (i == tries || inherits(attr(out, "condition"), "release_csv_partial") || not_found) break
    Sys.sleep(i)
  }
  why <- paste(why, collapse = "; ")
  # Classed, so a loader can tell an unpublished file from a failed read
  # without matching the (wrapped, translated) message text.
  cli::cli_warn(c(
    "Failed to read {.url {url}} after {i} attempt{?s}.",
    "!" = "The result is incomplete: it is missing this file.",
    "x" = "{why}"
  ), class = if (not_found) "cfbfastR_release_not_found")
  out
}

# Read one release file per element of `urls` with `loader()` and stack them.
#
# A failed read is a zero-column table (rds_from_url() and parquet_from_url()
# return one; a published file always has columns), whatever the cause; a
# `cfbfastR_release_not_found` warning from .read_release_asset() (a 404)
# marks a file not published. In database mode
# (`in_db`) appending the files that did load would leave a partial batch that
# a retry duplicates, so nothing is returned for writing unless every file was
# read: the load stops instead. From Aug 15 most_recent_cfb_season() is the new
# season before its file is published, so a `default` load (the loader's
# default season, or `seasons = TRUE`) skips that season when its file is
# missing (404). Any other failure, or a season the caller named, stops the
# load. Outside database mode a failed file only warns, as before.
#
# `seasons` labels the files in messages (one per url; file names without it),
# `release` names the release (default: its tag, read from the first url),
# `call` is the loader the error names.
.read_release_files <- function(urls, loader, seasons = NULL, in_db = FALSE,
                                default = FALSE, tablename = NULL, release = NULL,
                                call = rlang::caller_env()) {
  ids <- if (is.null(seasons)) sub("\\.[a-z]+$", "", basename(urls)) else seasons
  release <- release %||% sub("^.*/releases/download/([^/]+)/.*$", "\\1", urls[1])
  # the season a default database load may skip
  skippable <- (in_db && isTRUE(default) && !is.null(seasons)) & ids %in% most_recent_cfb_season()

  p <- NULL
  if (is_installed("progressr") && length(urls)) p <- progressr::progressor(along = urls)

  not_published <- logical(length(urls))
  read_one <- function(i) {
    withCallingHandlers(loader(urls[[i]]), cfbfastR_release_not_found = function(w) {
      not_published[i] <<- TRUE
      # skipped below with its own message, so the "incomplete" warning is noise
      if (skippable[i]) invokeRestart("muffleWarning")
    })
  }
  out <- lapply(seq_along(urls), progressively(read_one, p))

  if (in_db) {
    failed <- !vapply(out, ncol, integer(1))
    skip <- failed & not_published & skippable
    for (s in ids[skip]) {
      cli::cli_inform(c("i" = "Season {s} of the {release} release is not published yet; skipped."))
    }
    failed <- failed & !skip
    if (any(failed)) {
      what <- if (is.null(seasons)) "file" else "season"
      cli::cli_abort(c(
        "Could not read {cli::qty(sum(failed))}{what}{?s} {paste(ids[failed], collapse = ', ')} of the {release} release.",
        "i" = "Nothing was written to {.val {tablename}}; retry once the files can be read."
      ), call = call)
    }
  }
  data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
}

.read_rds_url <- function(url) {
  con <- url(url)
  on.exit(close(con))
  readRDS(con)
}

# `...` goes to download.file(), e.g. `method = "libcurl"`.
.download_url <- function(url, dest, ...) {
  status <- utils::download.file(url, dest, mode = "wb", quiet = TRUE, ...)
  if (status != 0L || !file.exists(dest) || file.size(dest) == 0) {
    stop("Download failed (status ", status, ") or the file is empty.", call. = FALSE)
  }
  invisible(dest)
}

# Play ids are Int64 values of up to 18 digits; above 2^53 a double cannot hold them
# (2025 espn_cfb_pbp: 166,360 ids collapse to 149,864 as doubles). Convert
# exactly to character, the dtype espn_cfb_pbp_v2() returns. Integer64 goes
# through bit64; a plain double is left alone because casting it would only
# bake in the rounding.
ids_to_character <- function(df, cols) {
  for (col in intersect(cols, names(df))) {
    x <- df[[col]]
    if (inherits(x, "integer64")) {
      rlang::check_installed("bit64")
      x <- bit64::as.character.integer64(x)
    } else if (is.integer(x)) {
      x <- as.character(x)
    } else if (is.double(x)) {
      cli::cli_warn("{.field {col}} arrived as a double; ids above 2^53 may already be rounded.")
    }
    data.table::set(df, j = col, value = x)
  }
  df
}
# Ids a release stores as text in some seasons and as integers in the rest. A
# column with a value that is not a whole number in integer range stays text.
ids_to_integer <- function(df, cols) {
  for (col in intersect(cols, names(df))) {
    x <- df[[col]]
    if (!is.character(x)) next
    value <- suppressWarnings(as.integer(x))
    if (!identical(is.na(value), is.na(x)) || !all(grepl("^-?[0-9]+$", x[!is.na(x)]))) {
      cli::cli_warn("{.field {col}} holds values that are not whole numbers and stays text.")
      next
    }
    data.table::set(df, j = col, value = value)
  }
  df
}
# read rds that has been pre-fetched
read_raw_rds <- function(raw) {
  con <- gzcon(rawConnection(raw))
  ret <- readRDS(con)
  close(con)
  return(ret)
}


# The function `message_completed` to create the green "...completed" message
# only exists to hide the option `in_builder` in dots
message_completed <- function(x, in_builder = FALSE) {
  if (isFALSE(in_builder)) {
    str <- paste0(my_time(), " | ", x)
    cli::cli_alert_success("{{.field {str}}}")
  } else if (in_builder) {
    cli::cli_alert_success("{my_time()} | {x}")
  }
}

user_message <- function(x, type) {
  if (type == "done") {
    cli::cli_alert_success("{my_time()} | {x}")
  } else if (type == "todo") {
    cli::cli_ul("{my_time()} | {x}")
  } else if (type == "info") {
    cli::cli_alert_info("{my_time()} | {x}")
  } else if (type == "oops") {
    cli::cli_alert_danger("{my_time()} | {x}")
  }
}

#' @import utils
utils::globalVariables(c("where"))


# check if a package is installed
is_installed <- function(pkg) requireNamespace(pkg, quietly = TRUE)


`%c%` <- function(x,y){
  ifelse(!is.na(x),x,y)
}

# custom mode function from https://stackoverflow.com/questions/2547402/is-there-a-built-in-function-for-finding-the-mode/8189441
custom_mode <- function(x, na.rm = TRUE) {
  if (na.rm) {
    x <- x[!is.na(x)]
  }
  ux <- unique(x)
  return(ux[which.max(tabulate(match(x, ux)))])
}

most_recent_cfb_season <- function() {
  date <- Sys.Date()
  dplyr::case_when(
    as.double(substr(date, 6, 7)) >= 8 & as.double(substr(date, 9, 10)) >= 15  ~ as.double(substr(date, 1, 4)),
    as.double(substr(date, 6, 7)) >= 9 ~ as.double(substr(date, 1, 4)),
    TRUE ~ as.double(substr(date, 1, 4)) - 1
  )
}
my_time <- function() strftime(Sys.time(), format = "%H:%M:%S")



rule_header <- function(x) {
  rlang::inform(
    cli::rule(
      left = ifelse(is_installed("crayon"), crayon::bold(x), glue::glue("\033[1m{x}\033[22m")),
      right = paste0("cfbfastR version ", utils::packageVersion("cfbfastR")),
      width = getOption("width")
    )
  )
}

rule_footer <- function(x) {
  rlang::inform(
    cli::rule(
      left = ifelse(is_installed("crayon"), crayon::bold(x), glue::glue("\033[1m{x}\033[22m")),
      width = getOption("width")
    )
  )
}
# take a time string of the format "MM:SS" and convert it to seconds
time_to_seconds <- function(time){
  as.numeric(strptime(time, format = "%M:%S")) -
    as.numeric(strptime("0", format = "%S"))
}
# write season pbp to a connected db
write_pbp <- function(seasons, dbConnection, tablename){
  p <- if (is_installed("progressr")) {
    progressr::progressor(along = seasons)
  } else {
    function(...) NULL
  }
  purrr::walk(seasons, function(x, p){
    pbp <- load_cfb_pbp(x)
    DBI::dbWriteTable(dbConnection, tablename, pbp, append = TRUE)
    p("loading...")
  }, p)
}

# Functions for custom class
# turn a data.frame into a tibble/cfbfastR_data
make_cfbfastR_data <- function(df,type,timestamp){
  out <- df |>
    tidyr::as_tibble()

  class(out) <- c("cfbfastR_data","tbl_df","tbl","data.frame")
  attr(out,"cfbfastR_timestamp") <- timestamp
  attr(out,"cfbfastR_type") <- type
  return(out)
}

#' @export
#' @noRd
print.cfbfastR_data <- function(x,...) {
  cli::cli_rule(left = "{attr(x,'cfbfastR_type')}",right = "{.emph cfbfastR {utils::packageVersion('cfbfastR')}}")

  if(!is.null(attr(x,'cfbfastR_timestamp'))) {
    cli::cli_alert_info(
      "Data updated: {.field {format(attr(x,'cfbfastR_timestamp'), tz = Sys.timezone(), usetz = TRUE)}}"
    )
  }

  NextMethod(print,x)
  invisible(x)
}


# rbindlist but maintain attributes of last file, taken from nflreadr
rbindlist_with_attrs <- function(dflist){

  cfbfastR_timestamp <- attr(dflist[[length(dflist)]], "cfbfastR_timestamp")
  cfbfastR_type <- attr(dflist[[length(dflist)]], "cfbfastR_type")
  out <- data.table::rbindlist(dflist, use.names = TRUE, fill = TRUE)
  attr(out,"cfbfastR_timestamp") <- cfbfastR_timestamp
  attr(out,"cfbfastR_type") <- cfbfastR_type
  out
}

# Request Functions ----
# build_req() is split out from get_req() so the retry/timeout policy can be
# asserted in a test without performing a request (see
# tests/testthat/test-utils_request_policy.R). get_req() remains the only entry
# point callers use. Deliberately kept title-free so roxygen generates no .Rd
# for an internal helper.
#' @keywords internal
#' @importFrom httr2 request req_headers req_timeout req_retry req_error req_perform req_proxy
build_req <- function(full_url, proxy = NULL) {
  req <- httr2::request(full_url) |>
    httr2::req_headers(Authorization = paste("Bearer", cfbd_key())) |>
    httr2::req_timeout(60)

  # Optional proxy support. Resolution order:
  #   1. `proxy` argument (caller-supplied, highest precedence).
  #   2. `getOption("cfbfastR.proxy")` (session-level fallback -- set once
  #      with `options(cfbfastR.proxy = ...)` and every cfbd_*() call picks
  #      it up; useful when a user can't thread a proxy arg through every
  #      call site).
  #   3. `http_proxy` / `https_proxy` / `no_proxy` env vars (libcurl reads
  #      these automatically when no explicit proxy is supplied -- no code
  #      path here).
  #
  # The `proxy` argument accepts:
  #   - a single URL string -- e.g. "http://host:port", passed to
  #     `httr2::req_proxy(url = ...)`.
  #   - a named list -- spread as keyword args into `httr2::req_proxy()`
  #     for full control (`url`, `port`, `username`, `password`, `auth`).
  if (is.null(proxy)) {
    proxy <- getOption("cfbfastR.proxy", default = NULL)
  }
  if (!is.null(proxy)) {
    req <- if (is.list(proxy)) {
      do.call(httr2::req_proxy, c(list(req = req), proxy))
    } else {
      httr2::req_proxy(req, url = proxy)
    }
  }

  # Retry budget. httr2 retries 429/503 by default (`retry_is_transient`) and
  # honours a `Retry-After` header when the server sends one, falling back to
  # `backoff` when it does not.
  #
  # The previous budget -- 3 tries, ~1-9s of backoff -- is enough for an
  # incidental 429 but not for sustained throttling, which is what a parallel
  # caller produces. When it ran out, `req_error(is_error = ~FALSE)` handed the
  # still-429 response back and `check_status()` turned it into a plain error,
  # which every cfbd_*() tryCatch reports as "no data available". A throttle
  # then looks exactly like an empty result. That is how cfbfastR_cfb_pbp
  # published nothing from 2026-07-01 onward while its job stayed green:
  # `cfbd_play_stats_player()` 429'd 63 times in one run, `sack_player_id`
  # never materialised, and the downstream join aborted the whole script.
  #
  # `max_seconds` bounds the total wait so a hard-down API still fails in
  # bounded time rather than hanging a caller for max_tries * backoff.
  #
  # Note this is the production path only -- tests already slow themselves via
  # the `get_req()` wrapper in tests/testthat/setup-cfbd-throttle.R.
  #
  # httr2's default `is_transient` covers 429 and 503 only. CFBD's gateway also
  # answers 502/504 while the backend restarts; without a retry the first one
  # surfaced as "The CFBD API returned HTTP 502 (Bad Gateway)" (the 2026-10-23
  # weekly R-CMD-check, test-goal_to_go_distance.R).
  req |>
    httr2::req_retry(
      max_tries   = 6,
      max_seconds = 120,
      is_transient = function(resp) httr2::resp_status(resp) %in% c(429L, 502L, 503L, 504L),
      backoff     = function(i) stats::runif(1, 0.5, 1.5) * (2 ^ i)
    ) |>
    httr2::req_error(is_error = function(resp) FALSE)
}

#' @keywords internal
get_req <- function(full_url, proxy = NULL) {
  httr2::req_perform(build_req(full_url, proxy = proxy))
}

#' Drop NULL entries from a list (internal)
#'
#' Used to compact query-parameter lists before passing them to
#' httr2::url_modify / req_url_query, both of which error on NULL
#' values (unlike httr::modify_url which silently dropped them).
#'
#' @param x A list.
#' @return `x` with NULL entries removed; the names of the
#'   remaining entries are preserved.
#' @keywords internal
#' @noRd
.compact <- function(x) {
  x[!vapply(x, is.null, logical(1))]
}

# Edge Case Handling ----
handle_accents <- function(var = NULL){
  if(!is.null(var)){
    var <- ifelse(var == "San Jose State", "San Jos\u00e9 State", var)
  }
  var
}

# CFBD API Key Validation ----
validate_api_key <- function(){
  if (!has_cfbd_key()) stop("CollegeFootballData.com now requires an API key.", "\n       See ?register_cfbd for details.", call. = FALSE)
}

# Argument Validations ----
validate_year <- function(year = NULL){
  if(!is.null(year)){
    checks <- c(
      num_check = is.numeric(year),
      len_check = nchar(year) == 4
    )
    # isTRUE, not `!all()`: nchar(NA_integer_) is NA, so `checks` carries an NA,
    # `all()` returns NA and `if (!NA)` raises base R's "missing value where
    # TRUE/FALSE needed" instead of the cli message this function exists to give.
    # Hit via year = NA_integer_ or c(2025, NA) (CodeRabbit on #151).
    if(!isTRUE(all(checks))){
      cli::cli_abort(glue::glue("Enter valid {deparse(substitute(year))} as a number (YYYY)"))
    }
  }
}

validate_week <- function(week = NULL){
  if(!is.null(week)){
    checks <- c(
      num_check = is.numeric(week),
      range_check = dplyr::between(as.numeric(week), 1, 16)
    )
    if(!all(checks)){
      cli::cli_abort(glue::glue("Enter valid {deparse(substitute(week))} 1-15\n(14 for seasons pre-playoff, i.e. 2014 or earlier)"))
    }
  }
}

validate_range <- function(var, min = NULL, max = NULL){
  if(!is.null(var) && length(var) != 0){
    checks <- c(
      lower_check <- is.null(min) || (var >= min),
      upper_check <- is.null(max) || (var <= max)
    )
    if(!all(checks)){
      cli::cli_abort(glue::glue("{deparse(substitute(var))} out of bounds: ({ifelse(is.null(min),'',min)}, {ifelse(is.null(max),'',max)})"))
    }
  }
}

validate_list <- function(var = NULL, allowable = NULL){
  if(!is.null(var)){
    list_check <- var %in% allowable
    if(!list_check){
      cli::cli_abort(
        glue::glue("Enter valid {deparse(substitute(var))} ({typeof(allowable)}): ({paste0(allowable, collapse = ', ')})")
      )
    }
  }
}

#' Flatten a nested CFBD object into rectangular columns
#'
#' @description Several CFBD endpoints return a single nested **object** rather
#'   than an array of records -- scalars at the top level, with one or more
#'   nested blocks beneath. `jsonlite` hands those back as a bare list, which
#'   breaks cfbfastR's tibble contract and any dplyr verb a caller reaches for.
#'
#' @details Recursively lifts every nested scalar into a prefixed column
#'   (`usage$overall` becomes `usage_overall`), so the result is one row of
#'   atomic columns. Members that are themselves rectangular -- a data frame of
#'   career seasons, say -- are left for the caller to unnest, because the right
#'   row grain differs per endpoint and guessing it here would be wrong.
#'
#' @param x A named list parsed from a CFBD response.
#' @param prefix Column-name prefix used during recursion.
#' @return A named list of length-1 atomic values.
#' @keywords internal
#' @noRd
.cfbd_flatten_scalars <- function(x, prefix = "") {
  out <- list()
  if (is.null(x) || !length(x)) return(out)
  for (nm in names(x)) {
    v <- x[[nm]]
    key <- if (nzchar(prefix)) paste0(prefix, "_", nm) else nm
    if (is.null(v) || (is.atomic(v) && !length(v))) {
      out[[key]] <- NA
    } else if (is.atomic(v) && length(v) == 1L) {
      out[[key]] <- v
    } else if (is.list(v) && !is.data.frame(v) && !is.null(names(v))) {
      out <- c(out, .cfbd_flatten_scalars(v, key))
    }
    # data frames and unnamed lists are deliberately skipped -- see @details
  }
  out
}

#' Turn one section of a nested CFBD object into a tibble
#'
#' @description The preview and overview endpoints return one object built from
#'   sections of different row grain: a single record, an array of rows, or a
#'   named group of arrays. This reads whichever shape arrives.
#'
#' @details A data frame comes back flattened, as it is. A named list whose
#'   members are all data frames (or empty) is stacked with `bind_rows()`, the
#'   member name kept in an `id` column. Anything else is read as one record
#'   and flattened to a single row with [.cfbd_flatten_scalars()]. An empty or
#'   `NULL` section returns a 0-column tibble rather than failing, so a caller
#'   can always pass the result on to `make_cfbfastR_data()`.
#'
#' @param x One parsed section.
#' @param id Column that holds member names when `x` is a group of arrays.
#' @return A tibble with cleaned names.
#' @keywords internal
#' @noRd
.cfbd_section_tbl <- function(x, id = "category") {
  is_rows <- function(v) is.data.frame(v) || is.null(v) || !length(v)
  if (is.null(x) || !length(x)) {
    return(dplyr::tibble())
  }
  if (is.data.frame(x)) {
    df <- jsonlite::flatten(x)
  } else if (is.list(x) && !is.null(names(x)) && all(vapply(x, is_rows, logical(1)))) {
    x <- Filter(is.data.frame, x)
    df <- dplyr::bind_rows(lapply(x, jsonlite::flatten), .id = id)
  } else if (is.list(x)) {
    df <- as.data.frame(.cfbd_flatten_scalars(x), stringsAsFactors = FALSE)
  } else {
    return(dplyr::tibble())
  }
  if (!ncol(df)) {
    return(dplyr::tibble())
  }
  janitor::clean_names(dplyr::as_tibble(df))
}

#' Stack home and away sections with a leading `side` column
#'
#' @param sides A named list (`home`, `away`) of tibbles.
#' @return One tibble; sides with no columns are dropped.
#' @keywords internal
#' @noRd
.cfbd_bind_sides <- function(sides) {
  sides <- Filter(function(s) ncol(s) > 0L, sides)
  if (!length(sides)) {
    return(dplyr::tibble())
  }
  dplyr::bind_rows(sides, .id = "side")
}

#' Validate a CFBD division / classification value
#'
#' @description CFBD calls this filter `classification` on the wire; cfbfastR
#'   has always exposed it to users as `division`. Both names refer to the same
#'   five values.
#'
#' @details Worth validating rather than passing through: CFBD **ignores** a
#'   filter value it does not recognise instead of rejecting it, so a typo
#'   returns every division silently rather than erroring. That is the same
#'   failure mode that hid the `division=` vs `classification=` rename.
#'
#' @param division Division/classification value.
#' @param allow_null When `TRUE`, `NULL` passes (the filter is simply omitted).
#' @return Invisibly `TRUE`; aborts otherwise.
#' @keywords internal
#' @noRd
validate_division <- function(division = NULL, allow_null = TRUE) {
  if (is.null(division)) {
    if (allow_null) return(invisible(TRUE))
    cli::cli_abort("Missing required field: division")
  }
  validate_list(division, c("fbs", "fcs", "ii", "ii/iii", "iii"))
}

validate_season_type <- function(season_type = NULL, allow_both = TRUE){
  allowable <- c('postseason', 'regular', 'both', 'allstar', 'spring_regular', 'spring_postseason')
  if(allow_both) allowable <- c(allowable, 'both')
  if(is.null(season_type)) cli::cli_abort("Missing required field: season_type")
  validate_list(season_type, allowable)
}

validate_id <- function(id = NULL){
  if(!is.null(id)){
    checks <- c(
      num_check <- is.numeric(id)
    )
    if(!all(checks)){
      cli::cli_abort(glue::glue("Enter valid {deparse(substitute(id))} (numeric value)"))
    }
  }
}

validate_reqs <- function(...){
  labs = vars(...)
  vars = list(...)
  null_check <- any(map_lgl(vars, ~!is.null(.x)))
  if(!null_check){
    cli::cli_abort(paste0("At least one of these arguments must not be NULL: ",
                          paste0(map_vec(labs, as_label), collapse = ', ')))
  }
}

# First season of the NCAA's 2012 kickoff rules (internal rules
# notes): kickoffs from the 35, a
# touchback out to the receiving team's 25 (the 20 before) and a kickoff out of
# bounds to the 35 (the 40 before). Python twin: `_KICKOFF_2012_RULES_FROM` in
# sdv-py `cfb/cfb_pbp.py` (sportsdataverse-py#778).
.KICKOFF_2012_RULES_FROM <- 2012

#' Do the 2012 kickoff rules apply to this season?
#'
#' @param season Scalar season (a factor is read by its label); only its first
#'   element is read. `NULL` or `NA`
#'   reads as the current rules (`TRUE`).
#' @return `TRUE` from 2012 (or when the season is unknown), `FALSE` through 2011.
#' @keywords internal
#' @noRd
.kickoff_2012_rules <- function(season) {
  s <- if (length(season)) suppressWarnings(as.numeric(as.character(season[[1]]))) else NA_real_
  is.na(s) || s >= .KICKOFF_2012_RULES_FROM
}

#' Kickoff touchback spot, in yards to goal, by season
#'
#' 75 (the 25) from 2012, 80 (the 20) through 2011; see
#' `.KICKOFF_2012_RULES_FROM`.
#'
#' @param season Scalar season (a factor is read by its label); only its first
#'   element is read. `NULL` or `NA`
#'   reads as the current rule (75).
#' @return 75 or 80.
#' @keywords internal
#' @noRd
.kickoff_touchback_ytg <- function(season) {
  if (.kickoff_2012_rules(season)) 75 else 80
}

#' `.kickoff_touchback_ytg()` for a season per row
#' @keywords internal
#' @noRd
.kickoff_touchback_ytg_by_row <- function(season) {
  if (is.null(season)) return(75)
  season <- suppressWarnings(as.numeric(season))
  ifelse(is.na(season) | season >= .KICKOFF_2012_RULES_FROM, 75, 80)
}

# First season a fair catch of a kickoff is a touchback (internal
# rules notes). Python twin:
# `CFB_KICKOFF_FAIR_CATCH_TOUCHBACK_FROM` in sdv-py `cfb/model_vars.py`.
.KICKOFF_FAIR_CATCH_TOUCHBACK_FROM <- 2018

#' Is a fair-caught kickoff a touchback in this season?
#'
#' @param season Scalar season; `NULL` or `NA` reads as the current rules.
#' @return `TRUE` from 2018 (or when the season is unknown), `FALSE` before.
#' @keywords internal
#' @noRd
.kickoff_fair_catch_touchback <- function(season) {
  s <- if (length(season)) suppressWarnings(as.numeric(as.character(season[[1]]))) else NA_real_
  is.na(s) || s >= .KICKOFF_FAIR_CATCH_TOUCHBACK_FROM
}

#' The text says the kick was fair-caught
#'
#' "Illegal fair catch signal" names a foul, not a catch (sdv-py `_is_fair_catch`).
#' @param play_text Character vector of play text.
#' @return Logical vector, `FALSE` where the text is missing.
#' @keywords internal
#' @noRd
.is_fair_catch <- function(play_text) {
  text <- stringr::str_remove_all(play_text, stringr::regex("fair catch signal", ignore_case = TRUE))
  stringr::str_detect(text, stringr::regex("fair catch|fair caught", ignore_case = TRUE)) %in% TRUE
}

#' The yard-line number of a kickoff's fair-catch spot, `NA` without one
#'
#' "fair catch by #16 C.Cobb at ASU01" is 1. Side-free on purpose: a free kick
#' travels at least 10 yards from the kicker's 35 (20 after a safety), so a number
#' of 25 or less is on the receiver's own side (sdv-py `_fair_catch_spot`).
#' @inheritParams .is_fair_catch
#' @keywords internal
#' @noRd
.fair_catch_spot <- function(play_text) {
  as.numeric(stringr::str_match(play_text, stringr::regex(
    "fair (?:catch|caught)(?: by .{0,40}?)? at (?:the )?[A-Za-z&.' ()-]*?(\\d+)", ignore_case = TRUE
  ))[, 2])
}

#' Yards to the end zone after a kickoff touchback or fair catch
#'
#' The touchback spot, unless a flag was enforced after it: "fair catch ... at
#' YSU04 PENALTY NDSU Offside 5 yards from YSU25 to YSU30" (401767513) is next
#' snapped at the 30. The text's last spot is then the receiver's own yard line (a
#' foul moves the ball at most 15 yards from the 25). A re-kick ("NO PLAY") and a
#' foul that names no spot keep the touchback (sdv-py `_KICK_PENALTY_ENFORCED_RE`).
#' @inheritParams .is_fair_catch
#' @param touchback Yards to the end zone from the season's touchback spot.
#' @return Numeric vector.
#' @keywords internal
#' @noRd
.kickoff_touchback_end <- function(play_text, touchback) {
  has <- function(p) stringr::str_detect(play_text, stringr::regex(p, ignore_case = TRUE)) %in% TRUE
  flagged <- has("penalty.*\\bto (?:the )?[A-Za-z&.'()-]+ ?\\d{1,2}\\b") & !has("\\bno play\\b")
  end <- rep(as.numeric(touchback), length.out = length(play_text))
  spots <- stringr::str_extract_all(play_text[flagged], stringr::regex(
    "\\b(?:at|to) (?:the )?(?:[A-Za-z&.'()-]+ ?){1,3}?\\d{1,2}\\b", ignore_case = TRUE
  ))
  last <- vapply(spots, function(s) as.numeric(stringr::str_extract(utils::tail(s, 1L), "\\d+$"))[1], numeric(1))
  end[flagged] <- dplyr::coalesce(100 - last, end[flagged])
  end
}

#' Punt distance from play text, signed
#'
#' "punt for 43 yards" is 43; "punt for a loss of 12 yards" is -12, a punt that
#' ended behind the line of scrimmage (ESPN's next snap confirms it). sdv-py
#' reads the clause the same way, in any case (#156). Only the first "punt for"
#' clause is read, and its number must follow directly, so "punt for no gain to
#' the BC 20" has no distance here (add_yardage() books 0), and a return's "punt for a loss"
#' never stands in for the punt.
#'
#' @param play_text Character vector of play text.
#' @return Numeric vector, `NA` where the text gives no punt distance.
#' @keywords internal
#' @noRd
.punt_yards <- function(play_text) {
  clause <- stringr::str_match(play_text, stringr::regex("\\bpunt for ([^,]*)", ignore_case = TRUE))[, 2]
  m <- stringr::str_match(clause, stringr::regex("^(a loss of )?(-?\\d+)", ignore_case = TRUE))
  yds <- as.numeric(m[, 3])
  ifelse(is.na(m[, 2]), yds, -yds)
}

#' The season an exported entry point applies the kickoff rules to
#'
#' An explicit `season` wins; otherwise the frame's own `season` column (its
#' first non-missing value). With neither, warns once per session that
#' kickoffs are scored under the 2012 rules, and returns `NA`.
#'
#' @param season `NULL` or a scalar season.
#' @param df The play-by-play frame.
#' @return A scalar season, or `NA_real_`.
#' @keywords internal
#' @noRd
.kickoff_rule_season <- function(season, df) {
  if (is.null(season) && "season" %in% names(df)) {
    s <- df[["season"]]
    season <- s[!is.na(s)][1]
  }
  season <- if (length(season)) suppressWarnings(as.numeric(as.character(season[[1]]))) else NA_real_
  if (is.na(season)) {
    cli::cli_warn(
      c("No {.arg season} given and no {.field season} column: kickoffs are scored under the 2012 rules: a touchback at the 25 (75 yards to goal) and a kickoff out of bounds at the 35.",
        "i" = "Pass {.arg season} for games before 2012, when a touchback came out to the 20 and a kickoff out of bounds to the 40."),
      .frequency = "once", .frequency_id = "cfbfastR_kickoff_tb_season"
    )
  }
  season
}

# Memo for .clean_name(). Parsers that clean one name per play or per stat
# (ESPN participant types, Yahoo stat ids) repeat a few dozen strings
# hundreds of times, and janitor::make_clean_names() costs about a
# millisecond a call.
.clean_name_memo <- new.env(parent = emptyenv())

#' `janitor::make_clean_names()` of one string, memoised for the session
#'
#' Internal helper. Same result as `janitor::make_clean_names(x)` for a
#' length-1 `x`; never call it on a vector, where `make_clean_names()`
#' de-duplicates across elements.
#' @keywords internal
#' @noRd
.clean_name <- function(x) {
  key <- as.character(x)
  if (is.na(key) || !nzchar(key)) return(janitor::make_clean_names(x))
  out <- .clean_name_memo[[key]]
  if (is.null(out)) {
    out <- janitor::make_clean_names(x)
    assign(key, out, envir = .clean_name_memo)
  }
  out
}

# Turn an ESPN outage into a skip during the test run.
#
# The espn_*() wrappers raise a `cfbfastR_error` on a failed request instead of
# returning an empty frame, so the live tests' `if (nrow(x) == 0) skip(...)`
# guards can no longer catch an Akamai 403 (site.api.espn.com blocks some
# datacenter IPs), a 429, a 5xx, or a dropped connection. Every ESPN request
# goes through `httr2::req_perform()`, so wrap that for the session, as
# setup-cfbd-throttle.R wraps `get_req()` for CFBD. A skip has class
# c("skip", "condition"), so it passes through the wrappers'
# `tryCatch(error = )`. Only ESPN hosts are touched; every other status still
# fails, and a connection failure skips only for a direct request (a broken
# proxy is our bug, not an outage). Tests that mock `req_perform()` replace
# this wrapper for their own scope.
espn_test_req_perform <- function(req_perform) {
  force(req_perform)
  outage <- function(status) status == 403L || status == 429L || status >= 500L
  function(req, ...) {
    host <- httr2::url_parse(req$url)$hostname
    if (!grepl("(^|\\.)espn\\.com$", host)) return(req_perform(req, ...))
    res <- tryCatch(
      req_perform(req, ...),
      httr2_http = function(e) {
        status <- httr2::resp_status(e$resp)
        if (outage(status)) testthat::skip(sprintf("ESPN returned HTTP %s (%s)", status, host))
        stop(e)
      },
      httr2_failure = function(e) {
        direct <- is.null(req$options$proxy) && is.null(getOption("cfbfastR.proxy")) &&
          !nzchar(Sys.getenv("https_proxy", Sys.getenv("HTTPS_PROXY")))
        if (direct) testthat::skip(paste("ESPN unreachable:", conditionMessage(e)))
        stop(e)
      }
    )
    # Requests made with req_error(is_error = FALSE) come back as a response.
    status <- httr2::resp_status(res)
    if (outage(status)) testthat::skip(sprintf("ESPN returned HTTP %s (%s)", status, host))
    res
  }
}

testthat::local_mocked_bindings(
  req_perform = espn_test_req_perform(httr2::req_perform),
  .package = "httr2",
  .env = testthat::teardown_env()
)

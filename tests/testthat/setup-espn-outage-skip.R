# Turn an ESPN, Fox or Yahoo outage into a skip during the test run.
#
# The espn_*(), fox_cfb_*() and yahoo_cfb_*() wrappers raise a `cfbfastR_error` on a failed request instead of
# returning an empty frame, so the live tests' `if (nrow(x) == 0) skip(...)`
# guards can no longer catch an Akamai 403 (site.api.espn.com blocks some
# datacenter IPs), a 429, a 5xx, or a dropped connection. Every ESPN, Fox and
# Yahoo request goes through `httr2::req_perform()`, so wrap that for the session, as
# setup-cfbd-throttle.R wraps `get_req()` for CFBD. A skip has class
# c("skip", "condition"), so it passes through the wrappers'
# `tryCatch(error = )`. Only the hosts listed below are touched;
# a 403 skips only when Akamai served it (`server: AkamaiGHost`), any other
# status still fails, and a connection failure skips only for a direct request
# (a broken proxy is our bug, not an outage). Under httr2's own
# `local_mocked_responses()` the call passes straight through, so a mocked 503
# still reaches the test as an error. Tests that mock `req_perform()` replace
# this wrapper for their own scope.
.outage_test_hosts <- c(
  "site.api.espn.com", "site.web.api.espn.com", "sports.core.api.espn.com",
  "cdn.espn.com", "www.espn.com",
  "api.foxsports.com", "graphite-secure.sports.yahoo.com", "api-secure.sports.yahoo.com"
)

espn_test_req_perform <- function(req_perform) {
  force(req_perform)
  outage <- function(resp) {
    status <- httr2::resp_status(resp)
    if (status == 403L) {
      return(grepl("AkamaiGHost", httr2::resp_header(resp, "server", default = ""), fixed = TRUE))
    }
    status == 429L || status >= 500L
  }
  skip_outage <- function(resp, host) {
    testthat::skip(sprintf("HTTP %s from %s", httr2::resp_status(resp), host))
  }
  function(req, ...) {
    host <- httr2::url_parse(req$url)$hostname
    if (!is.null(getOption("httr2_mock")) || !host %in% .outage_test_hosts) {
      return(req_perform(req, ...))
    }
    res <- tryCatch(
      req_perform(req, ...),
      httr2_http = function(e) {
        if (outage(e$resp)) skip_outage(e$resp, host)
        stop(e)
      },
      httr2_failure = function(e) {
        px <- Sys.getenv(c("https_proxy", "HTTPS_PROXY", "all_proxy", "ALL_PROXY"))
        direct <- is.null(req$options$proxy) && is.null(getOption("cfbfastR.proxy")) &&
          !any(nzchar(px))
        if (direct) testthat::skip(paste(host, "unreachable:", conditionMessage(e)))
        stop(e)
      }
    )
    # Requests made with req_error(is_error = FALSE) come back as a response.
    if (outage(res)) skip_outage(res, host)
    res
  }
}

testthat::local_mocked_bindings(
  req_perform = espn_test_req_perform(httr2::req_perform),
  .package = "httr2",
  .env = testthat::teardown_env()
)

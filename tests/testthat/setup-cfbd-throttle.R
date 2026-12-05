# Throttle CFBD requests during the test run.
#
# Back-to-back `cfbd_*()` calls inside `devtools::test()` / `R CMD check`
# reliably trip the CFBD rate limit (HTTP 429), which turns a green run
# into a sea of skip-if-empty guards. The CFBD layer routes every
# request through the internal `cfbfastR:::get_req()` helper, so the
# cleanest place to slow things down is to wrap that one helper for the
# duration of the test session -- the package code itself stays
# untouched.
#
# testthat sources every `setup-*.R` file once, before any test file
# runs. We hot-swap `get_req()` in the cfbfastR namespace with a copy
# that sleeps `cfbfastR.test_request_delay` seconds (default 1) before
# delegating to the original. Override per session with
# `options(cfbfastR.test_request_delay = 0)` for a quick local run, or
# `options(cfbfastR.test_request_delay = 2)` if 1s isn't enough.
#
# `withr::defer(..., teardown_env())` restores the original at the end
# of the test session so the patch doesn't leak into anything that
# loads cfbfastR afterwards in the same R process.
#
# The wrapper also turns a CFBD outage into a skip. A failed request now raises
# a `cfbfastR_error` instead of returning an empty frame, so the live tests'
# `if (nrow(x) == 0) skip(...)` guards can no longer catch a 429 or a 5xx.
# testthat's skip condition has class c("skip", "condition") -- not "error" --
# so it passes straight through the wrappers' `tryCatch(error = )` handlers and
# skips the test. A 429 or 5xx skips; 401/403 and every other status still
# reach check_status() and fail the test. A connection failure skips only for a
# direct request to the real CFBD host: a typo'd base URL or a broken proxy is
# our bug, not an outage, and must fail.
cfbd_test_get_req <- function(get_req) {
  force(get_req)
  function(full_url, proxy = NULL) {
    Sys.sleep(getOption("cfbfastR.test_request_delay", default = 1))
    res <- tryCatch(
      get_req(full_url, proxy = proxy),
      httr2_failure = function(e) {
        # get_req() falls back to options(cfbfastR.proxy) and the proxy env vars.
        direct <- is.null(proxy %||% getOption("cfbfastR.proxy")) &&
          !nzchar(Sys.getenv("https_proxy", Sys.getenv("HTTPS_PROXY")))
        if (direct && startsWith(full_url, "https://api.collegefootballdata.com/")) {
          testthat::skip(paste("CFBD unreachable:", conditionMessage(e)))
        }
        stop(e)
      }
    )
    status <- httr2::resp_status(res)
    if (status == 429L || status >= 500L) {
      testthat::skip(sprintf("CFBD returned HTTP %s", status))
    }
    res
  }
}

local({
  ns <- asNamespace("cfbfastR")
  if (!exists("get_req", envir = ns, inherits = FALSE)) return()
  original_get_req <- get("get_req", envir = ns, inherits = FALSE)

  throttled_get_req <- cfbd_test_get_req(original_get_req)

  utils::assignInNamespace("get_req", throttled_get_req, ns = "cfbfastR")
  withr::defer(
    utils::assignInNamespace("get_req", original_get_req, ns = "cfbfastR"),
    envir = testthat::teardown_env()
  )
})

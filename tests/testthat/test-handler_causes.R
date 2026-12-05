# A wrapper's tryCatch() error handler must name the cause of a failure, not
# only "no data available": a 429, a 403 and a parse bug otherwise read like an
# empty result. Every request is made to fail offline, and every function with
# a block-bodied tryCatch() error handler must pass that cause on, without the
# error escaping.

# Functions this setup cannot exercise, with why.
.handler_cause_skip <- c(
  .espn_cfb_pbp_line = "no request to fail",
  cfbd_pbp_data = "a failed plays request is raised, not handled",
  cfbd_pbp_data_v2 = "a failed plays request is raised, not handled",
  build_cfb_db = "aborts on purpose, with the cause as parent = e"
)

.handler_cause_args <- list(
  year = 2024L, season = 2024L, game_id = 401628374L, team_id = 2633L,
  athlete_id = 4426333L, team = "Texas", week = 1L, event_id = 401628374L,
  coach_id = 1L, franchise_id = 1L, position_id = 1L, venue_id = 1L,
  award_id = 1L, player_id = 1L, group_id = 80L, type = 1L,
  season_type = "regular", date = 20240907, id = 1L, drive_id = 1L,
  play_id = 1L, team1 = "Texas", team2 = "Oklahoma", down = 1L,
  distance = 10L, search_term = "Ewers", label = "punting",
  full_url = "https://api.collegefootballdata.com/punting/players/season?year=2024"
)

# Memoised helpers (.espn_cfb_team_lookup, ...) hide their body behind
# memoise's wrapper; test the function underneath.
.unmemoise <- function(f) {
  if (requireNamespace("memoise", quietly = TRUE) && memoise::is.memoised(f)) {
    environment(f)$`_f`
  } else {
    f
  }
}

test_that("error handlers report the cause of a failed request", {
  ns <- asNamespace("cfbfastR")
  # Selected by handler shape, not by whether it already reports the cause,
  # so a handler that loses conditionMessage() fails here instead of
  # silently dropping out of the list.
  has_block_handler <- function(nm) {
    f <- .unmemoise(get(nm, envir = ns))
    if (!is.function(f) || is.primitive(f)) return(FALSE)
    b <- paste(deparse(body(f)), collapse = "\n")
    grepl("tryCatch", b, fixed = TRUE) && grepl("error = function(e) {", b, fixed = TRUE)
  }
  fns <- Filter(has_block_handler, ls(ns, all.names = TRUE))
  expect_true(all(names(.handler_cause_skip) %in% fns))
  fns <- setdiff(fns, names(.handler_cause_skip))
  # The cfbd_*(), espn_*(), fox_cfb_*() and yahoo_cfb_*() wrappers moved to
  # the one-line `.cfb_handle_error()` handler, which re-raises instead of
  # reporting; test-error_handling.R, test-error_handling_espn.R and
  # test-error_handling_fox_yahoo.R cover them. The 9 left are enrichment
  # lookups that warn and fall back (CFBD season roster; ESPN team, position,
  # athlete, roster, the two game-meta helpers, pbp sidecar) and espn_cfb_game_player_box()'s
  # per-athlete handler.
  expect_gte(length(fns), 9L)

  withr::local_options(cfbfastR.test_request_delay = 0)
  withr::local_envvar(CFBD_API_KEY = "test-key")
  # Wrappers call memoised lookups; don't leave failed results cached for later tests.
  espn_cfb_clear_cache()
  withr::defer(espn_cfb_clear_cache())
  local_mocked_bindings(
    req_perform = function(...) stop("mock outage"),
    .package = "httr2"
  )

  silent <- character()
  escaped <- character()
  for (nm in fns) {
    f <- .unmemoise(get(nm, envir = ns))
    args <- .handler_cause_args[intersect(names(formals(f)), names(.handler_cause_args))]
    msgs <- character()
    withCallingHandlers(
      tryCatch(
        do.call(f, args),
        # A wrapper whose own handler re-raises (espn_cfb_game_player_box()
        # keeps a block handler for its roster lookup) passes the cause on as
        # the parent.
        cfbfastR_error = function(e) {
          if (nm == "espn_cfb_game_player_box") msgs <<- c(msgs, conditionMessage(e$parent))
          else escaped <<- c(escaped, nm)
        },
        error = function(e) escaped <<- c(escaped, nm)
      ),
      message = function(m) {
        msgs <<- c(msgs, conditionMessage(m))
        invokeRestart("muffleMessage")
      },
      warning = function(w) invokeRestart("muffleWarning")
    )
    if (!any(grepl("mock outage", msgs, fixed = TRUE))) silent <- c(silent, nm)
  }
  expect_identical(escaped, character())
  expect_identical(setdiff(silent, escaped), character())
})

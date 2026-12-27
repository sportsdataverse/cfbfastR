

# ESPN sometimes answers a season with no standings, or fails: that is "no data at
# test time" for the season asked, and the skip says what ESPN or the function said.
standings_or_skip <- function(year, ...) {
  said <- character(0)
  x <- withCallingHandlers(
    espn_cfb_standings(year = year, ...),
    message = function(m) {
      said <<- c(said, trimws(conditionMessage(m)))
      invokeRestart("muffleMessage")
    }
  )
  expect_s3_class(x, "data.frame")
  if (!"stat_name" %in% colnames(x)) { # only the query columns, or none
    skip(paste(c(paste0("No ESPN standings for ", year, " at test time."), said), collapse = " "))
  }
  x
}

test_that("ESPN CFB Standings", {
  skip_on_cran()

  cols <- c(
    "season", "season_type", "group_id", "team_id", "record_type",
    "record_name", "record_summary", "stat_name", "abbreviation",
    "display_name", "value", "display_value", "team_ref"
  )

  x <- standings_or_skip(2024)
  y <- standings_or_skip(2023)

  expect_in(cols, colnames(x))
  expect_in(cols, colnames(y))

  # team_detail = TRUE (default) joins friendly team fields next to team_id.
  expect_in(
    c("team_name", "team_abbreviation", "team_location",
      "team_display_name", "team_alternate_color", "team_logo_href",
      "team_logo_dark_href"),
    colnames(x)
  )
  expect_true(any(!is.na(x$team_name)))
  expect_true(any(!is.na(x$team_logo_href)))
})

test_that("ESPN CFB Standings - team_detail = FALSE", {
  skip_on_cran()

  x <- standings_or_skip(2024, team_detail = FALSE)

  # team_detail = FALSE skips the catalog join.
  expect_false("team_name" %in% colnames(x))
})

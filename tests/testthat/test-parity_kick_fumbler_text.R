### Parity oracle: sdv-py's `_fumbler_name`, `_is_fair_catch`, `_fair_catch_spot`
### and the end spot of a flagged kickoff touchback -> .pbp_fumbler_name(),
### .is_fair_catch(), .fair_catch_spot(), .kickoff_touchback_end().
###
### `kick_fumbler_text_oracle.csv.gz` holds real ESPN play texts from seven
### seasons; see fixtures/parity/README.md for the draw and the commit.

read_oracle <- function(kind) {
  path <- testthat::test_path("fixtures", "parity", "kick_fumbler_text_oracle.csv.gz")
  skip_if_not(file.exists(path), "kick and fumbler text oracle not present")
  o <- utils::read.csv(path, colClasses = "character", na.strings = "", encoding = "UTF-8")
  o[o$kind == kind, ]
}

test_that("the fumbler is the player sdv-py reads from the text", {
  testthat::skip_on_cran()
  o <- read_oracle("fumble")
  expect_identical(.pbp_fumbler_name(o$text, NA_character_), o$fumbler)
  expect_identical(.pbp_fumbler_name(o$text, "Zz Frag"), o$fumbler_frag)
  # both outcomes of the fallback are in the sample, or the second check proves nothing
  expect_gt(sum(is.na(o$fumbler) & !is.na(o$fumbler_frag)), 0L)
  expect_gt(sum(is.na(o$fumbler) & is.na(o$fumbler_frag)), 0L)
})

test_that("a kickoff's fair catch and flagged touchback end where sdv-py puts them", {
  testthat::skip_on_cran()
  o <- read_oracle("kick")
  expect_identical(.is_fair_catch(o$text), o$fair_catch == "true")
  expect_identical(.fair_catch_spot(o$text), as.numeric(o$spot))
  expect_identical(.kickoff_touchback_end(o$text, 75), as.numeric(o$end))
  expect_gte(sum(o$end != "75"), 20L)
})

test_that("a fragment that cuts a word names nobody", {
  # 320212305 style: the 25 characters before "fumble" begin mid-name
  text <- "for a loss of 3 yards to the Kans 30, fumbled"
  expect_identical(.pbp_fumbler_name(text, "h Brown rush"), NA_character_)
  expect_identical(.pbp_fumbler_name(text, "Brown"), "Brown")
  expect_identical(.pbp_fumbler_name(NA_character_, NA_character_), NA_character_)
})

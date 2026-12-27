### Which team each "recovered by" clause names, on real play texts beside sdv-py.
###
### recovery_sides_oracle.parquet holds the 1,504 distinct texts of 478 games of 2004 to 2026 that say
### "recovered by" or name a kick-catch interference, the two teams' names, and what sdv-py's
### `_parse_recovery_sides()` reads (commit and capture in fixtures/parity/README.md;
### data-raw/parity_recovery_sides_oracle.py).

test_that("every recovery clause names the team sdv-py reads", {
  skip_on_cran()
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(test_path("fixtures", "parity", "recovery_sides_oracle.parquet")))
  expect_equal(nrow(o), 1504L)
  # measured 2026-12-27: 1,426 plays with a clause that names a team, 27 with more than one clause
  expect_gte(sum(grepl("home|away", o$sides)), 1400L)
  expect_gte(sum(grepl("|", o$sides, fixed = TRUE)), 27L)

  got <- vapply(seq_len(nrow(o)), function(i) {
    tc <- .team_candidates(o$homeTeamAbbrev[i], o$awayTeamAbbrev[i], o$homeTeamName[i], o$awayTeamName[i],
                           o$homeTeamNameAlt[i], o$awayTeamNameAlt[i], o$homeTeamMascot[i], o$awayTeamMascot[i])
    side <- .recovery_sides(trimws(o$text[i]), tc)
    paste(ifelse(is.na(side), "none", side), collapse = "|")
  }, character(1))
  bad <- which(got != o$sides)
  expect_equal(paste(o$id[bad], got[bad]), character(0))
})

test_that("a play with no text has no recovery", {
  tc <- .team_candidates("MICH", "OSU", "Michigan", "Ohio State", "Michigan", "Ohio St", "Wolverines", "Buckeyes")
  expect_equal(.recovery_sides(NA_character_, tc), character(0))
})

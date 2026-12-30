# The running score repaired as sportsdataverse-py repairs it, on eight real games of 2025
# (data-raw/parity_running_score_oracle.py), before any margin is read from it.

test_that(".repair_running_score() matches sportsdataverse-py row for row", {
  path <- test_path("fixtures", "parity", "running_score.csv")
  skip_if_not(file.exists(path), "parity fixture not shipped")
  plays <- utils::read.csv(path)
  plays$scoring <- plays$scoring == "true"
  for (game in split(plays, plays$game_id)) {
    for (side in c("home", "away")) {
      expect_identical(.repair_running_score(game[[side]], game$scoring), game[[paste0(side, "_fixed")]],
                       info = paste(game$game_id[1], side))
    }
  }
  moved <- plays$home != plays$home_fixed | plays$away != plays$away_fixed
  expect_gt(sum(moved), 20)
})

test_that("a missing score is left alone and does not count against a change", {
  expect_identical(.repair_running_score(c(0L, NA, 7L, 7L, 7L), rep(FALSE, 5)), c(0L, NA, 7L, 7L, 7L))
  expect_identical(.repair_running_score(7L, TRUE), 7L)
  expect_identical(.repair_running_score(integer(0), logical(0)), integer(0))
  # not known to be a scoring play: the rise stays
  expect_identical(.repair_running_score(c(0L, 7L, 0L, 0L), NA[c(1, 1, 1, 1)]), c(0L, 7L, 0L, 0L))
})

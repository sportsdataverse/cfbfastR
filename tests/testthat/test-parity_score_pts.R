# `score_pts` on seven real games whose CFBD scores are wrong for stretches of rows. The plays are those of
# the published cfbfastR_cfb_pbp file; `margin_move` is the `score_pts` it held, and `espn_pts` is
# `pos_score_pts` of the same play id in the espn_cfb_pbp file, which sportsdataverse-py builds from ESPN's
# own list, signed for the team in `offense_play` (on a kickoff the kicking team, not ESPN's receiver).

test_that("score_pts is what the play scored, as in sportsdataverse-py, where the feed's score is wrong", {
  path <- test_path("fixtures", "parity", "score_pts.csv.gz")
  skip_if_not(file.exists(path), "parity fixture not shipped")
  plays <- utils::read.csv(path, colClasses = c(id_play = "character"))
  plays$scoring <- plays$scoring == "true"
  plays[c("play_text", "down", "distance", "yards_to_goal", "yards_gained")] <- list("", 1, 10, 75, 0)
  plays$defense_play <- ifelse(plays$offense_play == plays$home, plays$away, plays$home)
  plays$play_order <- seq_len(nrow(plays))
  # the one play the scores cannot settle: 401282218 ends with a safety against Rice (-2) on a row that takes
  # two points off Southern Miss, so neither the best score so far nor the margin's move shows it
  last_safety <- plays$id_play == "401282218104999904"
  expect_identical(plays$espn_pts[last_safety], -2L)
  plays$espn_pts[last_safety] <- 0L

  wrong <- 0
  kept <- 0
  for (g in split(plays, plays$game_id)) {
    out <- .pbp_add_play_counts(g)
    expect_identical(out$id_play, g$id_play)
    known <- !is.na(g$espn_pts)
    expect_equal(out$score_pts[known], g$espn_pts[known], info = as.character(g$game_id[1]))
    expect_lte(max(abs(out$score_pts)), 8)
    expect_false(any(startsWith(names(out), ".")))
    wrong <- wrong + sum(g$margin_move[known] != g$espn_pts[known])
    kept <- kept + sum(out$score_pts != 0 & out$pos_score_pts == 0)
  }
  expect_gt(wrong, 30)
  # a touchdown after rows that showed a later score: nothing by the best score so far
  expect_gt(kept, 0)
})

test_that(".offense_points keeps the margin's move only when the play can have scored it", {
  p <- .offense_points(
    own = c(0, 0, 0, 0, 0, 0, 7, 3, 0),
    move = c(7, 8, 27, 3, 10, -7, -20, 3, NA),
    play_type = c(
      "Rushing Touchdown", "Passing Touchdown", "Rushing Touchdown", "Field Goal Good", "Field Goal Good",
      "Interception Return Touchdown", "Rushing Touchdown", "Field Goal Good", "Safety"
    ),
    scored = TRUE
  )
  expect_identical(p, c(7, 8, 0, 3, 0, -7, 7, 3, 0))
  # only part of the touchdown is above the best score so far (401425415: 7 to 10 after a row that showed 9)
  expect_identical(.offense_points(c(1, 1, 6), c(7, 20, 8), rep("Passing Touchdown", 3), rep(TRUE, 3)), c(7, 1, 6))
  # a field goal is judged by its own 3 points, whatever the plays around it are worth; and a move to the
  # team the type does not credit is the feed's error (401282218's last row: a safety against the offense, +2)
  expect_identical(.offense_points(c(7, 0, 0), c(7, -7, 2), c("Passing Touchdown", "Field Goal Good", "Safety"),
                                   rep(TRUE, 3), c(1, 1, -1)), c(7, 0, 0))
  # no scoring play, no points, whatever the margin does
  expect_identical(.offense_points(c(0, 0), c(7, 34), c("Rush", "Kickoff"), c(FALSE, FALSE)), c(0, 0))
})

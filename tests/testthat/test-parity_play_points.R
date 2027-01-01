# Points on the play that scored them, on six real games of 2025. The scores are CFBD's (repaired, from
# the published cfbfastR_cfb_pbp file); `espn_pts` is `pos_score_pts` of the same play id in the published
# espn_cfb_pbp file, which sportsdataverse-py builds from ESPN's fuller list of plays.

play_points <- function(g) {
  tt <- .pbp_play_types()
  credits_home <- ifelse(g$play_type %in% tt$offense_score, g$pos_home,
    ifelse(g$play_type %in% tt$defense_score, !g$pos_home, NA)
  )
  p <- .play_points(g$home, g$away, g$scored, g$play_type, credits_home)
  p$pts <- ifelse(g$pos_home, p$home_pts - p$away_pts, p$away_pts - p$home_pts)
  p
}

test_that("each play's points match sportsdataverse-py on ESPN's plays", {
  path <- test_path("fixtures", "parity", "play_points.csv")
  skip_if_not(file.exists(path), "parity fixture not shipped")
  plays <- utils::read.csv(path, colClasses = c(id_play = "character"))
  plays$scored <- plays$scored == "TRUE"
  plays$pos_home <- plays$pos_home == "TRUE"
  before <- 0
  for (g in split(plays, plays$game_id)) {
    p <- play_points(g)
    known <- !is.na(g$espn_pts)
    expect_identical(p$pts[known], as.numeric(g$espn_pts[known]), info = as.character(g$game_id[1]))
    before <- before + sum(.pos_score_pts(g$home, g$away, g$pos_home)[known] != g$espn_pts[known])
    # points move, no score does: the last row stands, and no play is worth more than 8
    expect_identical(c(p$home[nrow(g)], p$away[nrow(g)]), c(g$home[nrow(g)], g$away[nrow(g)]))
    expect_lte(max(abs(p$pts)), 8)
  }
  expect_gt(before, 5)
})

test_that("points of missing plays belong to no row, and late points to the play that scored", {
  # a kickoff after a missing quarter; a field goal after a missing touchdown (401752687: 0 to 10)
  p <- .play_points(c(0, 34, 34), c(0, 0, 0), c(FALSE, FALSE, FALSE), c("Rush", "Kickoff", "Rush"), c(NA, NA, NA))
  expect_identical(p$home_pts, c(0, 0, 0))
  p <- .play_points(c(0, 10), c(0, 0), c(FALSE, TRUE), c("Rush", "Field Goal Good"), c(NA, TRUE))
  expect_identical(p$home_pts, c(0, 3))
  # a field goal whose three points show on the kickoff, past a timeout
  p <- .play_points(
    c(7, 7, 7, 10), c(0, 0, 0, 0), c(TRUE, TRUE, FALSE, FALSE),
    c("Rushing Touchdown", "Field Goal Good", "Timeout", "Kickoff"), c(TRUE, TRUE, NA, NA)
  )
  expect_identical(p$home, c(7, 10, 10, 10))
  expect_identical(p$home_pts, c(7, 3, 0, 0))
  # a try's point on the kickoff
  p <- .play_points(c(0, 0, 0), c(6, 7, 7), c(TRUE, FALSE, FALSE), c("Passing Touchdown", "Kickoff", "Rush"), c(FALSE, NA, NA))
  expect_identical(p$away, c(7, 7, 7))
  expect_identical(p$away_pts, c(7, 0, 0))
  # past a period's end too, but never another team's points
  type <- c("Rush", "Field Goal Good", "End Period", "Kickoff")
  p <- .play_points(c(0, 0, 0, 3), rep(0, 4), c(FALSE, TRUE, FALSE, FALSE), type, c(NA, TRUE, NA, NA))
  expect_identical(p$home_pts, c(0, 3, 0, 0))
  p <- .play_points(rep(0, 4), c(0, 0, 0, 3), c(FALSE, TRUE, FALSE, FALSE), type, c(NA, TRUE, NA, NA))
  expect_identical(p$away_pts, c(0, 0, 0, 0))
  # the next play scores for the other team: the field goal still gets its three
  p <- .play_points(
    c(0, 0, 3, 3), c(0, 0, 7, 7), c(FALSE, TRUE, TRUE, FALSE),
    c("Rush", "Field Goal Good", "Kickoff Return Touchdown", "Rush"), c(NA, TRUE, FALSE, NA)
  )
  expect_identical(p$home_pts, c(0, 3, 0, 0))
  expect_identical(p$away_pts, c(0, 0, 7, 0))
  # a try with its own row gets its point, and the touchdown its six, on time or late
  type <- c("Passing Touchdown", "Extra Point Good", "Kickoff", "Rush")
  for (home in list(c(6, 7, 7, 7), c(6, 6, 7, 7), c(0, 7, 7, 7), c(0, 0, 7, 7), c(7, 7, 7, 7))) {
    p <- .play_points(home, rep(0, 4), c(TRUE, TRUE, FALSE, FALSE), type, c(TRUE, NA, NA, NA))
    expect_identical(p$home_pts, c(6, 1, 0, 0), info = paste(home, collapse = " "))
  }
  type[2] <- "Two-Point Conversion Good"
  p <- .play_points(c(0, 0, 8, 8), rep(0, 4), c(TRUE, TRUE, FALSE, FALSE), type, c(TRUE, NA, NA, NA))
  expect_identical(p$home_pts, c(6, 2, 0, 0))
  # both scores moved: the touchdown's own team keeps its seven (401757224)
  p <- .play_points(c(7, 7), c(20, 31), c(FALSE, TRUE), c("Rush", "Interception Return Touchdown"), c(NA, FALSE))
  expect_identical(p$away_pts, c(0, 7))
  # a safety typed as a penalty, on a row whose other score is wrong (401756953: 21-0, then 38-2)
  p <- .play_points(c(21, 38), c(0, 2), c(FALSE, TRUE), c("Rush", "Penalty (Safety)"), c(NA, NA))
  expect_identical(c(p$home_pts, p$away_pts), c(0, 0, 0, 2))
  p <- .play_points(c(21, 38), c(0, 9), c(FALSE, TRUE), c("Rush", "Uncategorized"), c(NA, NA))
  expect_identical(c(p$home_pts, p$away_pts), c(0, 0, 0, 0))
  # a scoring row with no type of its own (401532630: 14 to 28)
  p <- .play_points(c(3, 3), c(14, 28), c(FALSE, TRUE), c("Rush", "Uncategorized"), c(NA, NA))
  expect_identical(p$away_pts, c(0, 7))
  # a feed that opens below zero, missing scores and one-row games
  expect_identical(.play_points(c(-38, 7), c(-19, 0), c(FALSE, TRUE), c("Kickoff", "Passing Touchdown"), c(NA, TRUE))$home_pts, c(0, 7))
  expect_identical(.play_points(c(NA, 7), c(0, 0), c(FALSE, TRUE), c("Kickoff", "Passing Touchdown"), c(NA, TRUE))$home_pts, c(0, 7))
  expect_identical(.play_points(7, 0, FALSE, "Rush", NA)$home_pts, 0)
})

test_that("a row after missing plays starts from the score they left", {
  df <- data.frame(
    game_id = 401752723, id_play = as.character(1:4), play_type = c("Rush", "Kickoff", "Rush", "Rushing Touchdown"),
    play_text = "x", period = c(3, 4, 4, 4), play_order = 1:4, home = "Home", away = "Away",
    offense_play = c("Home", "Home", "Away", "Away"), defense_play = c("Away", "Away", "Home", "Home"),
    home_team_id = "1", away_team_id = "2", offense_play_id = c("1", "1", "2", "2"),
    defense_play_id = c("2", "2", "1", "1"), down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0,
    clock_minutes = 5, clock_seconds = 0, offense_score = c(38, 55, 0, 7), defense_score = c(0, 0, 55, 55),
    offense_timeouts = 3, defense_timeouts = 3
  )
  out <- .pbp_add_play_counts(df)
  expect_equal(out$pos_score_pts, c(0, 0, 0, 7))
  # the kickoff's possessing team is the receiver, down 55 before it as after it
  expect_equal(out$pos_score_diff_start, c(38, -55, -55, -55))
  expect_equal(out$score_diff_start, c(38, 55, -55, -55))
  expect_equal(out$score_pts, c(0, 0, 0, 7))
  expect_false(any(startsWith(names(out), ".")))
})

test_that("points posted early are moved only when they are what the play is worth", {
  rush <- c("Rush", "Rush", "Rushing Touchdown", "Kickoff")
  scored <- c(FALSE, FALSE, TRUE, FALSE)
  credits <- c(NA, NA, TRUE, NA)
  # seven on the row before the touchdown
  p <- .play_points(c(0, 7, 7, 7), rep(0, 4), scored, rush, credits)
  expect_identical(p$home_pts, c(0, 0, 7, 0))
  expect_identical(p$home, c(0, 0, 7, 7))
  # six early and the kick on the touchdown's own row, or on the next one
  expect_identical(.play_points(c(0, 6, 7, 7), rep(0, 4), scored, rush, credits)$home_pts, c(0, 0, 7, 0))
  expect_identical(.play_points(c(0, 6, 6, 7), rep(0, 4), scored, rush, credits)$home_pts, c(0, 0, 7, 0))
  # three is no touchdown, and another team's seven is not this play's: a missing play scored them
  expect_identical(.play_points(c(0, 3, 3, 3), rep(0, 4), scored, rush, credits)$home_pts, rep(0, 4))
  expect_identical(.play_points(rep(0, 4), c(0, 7, 7, 7), scored, rush, credits)$away_pts, rep(0, 4))
  # with points of its own the play keeps them, and the earlier seven stays with the missing play
  expect_identical(.play_points(c(0, 7, 14, 14), rep(0, 4), scored, rush, credits)$home_pts, c(0, 0, 7, 0))
  expect_identical(.play_points(c(0, 7, 14, 14), rep(0, 4), scored, rush, credits)$home, c(0, 7, 14, 14))
  # never past another scoring play: the first touchdown has its seven
  p <- .play_points(c(7, 7, 7), rep(0, 3), c(TRUE, FALSE, TRUE), c("Rushing Touchdown", "Kickoff", "Rushing Touchdown"), c(TRUE, NA, TRUE))
  expect_identical(p$home_pts, c(7, 0, 0))
  # a try with its own row keeps its one or two
  for (try in list(c("Extra Point Good", 1), c("Two-Point Conversion Good", 2))) {
    value <- as.numeric(try[2])
    for (early in c(6, 6 + value)) {
      p <- .play_points(c(0, early, early, 6 + value, 6 + value), rep(0, 5), c(FALSE, FALSE, TRUE, TRUE, FALSE),
                        c("Rush", "Rush", "Rushing Touchdown", try[1], "Kickoff"), c(NA, NA, TRUE, TRUE, NA))
      expect_identical(p$home_pts, c(0, 0, 6, value, 0))
      expect_identical(p$home, c(0, 0, 6, 6 + value, 6 + value))
    }
  }
  # integer scores stay integer, moved or not
  for (home in list(c(0L, 7L, 7L, 7L), c(0L, 0L, 7L, 7L))) {
    p <- .play_points(home, rep(0L, 4), scored, rush, credits)
    expect_identical(p$home, c(0L, 0L, 7L, 7L))
    expect_identical(p$away, rep(0L, 4))
  }
  # no side to credit, no move
  expect_identical(.play_points(c(0, 7, 7, 7), rep(0, 4), scored, rush, rep(NA, 4))$home_pts, rep(0, 4))
})

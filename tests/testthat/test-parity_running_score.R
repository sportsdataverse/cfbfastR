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

test_that("a kickoff return touchdown keeps its score when the timeout after it has the old one", {
  # Arkansas State at 401869933 (2026): 7-7, a return touchdown to 7-14, a Timeout row still at 7-7
  oracle <- utils::read.csv(test_path("fixtures", "parity", "play_order_oracle.csv.gz"), na.strings = "")
  g <- oracle[oracle$game_id == 401869933, ]
  g <- g[order(g$sdvpy_rank), ][1:45, ]
  df <- data.frame(
    game_id = g$game_id, id_play = g$id, play_type = g$type, play_text = g$text, period = g$period,
    play_order = seq_len(nrow(g)), home = "Home", away = "Away", offense_play = "Home", defense_play = "Away",
    home_team_id = "1", away_team_id = "2", offense_play_id = "1", defense_play_id = "2",
    down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0, clock_minutes = 5, clock_seconds = 0,
    offense_score = g$home_score, defense_score = g$away_score,
    offense_timeouts = 3, defense_timeouts = 3
  )
  i <- which(df$play_type == "Kickoff Return Touchdown")
  timeout <- df[i, ]
  timeout$play_type <- "Timeout"
  timeout$defense_score <- 7
  df <- rbind(df[seq_len(i), ], timeout, df[-seq_len(i), ])
  df$play_order <- seq_len(nrow(df))
  by_type <- .pbp_add_play_counts(df)
  expect_equal(by_type$defense_score[i + 0:2], c(14, 14, 14))
  # a good try scores as well, with no flag from the feed
  for (try in c("Extra Point Good", "Two-Point Conversion Good")) {
    df$play_type[i] <- try
    expect_equal(.pbp_add_play_counts(df)$defense_score[i + 0:2], c(14, 14, 14), info = try)
  }
  # ESPN's own flag counts too, on a score filed as another type
  df$play_type[i] <- "Kickoff"
  expect_equal(.pbp_add_play_counts(df)$defense_score[i], 7)
  df$feed_scoring <- df$play_order == i
  flagged <- .pbp_add_play_counts(df)
  expect_equal(flagged$defense_score[i + 0:2], c(14, 14, 14))
  expect_false("feed_scoring" %in% names(flagged))
})

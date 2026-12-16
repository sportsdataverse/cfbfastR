# yds_penalty against sportsdataverse-py: the foul's enforced yards, signed by
# the fouling side in the offense's frame (positive when the defense was
# flagged, negative when the offense was). The oracle holds every
# penalty-flagged row of real 2006, 2014 and 2025 games as sdv-py's
# CFBPlayProcess wrote them (fixtures/parity/README.md,
# data-raw/parity_yds_penalty_oracle.py). R's own penalty_detection(),
# .pbp_clean_pbp_dat(), add_yardage() and .pbp_add_attribution_cols() run on
# them.

ydspen_path <- testthat::test_path("fixtures", "parity", "yds_penalty_oracle.parquet")

ydspen_oracle <- function() {
  skip_on_cran()
  skip_if_not(file.exists(ydspen_path), "yds_penalty fixture not generated")
  skip_if_not_installed("arrow")
  as.data.frame(arrow::read_parquet(ydspen_path))
}

run_ydspen <- function(o) {
  out <- lapply(split(o, o$season), function(g) {
    s <- g$season[1]
    df <- data.frame(
      game_id = g$game_id, season = s, id_play = g$id, play_type = g$orig_play_type,
      play_text = g$play_text, period = g$period.number, down = g$start.down,
      distance = g$start.distance, yards_to_goal = g$start.yardsToEndzone,
      yards_gained = g$statYardage, change_of_poss = as.integer(g$change_of_poss %in% TRUE),
      change_of_pos_team = 0,
      pos_team_id = as.character(g$pos_team), def_pos_team_id = as.character(g$def_pos_team),
      homeTeamId = as.character(g$homeTeamId), awayTeamId = as.character(g$awayTeamId),
      homeTeamName = g$homeTeamName, awayTeamName = g$awayTeamName,
      homeTeamMascot = g$homeTeamMascot, awayTeamMascot = g$awayTeamMascot,
      homeTeamAbbrev = g$homeTeamAbbrev, awayTeamAbbrev = g$awayTeamAbbrev,
      homeTeamNameAlt = g$homeTeamNameAlt, awayTeamNameAlt = g$awayTeamNameAlt,
      stringsAsFactors = FALSE
    )
    df <- penalty_detection(df)
    df <- .pbp_clean_pbp_dat(df, season = s)
    df <- add_yardage(df, season = s)
    .pbp_add_attribution_cols(df)
  })
  r <- do.call(rbind, out)
  r[match(o$id, r$id_play), , drop = FALSE]
}

# family counts per season, EXPECTED in data-raw/parity_yds_penalty_oracle.py
EXPECTED_YDSPEN <- list(
  "2006/declined" = 7L, "2006/declined_enforced" = 2L, "2006/defense" = 51L, "2006/offense" = 80L,
  "2006/offsetting" = 3L, "2006/other" = 4L, "2006/over_cap" = 4L, "2006/penalty_typed_pass" = 10L,
  "2014/declined" = 9L, "2014/declined_enforced" = 2L, "2014/defense" = 44L, "2014/offense" = 61L,
  "2014/offsetting" = 2L, "2014/other" = 3L, "2014/over_cap" = 10L,
  "2014/penalty_typed_pass" = 33L, "2014/text_negative" = 40L, "2025/declined" = 8L,
  "2025/declined_enforced" = 2L, "2025/defense" = 25L, "2025/offense" = 49L,
  "2025/offsetting" = 2L, "2025/other" = 2L, "2025/over_cap" = 4L, "2025/penalty_typed_pass" = 36L,
  "2025/text_negative" = 11L
)

same_num <- function(a, b) (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b)

test_that("the fixture holds the rows it was written against", {
  o <- ydspen_oracle()
  tab <- table(paste(o$season, o$family, sep = "/"))
  expect_equal(as.list(tab), EXPECTED_YDSPEN)
})

test_that("yds_penalty and penalty_yards_signed match sdv-py row for row", {
  o <- ydspen_oracle()
  r <- run_ydspen(o)
  expect_false(anyNA(r$id_play))
  # The oracle predates the enforced-foul team (owner decision 2026-12-15,
  # test-parity_enforced_team.R) and "TEXASSAN" as UTSA: LSU, whose foul was
  # enforced after TECH's was declined, and UTSA on two 2014 fouls the oracle
  # charged to Houston are now penalized, so the sign flips.
  flip <- o$id %in% c("401752687103865802", "400547644104867602", "400547644104964101")
  want <- as.numeric(o$yds_penalty) * ifelse(flip, -1, 1)
  bad <- !same_num(as.numeric(r$yds_penalty), want)
  expect_equal(sum(bad), 0L, info = paste(head(o$id[bad], 5), collapse = " "))
  bad <- r$penalty_yards_signed != o$penalty_yards_signed * ifelse(flip, -1L, 1L)
  expect_equal(sum(bad), 0L, info = paste(head(o$id[bad], 5), collapse = " "))
  expect_equal(sum(flip), 3L)
})

test_that("the sign is the fouling side's, and the release printed it otherwise", {
  o <- ydspen_oracle()
  r <- run_ydspen(o)
  y <- as.numeric(r$yds_penalty)
  moved <- !is.na(y) & y != 0
  by_def <- moved & same_num(r$penalized_team, r$def_pos_team_id)
  by_off <- moved & same_num(r$penalized_team, r$pos_team_id)
  expect_true(all((by_def | by_off)[moved]))
  expect_true(all(y[by_def] > 0) && all(y[by_off] < 0))
  expect_gt(sum(by_def), 100L)
  expect_gt(sum(by_off), 100L)
  # the release (built 2026-12-14) holds the same yards, unsigned or printed
  rel <- as.numeric(o$release_yds_penalty)
  expect_true(all(same_num(abs(y), abs(rel))))
  expect_gt(sum(!same_num(y, rel)), 100L)
})

test_that("the box score charges each foul's yards to the penalized team", {
  o <- ydspen_oracle()
  r <- run_ydspen(o)
  box <- .pbp_boxscore_aggregate(r)
  # ESPN's box counts intentional grounding as 0 penalty yards (its loss is the play result)
  grounding <- grepl("intentional grounding", o$play_text, ignore.case = TRUE)
  moved <- r$penalty_yards_signed != 0 & !grounding
  key <- paste(r$game_id, r$penalized_team)[moved]
  want <- tapply(abs(r$penalty_yards_signed[moved]), key, sum)
  have <- stats::setNames(box$penalty_yds, paste(box$game_id, box$team_key))
  # a team that never had the ball in these penalty rows has no box row
  keep <- names(want) %in% names(have)
  expect_gt(sum(keep), 40L)
  expect_equal(unname(have[names(want)[keep]]), unname(as.numeric(want[keep])))
})

test_that("a declined or offsetting foul moves no yards unless another is enforced", {
  o <- ydspen_oracle()
  r <- run_ydspen(o)
  y <- as.numeric(r$yds_penalty)
  expect_true(all(y[o$family %in% c("declined", "offsetting")] == 0))
  expect_true(all(y[o$family == "declined_enforced"] != 0))
  expect_true(all(is.na(y[o$family == "over_cap"])))
})

test_that("the bound reads the season argument when the frame has no season", {
  skip_on_cran()
  df <- data.frame(
    pos_team_id = c("1", "1"), def_pos_team_id = c("2", "2"),
    play_text = c("Team penalty 30 yard holding accepted.", "Team penalty 5 yard false start accepted."),
    penalty_detail = c("Holding", "False Start"), yds_penalty = c(30, 5),
    stringsAsFactors = FALSE
  )
  # an offensive foul: negative; 30 is past the 25-yard bound from 2014, not the 50 before
  expect_equal(.pbp_add_attribution_cols(df, season = 2014)$yds_penalty, c(NA, -5))
  expect_equal(.pbp_add_attribution_cols(df, season = 2013)$yds_penalty, c(-30, -5))
  expect_equal(.pbp_add_attribution_cols(df, season = 2013)$penalty_yards_signed, c(-30L, -5L))
})

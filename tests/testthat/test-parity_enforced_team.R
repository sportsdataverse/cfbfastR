# A play that declines or offsets one foul and enforces another penalizes the
# team whose foul was ENFORCED (owner decision 2026-12-15), as
# sportsdataverse-py reads it. The oracle holds every such row of the
# 2004-2026 espn_cfb_pbp release with sdv-py's penalized team
# (fixtures/parity/README.md, data-raw/parity_enforced_team_oracle.py). R's own
# penalty_detection() and .pbp_add_attribution_cols() run on them.

et_path <- testthat::test_path("fixtures", "parity", "enforced_team_oracle.parquet")

et_oracle <- function() {
  skip_on_cran()
  skip_if_not(file.exists(et_path), "enforced_team fixture not generated")
  skip_if_not_installed("arrow")
  as.data.frame(arrow::read_parquet(et_path))
}

run_et <- function(o) {
  df <- data.frame(
    game_id = o$game_id, season = o$season, id_play = o$id, play_type = o$orig_play_type,
    play_text = o$play_text, period = 1, down = 1, distance = 10, yards_to_goal = 50,
    yards_gained = 0, pos_team_id = as.character(o$pos_team_id),
    def_pos_team_id = as.character(o$def_pos_team_id),
    homeTeamId = as.character(o$homeTeamId), awayTeamId = as.character(o$awayTeamId),
    homeTeamName = o$homeTeamName, awayTeamName = o$awayTeamName,
    homeTeamMascot = o$homeTeamMascot, awayTeamMascot = o$awayTeamMascot,
    homeTeamAbbrev = o$homeTeamAbbrev, awayTeamAbbrev = o$awayTeamAbbrev,
    homeTeamNameAlt = o$homeTeamNameAlt, awayTeamNameAlt = o$awayTeamNameAlt,
    stringsAsFactors = FALSE
  )
  .pbp_add_attribution_cols(penalty_detection(df))
}

test_that("the fixture holds the rows it was written against", {
  o <- et_oracle()
  expect_equal(nrow(o), 663L)
  expect_equal(sum(o$expected_penalized_team != o$release_penalty_team_id), 12L)
})

test_that("the enforced foul's team is penalized, as sdv-py reads it", {
  o <- et_oracle()
  r <- run_et(o)
  bad <- r$penalized_team != as.character(o$expected_penalized_team)
  expect_equal(sum(bad %in% TRUE | is.na(bad)), 0L, info = paste(head(o$id[bad %in% TRUE], 5), collapse = " "))
  # the 12 rows that named another team before
  moved <- o$expected_penalized_team != o$release_penalty_team_id
  expect_true(all(r$penalized_team[moved] == as.character(o$expected_penalized_team[moved])))
  # the 2012 feed cuts Texas-San Antonio to "TEXASSAN"
  expect_equal(r$penalized_team[o$id == "322592247167"], "2636")
  # the yards are signed by that team: positive when the defense is penalized
  signed <- r$penalty_yards_signed
  charged_def <- r$penalized_team == r$def_pos_team_id
  expect_true(all(signed[charged_def] >= 0) && all(signed[!charged_def] <= 0))
  expect_gt(sum(signed[moved] != 0), 5L)
})

test_that("the enforced clause is read from each era's text", {
  skip_on_cran()
  txt <- c(
    # 2025 vendor: the enforced foul follows the declined one
    "PENALTY WIS Offside declined ORE Personal Foul (#72 I.Laloulu) 15 yards from WIS05 to WIS20",
    # 2014-24: the enforced PENALTY clause
    "PENALTY KU holding declined, PENALTY CM holding (BOCKHEIM, Joe) 10 yards to the CM24, 1st and 10",
    # 2023-24: "Before the snap," is not a team
    "PENALTY HOU Offsides on HOLMES JR., Anthony declined Before the snap, HOU Illegal Substitution enforced 5 yards from the HOU31 to the HOU26. NO PLAY",
    # 2005-13 comma clause
    "Clem penalty 15 yd Pass Interference on Coty Sensabaugh declined, VTech penalty 15 yd Unsportsmanlike on Jarrett Boykin accepted",
    # nothing declined: the whole text
    "PENALTY BYU False Start 5 yards to the BYU20"
  )
  got <- .pbp_penalty_team_text(txt, c(TRUE, TRUE, TRUE, TRUE, FALSE), FALSE)
  expect_equal(got[1], "PENALTY ORE Personal Foul (#72 I.Laloulu) 15 yards from WIS05 to WIS20")
  expect_match(got[2], "^PENALTY CM holding")
  expect_match(got[3], "^PENALTY HOU Illegal Substitution")
  expect_match(got[4], "VTech penalty 15 yd Unsportsmanlike")
  expect_equal(got[5], txt[5])
})

test_that("an offsetting pair the feed cut off and an overturned call's note enforce nothing", {
  txt <- c(
    "SAN DIEGO ST penalty 0 yard personal foul off-setting accepted, SAN DIEGO ST penalty 0 yard personal foul off-setti",
    paste0("rush right for 8 yards loss to the SU22. CALL OVERTURNED. (Original Play: (06:12) Shotgun #10 C.Johnson ",
           "pass incomplete short right thrown to SU22 PENALTY SU Chop Block declined)"),
    "WESTRN KENTUCKY penalty face mask declined, WESTRN KENTUCKY penalty 0 yard intentional grounding on Kawaun Jakes accepted.",
    "WESTRN KENTUCKY penalty 0 yard intentional grounding on Kawaun Jakes accepted, WESTRN KENTUCKY penalty face mask declined."
  )
  expect_equal(.pbp_penalty_enforced(txt), c(FALSE, FALSE, TRUE, TRUE))
})

test_that("the box score counts the enforced foul of a mixed play and charges its team", {
  skip_on_cran()
  txt <- "PENALTY WIS Offside declined ORE Personal Foul (#72 I.Laloulu) 15 yards from WIS05 to WIS20"
  pbp <- data.frame(
    game_id = "1", season = 2025L, pos_team_id = c("10", "20", "10", "10"),
    def_pos_team_id = c("20", "10", "20", "20"), rush = c(1, 1, 0, 0), pass = 0,
    penalty_flag = c(0, 0, 1, 1), penalty_declined = c(0, 0, 1, 1),
    penalty_offset = 0, penalty_team_id = c(NA, NA, "20", "10"),
    penalty_yards_signed = c(0, 0, 15, 0),
    play_text = c("run", "run", txt, "PENALTY BYU Holding declined"),
    stringsAsFactors = FALSE
  )
  a <- .pbp_boxscore_aggregate(pbp)
  # the declined-only foul is not counted; the enforced one goes to team 20
  expect_equal(a$penalties[a$team_key == "20"], 1L)
  expect_equal(a$penalty_yds[a$team_key == "20"], 15)
  expect_equal(a$penalties[a$team_key == "10"], 0L)

  # only an ENFORCED intentional grounding counts 0 yards
  pbp$play_text[3] <- "PENALTY WIS Intentional Grounding declined ORE Personal Foul 15 yards from WIS05 to WIS20"
  a <- .pbp_boxscore_aggregate(pbp)
  expect_equal(a$penalty_yds[a$team_key == "20"], 15)
  pbp$play_text[3] <- "PENALTY WIS Holding declined ORE Intentional Grounding 15 yards from WIS05 to WIS20"
  a <- .pbp_boxscore_aggregate(pbp)
  expect_equal(a$penalty_yds[a$team_key == "20"], 0)
})

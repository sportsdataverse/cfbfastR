# Pass / rush flags on fumble plays and receiving yards on a lateral after the
# catch, against sportsdataverse-py (ACC-2026-0344). The
# oracle holds the 2025 espn_cfb_pbp release rows of each family with sdv-py's
# own flags and ESPN's own play type (fixtures/parity/README.md,
# data-raw/parity_fumble_pass_oracle.py). R's own penalty_detection(),
# .pbp_clean_pbp_dat(), add_yardage() and NO PLAY erase run on them.

fumble_path <- testthat::test_path("fixtures", "parity", "fumble_pass_oracle.parquet")

fumble_oracle <- function() {
  skip_on_cran()
  skip_if_not(file.exists(fumble_path), "fumble_pass fixture not generated")
  skip_if_not_installed("arrow")
  as.data.frame(arrow::read_parquet(fumble_path))
}

run_fumble_rule <- function(o, play_type = o$orig_play_type) {
  df <- data.frame(
    game_id = o$game_id, season = 2025L, id_play = o$id, play_type = play_type,
    play_text = o$play_text, period = 1, down = o$down, distance = o$distance,
    yards_to_goal = o$yards_to_goal, yards_gained = o$yards_gained,
    change_of_poss = as.integer(o$change_of_poss %in% TRUE), change_of_pos_team = 0
  )
  df <- penalty_detection(df)
  df <- .pbp_clean_pbp_dat(df, season = 2025L)
  df <- add_yardage(df, season = 2025L)
  .pbp_erase_no_play_snap(df)
}

flag_agrees <- function(r, o, flag, keep) {
  bad <- keep & (as.integer(r[[flag]] %in% 1) != as.integer(o[[flag]] %in% TRUE))
  expect_equal(sum(bad), 0L, info = paste(flag, paste(head(o$id[bad], 3), collapse = " ")))
}

test_that("the fixture holds the rows it was written against", {
  o <- fumble_oracle()
  expect_equal(
    as.list(table(o$family)[c("fumble_type", "fumble_run", "fumble_td_sack", "fumble_pick",
                              "lateral_catch")]),
    list(fumble_type = 76L, fumble_run = 402L, fumble_td_sack = 9L, fumble_pick = 8L,
         lateral_catch = 19L)
  )
})

test_that("ESPN's 2025+ Fumble type is a pass or a run, typed as sdv-py types it", {
  o <- fumble_oracle()
  r <- run_fumble_rule(o)
  k <- o$family == "fumble_type"
  # each of the 76 reads the same play type as sdv-py, the two picks whose
  # returner fumbled out of bounds "Interception Return", and a run that
  # fumbled out of bounds on fourth down stays "Fumble" (no strip-sack retype)
  expect_equal(r$play_type[k], o$sdv_play_type[k])
  expect_equal(sum(r$play_type[k] == "Interception Return"), 2L)
  expect_equal(r$play_type[o$id == "401752946852"], "Fumble")
  for (f in c("pass", "rush", "completion", "pass_attempt", "sack", "int")) flag_agrees(r, o, f, k)
  # sdv-py also counts an intercepted pass a target; cfbfastR's target rule
  # leaves interceptions out on every play type, so only those two differ
  flag_agrees(r, o, "target", k & r$play_type != "Interception Return")
  expect_equal(sum(k & r$pass == 1), 30L)
  expect_equal(sum(k & r$rush == 1), 42L)
})

test_that("a fumbled run in ESPN's 2025+ text is a rush, as sdv-py reads it", {
  o <- fumble_oracle()
  r <- run_fumble_rule(o)
  k <- o$family == "fumble_run"
  flag_agrees(r, o, "rush", k)
  flag_agrees(r, o, "pass", k)
  expect_equal(sum(k & r$rush == 1), sum(k & o$rush %in% TRUE))
  # the one the release leaves out is a NO PLAY snap R erases too
  expect_equal(sum(k & !(o$rush %in% TRUE)), 1L)
  # case-sensitive: a defensive score's appended try is not the play
  expect_false(stringr::str_detect("Keaton Thomas 24 Yd Fumble Return (Sawyer Robertson Run for Two-Point Conversion)",
                                   .RUSH_FUMBLE_TEXT_RE))
})

test_that("a strip-sack returned for a score is a pass and a sack, not a completion", {
  o <- fumble_oracle()
  k <- o$family == "fumble_td_sack"
  o <- o[k, , drop = FALSE]
  # ESPN's core-v2 feed, cfbfastR's input, types six of the nine "Fumble
  # Recovery (Opponent) Touchdown" (the summary feed sdv-py reads types none so)
  expect_equal(sum(o$core_v2_play_type == "Fumble Recovery (Opponent) Touchdown"), 6L)
  for (input in list(o$core_v2_play_type, o$orig_play_type)) {
    r <- run_fumble_rule(o, play_type = input)
    for (f in c("pass", "sack", "completion", "pass_attempt", "target")) flag_agrees(r, o, f, rep(TRUE, nrow(o)))
    expect_true(all(r$pass == 1 & r$sack == 1 & r$completion == 0))
  }
})

test_that("a pick whose returner fumbled is an interception and an attempt, not a completion", {
  o <- fumble_oracle()
  r <- run_fumble_rule(o)
  k <- o$family == "fumble_pick"
  # the 2025 release still books these a completion and no interception;
  # sdv-py books them as below from the next reprocess
  expect_true(all(o$completion[k]) && !any(o$int[k]))
  expect_true(all(r$pass[k] == 1 & r$pass_attempt[k] == 1 & r$int[k] == 1))
  expect_true(all(r$completion[k] == 0))
  # a target, as sdv-py books it (and as the release already has it)
  flag_agrees(r, o, "target", k)
})

test_that("a lateral after the catch is not the receiver's yards", {
  o <- fumble_oracle()
  r <- run_fumble_rule(o)
  k <- o$family == "lateral_catch"
  # the seven where the release read the lateral's yards as the catch's
  # ("lateral to" and "lat. to"); sdv-py reads the catch from the next
  # reprocess (12 is the UTEP row of #246's body)
  moved <- c("401754577814" = 15, "401757309896" = 12, "401762512767" = 5, "401762515377" = 1,
             "401752707104999901" = 7, "401754371104999901" = 4, "401769073104999901" = 2)
  expect_equal(r$yds_receiving[match(names(moved), o$id)], unname(moved))
  expect_equal(o$yds_receiving[match(names(moved), o$id)], c(-7, -3, -8, -2, -1, -4, 0))
  same <- k & !(o$id %in% names(moved))
  expect_equal(sum(same), 12L)
  expect_equal(r$yds_receiving[same], o$yds_receiving[same])
  # the same two Fumble-typed completions with a lateral read the catch too
  # (the release read the lateral's loss there as well)
  two <- match(c("401756944825", "401762857625"), o$id)
  expect_equal(r$yds_receiving[two], c(17, 2))
  expect_equal(o$yds_receiving[two], c(-9, -6))
})

test_that("a row read as both a rush and a pass is the play its text names first, as sdv-py", {
  skip_on_cran()
  # Real rows of the espn_cfb_pbp release (2014, 2015, 2017, 2019): a run that
  # fumbled, then the recovered ball thrown. sdv-py books each a rush only
  # (rush TRUE, pass FALSE in the release); both texts match, so without the
  # tie-break R books them both.
  df <- data.frame(
    game_id = c("400547746", "400603858", "400935297", "401114198"), season = 2019L,
    id_play = c("400547746102967801", "400603858102866101", "400935297104976601", "401114198104867901"),
    play_type = c("Fumble Recovery (Opponent)", rep("Fumble Recovery (Own)", 3)),
    play_text = c(
      "AJ Long run for a loss of 1 yard to the Syrac 33 AJ Long fumbled, recovered by Syrac AJ Long  AJ Long pass intercepted Robert Smith return for no gain to the Syrac 33",
      "Tyler Stewart run for no gain to the TexAM 11 Tyler Stewart fumbled, recovered by Nevad Tyler Stewart  Tyler Stewart pass incomplete to Jarred Gipson",
      "Troy Williams run for no gain to the USC 48 Troy Williams fumbled, recovered by Utah Troy Williams  Troy Williams pass incomplete",
      "Kedon Slovis run for no gain to the USC 41 Kedon Slovis fumbled, recovered by USC Kedon Slovis  Kedon Slovis pass incomplete"
    ),
    period = 1, down = 2, distance = 10, yards_to_goal = 60, yards_gained = 0,
    change_of_poss = 0L, change_of_pos_team = 0
  )
  expect_false(any(.pbp_pass_ruling(df$play_text)))
  out <- .pbp_clean_pbp_dat(penalty_detection(df))
  expect_equal(out$rush, rep(1, 4))
  expect_equal(out$pass, rep(0, 4))
  expect_false(.pbp_pass_ruling(NA_character_))
  # Reviewed rows of the 2026 release: the run stood, the pass is only the
  # reversed call's ("(Original Play: ... pass incomplete ...)"). sdv-py books
  # each a rush only. No release row 2004-2026 that reads as both names the
  # pass first, so the pass side of the rule has no real row to test.
  rev <- data.frame(
    game_id = c("401856787", "401858428", "401856851"), season = 2026L,
    id_play = c("401856787121", "401858428100", "401856851730"),
    play_type = c("Fumble Recovery (Opponent)", "Fumble Recovery (Own)", "Fumble Recovery (Opponent)"),
    play_text = c(
      "(06:12) Shotgun #10 C.Johnson rush right for 8 yards loss to the SU22 lateral to #6 T.Holly for 0 yards to the SU22 fumbled by #6 T.Holly at SU22 recovered by HOU #12 S.Fotu at SU22, End Of Play. The previous play is under automatic review - \"Backwards pass\". CALL OVERTURNED. (Original Play: (06:12) Shotgun #10 C.Johnson pass incomplete short right to #6 T.Holly thrown to SU22 QB hurried by #1 J.Yates PENALTY SU Chop Block declined)",
      "(07:04) Shotgun #12 B.Lowry rush left for 7 yards loss to the UOM44 fumbled by #12 B.Lowry at UOM44 recovered by WMU #24 O.Mataele at UOM44, End Of Play. The previous play is under automatic review - \"Fumble\". CALL OVERTURNED. (Original Play: (07:04) Shotgun #12 B.Lowry pass incomplete short left to #24 O.Mataele thrown to UOM43)",
      "(02:13) Shotgun #4 J.French IV rush left for 6 yards loss to the HOU42 lateral to #7 Z.Perry for 0 yards to the HOU42 fumbled by #7 Z.Perry at HOU42 recovered by HOU #17 C.Brathwaite at HOU39, End Of Play. The previous play is under automatic review - \"Backwards pass\". CALL OVERTURNED. (Original Play: (02:13) Shotgun #4 J.French IV pass incomplete short left to #7 Z.Perry thrown to HOU41)"
    ),
    period = 1, down = 2, distance = 10, yards_to_goal = 60, yards_gained = 0,
    change_of_poss = 0L, change_of_pos_team = 0
  )
  ruling <- stringr::str_remove(stringr::str_remove(rev$play_text, .QBR_REVIEW_TAIL_RE), .QBR_REVIEW_NOTE_RE)
  expect_true(all(ruling != rev$play_text))
  expect_false(any(.pbp_pass_ruling(rev$play_text)))
  out <- .pbp_clean_pbp_dat(penalty_detection(rev), season = 2026L)
  expect_equal(out$rush, rep(1, 3))
  expect_equal(out$pass, rep(0, 3))
})

test_that("a pick-six whose returner fumbled stays an interception touchdown, as sdv-py", {
  skip_on_cran()
  # 400934555104956001 (2017), ESPN type "Pass Interception Return": a pass,
  # a fumble and a change of possession on a touchdown, which the strip-sack
  # touchdown retype would read as a lost fumble without its interception guard
  df <- data.frame(
    game_id = "400934555", season = 2017L, id_play = "400934555104956001",
    play_type = "Pass Interception Return",
    play_text = "Nic Shimonek pass intercepted for a TD Jeff Gladney return for 93 yds for a TD Jeff Gladney fumbled, recovered by TCU Jeff Gladney for a TD, (Cole Bunce KICK)",
    period = 1, down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0,
    change_of_poss = 1L, change_of_pos_team = 1
  )
  out <- .pbp_clean_pbp_dat(penalty_detection(df), season = 2017L)
  # the release (sdv-py) types it "Interception Return Touchdown"
  expect_equal(out$play_type, "Interception Return Touchdown")
  expect_equal(c(out$pass, out$int), c(1, 1))
  # 262802084136 (2006), ESPN type "Pass Interception", no "for a TD" phrase
  # to retype it back: without the guard it becomes a lost fumble, no pick
  df2 <- data.frame(
    game_id = "262802084", season = 2006L, id_play = "262802084136", play_type = "Pass Interception",
    play_text = "Nate Davis pass intercepted by Kareem Byrom at the BalSt 43, returned for 42 yards, fumbled in the endzone, recovered by Ronald Hilaire for a TOUCHDOWN.",
    period = 1, down = 3, distance = 10, yards_to_goal = 57, yards_gained = 0,
    change_of_poss = 1L, change_of_pos_team = 1
  )
  out2 <- .pbp_clean_pbp_dat(penalty_detection(df2), season = 2006L)
  expect_equal(c(out2$pass, out2$int, out2$pass_attempt, out2$completion), c(1, 1, 1, 0))
  expect_true(out2$play_type %in% c("Interception Return", "Interception Return Touchdown"))
})

test_that("an interception is a pass on every interception type, as sdv-py books it", {
  skip_on_cran()
  # ESPN's summary feed types every 2010 pick "Pass Interception" (1,533
  # rows); the release (sdv-py) books each a pass. 302450005108 (2010):
  df <- data.frame(
    game_id = "302450005", season = 2010L, id_play = "302450005108", play_type = "Pass Interception",
    play_text = "David Isabelle pass intercepted by Brentley Harstad at the UAB 38, returned for 38 yards for a TOUCHDOWN.",
    period = 1, down = 2, distance = 10, yards_to_goal = 62, yards_gained = 0,
    change_of_poss = 1L, change_of_pos_team = 1
  )
  out <- .pbp_clean_pbp_dat(penalty_detection(df), season = 2010L)
  expect_equal(c(out$pass, out$int, out$pass_attempt, out$completion), c(1, 1, 1, 0))
})

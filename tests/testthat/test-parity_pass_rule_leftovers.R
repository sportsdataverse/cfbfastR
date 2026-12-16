# Pass-rule leftovers and kick, punt and fumble return yardage, against
# sportsdataverse-py on real espn_cfb_pbp release rows (2004-26). The rows and
# sdv-py's values come from data-raw/parity_pass_rule_leftovers_oracle.py. R's
# own penalty_detection(), .pbp_clean_pbp_dat(), add_yardage() and NO PLAY erase
# run on them, a season at a time.

leftover_path <- testthat::test_path("fixtures", "parity", "pass_rule_leftovers_oracle.parquet")

leftover_rows <- function() {
  skip_on_cran()
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(leftover_path))
  o[order(o$season), , drop = FALSE]
}

run_leftovers <- function(o, clean = .pbp_clean_pbp_dat) {
  out <- lapply(split(o, o$season), function(s) {
    type <- ifelse(is.na(s$orig_play_type), s$sdv_play_type, s$orig_play_type)
    df <- data.frame(
      game_id = s$game_id, season = s$season, id_play = s$id, play_type = type,
      play_text = s$play_text, period = 1, down = s$down, distance = s$distance,
      yards_to_goal = s$yards_to_goal, yards_gained = s$yards_gained,
      change_of_poss = as.integer(s$change_of_poss %in% TRUE), change_of_pos_team = 0
    )
    df <- clean(penalty_detection(df), season = s$season[1])
    .pbp_erase_no_play_snap(add_yardage(df, season = s$season[1]))
  })
  dplyr::bind_rows(out)
}

same <- function(a, b) (is.na(a) & is.na(b)) | (a == b) %in% TRUE

test_that("return yardage agrees with sdv-py on every row it reads from the text", {
  o <- leftover_rows()
  o <- o[o$family == "returns", , drop = FALSE]
  expect_equal(nrow(o), 1011L)
  # the flags are sdv-py's: this checks the yardage readers, not the kick flags
  df <- data.frame(
    season = o$season, play_text = o$play_text, yards_to_goal = o$yards_to_goal,
    end_yards_to_endzone = o$yards_to_goal_end, lead_yards_to_goal = o$next_start,
    pos_team = ifelse(o$kickoff_play %in% TRUE, "R", "K"), def_pos_team = ifelse(o$kickoff_play %in% TRUE, "K", "R"),
    lead_pos_team = "R", lead_play_type = "Rush"
  )
  for (f in c("kickoff_play", "punt", "punt_blocked", "kickoff_tb", "punt_tb", "fumble_vec")) {
    df[[f]] <- as.integer(o[[f]] %in% TRUE)
  }
  says <- function(p) as.integer(grepl(p, o$play_text, ignore.case = TRUE))
  df$kickoff_downed <- df$kickoff_play * says("downed")
  df$punt_downed <- df$punt * says("downed")
  df$punt_oob <- df$punt * says("out-of-bounds|out of bounds")
  df$kickoff_fair_catch <- df$kickoff_play * says("fair catch|fair caught")
  df$punt_fair_catch <- df$punt * says("fair catch|fair caught")
  late <- o$season >= 2012
  r <- .pbp_kick_returns(df, ifelse(late, 25, 20), ifelse(late, 35, 40))
  for (col in c("yds_kickoff", "yds_kickoff_return", "yds_punted", "yds_punt_return", "yds_fumble_return")) {
    want <- o[[paste0("sdv_", col)]]
    source <- o[[paste0(col, "_source")]]
    derived <- if (is.null(source)) rep(FALSE, nrow(o)) else source %in% "derived" & !(o$mirrored %in% TRUE)
    bad <- !same(r[[col]], want) & !derived
    expect_equal(sum(bad), 0L, info = paste(col, paste(head(o$id[bad], 3), collapse = " ")))
  }
  expect_equal(sum(o$mirrored %in% TRUE), 168L)
})

test_that("a kick filed on the wrong side of the field is re-read, and the next snap decides its return", {
  read <- function(text, start, next_start, season = 2005, lead_pos_team = "R", lead_play_type = "Rush") {
    kickoff <- grepl("kickoff", text)
    df <- data.frame(
      season = season, play_text = text, yards_to_goal = start,
      kickoff_play = as.integer(kickoff), punt = as.integer(!kickoff),
      punt_blocked = 0, kickoff_tb = 0, punt_tb = 0, fumble_vec = 0, kickoff_downed = 0, punt_downed = 0,
      punt_oob = 0, kickoff_fair_catch = 0, punt_fair_catch = 0,
      pos_team = if (kickoff) "R" else "K", def_pos_team = if (kickoff) "K" else "R",
      lead_pos_team = lead_pos_team, lead_play_type = lead_play_type, lead_yards_to_goal = next_start
    )
    r <- .pbp_kick_returns(df, 25, 35)
    c(dplyr::coalesce(r$yds_kickoff, r$yds_punted), dplyr::coalesce(r$yds_kickoff_return, r$yds_punt_return))
  }
  temple <- paste("Jason Robbins kickoff for a loss of 34 yards returned by Brian Allbroooks for a loss",
                  "of 79 yards to the Temp 20.") # 252600218
  expect_equal(read(temple, 65, 80), c(64, 19))
  # the same arithmetic, and the receiver's ball on the other side: the loss was the gain
  pitt <- "Justin Teachey kickoff for a loss of 28 yards returned by Terrell Allen for a loss of 7 yards to the SFla 14."
  expect_equal(read(pitt, 65, 86), c(58, 7)) # 252880221
  # nobody's snap to say which
  expect_equal(read(temple, 65, 80, lead_pos_team = "K"), c(64, NA))
  expect_equal(read(temple, 65, 80, lead_play_type = "Kickoff"), c(64, NA))
  expect_equal(read(paste("Mark Vassett punt for a loss of 2 yards , Billy Kemp IV returns for a loss of 39 yards",
                          "to the Virg 34"), 71, 66, 2021), c(44, 7)) # 401282653
  # a real shank: Ohio ran 17 yards for a touchdown from there (263012309)
  expect_equal(read("Jake Kilroy punt for a loss of 1 yard punt out-of-bounds at the KentS 17.", 82, 17)[1], -1)
})

test_that("play flags agree with sdv-py on the pass-rule leftovers", {
  o <- leftover_rows()
  o <- o[o$family != "returns", , drop = FALSE]
  r <- run_leftovers(o)
  o <- o[match(r$id_play, o$id), , drop = FALSE]
  flag <- function(x) x %in% c(1, TRUE)
  picked <- o$family == "pass_td_pick" & r$play_type %in% c("Interception Return", "Interception Return Touchdown")
  expect_equal(sum(picked), 10L)
  # typed as sdv-py types each of the 36, picks and touchdown passes alike
  expect_equal(r$play_type[o$family == "pass_td_pick"], o$sdv_play_type[o$family == "pass_td_pick"])
  expect_true(all(flag(r$int[picked]) & flag(r$pass_attempt[picked]) & !flag(r$completion[picked])))
  # a touchdown pass whose try was picked stays a touchdown pass
  expect_true(all(r$play_type[o$family == "pass_td_pick" & !picked] == "Passing Touchdown"))

  run <- o$family == "penalty_run"
  expect_true(all(flag(r$rush[run])))
  expect_equal(r$yds_rushed[run], as.numeric(o$sdv_yds_rushed[run]))
  pick <- o$family == "pick"
  expect_true(all(flag(r$target[pick])))
  ground <- o$family == "grounding"
  expect_true(all(flag(r$sack[ground]) & !flag(r$pass_attempt[ground]) & !flag(r$target[ground])))
  kneel <- o$family == "kneel"
  expect_false(flag(r$rush[kneel]))
  # a run whose touchdown was nullified scores nothing
  expect_true(all(r$play_type[run] == "Penalty") && !any(flag(r$rush_td[run])))
})

test_that("the exported clean_pbp_dat(), which cfbd_pbp_data() runs, reads the picks and runs the same way", {
  o <- leftover_rows()
  o <- o[o$family %in% c("pass_td_pick", "penalty_run", "pick"), , drop = FALSE]
  r <- run_leftovers(o, clean = function(df, season) clean_pbp_dat(df))
  o <- o[match(r$id_play, o$id), , drop = FALSE]
  pick <- o$family == "pass_td_pick"
  expect_equal(r$play_type[pick], o$sdv_play_type[pick])
  run <- o$family == "penalty_run"
  expect_true(all(r$rush[run] %in% 1 & r$play_type[run] == "Penalty"))
  expect_equal(r$yds_rushed[run], as.numeric(o$sdv_yds_rushed[run]))
  expect_true(all(r$target[o$family == "pick"] %in% 1))
})

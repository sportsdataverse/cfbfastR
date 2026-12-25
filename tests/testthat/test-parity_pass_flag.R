# The pass flag on the two kinds of row sportsdataverse-py books differently from
# the play type: a Penalty-typed completion that stood, and a snap ESPN ruled NO
# PLAY but typed as a play. The oracle holds every such row of the 2025
# espn_cfb_pbp release with sdv-py's own flags (fixtures/parity/README.md).

flag_path <- testthat::test_path("fixtures", "parity", "pass_flag_oracle.parquet")

read_flag_oracle <- function(family) {
  skip_on_cran()
  skip_if_not(file.exists(flag_path), "pass_flag fixture not generated")
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(flag_path))
  o[o$family == family, , drop = FALSE]
}

test_that("a Penalty-typed completion that stood is a pass, as sdv-py books it (2025 release)", {
  o <- read_flag_oracle("penalty_completion")
  expect_equal(nrow(o), 742L)
  # cfbfastR's own penalty_detection() decides whether the penalty nullified the play
  pd <- penalty_detection(data.frame(play_type = o$play_type, play_text = o$play_text,
                                     game_id = o$game_id, down = 1, period = 1))
  expect_equal(sum(pd$penalty_no_play != o$penalty_no_play), 0L)
  got <- .pbp_penalty_completion(o$play_type, o$play_text, pd$penalty_no_play, as.integer(o$rush))
  expect_equal(sum(got), 21L)
  bad <- got != o$pass
  expect_equal(sum(bad), 0L, info = paste(head(o$play_text[bad], 2), collapse = " | "))
  # sdv-py counts each of them a completion, an attempt and a target too
  expect_true(all(o$completion[got] & o$pass_attempt[got] & o$target[got]))
})

test_that("a snap ruled NO PLAY but typed as a play is erased, as sdv-py erases it (2025 release)", {
  o <- read_flag_oracle("no_play_text")
  expect_equal(nrow(o), 92L)
  flags <- c("rush", "pass", "completion", "pass_attempt", "target", "sack", "sack_vec", "fumble_vec")
  df <- data.frame(play_type = o$play_type, play_text = o$play_text,
                   scoring_play = as.integer(o$scoring_play %in% TRUE),
                   yds_receiving = 5, yds_rushed = 5, yds_sacked = 5, yards_after_catch = 5L)
  for (f in flags) df[[f]] <- 1
  out <- .pbp_erase_no_play_snap(df)
  erased <- out$pass == 0
  # sdv-py keeps the flags only where the marker is a reversed call's or a try's
  kept_by_sdv <- o$pass %in% TRUE | o$rush %in% TRUE
  expect_equal(sum(kept_by_sdv), 18L)
  expect_false(any(erased & kept_by_sdv))
  expect_equal(sum(erased), 74L)
  # every flag and yard of an erased snap goes; a kept row is untouched
  for (f in flags) expect_true(all(out[[f]][erased] == 0), info = f)
  for (y in c("yds_receiving", "yds_rushed", "yds_sacked", "yards_after_catch")) {
    expect_true(all(is.na(out[[y]][erased])), info = y)
    expect_true(all(out[[y]][!erased] == 5), info = y)
  }
  # the 43 pass-typed snaps whose depth / direction sdv-py read before erasing them
  read_then_erased <- !(o$pass %in% TRUE) & !is.na(o$pass_depth)
  expect_equal(sum(read_then_erased), 43L)
  expect_true(all(erased[read_then_erased]))
})

test_that("the NO PLAY ruling ignores a reversed call's account and a try's tail", {
  skip_on_cran()
  df <- data.frame(
    play_type = c("Pass Reception", "Pass Reception", "Passing Touchdown", "Penalty"),
    play_text = c(
      "A.Smith pass complete to B.Jones for 12 yds PENALTY X Holding NO PLAY",
      paste("A.Smith pass complete to B.Jones for 12 yds. The previous play is under review.",
            "(Original Play: A.Smith pass incomplete NO PLAY)"),
      "A.Smith pass complete to B.Jones for 30 yds TOUCHDOWN, clock 01:12 PENALTY X Offside NO PLAY",
      "PENALTY X False Start 5 yards NO PLAY"
    ),
    scoring_play = c(0, 0, 1, 0), pass = 1, rush = 0L
  )
  out <- .pbp_erase_no_play_snap(df)
  expect_equal(out$pass, c(0, 1, 1, 1))
  # an integer flag stays integer
  expect_type(out$rush, "integer")
  # an untyped row is not erased (sdv-py's type check is null there)
  expect_false(.pbp_no_play_snap(data.frame(play_type = NA_character_,
                                            play_text = "A.Smith pass complete NO PLAY")))
  # a character scoring flag still keeps the try's marker out
  expect_false(.pbp_no_play_snap(data.frame(play_type = "Passing Touchdown", scoring_play = "TRUE",
                                            play_text = df$play_text[3])))
})

test_that("a frame without penalty_no_play credits no Penalty-typed completion", {
  o <- read_flag_oracle("penalty_completion")
  o <- o[o$pass %in% TRUE, , drop = FALSE]
  out <- .pbp_clean_pbp_dat(data.frame(
    game_id = o$game_id, season = 2025L, id_play = o$id, play_type = o$play_type,
    play_text = o$play_text, change_of_poss = 0, change_of_pos_team = 0, down = 1,
    distance = 10, yards_to_goal = 75, yards_gained = 0, penalty_1st_conv = FALSE
  ))
  expect_equal(sum(out$pass), 0)
})

test_that("a snap ruled NO PLAY is no scrimmage play for QBR or turnover attribution", {
  skip_on_cran()
  txt <- "A.Smith pass complete to B.Jones for 12 yds, B.Jones fumbled, out of bounds"
  df <- data.frame(play_type = "Pass Reception",
                   play_text = c(paste(txt, "PENALTY X Holding NO PLAY"), txt),
                   pos_team = "1", def_pos_team = "2", fumble_vec = 1, change_of_poss = 1,
                   change_of_pos_team = 1, pass = 1, rush = 0, scoring_play = 0)
  expect_equal(.qbr_scrimmage_play(df), c(FALSE, TRUE))
  # the possession-change fallback books a scrimmage fumble's turnover; not an erased snap's
  expect_equal(.pbp_add_attribution_cols(df)$is_turnover, c(FALSE, TRUE))
})

# The oracle rows through cfbfastR's own penalty_detection() and
# .pbp_clean_pbp_dat(), then the erase: R's flags, not the helpers' inputs.
clean_oracle_rows <- function(o) {
  df <- data.frame(
    game_id = o$game_id, season = 2025L, id_play = o$id, period = 1,
    play_type = o$play_type, play_text = o$play_text,
    change_of_poss = 0, change_of_pos_team = 0,
    down = 1, distance = 10, yards_to_goal = 75, yards_gained = 0,
    penalty_1st_conv = FALSE, stringsAsFactors = FALSE
  )
  .pbp_clean_pbp_dat(penalty_detection(df))
}

test_that(".pbp_clean_pbp_dat() books the 21 Penalty-typed completions as sdv-py (2025 release)", {
  o <- read_flag_oracle("penalty_completion")
  out <- clean_oracle_rows(o)
  expect_equal(nrow(out), nrow(o))
  expect_identical(out$id_play, o$id)
  for (f in c("pass", "completion", "pass_attempt", "target")) {
    bad <- (out[[f]] == 1) != o[[f]]
    expect_equal(sum(bad), 0L, info = paste(f, paste(head(o$play_text[bad], 2), collapse = " | ")))
  }
  expect_equal(sum(out$pass), 21)
  expect_false(".pen_completion" %in% names(out))
})

test_that("cleaned, then erased, the NO PLAY snaps carry sdv-py's flags (2025 release)", {
  o <- read_flag_oracle("no_play_text")
  cleaned <- clean_oracle_rows(o)
  out <- .pbp_erase_no_play_snap(cleaned)
  expect_identical(out$id_play, o$id)
  erased <- !(o$pass %in% TRUE) & !(o$rush %in% TRUE)
  flags <- c("pass", "rush", "completion", "pass_attempt", "target", "sack")
  for (f in flags) expect_true(all(out[[f]][erased] == 0), info = f)
  # R had flagged pass-typed ones among them, so the erase did something
  expect_gt(sum(cleaned$pass[erased]), 40)
  # the 18 that sdv-py keeps are left as R's own rules booked them
  for (f in flags) expect_identical(out[[f]][!erased], cleaned[[f]][!erased], info = f)
})

test_that("the engine erases a NO PLAY snap after the depth / direction read and before cp", {
  skip_on_cran()
  # deparse() writes a |> chain as nested calls, outermost first: a later
  # step sits earlier in the text
  steps <- paste(deparse(body(.run_epa_wpa)), collapse = "\n")
  at <- function(f) regexpr(f, steps, fixed = TRUE)[[1]]
  expect_gt(at(".pbp_add_pass_direction_cols("), 0L)
  expect_gt(at(".pbp_erase_no_play_snap("), 0L)
  expect_lt(at(".pbp_erase_no_play_snap("), at(".pbp_add_pass_direction_cols("))
  expect_gt(at(".pbp_erase_no_play_snap("), at(".pbp_add_cp_cpoe("))
})

test_that("a Penalty-typed completion is credited after the play-type fixes, so it stays a Penalty row", {
  skip_on_cran()
  # sdv-py credits it in __add_play_category_flags, after __add_new_play_types:
  # a fumble or a touchdown named in the text does not retype a Penalty row.
  # Credited first, R's fixes would make these a fumble recovery and a passing
  # touchdown.
  txt <- c(
    "A.Smith pass complete to B.Jones for 9 yds to the UGA30, B.Jones fumbled, recovered by UGA C.Lee PENALTY UGA Pass Interference declined",
    "A.Smith pass complete to B.Jones for 30 yds for a TD. PENALTY UGA Offside declined"
  )
  df <- data.frame(game_id = "1", season = 2025L, id_play = c("1", "2"), period = 1,
                   play_type = "Penalty", play_text = txt, change_of_poss = c(1, 0),
                   change_of_pos_team = c(1, 0), down = 1, distance = 10, yards_to_goal = 75,
                   yards_gained = 0, penalty_1st_conv = FALSE)
  out <- .pbp_clean_pbp_dat(penalty_detection(df))
  expect_equal(out$penalty_no_play, c(FALSE, FALSE))
  expect_equal(out$play_type, c("Penalty", "Penalty"))
  expect_equal(out$pass, c(1, 1))
})

test_that("a catch that ends in a safety is a completion, unless a foul wiped it out", {
  # Virginia 2020 (kept) and UTSA 2015 (the holding was the safety), from the release
  text <- c(
    "Keytaon Thompson pass complete for a SAFETY to Lindell Stone for a loss of 3 yards for a SAFETY VIRGINIA Penalty, substitution infraction ( Yards) declined",
    "Bogenschutz crossing pass complete to Thomas Jr. for 6 yards to the UTSA7 (Elliott), PENALTY UTSA holding (Anzaldua) 1 yards to the UTSA0, NO PLAY, Team safety, clock 04:25. for a SAFETY",
    "T.Bell pass incomplete short right. SAFETY, clock 03:25. The previous play is under review. PLAY OVERTURNED. (Original Play: T.Bell pass complete short right to K.Jones for 2 yards loss)",
    "Garrett Grayson pass incomplete, PENALTY CSU grounding, for a SAFETY",
    "Garrett Grayson sacked by Joe Smith for a loss of 9 yards for a SAFETY"
  )
  pd <- penalty_detection(data.frame(play_type = "Safety", play_text = text, game_id = 1, down = 1, period = 1))
  expect_equal(
    .pbp_penalty_completion(rep("Safety", 5), text, pd$penalty_no_play, rep(0L, 5)),
    c(TRUE, FALSE, FALSE, FALSE, FALSE)
  )
})

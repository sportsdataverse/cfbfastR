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
                   yds_receiving = 5, yds_rushed = 5, yds_sacked = 5)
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
  for (y in c("yds_receiving", "yds_rushed", "yds_sacked")) {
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
    scoring_play = c(0, 0, 1, 0), pass = 1, rush = 0
  )
  out <- .pbp_erase_no_play_snap(df)
  expect_equal(out$pass, c(0, 1, 1, 1))
})

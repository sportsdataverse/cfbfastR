# The rusher and the yards of a run as sportsdataverse-py reads them, in every
# wording ESPN has used: "rushed" (2004), "rush for" (2005-13), "run for"
# (2014 on) and the 2025+ vendor text. Real games; see
# data-raw/parity_rush_wording_oracle.py.

rush_oracle <- function() {
  skip_on_cran()
  skip_if_not_installed("arrow")
  as.data.frame(arrow::read_parquet(test_path("fixtures", "parity", "rush_wording_oracle.parquet")))
}

# `clean` is the v2 engine's .pbp_clean_pbp_dat() or the older clean_pbp_dat()
rush_read <- function(o, clean) {
  do.call(rbind, lapply(split(o, o$season), function(d) {
    d$id_play <- d$id
    d$period <- d$down <- 1
    d$distance <- 10
    d$yards_to_goal <- 50
    d$change_of_poss <- d$change_of_pos_team <- 0
    d <- clean(penalty_detection(clean_play_text(d)))
    as.data.frame(add_player_cols(add_yardage(d, season = d$season[1])))[
      , c("id", "season", "play_text", "rush", "rusher_player_name", "yds_rushed", "want_rusher_player_name", "want_yds_rushed")]
  }))
}
v2_clean <- function(d) .pbp_clean_pbp_dat(d, season = d$season[1])

test_that("every rusher sdv-py finds is found, in every wording", {
  o <- rush_oracle()
  # a kneel is named here and not by sdv-py
  o <- o[o$rush == 1 & !grepl("takes a knee", o$play_text), ]
  x <- rush_read(o, v2_clean)
  x <- x[x$rush == 1, ]
  expect_gt(nrow(x), 0.99 * nrow(o))
  expect_setequal(unique(x$season), c(2004:2014, 2019, 2025, 2026))
  expect_equal(x$rusher_player_name, x$want_rusher_player_name)
  # where the text states the yards; sdv-py reads a lateral's "for no gain" as the whole play's
  stated <- !is.na(x$yds_rushed) & !grepl("lateral|fumble", x$play_text)
  expect_gt(mean(stated), 0.9)
  expect_equal(x$yds_rushed[stated], as.numeric(x$want_yds_rushed[stated]))
})

test_that("the older engine names the same rushers", {
  o <- rush_oracle()
  x <- rush_read(o[o$season < 2014 & o$rush == 1, ], clean_pbp_dat)
  ran <- x$rush == 1
  expect_gt(mean(ran), 0.98)
  expect_equal(x$rusher_player_name[ran], x$want_rusher_player_name[ran])
})

test_that("the word rush on a play that is no run gives no rusher", {
  o <- rush_oracle()
  # a NO PLAY run is erased later in the engine
  x <- rush_read(o[o$rush == 0 & !grepl("NO PLAY", o$play_text), ], v2_clean)
  expect_gt(nrow(x), 0)
  expect_true(all(is.na(x$rusher_player_name)))
  expect_true(all(is.na(x$yds_rushed)))
})

test_that("rushing yards are read from each wording", {
  text <- c(
    "DeShawn Wynn rush for no gain to the Fla 39.", "A rush for loss of 2 yards", "A rush for a loss of 12 yards",
    "A rushed for 6 yards.", "A rushed up the middle for a 5 yard touchdown.", "A rush for 2 yards loss",
    "pass incomplete, hurried by the rush", NA
  )
  expect_equal(.rush_worded_yards(text), c(0, -2, -12, 6, 5, -2, NA, NA))
})

test_that("the older engine counts a rush-worded safety only for a named runner", {
  # ESPN's text and downs: 332502567009, 282852390244, 323130259216 and 292690344
  df <- data.frame(
    game_id = 1, season = 2013, id_play = 1:4, play_type = "Safety", down = c(1, 4, 3, 4),
    play_text = c(
      "Cody Kirk rush for a loss of 1 yard to the MntSt 0, tackled by Stephon Sanders for a SAFETY.",
      "Team rush for a loss of 19 yards, fumbled, recovered by UCF in the endzone for a SAFETY.",
      paste("Devonta Freeman rush for a loss of 5 yards to the FlaSt 0 for a SAFETY,",
            "FLORIDA ST penalty 0 yard Illegal Forward Pass on Devonta Freeman accepted."),
      "Derek Helton rush for a loss of 6 yards to the LSU 0 out-of-bounds for a SAFETY."
    ),
    period = 1, distance = 10, yards_to_goal = 99, yards_gained = -1, change_of_poss = 0, change_of_pos_team = 0
  )
  expect_equal(clean_pbp_dat(penalty_detection(df))$rush, c(1, 0, 0, 0))
  # 401525883101948901, 2023: a run that ends in a lost fumble
  df <- df[1, ]
  df$play_type <- "Fumble Recovery (Opponent)"
  df$play_text <- paste("Jovantae Barnes rush for loss of 9 yards to the OKLAST43, fumble by Barnes, Jovantae",
                        "recovered by OKLAST Benson, Xavier at OKLAST43.")
  expect_equal(clean_pbp_dat(penalty_detection(df))$rush, 1)
})

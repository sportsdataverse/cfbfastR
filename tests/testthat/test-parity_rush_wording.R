# The rusher and the yards of a run as sportsdataverse-py reads them: "rushed"
# (2004), "rush for" (2005-13), "run for" (2014 on) and the 2025+ vendor text.
# Not its kneels ("Kneel down by #5 J.Glasser at BSU27 for loss of 2 yards"),
# which R does not read. Real games; see data-raw/parity_rush_wording_oracle.py.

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

test_that("every rusher sdv-py finds is found, rushed, rush or run", {
  o <- rush_oracle()
  # a kneel is named here and not by sdv-py
  o <- o[o$rush == 1 & !grepl("takes a knee", o$play_text), ]
  x <- rush_read(o, v2_clean)
  x <- x[x$rush == 1, ]
  expect_gt(nrow(x), 0.99 * nrow(o))
  expect_setequal(unique(x$season), c(2004:2014, 2019, 2025, 2026))
  # sdv-py finds no name in "Nico Yantko rush, fumbled" and cuts a long 2004 one
  # at 25 characters, its "(CONN)" tag included
  same <- !is.na(x$want_rusher_player_name) & !grepl("\\([A-Z]+\\) rushed", x$play_text)
  expect_gt(mean(same), 0.9)
  expect_equal(x$rusher_player_name[same], x$want_rusher_player_name[same])
  cut <- !is.na(x$want_rusher_player_name) & !same
  expect_true(all(endsWith(x$rusher_player_name[cut], x$want_rusher_player_name[cut])))
  # where the text states the yards; sdv-py reads a lateral's "for no gain" as the whole play's
  stated <- !is.na(x$yds_rushed) & !grepl("lateral|fumble", x$play_text)
  expect_false(any(is.na(x$yds_rushed) & !is.na(x$want_yds_rushed)))
  expect_equal(x$yds_rushed[stated], as.numeric(x$want_yds_rushed[stated]))
})

test_that("the older engine names the same rushers", {
  o <- rush_oracle()
  x <- rush_read(o[o$season < 2014 & o$rush == 1, ], clean_pbp_dat)
  ran <- x$rush == 1
  expect_gt(mean(ran), 0.98)
  named <- ran & !is.na(x$want_rusher_player_name)
  expect_true(all(endsWith(x$rusher_player_name[named], x$want_rusher_player_name[named])))
})

test_that("the word rush on a play that is no run gives no rusher", {
  o <- rush_oracle()
  # a NO PLAY run is erased later in the engine
  x <- rush_read(o[o$rush == 0 & !grepl("NO PLAY", o$play_text), ], v2_clean)
  expect_gt(nrow(x), 0)
  expect_true(all(is.na(x$rusher_player_name)))
  expect_true(all(is.na(x$yds_rushed)))
})

test_that("the runner is read whole, and only where the text names one", {
  text <- c(
    "Cornell Brockington (CONN) rushed up the middle for 2 yards.",
    "BenJarvus Green-Ellis rush for 3 yards to the Miss 21.",
    "Roy Finch rush, fumbled, forced by Ahmad Dixon, recovered by Bayl Chris McAllister at the Bayl 44.",
    "Terrelle Pryor scramble for 7 yards to the OhSt 40.",
    "(14:55) No Huddle-Shotgun #3 S.McGowan rush right for 0 yards to the UK25 (#29 M.Capers)",
    "(07:24) No Huddle-Shotgun #25 T.Shelton, Jr. rush left for 4 yards gain",
    "[Punt], MACKEY, Trent rush left for 3 yards.",
    "Direct snap to RED, Savion rush for 2 yards.",
    "End of play. #22 W.Karoll rush middle for 3 yards gain",
    "Clock 07:58, Kellen Clemens rush for 2 yards.",
    "Cooper Rush rush for 4 yards.",
    "J. Sayin takes a knee",
    "Ezekiel Elliott run for 3 yds to the OhSt 38",
    "HOUSTON drive start at 07:18 (3rd), Kevin Kolb rush for 2 yards.",
    "2nd and 2, BURCH, Koreen rush for 3 yards.",
    "Pledger, T.J. 2 yd run (Brkic, Gabe kick)",
    "N/A rush for a loss of 2 yards.",
    "NA rush for no gain.",
    "(02:48) Shotgun  rush for 0 yards",
    "null rush for a loss of 2 yards.",
    "- 8 rush for 2 yards.",
    "run for a loss of 9 yards to the JVST 16 fumbled, recovered by JVST Zion Webb [NHSG] JAX rush up the middle"
  )
  df <- data.frame(
    game_id = 1, season = 2010, id_play = seq_along(text), play_type = "Rush", play_text = text, period = 1, down = 1,
    distance = 10, yards_to_goal = 50, yards_gained = 0, change_of_poss = 0, change_of_pos_team = 0
  )
  out <- add_player_cols(v2_clean(penalty_detection(df)))
  expect_equal(out$rusher_player_name, c(
    "Cornell Brockington", "BenJarvus Green-Ellis", "Roy Finch", "Terrelle Pryor", "S.McGowan", "T.Shelton, Jr.",
    "MACKEY, Trent", "RED, Savion", "W.Karoll", "Kellen Clemens",
    "Cooper Rush", "J. Sayin", "Ezekiel Elliott", "Kevin Kolb", "BURCH, Koreen", "Pledger, T.J.", NA, NA, NA, NA, NA, NA
  ))
})

test_that("rushing yards are read from each wording", {
  text <- c(
    "DeShawn Wynn rush for no gain to the Fla 39.", "A rush for loss of 2 yards", "A rush for a loss of 12 yards",
    "A rushed for 6 yards.", "A rushed up the middle for a 5 yard touchdown.", "A rush for 2 yards loss",
    "Terrelle Pryor scramble for 7 yards", "pass incomplete, hurried by the rush", NA
  )
  expect_equal(.rush_worded_yards(text), c(0, -2, -12, 6, 5, -2, 7, NA, NA))
})

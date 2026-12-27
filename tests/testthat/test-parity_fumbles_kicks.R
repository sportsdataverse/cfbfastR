### Fifteen real games replayed through the engine beside sdv-py: fumbles and who
### recovered them, kicks and touchdowns a flag wiped out, plays with no text.
###
### fumbles_kicks_feed.parquet is the frame espn_cfb_pbp_v2() hands to .run_epa_wpa(),
### fumbles_kicks_box_teams.csv.gz the team of each player in the games' box scores, and
### fumbles_kicks_oracle.parquet what sdv-py makes of the same plays (games, commit and
### capture in fixtures/parity/README.md; data-raw/parity_fumbles_kicks_{feed.R,oracle.py}).

replayed <- local({
  got <- NULL
  function() {
    skip_on_cran()
    skip_if_not_installed("arrow")
    skip_if_not_installed("xgboost", "3.1.0")
    skip_if_not(inherits(.cfb_model("ep_model"), "xgb.Booster") && inherits(.cfb_model("wp_model"), "xgb.Booster"),
                "boosters unavailable (bundle download failed)")
    if (!is.null(got)) return(got)
    at <- function(f) test_path("fixtures", "parity", paste0("fumbles_kicks_", f))
    o <- as.data.frame(arrow::read_parquet(at("oracle.parquet")))
    feed <- as.data.frame(arrow::read_parquet(at("feed.parquet")))
    box <- utils::read.csv(at("box_teams.csv.gz"), colClasses = "character", encoding = "UTF-8")
    r <- dplyr::bind_rows(lapply(split(feed, feed$game_id), function(g) {
      b <- box[box$game_id == g$game_id[1], ]
      as.data.frame(.run_epa_wpa(
        g, ep_model = .cfb_model("ep_model"), fg_model = .cfb_model("fg_model"), wp_model = .cfb_model("wp_model"),
        season = o$season[match(g$game_id[1], o$game_id)], box_teams = stats::setNames(b$team_id, b$key)))
    }))
    got <<- list(r = r[match(o$id_play, r$id_play), ], o = o)
    got
  }
})

same <- function(a, b) {
  if (is.numeric(b)) a <- as.numeric(a) else a <- as.character(a)
  (is.na(a) & is.na(b)) | (a == b) %in% TRUE
}

test_that("types, flags, yards and the teams of a fumble are sdv-py's on every play", {
  x <- replayed()
  expect_equal(nrow(x$o), 2768L)
  expect_false(anyNA(x$r$id_play))
  for (nm in c("play_type", "rush", "pass", "punt", "fumble_vec", "downs_turnover", "kickoff_tb", "kickoff_oob",
               "punt_oob", "kickoff_fair_catch", "fg_made", "yds_rushed", "yds_punted", "is_turnover",
               "fumbling_team", "recovery_team")) {
    known <- switch(nm,
      # typed "(Own)" by the feed though UTSA recovered; the rows after it are out of order
      play_type = "401426553102897801",
      # "Team fumbled, recovered by Elijah Holyfield, run for 1 yd": the run's yard, which sdv-py leaves out
      yds_rushed = "401012295102988901",
      # "TURNOVER ON DOWNS" after a fumble out of bounds, which sdv-py does not flag
      downs_turnover = "401856671822", character(0))
    bad <- setdiff(x$o$id_play[!same(x$r[[nm]], x$o[[nm]])], known)
    expect_equal(bad, character(0), info = nm)
  }
})

test_that("the replay holds the plays it is for", {
  o <- replayed()$o
  # measured 2026-12-26 from sdv-py's side
  type <- table(o$play_type)
  expect_gte(type[["Fumble Recovery (Own)"]], 15L)
  expect_gte(type[["Punt Team Fumble Recovery"]], 6L)
  expect_gte(type[["Punt Return"]], 21L)
  expect_gte(type[["Blocked Punt"]], 2L)
  expect_gte(sum(o$is_turnover), 40L)
  expect_gte(sum(!is.na(o$recovery_team)), 49L)
  expect_gte(sum(o$kickoff_oob), 3L)
})

test_that("a play with its ball kept, punted or blocked is worth what sdv-py says", {
  x <- replayed()
  family <- c("Fumble Recovery (Own)", "Punt Team Fumble Recovery", "Punt Return", "Blocked Punt")
  k <- which(x$o$play_type %in% family)
  off <- x$o$id_play[k][!(abs(x$r$EPA[k] - x$o$EPA[k]) < 0.05) %in% TRUE]
  expect_setequal(off, c(
    # a punt whose return drew one foul declined and one enforced: sdv-py keeps its fourth down
    "401856875311", "401856875422", "401856875696",
    # first down at the 2: sdv-py has 6 yards to go there
    "401858480678",
    # the third quarter ends on the recovery, which moves the clock
    "401013131103999901",
    # the play after it is missing from the feed
    "401426553102919601"
  ))
  # the side it helps, on the plays with another value above too
  won <- x$o$play_type %in% "Punt Team Fumble Recovery"
  expect_true(all(x$r$EPA[won] > 0))
  expect_true(all(x$r$EPA[x$o$play_type %in% "Blocked Punt"] < 0))
})

test_that("a fumble out of the end zone gives up two points", {
  x <- replayed()
  i <- match("401856875526", x$o$id_play)
  expect_equal(x$r$play_type[i], "Fumble")
  expect_equal(x$r$ep_after[i], -2)
  expect_equal(x$r$scoring_play[i], 1)
  expect_equal(x$r$defense_score_play[i], 1)
  expect_equal(x$r$pts_scored[i], -2)
  expect_equal(x$r$drive_result2[i], "SAFETY")
  # the next play looks back at the same two points
  g <- x$r[x$r$game_id %in% x$r$game_id[i], ]
  g <- g[order(g$play_order), ]
  expect_equal(g$lag_ep_after[match("401856875526", g$id_play) + 1L], -2)
})

test_that("a fumble out of bounds short on fourth down is lost on downs", {
  x <- replayed()
  i <- match("401856671822", x$o$id_play)
  expect_equal(x$r$downs_turnover[i], 1)
  # the other team takes over at its own 4
  expect_equal(x$r$yards_to_goal_end[i], 96)
  expect_lt(x$r$EPA[i], 0)
})

test_that("a punt returner downed in his end zone gives the kicking team two points", {
  replayed() # the same skips
  # no banked game holds one, so a real returned punt's text gets the word
  f <- as.data.frame(arrow::read_parquet(test_path("fixtures", "parity", "fumbles_kicks_feed.parquet")))
  g <- f[f$game_id == "401856875", ]
  i <- which(g$play_type == "Punt Return")[1]
  g$play_text[i] <- paste0(g$play_text[i], " SAFETY, clock 08:34")
  run <- function(g) {
    d <- as.data.frame(.run_epa_wpa(g, ep_model = .cfb_model("ep_model"), fg_model = .cfb_model("fg_model"),
                                    wp_model = .cfb_model("wp_model"), season = 2026))
    d[order(d$play_order), ]
  }
  d <- run(g)
  j <- match(g$id_play[i], d$id_play)
  expect_equal(d$play_type[j], "Punt Return")
  expect_equal(d$ep_after[j], 2)
  expect_equal(d$scoring_play[j], 1)
  expect_equal(d$offense_score_play[j], 1)
  expect_equal(d$pts_scored[j], 2)
  expect_equal(d$new_drive_pts[j], 2)
  expect_equal(d$drive_result2[j], "SAFETY")
  expect_equal(d$lag_ep_after[j + 1L], 2)
  # the last play of a half keeps its points
  e <- run(g[seq_len(i), ])
  k <- match(g$id_play[i], e$id_play)
  expect_equal(e$end_of_half[k], 1)
  expect_equal(e$ep_after[k], 2)
  expect_equal(e$EPA[k], 2 - e$ep_before[k])
})

test_that("a recoverer's whole name is looked up before the name without its first word", {
  sides <- c("john paul jones" = "home", "paul jones" = "away")
  expect_equal(.box_recoverer_side("John Paul Jones at the MICH 30", sides), "home")
  expect_equal(.box_recoverer_side("MICH Paul Jones at the MICH 30", sides), "away")
})

test_that("each team's timeouts are sdv-py's on every play", {
  x <- replayed()
  live <- !(x$r$play_type %in% "Timeout") # those rows sit under the team that called it here
  for (nm in c("pos_team_timeouts_rem_before", "def_pos_team_timeouts_rem_before")) {
    expect_equal(x$o$id_play[live & !same(x$r[[nm]], x$o[[nm]])], character(0), info = nm)
  }
})

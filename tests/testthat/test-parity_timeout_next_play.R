### A play followed by a Timeout: what comes next is the next play, not the Timeout row.
###
### ESPN files a Timeout as a row of its own, under the team that called it and with the
### down, distance and spot of the play before. Read as the next play it turned a sack the
### offense recovered into a lost fumble and a touchback into a turnover.
###
### fixtures/parity/timeout_next_play_feed.parquet is the frame the engine gets for three
### real 2026 games, timeout_next_play_oracle.parquet what sdv-py makes of their plays
### (provenance in fixtures/parity/README.md).

markers <- c("End Period", "End of Half", "End of Game", "End of Regulation")

timeout_feed <- function() {
  skip_if_not_installed("arrow")
  d <- as.data.frame(arrow::read_parquet(test_path("fixtures", "parity", "timeout_next_play_feed.parquet")))
  split(d, d$game_id)
}
timeout_oracle <- function() {
  skip_if_not_installed("arrow")
  as.data.frame(arrow::read_parquet(test_path("fixtures", "parity", "timeout_next_play_oracle.parquet")))
}

test_that(".lead_play() reads past Timeout rows, either way, and is lead()/lag() without one", {
  for (g in timeout_feed()) {
    g <- g[order(g$play_order), ]
    live <- which(g$play_type != "Timeout")
    for (n in 1:3) {
      # Independent reference: select the nth earlier/later live play by row number.
      at <- seq_len(nrow(g))
      after <- vapply(at, function(i) live[live > i][n], integer(1))
      before <- vapply(at, function(i) rev(live[live < i])[n], integer(1))
      expect_identical(.lead_play(g$id_play, g$play_type, n), g$id_play[after])
      expect_identical(.lead_play(g$id_play, g$play_type, -n), g$id_play[before])
      ids <- g$id_play[live]
      expect_identical(.lead_play(ids, g$play_type[live], n), dplyr::lead(ids, n))
      expect_identical(.lead_play(ids, g$play_type[live], -n), dplyr::lag(ids, n))
    }
  }
  closing <- utils::read.csv(test_path("fixtures", "parity", "timeout_final_wp.csv"))
  double <- closing[closing$game_id == 401858474, ]
  expect_identical(.lead_play(double$id_play, double$play_type)[1], double$id_play[4])
  only <- double[double$play_type == "Timeout", ]
  expect_equal(nrow(only), 2L)
  expect_true(all(is.na(.lead_play(only$id_play, only$play_type))))
  expect_identical(.lead_play(character(), character()), character())
})

test_that("possession and the next state are read past a Timeout, as sdv-py does", {
  o <- timeout_oracle()
  for (g in timeout_feed()) {
    s <- .pbp_ensure_play_order(g) |>
      penalty_detection() |>
      .penalty_enforcement() |>
      .pbp_add_play_counts()
    expect_false(any(s$lead_play_type %in% "Timeout"))
    # a Timeout changes no possession, whoever called it
    to <- s$play_type %in% "Timeout"
    expect_gt(sum(to), 5)
    expect_true(all(s$change_of_pos_team[to] == 0 & s$change_of_poss[to] == 0))
    # every play but the game's last, which nothing follows, agrees with sdv-py
    i <- match(s$id_play, o$id_play)
    k <- which(!is.na(i) & !(s$play_type %in% markers) & !is.na(s$lead_pos_team) & !(s$lead_play_type %in% "End of Game"))
    expect_gt(length(k), 150)
    expect_equal(s$change_of_pos_team[k], as.numeric(o$change_of_pos_team[i[k]]))
    # the play before a Timeout takes the down, distance and spot of the play after it
    real <- which(!(s$play_type %in% c("Timeout", markers)))
    b <- real[dplyr::lead(to)[real] %in% TRUE]
    nxt <- real[match(b, real) + 1]
    same <- which(!is.na(nxt) & s$half[b] == s$half[nxt] & s$end_of_half[b] == 0)
    expect_gt(length(same), 5)
    expect_equal(s$lead_down[b][same], s$down[nxt][same])
    expect_equal(s$lead_distance[b][same], s$distance[nxt][same])
    expect_equal(s$lead_yards_to_goal[b][same], s$yards_to_goal[nxt][same])
    # the clock stays the next row's: a Timeout's is when the play ended
    expect_equal(s$lead_TimeSecsRem[b][same], s$TimeSecsRem[b + 1][same])
  }
})

test_that("EPA and turnovers before a Timeout are sdv-py's", {
  skip_on_cran()
  skip_if_not_installed("xgboost", "3.1.0")
  feed <- timeout_feed()
  skip_if_not(inherits(.cfb_model("ep_model"), "xgb.Booster") && inherits(.cfb_model("wp_model"), "xgb.Booster"),
              "boosters unavailable (bundle download failed)")
  x <- dplyr::bind_rows(lapply(feed, function(g) {
    d <- .run_epa_wpa(g, ep_model = .cfb_model("ep_model"), fg_model = .cfb_model("fg_model"),
                      wp_model = .cfb_model("wp_model"), season = 2026)
    d$before_timeout <- dplyr::lead(d$play_type) %in% "Timeout" & !(d$play_type %in% c("Timeout", markers))
    d[c("id_play", "play_type", "EPA", "ep_after", "turnover", "rush", "pass", "yards_to_goal_end",
        "before_timeout", "play_after_turnover", "drive_numbers", "id_drive", "drive_id")]
  }))
  x <- merge(x, timeout_oracle(), by = "id_play", suffixes = c("", "_py"))
  row <- function(id) x[x$id_play == id, ]

  # sacks the offense recovered itself, then the defense called a Timeout: not a turnover
  for (id in c("401860914797", "401864518671")) {
    expect_equal(row(id)$play_type, "Fumble Recovery (Own)")
    expect_equal(row(id)$turnover, 0)
  }
  # kickoff touchbacks, then a Timeout by the kicking team: no change of possession (EPA was -1.6 to -1.8)
  for (id in c("401860914293", "401860914648", "401860914730")) expect_equal(row(id)$EPA, 0, tolerance = 1e-6)
  # a fourth-down stop and an interception, then a Timeout: the ball is lost (EPA was +1.9 and +0.5)
  expect_equal(row("401864518602")$turnover, 1)
  for (id in c("401864518602", "401856679595")) expect_lt(row(id)$EPA, -3)
  # a punt is worth the receiver's first snap, not the spot on the Timeout row
  for (id in c("401864518366", "401856679364")) {
    expect_equal(row(id)$yards_to_goal_end, row(id)$yards_to_goal_end_py)
    expect_equal(row(id)$EPA, row(id)$EPA_py, tolerance = 1e-4)
  }
  # every run and pass before a Timeout
  k <- x$before_timeout & (x$rush %in% 1 | x$pass %in% 1) & !is.na(x$EPA_py) & !(x$play_type %in% "Fumble Recovery (Own)")
  expect_gt(sum(k), 20)
  expect_lt(max(abs(x$EPA[k] - x$EPA_py[k])), 0.05)
  expect_true(all(x$EPA[x$play_type %in% "Timeout"] == 0))
  expect_true(all(x$play_after_turnover[x$play_type %in% "Timeout"] == 0))

  # a Timeout starts no drive, and no drive ESPN files is cut in two by one
  expect_true(all(x$drive_numbers[x$play_type %in% "Timeout"] == 0))
  snap <- x$rush %in% 1 | x$pass %in% 1
  expect_true(all(tapply(x$id_drive[snap], x$drive_id[snap], function(v) length(unique(v))) == 1))
})

test_that("a half that ends on a Timeout row ends on the play before it", {
  skip_on_cran()
  skip_if_not(inherits(.cfb_model("ep_model"), "xgb.Booster") && inherits(.cfb_model("wp_model"), "xgb.Booster"),
              "boosters unavailable (bundle download failed)")
  g <- timeout_feed()[["401856679"]]
  g <- g[order(g$play_order), ]
  # the first half up to its last Timeout: what the feed holds when the half runs out there
  last <- max(which(g$play_type == "Timeout" & g$period == 2))
  cut <- rbind(g[seq_len(last), ], g[g$period >= 3, ])
  d <- .run_epa_wpa(cut, ep_model = .cfb_model("ep_model"), fg_model = .cfb_model("fg_model"),
                    wp_model = .cfb_model("wp_model"), season = 2026)
  i <- match(g$id_play[last], d$id_play)
  expect_equal(d$play_type[i], "Timeout")
  expect_equal(d$end_of_half[i + -1:0], c(1, 0))
  expect_equal(d$EPA[i - 1], -d$ep_before[i - 1])
})

test_that("timeouts between the final play and the closing marker preserve the game result", {
  d <- utils::read.csv(test_path("fixtures", "parity", "timeout_final_wp.csv"))
  games <- split(d, d$game_id)
  expect_length(games, 9L)
  for (g in games) {
    out <- .pbp_wpa_calcs_naive(g)
    expect_equal(out$wp_after[1], g$oracle_after[1], tolerance = 1e-6)
    expect_equal(out$vegas_wp_after[1], g$oracle_after[1], tolerance = 1e-6)
    expect_true(all(out$wpa[out$play_type == "Timeout"] == 0))
    expect_true(all(is.na(.timeout_final_wp(g[-nrow(g), ]))))
  }
})

test_that("the closing marker never counts as an extra drive", {
  d <- utils::read.csv(test_path("fixtures", "parity", "timeout_drive_markers.csv"))
  expect_length(unique(d$game_id), 2L)
  for (g in split(d, d$game_id)) {
    changed <- g$change_of_pos_team == 1 & (g$punt == 1 | g$downs_turnover == 1 | g$turnover_vec == 1)
    starts <- .drive_starts(g$play_type, g$half_event_number == 1, g$kickoff_play, changed)
    expect_equal(sum(starts), 1)
    expect_equal(starts[g$play_type == "End Period"], 0)
    expect_equal(starts[nrow(g)], 1)
  }
})

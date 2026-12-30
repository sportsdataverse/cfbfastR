# A kickoff touchback came out to the 20 through 2011 and to the 25 from 2012. The two decision
# surfaces hand the ball over after a kickoff and read the season for its spot.

test_that(".kickoff_touchback_ytg_by_row() reads each row's season", {
  expect_identical(.kickoff_touchback_ytg_by_row(c(2004, 2011, 2012, 2026, NA)), c(80, 80, 75, 75, 75))
})

test_that("a try, a field goal, a punt return touchdown and a fourth-down touchdown hand the ball over at the season's spot", {
  st <- data.frame(
    period = 2, pos_team_receives_2H_kickoff = 0, pos_team_timeouts_rem_before = 3,
    def_pos_team_timeouts_rem_before = 3, pos_score_diff_start = 3, pos_team_spread = -3,
    is_home = 1, down = 4, distance = 5, yards_to_goal = 20, TimeSecsRem = 600,
    adj_TimeSecsRem = 2400, posteam_total = 27, season = c(2011, 2012)
  )
  expect_setequal(names(st), .CFB_STATE_COLS)
  seen <- list()
  local_mocked_bindings(
    .state_wp = function(s, ...) {
      seen[[length(seen) + 1L]] <<- s$yards_to_goal
      rep(0.5, nrow(s))
    },
    .fg_make_prob = function(fg_model, newdata, ...) rep(0.8, nrow(newdata)),
    # every gain is as likely as the next, so some reach the end zone
    .fd_gain_distribution = function(st) matrix(1 / .FD_NUM_CLASS, nrow(st), .FD_NUM_CLASS),
    # the only punt is one returned for a touchdown
    .cfb_punt_distribution = function() data.frame(yards_to_goal = 20, yards_to_goal_end = 100, pct = 1)
  )
  .wp_after_pts(st, 1)
  expect_identical(seen[[1]], c(80, 75))
  seen <- list()
  .fd_fg_wp(st, fg_model = list())  # any model: the mock above ignores it
  expect_identical(seen[[1]], c(80, 75))
  seen <- list()
  .fd_punt_wp(st)
  expect_identical(seen[[1]], c(80, 75))
  seen <- list()
  .fd_go_wp(st)
  spots <- split(seen[[1]], rep(st$season, each = length(seen[[1]]) / 2))
  # the touchdown is the one outcome of the two seasons that ends elsewhere
  expect_identical(spots[["2011"]][spots[["2011"]] != spots[["2012"]]], 80)
  expect_identical(spots[["2012"]][spots[["2011"]] != spots[["2012"]]], 75)
})

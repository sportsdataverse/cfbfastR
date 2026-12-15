# The EP and WP scorers build their matrices from hard-coded feature lists, and
# predict() on an xgb.Booster reads columns by position. .booster_order() puts
# the matrix in the booster's own named order, so a list that drifts from the
# booster scores correctly or aborts, never silently wrong.

order_booster <- function(features, num_class = NULL) {
  # Discriminates on the FIRST feature, so a permuted column order changes the
  # prediction and these tests have something to catch.
  set.seed(42)
  n <- 300L
  X <- matrix(stats::runif(n * length(features), 0, 50), nrow = n,
              dimnames = list(NULL, features))
  params <- list(max_depth = 3)
  if (is.null(num_class)) {
    params$objective <- "binary:logistic"
    y <- as.integer(X[, 1] > 25)
  } else {
    params$objective <- "multi:softprob"
    params$num_class <- num_class
    y <- pmin(as.integer(X[, 1] %/% (50 / num_class)), num_class - 1L)
  }
  xgboost::xgb.train(params = params, data = xgboost::xgb.DMatrix(X, label = y),
                     nrounds = 10, verbose = 0)
}

softprob <- function(p) {
  # as .ep_predict(): an n x 7 matrix, or a flat row-major vector on older xgboost
  if (is.matrix(p) && ncol(p) == 7L) unname(p) else matrix(as.numeric(p), ncol = 7L, byrow = TRUE)
}

order_frame <- function(features, n = 40L) {
  set.seed(7)
  as.data.frame(stats::setNames(
    lapply(features, function(f) stats::runif(n, 0, 50)), features
  ))
}

test_that(".booster_order takes columns by the booster's names", {
  skip_if_not_installed("xgboost")
  b <- order_booster(c("b", "a"))
  x <- cbind(a = 1:3, b = 4:6)
  expect_identical(.booster_order(b, x, "test"), x[, c("b", "a")])
  expect_error(.booster_order(b, cbind(a = 1, c = 2), "test"), "features do not match")
  expect_error(.booster_order(b, cbind(a = 1, b = 2, c = 3), "test"), "features do not match")
  # a booster without names keeps the scorer's order
  local_mocked_bindings(.booster_feature_names = function(model) character())
  expect_identical(.booster_order(b, x[, c("a", "b")], "test"), x[, c("a", "b")])
})

test_that("WP scores right when the booster's feature order differs from the list", {
  skip_if_not_installed("xgboost")
  feats <- rev(.WP_NAIVE_FEATURES)
  b <- order_booster(feats)
  nd <- order_frame(.WP_NAIVE_FEATURES)
  nd$pos_team_receives_2H_kickoff <- 0
  nd$is_home <- 1
  x <- .wp_feature_matrix(nd)
  right <- as.numeric(stats::predict(b, x[, feats]))
  positional <- as.numeric(stats::predict(b, x))
  expect_gt(max(abs(right - positional)), 0.1) # the trap is real
  expect_equal(.wp_predict(b, nd, adjust = FALSE), right)
})

test_that("EP scores right when the booster's feature order differs from the list", {
  skip_if_not_installed("xgboost")
  local_mocked_bindings(.ep_class_permutation = function() 1:7)
  feats <- rev(.EP_FEATURES)
  b <- order_booster(feats, num_class = 7L)
  nd <- order_frame(c("TimeSecsRem", "yards_to_goal", "distance", "pos_score_diff_start"))
  nd$down <- rep_len(1:4, nrow(nd))
  x <- .ep_feature_matrix(nd)
  right <- softprob(stats::predict(b, x[, feats]))
  positional <- softprob(stats::predict(b, x))
  expect_gt(max(abs(right - positional)), 0.1)
  expect_equal(unname(as.matrix(.ep_predict(b, nd))), right)
})

test_that("a booster wanting a column the scorer does not build aborts", {
  skip_if_not_installed("xgboost")
  b <- order_booster(c(.WP_NAIVE_FEATURES[-1], "not_built"))
  nd <- order_frame(.WP_NAIVE_FEATURES)
  expect_error(.wp_predict(b, nd, adjust = FALSE), "features do not match")
  e <- order_booster(c(.EP_FEATURES[-1], "not_built"), num_class = 7L)
  nd_ep <- order_frame(c("TimeSecsRem", "yards_to_goal", "distance", "pos_score_diff_start"))
  nd_ep$down <- 1
  expect_error(.ep_predict(e, nd_ep), "features do not match")
})

test_that("vegas_wp follows the spread booster's order and stays NA on a mismatch", {
  skip_if_not_installed("xgboost")
  nd <- order_frame(.WP_NAIVE_FEATURES)
  nd$pos_team_receives_2H_kickoff <- 0
  nd$is_home <- NULL
  nd$pos_team <- "A"
  nd$home <- rep_len(c("A", "B"), nrow(nd))
  nd$spread <- -7
  nd$adj_TimeSecsRem <- 3000
  feats <- rev(.WP_SPREAD_FEATURES)
  b <- order_booster(feats)
  local_mocked_bindings(.cfb_wp_spread_model = function() b,
                        .cfb_adjust_wp = function(p, ...) p)
  x <- cbind(.wp_feature_matrix(nd), spread_time = .wp_spread_time(nd))
  expect_equal(.pbp_add_vegas_wp(nd)$vegas_wp, as.numeric(stats::predict(b, x[, feats])))

  bad <- order_booster(c(.WP_SPREAD_FEATURES[-1], "not_built"))
  local_mocked_bindings(.cfb_wp_spread_model = function() bad)
  expect_true(all(is.na(.pbp_add_vegas_wp(nd)$vegas_wp)))
})

test_that("the decision-state WP (fourth down, two-point) follows the spread booster's order", {
  skip_if_not_installed("xgboost")
  st <- order_frame(c("pos_team_receives_2H_kickoff", "TimeSecsRem", "adj_TimeSecsRem",
                      "pos_score_diff_start", "down", "distance", "yards_to_goal", "is_home",
                      "pos_team_timeouts_rem_before", "def_pos_team_timeouts_rem_before",
                      "pos_team_spread"))
  st$period <- 1
  st$season <- 2024
  ep <- seq_len(nrow(st)) / 10
  feats <- rev(.WP_SPREAD_FEATURES)
  b <- order_booster(feats)
  local_mocked_bindings(.cfb_wp_spread_model = function() b,
                        .cfb_adjust_wp = function(p, ...) p,
                        .cfb_wp_ot_model = function() NULL)
  adj <- st$adj_TimeSecsRem
  x <- cbind(
    pos_team_receives_2H_kickoff = st$pos_team_receives_2H_kickoff,
    spread_time = st$pos_team_spread * exp(-4 * pmax((3600 - adj) / 3600, 0)),
    TimeSecsRem = st$TimeSecsRem, adj_TimeSecsRem = adj,
    ExpScoreDiff_Time_Ratio = (st$pos_score_diff_start + ep) / (adj + 1),
    pos_score_diff_start = st$pos_score_diff_start, down = st$down, distance = st$distance,
    yards_to_goal = st$yards_to_goal, is_home = st$is_home,
    pos_team_timeouts_rem_before = st$pos_team_timeouts_rem_before,
    def_pos_team_timeouts_rem_before = st$def_pos_team_timeouts_rem_before, period = st$period
  )
  right <- as.numeric(stats::predict(b, x[, feats]))
  expect_gt(max(abs(right - as.numeric(stats::predict(b, unname(x))))), 0.1)
  expect_equal(.state_wp(st, ep), right)

  bad <- order_booster(c(.WP_SPREAD_FEATURES[-1], "not_built"))
  local_mocked_bindings(.cfb_wp_spread_model = function() bad)
  expect_true(all(is.na(.state_wp(st, ep))))
})

test_that("the card-driven calculators follow the booster's order, not the card's", {
  skip_if_not_installed("xgboost")
  skip_if_offline() # the card may need a download
  feats <- cfb_card_features("wp_spread")
  df <- order_frame(feats)
  b <- order_booster(rev(feats))
  mat <- as.matrix(df[, feats])
  right <- as.numeric(stats::predict(b, mat[, rev(feats)]))
  expect_gt(max(abs(right - as.numeric(stats::predict(b, unname(mat))))), 0.1)
  expect_equal(as.numeric(.cfb_predict_from_card(df, "wp_spread", b)), right)
  expect_error(.cfb_predict_from_card(df, "wp_spread", order_booster(c(feats[-1], "not_built"))),
               "features do not match")
})

# The remaining scorers live inside try(): a booster whose names do not match
# the columns built must leave their output NA (or the fallback), never a value
# scored by position.
mismatch <- function(features, ...) order_booster(c(features[-1], "not_built"), ...)

pass_frame <- function(n = 40L) {
  df <- order_frame(c("distance", "yards_to_goal", "pos_score_diff_start", "TimeSecsRem"), n)
  df$down <- rep_len(1:4, n)
  df$period <- rep_len(1:4, n)
  df$is_home <- rep_len(0:1, n)
  df$pass <- 1
  df$rush <- 0
  df$completion <- rep_len(0:1, n)
  df
}

test_that("fourth-down gain gives no distribution from a mismatched booster", {
  skip_if_not_installed("xgboost")
  st <- order_frame(c("distance", "yards_to_goal", "posteam_total", "pos_team_spread"))
  st$down <- 4
  st$season <- 2024
  local_mocked_bindings(.cfb_fd_model = function() mismatch(.FD_FEATURES, num_class = .FD_NUM_CLASS))
  expect_null(.fd_gain_distribution(st))
})

test_that("completion probability stays NA from a mismatched booster", {
  skip_if_not_installed("xgboost")
  local_mocked_bindings(.cfb_cp_model = function() mismatch(.CP_FEATURES),
                        .cfb_cp_air_yards_model = function() NULL)
  expect_true(all(is.na(.pbp_add_cp_cpoe(pass_frame())$cp)))
})

test_that("a mismatched air-yards booster leaves the game-state cp in place", {
  skip_if_not_installed("xgboost")
  df <- pass_frame()
  df$air_yards <- 10
  df$pass_direction <- "left"
  df$qb_hurry <- 0
  gs <- order_booster(.CP_FEATURES)
  local_mocked_bindings(.cfb_cp_model = function() gs,
                        .cfb_cp_air_yards_model = function() mismatch(c(.CP_FEATURES, .CP_AIR_YARDS_EXTRA)))
  out <- .pbp_add_cp_cpoe(df)
  # by arm, not value: both test boosters can score these rows alike
  expect_true(all(out$cp_model == "game_state"))
  expect_equal(out$cp, as.numeric(stats::predict(gs, .cp_feature_matrix(df))))
})

test_that("expected pass stays NA from a mismatched booster", {
  skip_if_not_installed("xgboost")
  local_mocked_bindings(.cfb_xpass_model = function() mismatch(.XPASS_FEATURES))
  expect_true(all(is.na(.pbp_add_xpass(pass_frame(), season = 2024)$xpass)))
})

test_that("a mismatched overtime-reach booster leaves the regulation WP", {
  skip_if_not_installed("xgboost")
  m <- .cfb_wp_ot_model()
  skip_if(is.null(m))
  m$q_model <- mismatch(m$features)
  local_mocked_bindings(.cfb_wp_ot_model = function() m)
  x <- as.matrix(order_frame(unique(c(m$features, "adj_TimeSecsRem", "pos_score_diff_start"))))
  x[, "adj_TimeSecsRem"] <- 30
  if ("period" %in% colnames(x)) x[, "period"] <- 4 else x <- cbind(x, period = 4)
  wp <- rep(0.6, nrow(x))
  expect_equal(.cfb_adjust_wp(wp, x), wp)
})

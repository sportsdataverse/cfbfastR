# Every model number quoted in the six "Expected Points Model" articles, from the published bundle.
#
#   Rscript data-raw/model_article_numbers.R
#
# Run it after the `cfb_model_artifacts` release changes, and update the articles where a number moved.
# Needs xgboost; downloads the bundle on first use (cfb_clear_model_cache() forces a new copy).

suppressPackageStartupMessages(pkgload::load_all(".", quiet = TRUE))
show <- function(title, x) {
  cat("\n## ", title, "\n", sep = "")
  print(as.data.frame(x), row.names = FALSE, digits = 5)
}
booster <- function(model) .cfb_booster_for(model)
gain <- function(model) {
  imp <- xgboost::xgb.importance(model = booster(model))
  data.frame(feature = imp$Feature, gain_pct = round(100 * imp$Gain, 1))
}

manifest <- jsonlite::fromJSON(.cfb_model_file("MANIFEST.json"))
cat("model_version", manifest$model_version, "\n")
for (m in c("ep_model", "wp_naive", "wp_spread", "cfb_cp_model", "cfb_cp_model_air_yards", "xpass_model",
            "fg_model", "two_pt_model", "fd_model", "qbr_model")) {
  card <- cfb_model_card(m)
  cat(m, "|", card$objective, "|", length(card$features), "features |", card$num_boost_round, "rounds |",
      paste(card$training_seasons, collapse = "-"), "|", format(card$n_training_rows, big.mark = ","), "rows |",
      card$trained_date, "\n")
}

# ---- expected points (Parts I, II, IV) ----
ep <- function(ytg, down = 1, dist = 10, secs = 1800, diff = 0) {
  calculate_expected_points(data.frame(
    TimeSecsRem = secs, yards_to_goal = ytg, distance = dist, down = down, pos_score_diff_start = diff
  ))
}
own25 <- ep(75)
show("EP classes, 1st & 10 own 25, tied, 30:00", own25[, c("TD", "Opp_TD", "FG", "Opp_FG", "Safety", "Opp_Safety", "No_Score", "ep")])
spots <- c(99, 90, 75, 60, 50, 40, 25, 10, 1)
show("EP by field position", data.frame(ytg = spots, ep = ep(spots, dist = pmin(10, spots))$ep))
curve <- ep(1:99)$ep
cat("EP below zero from yards_to_goal", min(which(curve < 0)), "| at or above 3 up to", max(which(curve >= 3)), "\n")
by_down <- sapply(1:4, function(d) ep(spots, down = d, dist = pmin(10, spots))$ep)
show("EP by down (distance 10, or goal)", data.frame(ytg = spots, by_down))
mid <- sapply(1:4, function(d) ep(1:99, down = d)$ep)
gaps <- mid[, 1:3] - mid[, 2:4]
cat("mean gaps over yards_to_goal 20-80:", round(colMeans(gaps[20:80, ]), 2), "\n")
show("3rd to 4th down gap", data.frame(ytg = c(10, 15, 20, 30, 35, 40, 45, 50, 60), gap = gaps[c(10, 15, 20, 30, 35, 40, 45, 50, 60), 3]))
cat("largest 3rd to 4th gap", round(max(gaps[, 3]), 2), "at", which.max(gaps[, 3]), "| 4th & 10 negative from", min(which(mid[, 4] < 0)), "\n")
show("EP by margin, own 25", data.frame(margin = c(-21, -7, 0, 7, 21), ep = ep(75, diff = c(-21, -7, 0, 7, 21))$ep))
show("EP gain", gain("ep_model"))
cat("EP trees", sum(grepl("^booster\\[", xgboost::xgb.dump(booster("ep_model")))), "\n")
b <- own25$ep
after <- data.frame(
  outcome = c("gain 40", "gain 25", "gain 15", "gain 8", "gain 10", "gain 5", "gain 3", "incomplete", "sack -7", "INT at spot", "INT to own 10"),
  ep_after = c(ep(35)$ep, ep(50)$ep, ep(60)$ep, ep(67, 2, 2)$ep, ep(65)$ep, ep(70, 2, 5)$ep, ep(72, 2, 7)$ep,
               ep(75, 2)$ep, ep(82, 2, 17)$ep, -ep(25)$ep, -ep(10)$ep)
)
show("Outcomes from own 25", transform(after, epa = ep_after - b))
t3 <- ep(35, 3, 3)$ep
show(paste("3rd & 3 opp 35 =", round(t3, 3)), data.frame(
  outcome = c("gain 5", "gain 3", "stuffed", "turnover on downs"),
  ep_after = c(ep(30)$ep, ep(32)$ep, ep(35, 4, 3)$ep, -ep(65)$ep),
  epa = c(ep(30)$ep, ep(32)$ep, ep(35, 4, 3)$ep, -ep(65)$ep) - t3
))

# ---- win probability (Part V) ----
wp_row <- function(half_secs, period, diff, ytg = 75, down = 1, dist = 10, home = 1, spread_time = NULL, to = 3, def_to = 3, recv = 0) {
  adj <- if (period <= 2) 1800 + half_secs else half_secs
  e <- ep(ytg, down, dist, half_secs, diff)$ep
  d <- data.frame(
    pos_team_receives_2H_kickoff = recv, TimeSecsRem = half_secs, adj_TimeSecsRem = adj,
    ExpScoreDiff_Time_Ratio = (diff + e) / (adj + 1), pos_score_diff_start = diff, down = down, distance = dist,
    yards_to_goal = ytg, is_home = home, pos_team_timeouts_rem_before = to, def_pos_team_timeouts_rem_before = def_to,
    period = period
  )
  if (!is.null(spread_time)) d$spread_time <- spread_time
  d
}
naive <- function(...) .cfb_calculate(wp_row(...), "wp_naive", "p")$p
vegas <- function(..., spread_time) .cfb_calculate(wp_row(..., spread_time = spread_time), "wp_spread", "p")$p
show("naive WP, home team with the ball", data.frame(
  state = c("opening drive", "down 7 Q1 10:00", "up 7 Q1 10:00", "tied Q4 5:00", "down 3 Q4 2:00", "4th&2 opp35 down 2 Q4 1:00",
            "1st&goal opp5 down 4 Q4 0:30", "up 21 Q4 10:00"),
  wp = c(naive(1800, 1, 0), naive(1500, 1, -7), naive(1500, 1, 7), naive(300, 4, 0), naive(120, 4, -3),
         naive(60, 4, -2, 35, 4, 2), naive(30, 4, -4, 5, 1, 5), naive(600, 4, 21))
))
cat("opening drive, away team:", round(naive(1800, 1, 0, home = 0), 3), "\n")
show("naive WP gain", gain("wp_naive"))
clock <- data.frame(at = c("Kickoff", "End of Q1", "Halftime", "End of Q3", "Q4 10:00", "Q4 2:00"),
                    half_secs = c(1800, 900, 1800, 900, 600, 120), period = c(1, 2, 3, 4, 4, 4))
clock$adj <- ifelse(clock$period <= 2, 1800, 0) + clock$half_secs
decay <- exp(-4 * (3600 - clock$adj) / 3600)
show("pick'em: naive against wp_spread at spread_time 0", transform(clock,
  naive = mapply(naive, half_secs, period, 0), spread0 = mapply(vegas, half_secs, period, 0, spread_time = 0)))
keep <- sapply(c(7, 10, 14, 21, -14), function(line) {
  g <- mapply(vegas, clock$half_secs, clock$period, 0, spread_time = line * decay) -
    mapply(vegas, clock$half_secs, clock$period, 0, spread_time = 0)
  g
})
show("effect of the line (against a pick'em in wp_spread)", data.frame(at = clock$at, round(keep, 3)))
show("the same as a share of kickoff", data.frame(at = clock$at, round(100 * sweep(keep, 2, keep[1, ], "/"))))
sweep_wp <- sapply(seq(-20, 20, 0.5), function(s) vegas(1800, 1, 0, spread_time = s))
cat("wp_spread at kickoff over spread_time -20..20:", round(range(sweep_wp), 2), "| decreasing steps", sum(diff(sweep_wp) < 0), "of", length(sweep_wp) - 1, "\n")

# ---- completion probability, xpass (Part VI) ----
cp <- function(down, dist, ytg) calculate_completion_probability(data.frame(
  season = 2026, down = down, distance = dist, yards_to_goal = ytg, score_diff = 0, seconds_remaining = 1800,
  is_home = 1, period = 1, passing_down = as.integer((down == 2 & dist >= 8) | (down >= 3 & dist >= 5))))$cp
show("cp", data.frame(state = c("1&10 own25", "3&3 opp40", "2&20 own20", "3&12 own30"),
                      cp = c(cp(1, 10, 75), cp(3, 3, 40), cp(2, 20, 80), cp(3, 12, 70))))
air <- function(yards, middle = 0, hurry = 0) .cfb_calculate(data.frame(
  down = 1, distance = 10, yards_to_goal = 75, score_diff = 0, seconds_remaining = 1800, is_home = 1, period = 1,
  passing_down = 0, air_yards = yards, pass_is_middle = middle, qb_hurry = hurry), "cfb_cp_model_air_yards", "cp")$cp
show("cp by air yards, 1&10 own 25", data.frame(air_yards = c(0, 5, 10, 20, 30, 40), cp = air(c(0, 5, 10, 20, 30, 40)),
                                             hurried = air(c(0, 5, 10, 20, 30, 40), hurry = 1)))
xp <- function(down, dist, ytg) calculate_xpass(data.frame(
  season = 2026, down = down, distance = dist, yards_to_goal = ytg, pos_score_diff = 0, TimeSecsRem = 1800, period = 1))$xpass
show("xpass", data.frame(state = c("1&goal opp3", "2&2 own33", "3&2 opp40", "1&10 own25", "2&8 own27", "3&8 opp40"),
                         xpass = c(xp(1, 3, 3), xp(2, 2, 67), xp(3, 2, 40), xp(1, 10, 75), xp(2, 8, 73), xp(3, 8, 40))))
show("xpass gain", gain("xpass_model"))

# ---- field goals ----
fg <- function(ytg, season = 2026) calculate_field_goal_probability(data.frame(season = season, yards_to_goal = ytg))$fg_make_prob
y <- c(2, 10, 17, 20, 25, 30, 33, 38, 43, 48)
show("field goals, 2021 on", data.frame(yards_to_goal = y, kick = y + 17, p = fg(y)))
show("42-yard kick by era", data.frame(season = c(2005, 2010, 2017, 2026), p = c(fg(25, 2005), fg(25, 2010), fg(25, 2017), fg(25, 2026))))
all_fg <- fg(1:55)
cat("rises with distance:", sum(diff(all_fg) > 0), "| flat from kick", 17 + min(which(all_fg == all_fg[55])), "at", round(all_fg[55], 3), "\n")
show("fg gain", gain("fg_model"))

# ---- two-point tries ----
two <- function(total, spread = 0, diff = 0) calculate_two_point_probability(data.frame(
  season = 2026, posteam_spread = spread, posteam_total = total, pos_score_diff = diff))$two_pt_prob
show("two-point by team total", data.frame(total = c(14, 20, 24, 30, 32, 38), p = two(c(14, 20, 24, 30, 32, 38))))
g <- expand.grid(total = 16:40, spread = seq(-21, 21, 3), diff = -10:10)
v <- two(g$total, g$spread, g$diff)
cat("two-point grid range", round(range(v), 3), "mean", round(mean(v), 3), "\n")
show("two-point gain", gain("two_pt_model"))

# ---- fourth down ----
fd <- function(dist, ytg = 50, total = 28, spread = 0) calculate_fourth_down(data.frame(
  season = 2026, down = 4, distance = dist, yards_to_goal = ytg, posteam_total = total, posteam_spread = spread))
show("4th down conversion at midfield", fd(c(1, 2, 3, 5, 8, 10, 15))[, c("distance", "fd_conversion_prob", "fd_expected_yards")])
show("qbr gain", gain("qbr_model"))

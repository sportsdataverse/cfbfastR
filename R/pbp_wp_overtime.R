#' Overtime-aware win probability (port of sdv-py `cfb_wp_overtime`)
#'
#' @description The regulation WP boosters (`wp_naive`, `wp_spread`) were
#'   trained on a frame that drops every game that reached overtime, so they
#'   estimate P(win | state, settled in regulation): a tied game late in the
#'   fourth quarter overrates the team with the ball, and an overtime state was
#'   never seen at all. sportsdataverse-py's `cfb_wp_overtime.adjust_wp()`
#'   corrects both, from `wp_ot_reach.ubj` and its card in the
#'   `cfb_model_artifacts` bundle; this file ports it so the two libraries
#'   agree on overtime `wp_before` / `vegas_wp`.
#'
#'   * **Regulation:** `(1 - q) * wp + q * tie_value`, where `q` is
#'     P(the game reaches overtime | state) (`wp_ot_reach.ubj`) and `tie_value`
#'     is P(win | overtime reached), a logistic in the pregame spread (a coin
#'     flip for the spread-free model).
#'   * **Overtime:** the booster is not used. The possession is rolled through
#'     the overtime rules: the drive ends in a touchdown, a field goal or
#'     nothing (a multinomial logistic on yards to goal, down, distance and the
#'     team's pregame spread), the team that had the ball first is answered by
#'     the other from the 25, and a tie after both possessions is worth
#'     `tie_value` again. The spread term (the card's `spread/10` drive column,
#'     sdv-py #633 / the 2026-12-15 refit) makes the roll at the first overtime
#'     snap agree with the `tie_value` regulation ends on.
#'   * **States the rules can't produce** are valued at `tie_value`: anyone
#'     ahead at a live overtime snap, the first team not level, or the second
#'     team level after the first team has already scored in the period
#'     ([.ot_first_scored()]). They are ESPN feed defects (a score posted late,
#'     a second overtime filed under the first).
#'
#'   Not ported: sdv-py's two-point shootout periods and end-of-possession
#'   states, which rewrite its published `wp_before` on top of this.
#'
#' @keywords internal
#' @noRd
NULL

#' Rows that do not say who has the ball (sdv-py `NOT_A_SNAP`, plus the
#' period markers and coin toss sdv-py drops before scoring WP but cfbfastR
#' keeps: ESPN files some with a team, ahead of an overtime period's first snap)
#' @keywords internal
#' @noRd
.OT_NOT_A_SNAP <- c("Timeout", "End Period", "Penalty", "End of Half", "End of Game",
                    "End of Regulation", "Coin Toss")

#' Period markers a Timeout row reads past to the next real play (sdv-py drops
#' them before scoring WP)
#' @keywords internal
#' @noRd
.WP_PERIOD_MARKERS <- c("End Period", "End of Half", "End of Game", "End of Regulation")

#' `(first season, first overtime period)` from which a touchdown must be
#' followed by a two-point try (sdv-py `OT_TWO_POINT_FORCED_FROM`)
#' @keywords internal
#' @noRd
.OT_TWO_POINT_FORCED_FROM <- list(c(1996, 3), c(2019, 3), c(2021, 2))

#' Columns of the overtime drive model's design (sdv-py `DRIVE_DESIGN_COLUMNS`)
#' @keywords internal
#' @noRd
.OT_DRIVE_DESIGN_COLUMNS <- c(
  "ytg/25", "(ytg/25)^2", "down==2", "down==3", "down==4",
  "log1p(distance)", "(down==4)*log1p(distance)", "spread/10"
)

#' The overtime correction: `wp_ot_reach` booster plus the card's parameters
#'
#' Bundle-or-nothing like CP: without it WP stays the regulation booster's,
#' and a failed fetch is remembered so a season sweep pays the timeout once.
#'
#' @return `list(q_model, features, slope, p_xp, p_2pt, coef, intercept,
#'   bound)` or `NULL`.
#' @keywords internal
#' @noRd
.cfb_wp_ot_model <- function() {
  if (!is.null(.cfb_model_env$wp_ot)) return(.cfb_model_env$wp_ot)
  if (isTRUE(.cfb_model_env$unavailable[["wp_ot"]])) return(NULL)
  fail <- function() {
    .cfb_model_env$unavailable[["wp_ot"]] <- TRUE
    NULL
  }
  b <- .cfb_bundle_booster("wp_ot_reach.ubj")
  if (is.character(b)) return(fail())
  card <- try(cfb_model_card("wp_ot_reach"), silent = TRUE)
  if (inherits(card, "try-error") || is.null(card$overtime)) return(fail())
  m <- .cfb_wp_ot_params(card, b)
  .cfb_model_env$wp_ot <- m
  m
}

#' The overtime parameters of a parsed `wp_ot_reach` card
#'
#' The drive coefficients are padded to [.OT_DRIVE_DESIGN_COLUMNS]: a card
#' fitted before a design column was added (the 2026-12-01 card has no
#' `spread/10`) reads that column's coefficients as 0, which is the model it
#' was fitted as (sdv-py `_pad`).
#'
#' @param card The card, as [cfb_model_card()] parses it.
#' @param q_model The `wp_ot_reach` booster.
#' @keywords internal
#' @noRd
.cfb_wp_ot_params <- function(card, q_model) {
  ot <- card$overtime
  dm <- ot$drive_model
  # simplifyVector turns the card's list of class rows into a 3 x k matrix
  coef <- matrix(as.numeric(unlist(dm$coef)), nrow = 3L, byrow = !is.matrix(dm$coef))
  k <- length(.OT_DRIVE_DESIGN_COLUMNS)
  if (ncol(coef) < k) coef <- cbind(coef, matrix(0, 3L, k - ncol(coef)))
  list(
    q_model = q_model,
    features = as.character(unlist(card$features)),
    slope = as.numeric(ot$spread_slope),
    p_xp = as.numeric(ot$p_extra_point),
    p_2pt = as.numeric(ot$p_two_point),
    coef = coef,
    intercept = as.numeric(unlist(dm$intercept)),
    bound = as.numeric(ot$live_bound %||% 0)
  )
}

#' Must a touchdown in this period be followed by a two-point try?
#'
#' @param season,period Recycled to a common length; `period` is ESPN's (5 is
#'   the first overtime). Regulation, or an `NA` season or period, is `FALSE`.
#' @keywords internal
#' @noRd
.ot_forced_two_point <- function(season, period) {
  # as.character() first: a factor would give its level codes.
  s <- suppressWarnings(as.numeric(as.character(season)))
  p <- suppressWarnings(as.numeric(as.character(period)))
  n <- max(length(s), length(p))
  s <- rep_len(s, n)
  p <- rep_len(p, n)
  cut <- rep(Inf, n)
  for (r in .OT_TWO_POINT_FORCED_FROM) cut <- ifelse(!is.na(s) & s >= r[1], r[2], cut)
  !is.na(p) & (p - 4 >= cut)
}

#' P(win | the game reaches overtime); `NULL` spread is a coin flip
#' @keywords internal
#' @noRd
.ot_tie_value <- function(m, spread = NULL, n = 0L) {
  if (is.null(spread)) return(rep(0.5, n))
  s <- suppressWarnings(as.numeric(spread))
  s[is.na(s)] <- 0
  1 / (1 + exp(-m$slope * s))
}

#' The pregame spread a tie value was computed from ([.ot_tie_value()]
#' inverted; 0.5 is 0)
#' @keywords internal
#' @noRd
.ot_spread_of <- function(m, tie) {
  t <- pmin(pmax(as.numeric(tie), 1e-9), 1 - 1e-9)
  if (!m$slope) return(rep(0, length(t)))
  log(t / (1 - t)) / m$slope
}

#' Is the team with the ball second in its overtime period?
#'
#' Known values pass through; unknown ones fall back on the margin -- only the
#' second team can be behind or ahead at the snap.
#' @keywords internal
#' @noRd
.ot_infer_second <- function(second, diff) {
  fallback <- as.numeric(diff) != 0
  if (is.null(second)) return(fallback)
  s <- suppressWarnings(as.numeric(second))
  ifelse(is.na(s), fallback, s > 0)
}

#' The first team of each play's overtime period (`NA` in regulation)
#'
#' The possessing team on the period's first play that has a team and is not a
#' timeout, period marker or penalty, whatever its down (sdv-py
#' `ot_first_team`). ESPN files some overtime periods as scoring rows only, at
#' down 0 -- a made field goal and then the other team's winning touchdown --
#' so reading only downs 1-4 named the touchdown's team first.
#'
#' @param df One or more games' plays.
#' @return The first team per row, `NULL` when the frame cannot say.
#' @keywords internal
#' @noRd
.ot_first_team <- function(df) {
  if (!all(c("game_id", "period", "pos_team") %in% names(df))) return(NULL)
  n <- nrow(df)
  period <- suppressWarnings(as.numeric(as.character(df$period))) # factor-safe
  play <- !is.na(df$pos_team)
  if ("play_type" %in% names(df)) play <- play & !(df$play_type %in% .OT_NOT_A_SNAP)
  key <- paste(df$game_id, period)
  # match() takes the first hit, so walk the plays in play order.
  ord <- if ("play_order" %in% names(df)) order(df$play_order) else seq_len(n)
  ord <- ord[play[ord]]
  first <- df$pos_team[ord][match(key, key[ord])]
  # subassignment, not ifelse(): a factor pos_team keeps its labels
  first[is.na(period) | period < 5] <- NA
  first
}

#' Per play: is the possessing team second in its overtime period?
#'
#' `NA` in regulation and where the frame cannot say ([.ot_first_team()]).
#'
#' @param df One or more games' plays.
#' @keywords internal
#' @noRd
.ot_second_possession <- function(df) {
  first <- .ot_first_team(df)
  if (is.null(first)) return(NULL)
  ifelse(!is.na(first), df$pos_team != first, NA)
}

#' Per play: has the period's first team scored on an earlier play of it?
#'
#' A touchdown (any `play_type` naming one) or a `Field Goal Good` filed under
#' [.ot_first_team()] (sdv-py `ot_first_scored`). `FALSE` in regulation.
#'
#' @param df One or more games' plays.
#' @param inclusive Count this play's own score too (an end state).
#' @return Logical per row, `NULL` when the frame cannot say.
#' @keywords internal
#' @noRd
.ot_first_scored <- function(df, inclusive = FALSE) {
  first <- .ot_first_team(df)
  if (is.null(first) || !"play_type" %in% names(df)) return(NULL)
  n <- nrow(df)
  period <- suppressWarnings(as.numeric(as.character(df$period)))
  pt <- as.character(df$play_type)
  scored <- !is.na(period) & period >= 5 & !is.na(first) & !is.na(df$pos_team) &
    df$pos_team == first &
    (grepl("touchdown", pt, ignore.case = TRUE) | pt %in% "Field Goal Good")
  scored[is.na(scored)] <- FALSE
  ord <- if ("play_order" %in% names(df)) order(df$play_order) else seq_len(n)
  key <- paste(df$game_id, period)[ord]
  s <- as.integer(scored[ord])
  cum <- stats::ave(s, key, FUN = cumsum)
  if (!inclusive) cum <- cum - s
  out <- logical(n)
  out[ord] <- cum > 0
  out
}

#' The overtime drive model's design matrix ([.OT_DRIVE_DESIGN_COLUMNS])
#'
#' `spread` is the offense's pregame spread (positive when favored, clipped to
#' +-50); `NULL` or `NA` is a pick'em.
#' @keywords internal
#' @noRd
.ot_drive_design <- function(ytg, down, distance, spread = NULL) {
  n <- max(length(ytg), length(down), length(distance), length(spread))
  y <- pmin(pmax(rep_len(as.numeric(ytg), n), 1), 99) / 25
  dn <- rep_len(as.numeric(down), n)
  ld <- log1p(pmin(pmax(rep_len(as.numeric(distance), n), 1), 99))
  sp <- if (is.null(spread)) rep(0, n) else rep_len(as.numeric(spread), n)
  sp[is.na(sp)] <- 0
  cbind(y, y^2, dn == 2, dn == 3, dn == 4, ld, (dn == 4) * ld, pmin(pmax(sp, -50), 50) / 10)
}

#' Overtime drive outcome: `(n, 3)` P(touchdown, field goal, no score)
#' @keywords internal
#' @noRd
.ot_drive_probs <- function(m, ytg, down, distance, spread = NULL) {
  x <- .ot_drive_design(ytg, down, distance, spread)
  z <- x %*% t(m$coef) + matrix(m$intercept, nrow(x), 3, byrow = TRUE)
  z <- exp(z - apply(z, 1, max))
  z / rowSums(z)
}

#' Win probability once both teams have had the ball (`NA` stays `NA`)
#' @keywords internal
#' @noRd
.ot_g <- function(margin, tie) (margin > 0) + tie * (margin == 0)

#' Second team's touchdown at `margin` (six counted): best of kick and two, or
#' the forced two-point try
#' @keywords internal
#' @noRd
.ot_after_td <- function(m, margin, tie, forced) {
  forced <- rep_len(as.logical(forced), length(margin))
  kick <- m$p_xp * .ot_g(margin + 1, tie) + (1 - m$p_xp) * .ot_g(margin, tie)
  two <- m$p_2pt * .ot_g(margin + 2, tie) + (1 - m$p_2pt) * .ot_g(margin, tie)
  ifelse(forced, two, pmax(kick, two))
}

#' The other team's win probability, second in the period, from its 25 at
#' `need`, its drive read at its own pregame spread (from `tie_other`)
#' @keywords internal
#' @noRd
.ot_answer <- function(m, need, tie_other, forced) {
  n <- max(length(need), length(tie_other))
  need <- rep_len(as.numeric(need), n)
  tie_other <- rep_len(as.numeric(tie_other), n)
  p25 <- .ot_drive_probs(m, 25, 1, 10, .ot_spread_of(m, tie_other))
  p25[, 1] * .ot_after_td(m, need + 6, tie_other, forced) +
    p25[, 2] * .ot_g(need + 3, tie_other) +
    p25[, 3] * .ot_g(need, tie_other)
}

#' Win probability when the possession has just ended at `margin`
#' @keywords internal
#' @noRd
.ot_possession_over_wp <- function(m, margin, tie, second, forced) {
  ifelse(second, .ot_g(margin, tie), 1 - .ot_answer(m, -margin, 1 - tie, forced))
}

#' Win probability right after a touchdown, `margin` being the margin before it
#' @keywords internal
#' @noRd
.ot_touchdown_wp <- function(m, margin, tie, second, forced) {
  miss <- 1 - .ot_answer(m, -(margin + 6), 1 - tie, forced)
  kick <- m$p_xp * (1 - .ot_answer(m, -(margin + 7), 1 - tie, forced)) +
    (1 - m$p_xp) * miss
  two <- m$p_2pt * (1 - .ot_answer(m, -(margin + 8), 1 - tie, forced)) +
    (1 - m$p_2pt) * miss
  first <- ifelse(rep_len(as.logical(forced), length(kick)), two, kick)
  ifelse(second, .ot_after_td(m, margin + 6, tie, forced), first)
}

#' Live overtime snaps whose margin the possession order can't have
#'
#' The first team snaps level, the second team never snaps ahead, and after
#' the first team has scored the second team can't snap level either (sdv-py
#' `ot_state_impossible`). An `NA` margin is never impossible; `NULL`
#' `first_scored` skips the last check and an `NA` flag reads `FALSE`.
#' @keywords internal
#' @noRd
.ot_state_impossible <- function(margin, second, first_scored = NULL) {
  m <- as.numeric(margin)
  sec <- .ot_infer_second(second, m)
  bad <- (!is.na(m) & m > 0) | (!sec & !is.na(m) & m != 0)
  if (!is.null(first_scored)) {
    fs <- suppressWarnings(as.numeric(first_scored))
    fs <- !is.na(fs) & fs != 0
    bad <- bad | (sec & !is.na(m) & m == 0 & fs)
  }
  bad
}

#' Win probability of the team with the ball at a live overtime snap,
#' bounded to `[live_bound, 1 - live_bound]` (card); a state the rules can't
#' produce ([.ot_state_impossible()]) is worth `tie`
#' @keywords internal
#' @noRd
.ot_live_wp <- function(m, margin, down, distance, ytg, tie, second, forced,
                        first_scored = NULL) {
  n <- length(margin)
  tie <- rep_len(as.numeric(tie), n)
  p <- .ot_drive_probs(m, ytg, down, distance, .ot_spread_of(m, tie))
  v <- p[, 1] * .ot_touchdown_wp(m, margin, tie, second, forced) +
    p[, 2] * .ot_possession_over_wp(m, margin + 3, tie, second, forced) +
    p[, 3] * .ot_possession_over_wp(m, margin, tie, second, forced)
  v <- ifelse(.ot_state_impossible(margin, second, first_scored), tie, v)
  pmin(pmax(v, m$bound), 1 - m$bound)
}

#' Turn a regulation booster's output into P(win | state)
#'
#' Port of sdv-py `cfb_wp_overtime.adjust_wp()`. Returns `wp` unchanged when
#' the overtime model is unavailable, so scoring never fails on it.
#'
#' @param wp The regulation booster's prediction on `x`.
#' @param x The WP feature matrix it scored (needs `period`,
#'   `adj_TimeSecsRem`, `pos_score_diff_start`, `down`, `distance`,
#'   `yards_to_goal` and the `wp_ot_reach` card features).
#' @param spread_time `spread_time` for the spread model, `NULL` for naive
#'   (a coin-flip overtime).
#' @param second Optional per-row "second possession of the overtime period".
#' @param forced Optional per-row "a touchdown must be followed by a two-point
#'   try" ([.ot_forced_two_point()]); `NULL` allows the kick everywhere.
#' @param first_scored Optional per-row "the period's first team has already
#'   scored" ([.ot_first_scored()]); `NULL` skips that consistency check.
#' @keywords internal
#' @noRd
.cfb_adjust_wp <- function(wp, x, spread_time = NULL, second = NULL, forced = NULL,
                           first_scored = NULL) {
  m <- .cfb_wp_ot_model()
  if (is.null(m) || !length(wp)) return(wp)
  col <- function(nm) as.numeric(x[, nm])
  adj <- col("adj_TimeSecsRem")
  tie <- if (is.null(spread_time)) {
    .ot_tie_value(m, NULL, length(wp))
  } else {
    # spread_time = pos_team_spread * exp(-4 * elapsed_share); undo the decay
    .ot_tie_value(m, as.numeric(spread_time) * exp(4 * pmax((3600 - adj) / 3600, 0)))
  }
  # A republished card naming a feature the WP frame lacks must not abort
  # scoring: WP then stays the regulation booster's.
  q <- try(as.numeric(stats::predict(
    m$q_model, .booster_order(m$q_model, x[, m$features, drop = FALSE], "overtime-reach")
  )), silent = TRUE)
  if (inherits(q, "try-error") || length(q) != length(wp)) return(wp)
  out <- (1 - q) * wp + q * tie
  ot <- !is.na(col("period")) & col("period") >= 5
  if (any(ot)) {
    margin <- col("pos_score_diff_start")
    sec <- .ot_infer_second(second, margin)
    # rep_len: ifelse() takes its length from the test, so a scalar FALSE
    # would collapse every overtime value to the first play's.
    forced <- rep_len(if (is.null(forced)) FALSE else as.logical(forced), length(wp))
    live <- .ot_live_wp(m, margin, col("down"), col("distance"),
                        col("yards_to_goal"), tie, sec, forced, first_scored)
    out <- ifelse(ot, live, out)
  }
  out
}

#' A Timeout row takes the next real play's board (sdv-py ACC-0304)
#'
#' ESPN files a Timeout under whichever team called it, with the start state of
#' the play before, so the boosters (and in overtime the overtime rules) value
#' a stale, often impossible state: in the 404 reprocessed 2014-25 overtime
#' games 27 of 281 overtime Timeout rows, and 44 of the 3,192 regulation ones
#' with a next snap in the same quarter, sat more than 0.10 off that board. The row is a stoppage: it takes the
#' board of the next play that is not a Timeout or a period marker (sdv-py
#' drops the markers before scoring WP), restated for its own team,
#' when that play is in the same overtime period or the same half of
#' regulation, both teams are known and the play has a board. Otherwise (the
#' newest row of a game in progress, a timeout before the second-half kickoff)
#' it keeps its own value. The WPA stage gives a Timeout row no WPA, and the
#' play before it hands its board to the next snap. `vegas_wp` has no kickoff
#' touchback overlay in cfbfastR (sdv-py's spread board has one), so a Timeout
#' before a kickoff takes the kickoff's raw `vegas_wp`, as that row shows it.
#'
#' @param df One game's plays, in play order (`play_type`, `pos_team`,
#'   `period`, and `half` when present).
#' @param wp The win probability to rewrite (`wp_before` or `vegas_wp`).
#' @return `wp` with the Timeout rows rewritten.
#' @keywords internal
#' @noRd
.wp_timeout_takes_next <- function(df, wp) {
  n <- length(wp)
  if (!n || !all(c("play_type", "pos_team", "period") %in% names(df))) return(wp)
  timeout <- df$play_type %in% "Timeout"
  if (!any(timeout)) return(wp)
  # index of the next row that is neither a Timeout nor a period marker (NA past the last)
  real <- which(!timeout & !(df$play_type %in% .WP_PERIOD_MARKERS))
  nxt <- real[findInterval(seq_len(n), real) + 1L]
  nxt[!timeout] <- NA_integer_
  period <- suppressWarnings(as.numeric(as.character(df$period)))
  half <- if ("half" %in% names(df)) {
    suppressWarnings(as.numeric(as.character(df$half)))
  } else {
    ifelse(period <= 2, 1, 2)
  }
  np <- period[nxt]
  same <- !is.na(nxt) & !is.na(period) & !is.na(np) &
    (np == period | (period < 5 & np < 5 & half[nxt] == half))
  team <- df$pos_team
  # the next real play's team, read past one with no team as sdv-py's back-filled _next() does
  teamed <- real[!is.na(team[real])]
  lead_team <- team[teamed[findInterval(seq_len(n), teamed) + 1L]]
  take <- timeout & same & !is.na(team) & !is.na(lead_team) & !is.na(wp[nxt])
  take[is.na(take)] <- FALSE
  i <- which(take)
  wp[i] <- ifelse(lead_team[i] == team[i], wp[nxt[i]], 1 - wp[nxt[i]])
  wp
}

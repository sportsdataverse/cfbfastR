#' Score the fourth-down decision: go for it, kick a field goal or punt
#'
#' Scores each fourth down in `df` with the same fourth-down decision surface
#' the play-by-play builders append (`cfbd_pbp_data(epa_wpa = TRUE)`): the win
#' probability of going for it, of attempting a field goal and of punting, and
#' the option with the highest one. This is the surface the cfb4th package
#' reads.
#'
#' Only real fourth downs are scored: `down == 4` in periods 1-4, with
#' `yards_to_goal` between 1 and 99, a `distance`, a `TimeSecsRem`, and more
#' than 30 seconds left in the game (`adj_TimeSecsRem > 30`). Every other row
#' gets `NA`, and so does every row of a frame with no `pos_team` or `home`
#' column, no `spread` column, no non-missing `spread` at all, or no
#' second-half kickoff flag. Within a frame that has lines, a row with a
#' missing `spread` or `over_under` is still scored, with that input treated
#' as missing.
#'
#' A model that cannot be loaded does not raise. The fourth-down, field-goal
#' or punt model leaves the columns it feeds `NA`, and the recommendation is
#' then chosen among the options still scored (without the fourth-down model,
#' never `"go"`). The expected-points model is different: without its
#' booster (a failed download, or the retired fallback model, which cannot
#' score these states) every win probability is computed with that feature
#' missing and is not reliable, so the function warns when there are fourth
#' downs to score and xgboost is installed. Without xgboost 3.1.0 or newer no
#' option is scored and every column is `NA`; an older xgboost also warns, since
#' it misreads the boosters.
#'
#' The models (the shared SportsDataverse fourth-down, field-goal,
#' expected-points and win probability boosters, and the punt distribution)
#' are downloaded from a
#' GitHub release on first use and cached; see [cfb_clear_model_cache()]. They
#' need the xgboost and arrow packages.
#'
#' @param df A data frame of plays, one row per play, with the columns
#'   `cfbd_pbp_data()` returns that the surface reads: `pos_team`, `home`,
#'   `spread` (the home team's pre-game spread, negative when it is favored),
#'   `over_under`, `period`, `TimeSecsRem`, `adj_TimeSecsRem`, `down`,
#'   `distance`, `yards_to_goal`, `pos_score_diff_start`,
#'   `pos_team_receives_2H_kickoff`, `pos_team_timeouts_rem_before` and
#'   `def_pos_team_timeouts_rem_before`. `pos_team` and `home` are required:
#'   they orient the spread. An `is_home` column, when present, sets the home
#'   flag the win-probability and team-total features read.
#' @param season The season of the plays, one year (e.g. `2024`). It sets the
#'   rule-era features of the fourth-down and field-goal models, so score one
#'   season at a time.
#' @return `df` with these columns appended (replaced if already present):
#'
#'  |col_name |types |description |
#'  |:--------|:-----|:-----------|
#'  |go_wp |double |Win probability for the team in possession if it goes for it on fourth down (proportion 0-1). |
#'  |first_down_prob |double |Modeled probability that going for it converts (first down or score). |
#'  |wp_succeed |double |Win probability if the fourth-down attempt converts; NA when that outcome has no probability. |
#'  |wp_fail |double |Win probability if the fourth-down attempt fails; NA when that outcome has no probability. |
#'  |fourth_down_fg_make_prob |double |Probability of making a field goal from the current spot, set to 0 beyond 42 yards to goal and scaled by 0.9 from 35 to 42. |
#'  |make_fg_wp |double |Win probability for the kicking team if the field goal is made. |
#'  |miss_fg_wp |double |Win probability for the kicking team if the field goal is missed. |
#'  |fg_wp |double |Expected win probability of attempting the field goal: `make_fg_wp` and `miss_fg_wp` weighted by `fourth_down_fg_make_prob`. |
#'  |punt_wp |double |Expected win probability of punting; NA when `yards_to_goal` is under 31, where the punt distribution has no data. |
#'  |go_boost |double |Win probability gained by going for it over the better of the field goal and the punt, in percentage points. |
#'  |go_wp_diff |double |`go_wp` minus the win probability of the recommended option (0 when going for it is recommended). |
#'  |fg_wp_diff |double |`fg_wp` minus the win probability of the recommended option (0 when the field goal is recommended). |
#'  |punt_wp_diff |double |`punt_wp` minus the win probability of the recommended option (0 when the punt is recommended). |
#'  |fourth_down_recommendation |character |Option with the highest win probability: `go`, `field_goal` or `punt`; NA on rows that are not scored. |
#'
#' @seealso [calculate_fourth_down()] for the conversion probability and
#'   expected yards of one fourth-down model alone.
#' @family CFB Model Calculators
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and the models on first use.
#' try({
#'   pbp <- load_cfb_pbp(2024)
#'   fourth <- pbp[which(pbp$down == 4 & pbp$game_id == pbp$game_id[1]), ]
#'   cfb_fourth_down_decisions(fourth, season = 2024)
#' })
cfb_fourth_down_decisions <- function(df, season) {
  if (!is.data.frame(df)) {
    cli::cli_abort("{.arg df} must be a data frame.")
  }
  if (missing(season)) {
    cli::cli_abort("{.arg season} is required: one year, e.g. {.code 2024}.")
  }
  # as.character() first so factor("2023") is 2023, not its level code
  season_num <- if (is.atomic(season) && is.null(dim(season)) &&
                    !is.logical(season) && length(season) == 1L) {
    suppressWarnings(as.numeric(as.character(season)))
  } else {
    NA_real_
  }
  # 1869: the first college football game
  latest <- as.numeric(format(Sys.Date(), "%Y")) + 1
  if (!is.finite(season_num) || season_num != round(season_num) ||
      season_num < 1869 || season_num > latest) {
    cli::cli_abort("{.arg season} must be one year, e.g. {.code 2024}.")
  }
  # Without the expected-points booster the win probabilities are computed
  # with that feature missing; say so instead of returning them silently.
  # Only when something will be scored: no scorable rows, no scoring state
  # (no line, pos_team/home or kickoff flag), or no xgboost (every column NA)
  # loads nothing.
  rows <- .fourth_down_decision_rows(df)
  if (any(rows) && requireNamespace("xgboost", quietly = TRUE) && !.has_xgboost()) {
    min_xgb <- .XGB_MIN
    cli::cli_warn(c(
      "{.pkg xgboost} {min_xgb} or newer is needed to score fourth downs, so every column is {.code NA}.",
      "i" = "Older versions misread the bundled boosters. Update with {.code install.packages(\"xgboost\")} and restart R."
    ))
  }
  # ponytail: the state is built from the scorable rows only; a frame whose
  # lines are all missing on exactly those rows skips the warning.
  if (any(rows) &&
      .has_xgboost() &&
      !is.null(.cfb_state_from_pbp(df[rows, , drop = FALSE], season = season_num)) &&
      !inherits(.cfb_ep_model_or_null(), "xgb.Booster")) {
    cli::cli_warn(c(
      "The expected-points model could not be loaded.",
      "i" = "The win probabilities are computed without it and are not reliable."
    ))
  }
  .pbp_add_fourth_down(df, season = season_num)
}

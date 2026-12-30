#' Points scored on the play, signed for the possessing team
#'
#' Each team's points are what its running-best score gained on the row, and
#' `pos_score_pts` is the possessing team's minus the other's: a touchdown is
#' `6`, a defensive touchdown or safety negative. This was the move of the
#' running margin, which read -70 when the feed's score fell to 0 for a few
#' rows and came back (cfbfastR-data#15); a score that only drops never counts.
#' Matches sportsdataverse-py#1089 (`_points_on_row`).
#'
#' One game, in play order (called inside the per-game `mutate()`).
#'
#' @param home_score,away_score Each team's score after the play.
#' @param pos_is_home Is the possessing team the home team? `NA` counts as away,
#'   as in sdv-py.
#' @keywords internal
#' @noRd
.pos_score_pts <- function(home_score, away_score, pos_is_home) {
  gain <- function(s) {
    s <- suppressWarnings(as.numeric(s))
    s[is.na(s)] <- -Inf
    best <- cummax(s)
    best[best == -Inf] <- 0
    best - c(0, best[-length(best)])
  }
  h <- gain(home_score)
  a <- gain(away_score)
  ifelse(pos_is_home %in% TRUE, h - a, a - h)
}

#' One team's running score with the feed's errors taken out
#'
#' A row's score can be wrong for a row or two (a drop, or a jump to a later
#' score), and points can be booked on a row that scored nothing and taken back
#' later. A change counts when the next two rows repeat it. A drop they do not
#' repeat is undone, and so is a rise on a row that is no scoring play when they do
#' not repeat it or when the score's next change is a fall below it. Every row is
#' judged against the last score that was kept. Matches sportsdataverse-py's
#' `_repair_pass()`, without the final score, which CFBD's plays do not carry.
#'
#' @param score One team's score after each play of a game, in play order.
#' @param scoring Is the row a scoring play? `NA` is not known, and keeps a rise.
#' @return `score`, repaired; `NA` stays `NA`.
#' @keywords internal
#' @noRd
.repair_running_score <- function(score, scoring) {
  n <- length(score)
  if (n < 2L) return(score)
  # the score's next value that differs from each row's
  runs <- rle(ifelse(is.na(score), -Inf, as.numeric(score)))
  next_change <- rep(c(runs$values[-1], NA_real_), runs$lengths)
  next_change[next_change %in% -Inf] <- NA_real_
  one <- c(score[-1], NA)
  two <- c(score[-(1:2)], NA, NA)[seq_len(n)]
  confirmed <- (is.na(one) | one == score) & (is.na(two) | two == score)
  taken_back <- !is.na(next_change) & next_change < score
  last <- NA
  for (i in which(!is.na(score))) {
    if (!is.na(last) && score[i] != last) {
      undo <- if (score[i] < last) {
        !confirmed[i]
      } else {
        scoring[i] %in% FALSE && (!confirmed[i] || taken_back[i])
      }
      if (undo) score[i] <- last
    }
    last <- score[i]
  }
  score
}

#' The next (or previous) play's value, past Timeout rows
#'
#' ESPN files a Timeout as a row of its own, under the team that called it and
#' with the down, distance and spot of the play before it. It is no play, so what
#' follows a play is the next row that is not one: sdv-py reads the possession,
#' the next state and the win-probability board past it (`_next()`). The period
#' markers stay: the callers step over those with the second lead. The clock is
#' the exception (`lead_TimeSecsRem`): a Timeout's own clock is when the play
#' before it ended, and sdv-py reads it too.
#'
#' @param x One game's (or half's) values, in play order.
#' @param play_type The play type of the same rows.
#' @param n How many plays on (negative: back).
#' @return `x` at the `n`th non-Timeout row after each row, `NA` past the last;
#'   the same as `dplyr::lead(x, n)` when there is no Timeout.
#' @keywords internal
#' @noRd
.lead_play <- function(x, play_type, n = 1L) {
  plays <- which(!(play_type %in% "Timeout"))
  if (n > 0) {
    at <- findInterval(seq_along(x), plays) + n
  } else {
    at <- findInterval(seq_along(x) - 1L, plays) + n + 1L
  }
  at[at < 1L] <- NA_integer_
  x[plays[at]]
}

#' Modular PBP -- adds play counts, pos_team, score diffs, lag/lead frames
#'
#' Refactor of `add_play_counts()` for the modular `.run_epa_wpa()` engine.
#' Behavior-equivalent except for: (a) reads play-type vectors from
#' `.pbp_play_types()` instead of local declarations; (b) qualifies all
#' column refs as `.data$col` where the legacy already did.
#'
#' @param play_df Single-game play data frame (post-`penalty_detection()`).
#' @return `play_df` with play-count / pos_team / score-diff / lag-lead columns.
#' @keywords internal
#' @noRd
#' @importFrom rlang .data
#' @importFrom dplyr group_by mutate ungroup lead lag arrange n case_when
#' @importFrom tidyr fill
.pbp_add_play_counts <- function(play_df) {
  tt                <- .pbp_play_types()
  penalty           <- tt$penalty
  scores_vec        <- tt$scores
  turnover_vec      <- tt$turnover
  offense_score_vec <- tt$offense_score
  defense_score_vec <- tt$defense_score
  kickoff_vec       <- tt$kickoff
  punt_vec          <- tt$punt
  int_vec           <- tt$int

  play_df_timeout_check <- play_df |>
    dplyr::group_by(.data$game_id) |>
    dplyr::summarise(
      off_timeouts_na = all(is.na(.data$offense_timeouts)),
      def_timeouts_na = all(is.na(.data$defense_timeouts)),
      .groups = "drop"
    )
  if (play_df_timeout_check$off_timeouts_na | play_df_timeout_check$def_timeouts_na) {
    play_df <- play_df |>
      dplyr::mutate(
        offense_timeouts = 3,
        defense_timeouts = 3
      )
  }
  # Only window-aware after-play counts (the ESPN adapter's, which allot 1 per
  # overtime period and hand over `timeout_window`) get the overtime reset below.
  # The CFBD path keeps its own counts, or the 3 placeholders above, unreset:
  # resetting the before-count to 1 against an after-count of 3 would book a
  # timeout call on the first overtime row and read 3 again on the next.
  ot_reset <- "timeout_window" %in% names(play_df)
  if (!ot_reset) play_df$timeout_window <- play_df$period
  play_df <-
    play_df |>
    dplyr::group_by(.data$game_id) |>
    dplyr::arrange(.data$play_order, .by_group = TRUE) |>
    dplyr::mutate(
      play_type = ifelse(.data$play_type != "End of Half" & .data$play_text %in% c("End of 2nd Quarter"),
                         "End of Half", .data$play_type
      ),
      play_type = ifelse(.data$play_type != "End Period" &
                           .data$play_text %in% c("End of 3rd Quarter", "End of 1st Quarter"),
                         "End Period", .data$play_type
      ),
      play = ifelse(!(.data$play_type %in% c(
        "End Period", "End of Half", "End of Game",
        "Penalty", "Penalty (Kickoff)", "Timeout"
      )), 1, 0),
      #---- Game Row/Event/Play numbers and Time Columns -----
      game_play_number = cumsum(.data$play),
      event = ifelse(!(.data$play_type %in% c("End Period", "End of Half", "End of Game")), 1, 0),
      game_event_number = cumsum(.data$event),
      game_row_number = 1:dplyr::n(),
      half_clock_minutes = ifelse(.data$period %in% c(1, 3), 15 +
                                    .data$clock_minutes, .data$clock_minutes),
      TimeSecsRem = .data$half_clock_minutes * 60 + .data$clock_seconds,
      Under_two = .data$TimeSecsRem <= 120,
      Under_three = .data$TimeSecsRem <= 180,
      half = ifelse(.data$period <= 2, 1, 2),
      kickoff_play = ifelse(.data$play_type %in% kickoff_vec, 1, 0),
      #---- Define pos_team/def_pos_team variables -----
      pos_team = ifelse(.data$offense_play == .data$home & .data$kickoff_play == 1, .data$away,
                        ifelse(.data$offense_play == .data$away & .data$kickoff_play == 1,
                               .data$home, .data$offense_play
                        )
      ),
      def_pos_team = ifelse(.data$pos_team == .data$home, .data$away, .data$home),
      # every margin below, and so EPA and WPA, reads the repaired score
      .home_offense = .data$offense_play == .data$home,
      # `scores_vec` leaves out the two kickoff touchdowns and the good tries
      .scored = .data$play_type %in% c(scores_vec, "Kickoff Return Touchdown", "Kickoff Touchdown",
                                       "Extra Point Good", "Two-Point Conversion Good") |
        (if ("scoring" %in% names(play_df)) .data$scoring %in% TRUE else FALSE) |
        (if ("feed_scoring" %in% names(play_df)) .data$feed_scoring %in% TRUE else FALSE),
      .home_score = .repair_running_score(
        ifelse(.data$.home_offense, .data$offense_score, .data$defense_score), .data$.scored),
      .away_score = .repair_running_score(
        ifelse(.data$.home_offense, .data$defense_score, .data$offense_score), .data$.scored),
      offense_score = ifelse(.data$.home_offense, .data$.home_score, .data$.away_score),
      defense_score = ifelse(.data$.home_offense, .data$.away_score, .data$.home_score),
      .home_offense = NULL, .scored = NULL, .home_score = NULL, .away_score = NULL,
      feed_scoring = NULL,
      # Id-keyed twins, same kickoff flip. Kept alongside rather than replacing
      # the name columns: `pos_team` is a documented output column and callers
      # read it as a name. These exist because the name columns go NA whenever
      # the ESPN teams catalog is unavailable, and roster matching / team
      # attribution need a key that does not.
      pos_team_id = if (all(c("offense_play_id", "home_team_id", "away_team_id") %in% names(play_df))) {
        as.character(
          ifelse(.data$offense_play_id == .data$home_team_id & .data$kickoff_play == 1, .data$away_team_id,
                 ifelse(.data$offense_play_id == .data$away_team_id & .data$kickoff_play == 1,
                        .data$home_team_id, .data$offense_play_id)))
      } else {
        NA_character_
      },
      # as.character on both arms: the ifelse() returns whatever type the id
      # columns happen to carry, so without it the column type would depend on
      # the input rather than the contract.
      def_pos_team_id = if (all(c("home_team_id", "away_team_id") %in% names(play_df))) {
        as.character(ifelse(.data$pos_team_id == .data$home_team_id,
                            .data$away_team_id, .data$home_team_id))
      } else {
        NA_character_
      },
      pos_team_score = ifelse(.data$kickoff_play == 1, .data$defense_score, .data$offense_score),
      def_pos_team_score = ifelse(.data$kickoff_play == 1, .data$offense_score, .data$defense_score),
      lag_pos_team = dplyr::lag(.data$pos_team, 1),
      lag_pos_team = ifelse(.data$game_play_number == 1, .data$pos_team, .data$lag_pos_team),
      lead_pos_team = .lead_play(.data$pos_team, .data$play_type, 1),
      lead_pos_team2 = .lead_play(.data$pos_team, .data$play_type, 2),
      receives_2H_kickoff = ifelse(.data$game_play_number == 1 &
                                     .data$def_pos_team == .data$home, 1,
                                   ifelse(.data$game_play_number == 1 &
                                            .data$def_pos_team == .data$away, 0, NA_real_)
      ),
      score_diff = .data$offense_score - .data$defense_score,
      lag_score_diff = dplyr::lag(.data$score_diff, 1),
      lag_score_diff = ifelse(.data$game_play_number == 1, 0, .data$lag_score_diff),
      lag_offense_play = dplyr::lag(.data$offense_play, 1),
      lag_offense_play = ifelse(.data$game_play_number == 1, .data$offense_play, .data$lag_offense_play),
      lead_offense_play = .lead_play(.data$offense_play, .data$play_type, 1),
      lead_offense_play2 = .lead_play(.data$offense_play, .data$play_type, 2),
      score_pts = ifelse(.data$lag_offense_play == .data$offense_play,
                         (.data$score_diff - .data$lag_score_diff),
                         (.data$score_diff + .data$lag_score_diff)
      ),
      score_diff_start = ifelse(.data$lag_offense_play == .data$offense_play &
                                  !(.data$play_type %in% kickoff_vec),
                                .data$lag_score_diff,
                                -1 * .data$lag_score_diff
      ),
      pos_score_diff = .data$pos_team_score - .data$def_pos_team_score,
      lag_pos_score_diff = dplyr::lag(.data$pos_score_diff, 1),
      lag_pos_score_diff = ifelse(.data$game_play_number == 1, 0, .data$lag_pos_score_diff),
      pos_score_pts = .pos_score_pts(
        ifelse(.data$offense_play == .data$home, .data$offense_score, .data$defense_score),
        ifelse(.data$offense_play == .data$home, .data$defense_score, .data$offense_score),
        .data$pos_team == .data$home
      ),
      pos_score_diff_start = ifelse(.data$lag_pos_team == .data$pos_team,
                                    .data$lag_pos_score_diff,
                                    -1 * .data$lag_pos_score_diff
      )
      # TO-DO: define a fix for end of period plays on possession changing plays
    ) |>
    tidyr::fill("receives_2H_kickoff") |>
    dplyr::mutate(
      offense_receives_2H_kickoff = dplyr::case_when(
        .data$offense_play == .data$home & .data$receives_2H_kickoff == 1 ~ 1,
        .data$offense_play == .data$away & .data$receives_2H_kickoff == 0 ~ 1,
        TRUE ~ 0
      ),
      pos_team_receives_2H_kickoff = dplyr::case_when(
        .data$pos_team == .data$home & .data$receives_2H_kickoff == 1 ~ 1,
        .data$pos_team == .data$away & .data$receives_2H_kickoff == 0 ~ 1,
        TRUE ~ 0
      )
    ) |>
    dplyr::group_by(.data$game_id, .data$half) |>
    dplyr::arrange(.data$game_id, .data$half, .data$play_order,
                   .by_group = TRUE
    ) |>
    dplyr::mutate(
      #---- Half Row/Event/Play Numbers -----
      half_play = ifelse(!(.data$play_type %in% c(
        "End Period", "End of Half", "End of Game",
        "Penalty", "Penalty (Kickoff)", "Timeout"
      )), 1, 0),
      half_play_number = cumsum(.data$half_play),
      half_event = ifelse(!(.data$play_type %in% c("End Period", "End of Half", "End of Game")), 1, 0),
      half_event_number = cumsum(.data$event),
      half_row_number = 1:dplyr::n(),
      ## TO-DO: need to make sure these timeouts lines up with the teams
      lag_off_timeouts = dplyr::lag(.data$offense_timeouts, 1),
      lag_off_timeouts = ifelse(.data$half_play_number == 1, 3, .data$lag_off_timeouts),
      lag_def_timeouts = dplyr::lag(.data$defense_timeouts, 1),
      lag_def_timeouts = ifelse(.data$half_play_number == 1, 3, .data$lag_def_timeouts),
      # the half's own previous row, as the lagged counts are: `lag_offense_play` crosses halves, which
      # swapped the two teams on a first-half play the feed files after the game (401862776)
      same_offense = dplyr::lag(.data$offense_play, 1) == .data$offense_play,
      off_timeouts_rem_before = ifelse(.data$same_offense, .data$lag_off_timeouts, .data$lag_def_timeouts),
      off_timeouts_rem_before = ifelse(.data$half_play_number == 1, 3, .data$off_timeouts_rem_before),
      def_timeouts_rem_before = ifelse(.data$same_offense, .data$lag_def_timeouts, .data$lag_off_timeouts),
      same_offense = NULL,
      def_timeouts_rem_before = ifelse(.data$half_play_number == 1, 3, .data$def_timeouts_rem_before),
      # Overtime shares `half` 2 with the second half here, so the reset above
      # never fires in it: each overtime period opens with its own 1 timeout
      # (sdv-py), not the count the fourth quarter left. The ESPN adapter hands
      # over `timeout_window` (.espn_overtime_period()), because some feeds number
      # every overtime 5. Gated by `ot_reset` (see the top of this function).
      new_ot_period = !!ot_reset & .data$period >= 5 &
        .data$timeout_window != dplyr::lag(.data$timeout_window, default = 0),
      off_timeouts_rem_before = ifelse(.data$new_ot_period, 1, .data$off_timeouts_rem_before),
      def_timeouts_rem_before = ifelse(.data$new_ot_period, 1, .data$def_timeouts_rem_before),
      new_ot_period = NULL,
      timeout_window = NULL,
      off_timeout_called = ifelse(.data$offense_timeouts != .data$off_timeouts_rem_before, 1, 0),
      def_timeout_called = ifelse(.data$defense_timeouts != .data$def_timeouts_rem_before, 1, 0),
      #--- Lags/Leads down, distance, yards_to_goal, TimeSecsRem ----
      lag_TimeSecsRem2 = dplyr::lag(.data$TimeSecsRem, 2),
      lag_TimeSecsRem = dplyr::lag(.data$TimeSecsRem, 1),
      lead_TimeSecsRem = dplyr::lead(.data$TimeSecsRem, 1),
      lead_TimeSecsRem2 = dplyr::lead(.data$TimeSecsRem, 2),
      end_of_half = ifelse(is.na(.data$lead_TimeSecsRem), 1, 0),
      lag_yards_to_goal2 = dplyr::lag(.data$yards_to_goal, 2),
      lag_yards_to_goal = dplyr::lag(.data$yards_to_goal, 1),
      lead_yards_to_goal = .lead_play(.data$yards_to_goal, .data$play_type, 1),
      lead_yards_to_goal2 = .lead_play(.data$yards_to_goal, .data$play_type, 2),
      lead_yards_to_goal = ifelse(.data$play_type %in% c("End of Half", "End of Game") | .data$end_of_half == 1, 100, .data$lead_yards_to_goal),
      lead_yards_to_goal = ifelse(.data$play_type == "End Period", .data$lead_yards_to_goal2, .data$lead_yards_to_goal),
      lag_down2 = dplyr::lag(.data$down, 2),
      lag_down = dplyr::lag(.data$down, 1),
      lead_down = .lead_play(.data$down, .data$play_type, 1),
      lead_down2 = .lead_play(.data$down, .data$play_type, 2),
      lead_down = ifelse(.data$play_type %in% c("End of Half", "End of Game") | .data$end_of_half == 1, 0, .data$lead_down),
      lead_down = ifelse(.data$play_type == "End Period", 0, .data$lead_down),
      # TODO add these new lags to documentation
      lag_distance3 = dplyr::lag(.data$distance, 3),
      lag_distance2 = dplyr::lag(.data$distance, 2),
      lag_distance = dplyr::lag(.data$distance, 1),
      lead_distance = .lead_play(.data$distance, .data$play_type, 1),
      lead_distance2 = .lead_play(.data$distance, .data$play_type, 2),
      lag_yards_gained3 = dplyr::lag(.data$yards_gained, 3),
      lag_yards_gained2 = dplyr::lag(.data$yards_gained, 2),
      lag_yards_gained = dplyr::lag(.data$yards_gained, 1),
      lead_yards_gained = .lead_play(.data$yards_gained, .data$play_type, 1),
      lead_yards_gained2 = .lead_play(.data$yards_gained, .data$play_type, 2),
      #--- Lags/Leads play type and play text ----
      lag_play_type3 = dplyr::lag(.data$play_type, 3),
      lag_play_type2 = dplyr::lag(.data$play_type, 2),
      lag_play_type = dplyr::lag(.data$play_type, 1),
      lead_play_type = .lead_play(.data$play_type, .data$play_type, 1),
      lead_play_type2 = .lead_play(.data$play_type, .data$play_type, 2),
      lead_play_type3 = .lead_play(.data$play_type, .data$play_type, 3),
      lag_play_text = dplyr::lag(.data$play_text, 1),
      lag_play_text2 = dplyr::lag(.data$play_text, 2),
      lag_play_text3 = dplyr::lag(.data$play_text, 3),
      lead_play_text = .lead_play(.data$play_text, .data$play_type, 1),
      lead_play_text2 = .lead_play(.data$play_text, .data$play_type, 2),
      lead_play_text3 = .lead_play(.data$play_text, .data$play_type, 3),
      #-- Change of possession by lead('offense_play', 1)----
      change_of_poss = ifelse(.data$offense_play == .data$lead_offense_play &
                                (!(.data$play_type %in% c("End Period", "End of Half")) | is.na(.data$lead_play_type)), 0,
                              ifelse(.data$offense_play == .data$lead_offense_play2 &
                                       ((.data$play_type %in% c("End Period", "End of Half")) | is.na(.data$lead_play_type)), 0, 1)
      ),
      # a Timeout row, filed under the team that called it, changes no possession
      change_of_poss = ifelse(is.na(.data$change_of_poss) | .data$play_type %in% "Timeout", 0, .data$change_of_poss),
      #-- Change of pos_team by lead('pos_team', 1)----
      change_of_pos_team = ifelse(.data$pos_team == .data$lead_pos_team &
                                    (!(.data$lead_play_type %in% c("End Period", "End of Half")) |
                                       is.na(.data$lead_play_type)), 0,
                                  ifelse(.data$pos_team == .data$lead_pos_team2 &
                                           ((.data$lead_play_type %in% c("End Period", "End of Half")) |
                                              is.na(.data$lead_play_type)), 0, 1)
      ),
      change_of_pos_team = ifelse(is.na(.data$change_of_pos_team) | .data$play_type %in% "Timeout", 0, .data$change_of_pos_team),
      pos_team_timeouts = ifelse(.data$kickoff_play == 1, .data$defense_timeouts, .data$offense_timeouts),
      def_pos_team_timeouts = ifelse(.data$kickoff_play == 1, .data$offense_timeouts, .data$defense_timeouts),
      pos_team_timeouts_rem_before = ifelse(.data$kickoff_play == 1, .data$def_timeouts_rem_before, .data$off_timeouts_rem_before),
      def_pos_team_timeouts_rem_before = ifelse(.data$kickoff_play == 1, .data$off_timeouts_rem_before, .data$def_timeouts_rem_before),
      pos_score_diff_start = ifelse(is.na(.data$pos_score_diff_start), .data$pos_score_diff, .data$pos_score_diff_start),
      # The play before a quarter's end marker takes its next state from the play
      # after the marker, as the possession logic above already does: the marker
      # carries no state of its own (sdv-py drops it before its features). A kickoff
      # with 0:05 left in the first quarter took the kickoff's own spot as its result.
      .over_marker = .data$lead_play_type %in% "End Period" &
        !(.data$play_type %in% c("End Period", "End of Half", "End of Game")),
      # (the clock is the next row's, Timeout or not)
      lead_TimeSecsRem = ifelse(.data$.over_marker & dplyr::lead(.data$play_type) %in% "End Period",
                                .data$lead_TimeSecsRem2, .data$lead_TimeSecsRem),
      lead_yards_to_goal = ifelse(.data$.over_marker, .data$lead_yards_to_goal2, .data$lead_yards_to_goal),
      lead_down = ifelse(.data$.over_marker, .data$lead_down2, .data$lead_down),
      lead_distance = ifelse(.data$.over_marker, .data$lead_distance2, .data$lead_distance),
    ) |>
    dplyr::ungroup() |>
    dplyr::select(-".over_marker") |>
    dplyr::arrange(
      .data$game_id, .data$half, .data$play_order
    )
  return(play_df)
}

#' Fumble play types that need the recovering team
#'
#' Port of sportsdataverse-py's `refine_play_types_post_attribution()`
#' (`football/attribution.py`). `.pbp_clean_pbp_dat()` types a fumble by the change of
#' possession, which is 1 on every possession flip, not only on a turnover. The
#' recovering team named in the text settles four labels:
#'
#' * a fumble the offense recovered itself, typed "Fumble Recovery (Opponent)", is
#'   "Fumble Recovery (Own)";
#' * a punt return fumble the punting team recovered is "Punt Team Fumble Recovery";
#' * a punt or kickoff return fumble the returner's team kept takes its feed type back.
#'   sdv-py reads the change of possession from ESPN's end team and never mistypes
#'   these; R reads it from the next play.
#'
#' Only labels `.pbp_clean_pbp_dat()` gave are undone (`orig_play_type`). The flags that
#' follow from the type are worked out again. Runs before `.pbp_clean_drive_dat()`, so
#' the drive results read the corrected type.
#' @param play_df Play frame after `.pbp_clean_pbp_dat()`.
#' @param season,box_teams See `.pbp_add_attribution_cols()`.
#' @return `play_df`, the same columns.
#' @keywords internal
#' @noRd
.pbp_relabel_fumbles <- function(play_df, season = NULL, box_teams = NULL) {
  if (!nrow(play_df)) return(play_df)
  # a snap ruled NO PLAY has no fumble
  at <- .pbp_add_attribution_cols(.pbp_erase_no_play_snap(play_df), season = season, box_teams = box_teams)
  type <- play_df$play_type
  orig <- play_df$orig_play_type %||% type
  yes <- function(x) x %in% c(1, TRUE)
  own_ball <- !yes(at$is_turnover) & yes(at$fumble_or_muff)
  opponent <- c("Fumble Recovery (Opponent)", "Fumble Recovery (Opponent) Touchdown")

  new <- ifelse(type %in% opponent & !(orig %in% opponent) & own_ball & yes(play_df$fumble_vec),
                ifelse(yes(play_df$td_play) | type %in% opponent[2], "Fumble Recovery (Own) Touchdown", "Fumble Recovery (Own)"),
                type)
  returned <- !is.na(at$recovery_team) & !is.na(at$return_team)
  new <- ifelse(type %in% c("Punt", "Punt Return") & returned & yes(at$is_turnover) &
                  (at$recovery_team == at$kicking_team) %in% TRUE & !yes(play_df$td_play),
                "Punt Team Fumble Recovery", new)
  kept <- returned & own_ball & (at$recovery_team == at$return_team) %in% TRUE & is.na(at$recovery_team_2)
  new <- ifelse(type %in% c("Punt Team Fumble Recovery", "Kickoff Team Fumble Recovery") & kept & orig != type, orig, new)
  changed <- which(!is.na(new) & new != type)
  if (!length(changed)) return(play_df)

  tt <- .pbp_play_types()
  play_df$play_type <- new
  is_in <- function(types) as.numeric(new[changed] %in% types)
  play_df$scoring_play[changed] <- is_in(tt$scores)
  play_df$touchdown[changed] <- as.numeric(grepl("touchdown", new[changed], ignore.case = TRUE))
  play_df$turnover_vec[changed] <- is_in(tt$turnover)
  play_df$offense_score_play[changed] <- is_in(tt$offense_score)
  play_df$defense_score_play[changed] <- is_in(tt$defense_score)
  play_df$downs_turnover[changed] <- as.numeric(
    is_in(tt$normalplay) & play_df$yards_gained[changed] < play_df$distance[changed] &
      play_df$down[changed] == 4 & !yes(play_df$penalty_1st_conv[changed])
  )
  for (k in 1:3) {
    sfx <- if (k == 1L) "" else k
    play_df[[paste0("lag_play_type", sfx)]] <- dplyr::lag(new, k)
    play_df[[paste0("lead_play_type", sfx)]] <- .lead_play(new, new, k)
  }
  play_df
}

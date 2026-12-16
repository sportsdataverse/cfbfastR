# Kick, punt and fumble return yardage, as sdv-py's `__add_yardage_cols` reads it.

.STATED_YARDS_RE <- "(no gain)|(loss of )?(-)?(\\d+)[\\s-]*(?:yds?|yards?)\\b(\\s+line)?"
.RETURN_N_YARDS_RE <- "\\breturn (-?\\d+ yards?)\\b"
.RETURNER_STEPPED_OUT_RE <- "\\breturn\\w*\\b.*out[- ]of[- ]bounds"
# the vendor template's clause: "#0 B.Inniss return 16 yards", "... return for loss of 5 yards"
.JERSEY_RETURN_RE <- "#\\d{1,3} [^#(]{2,40}? return (?:(-?\\d+)|for loss of (\\d+)) yards?\\b"
# lengths that run backward, and a return clause that states a loss with the
# spot it ends at (sdv-py's _KICK_LOSS_RE / _RETURN_LOSS_RE)
.KICK_LOSS_RE <- "\\b(?:punt|kickoff) for (?:a loss of |-)(\\d+) y"
.RETURN_LOSS_RE <- paste0(
  "\\breturn(?:s|ed)?\\b(?:[^\\d-]|- \\d+|-)*?(?: for a loss of | for -| -)(\\d+) yards?",
  "(?: to the [^\\d,]*(\\d+))?"
)
.FUMBLE_RETURN_SPOTS_RE <- paste0(
  "recovered by ([A-Z&.]+) +#\\S+ [^()#]*?at ([A-Z&.]+) ?(\\d{2}) #\\S+ [^()#]*?return (for loss of )?(\\d+) yards? ",
  "to the ([A-Z&.]+) ?(\\d{2})"
)

.pbp_match <- function(x, pattern, group = 2L, ignore_case = TRUE) {
  stringr::str_match(x, stringr::regex(pattern, ignore_case = ignore_case))[, group]
}

#' The first stated yardage in a clause
#'
#' sdv-py's `_signed_yards()`: before any penalty clause; 0 for "no gain",
#' negative for "-N" or "a loss of N", `NA` for a yard line ("50 yard line").
#' `before_fumble` also stops at a fumble, for kick and punt returns.
#' @keywords internal
#' @noRd
.pbp_signed_yards <- function(tail, before_fumble = FALSE) {
  if (before_fumble) tail <- sub("(?i)\\bfumble.*$", "", tail, perl = TRUE)
  tail <- sub("(?i)\\bpenalty\\b.*$", "", tail, perl = TRUE)
  g <- stringr::str_match(tail, stringr::regex(.STATED_YARDS_RE, ignore_case = TRUE))
  n <- as.numeric(g[, 5])
  dplyr::case_when(
    !is.na(g[, 2]) ~ 0,
    !is.na(g[, 6]) ~ NA_real_,
    !is.na(g[, 3]) | !is.na(g[, 4]) ~ -n,
    TRUE ~ n
  )
}

#' The fumble return between two spots on one side of the field
#'
#' sdv-py's `_fumble_return_by_spots()`: `NA` unless the stated length
#' contradicts the spots ("recovered by MOST ... at LU36 ... return for loss of
#' 64 yards to the LU06" gained 30, 401757299).
#' @keywords internal
#' @noRd
.pbp_fumble_return_by_spots <- function(play_text) {
  g <- stringr::str_match(play_text, .FUMBLE_RETURN_SPOTS_RE)
  team <- g[, 2]
  side <- g[, 3]
  toward_goal <- as.numeric(g[, 4]) - as.numeric(g[, 8])
  # "GSU" at "GS 09" may be either team, so it names neither
  unclear <- startsWith(team, side) | startsWith(side, team)
  gain <- dplyr::case_when(team == side ~ -toward_goal, !unclear ~ toward_goal)
  stated <- as.numeric(g[, 6]) * ifelse(is.na(g[, 5]), 1, -1)
  ifelse((side == g[, 7] & gain != stated) %in% TRUE, gain, NA_real_)
}

#' Kick, punt and fumble return yardage from the play text
#'
#' The text branches of sdv-py's `__add_yardage_cols`: a loss is negative, the
#' 2005-2013 "returned by X for N yards" and the 2025+ vendor template are read,
#' and a fumble return is read after the fumble. sdv-py also derives lengths the
#' text does not state from the field position; those stay `NA` here.
#' @param play_df Play frame with the kick flags of `.pbp_clean_pbp_dat()`.
#' @param tb_return,oob_return Return yards of a kickoff touchback and of a
#'   kickoff out of bounds.
#' @return `play_df` with the five yardage columns.
#' @keywords internal
#' @noRd
.pbp_kick_returns <- function(play_df, tb_return, oob_return) {
  txt <- play_df$play_text
  has <- function(pattern) stringr::str_detect(txt, stringr::regex(pattern, ignore_case = TRUE)) %in% TRUE
  on <- function(col) play_df[[col]] %in% c(1, TRUE)
  after <- function(pattern) .pbp_signed_yards(.pbp_match(txt, pattern), before_fumble = TRUE)
  kickoff <- on("kickoff_play")
  punt <- on("punt")
  blocked <- on("punt_blocked")
  fumble <- on("fumble_vec")
  oob <- has("out-of-bounds|out of bounds")
  fair_catch <- has("fair catch|fair caught")
  return_n <- .pbp_signed_yards(.pbp_match(txt, .RETURN_N_YARDS_RE))
  jersey <- stringr::str_match(txt, stringr::regex(.JERSEY_RETURN_RE, ignore_case = TRUE))
  jersey <- dplyr::coalesce(as.numeric(jersey[, 2]), -as.numeric(jersey[, 3]))
  punt_loss <- -as.numeric(.pbp_match(txt, "return(?:s|ed)?[^,]{0,40}? for a loss of (\\d+)"))
  returned_by <- as.numeric(.pbp_match(txt, "returned by .{2,40}? for (-?\\d+) yard"))

  play_df$yds_kickoff <- ifelse(kickoff, dplyr::coalesce(
    as.numeric(stringr::str_extract(.pbp_match(txt, "kick(?:off)? for (.+)"), "\\d+")),
    as.numeric(.pbp_match(txt, "\\bkickoff (\\d+) yards?\\b"))
  ), NA_real_)
  back <- dplyr::case_when(
    !kickoff ~ NA_real_,
    on("kickoff_tb") ~ tb_return,
    !fumble & (has("for no gain") | fair_catch) ~ 0,
    !fumble & oob & !has(.RETURNER_STEPPED_OUT_RE) ~ oob_return,
    on("kickoff_downed") | on("kickoff_fair_catch") ~ 0,
    has("returned by") ~ after("returned by (.+)"),
    has("return\\s+for") ~ after("return\\s+for (.+)"),
    TRUE ~ return_n
  )
  play_df$yds_kickoff_return <- ifelse(kickoff & !on("kickoff_tb") & !is.na(jersey), jersey, back)

  play_df$yds_punted <- dplyr::case_when(
    !punt ~ NA_real_,
    blocked | has("\\bpunt for no gain") ~ 0,
    TRUE ~ dplyr::coalesce(.punt_yards(txt), as.numeric(.pbp_match(txt, "\\bpunt (\\d+) yards?\\b")))
  )
  back <- dplyr::case_when(
    !punt ~ NA_real_,
    on("punt_tb") ~ 20,
    fair_catch | on("punt_downed") | on("punt_oob") | on("punt_fair_catch") ~ 0,
    has("no return|no gain") ~ 0,
    !is.na(punt_loss) ~ punt_loss,
    !is.na(returned_by) ~ returned_by,
    has("returned -?\\d+ yards") ~ after("returned (.+)"),
    has(.RETURN_N_YARDS_RE) ~ return_n,
    !blocked ~ after("returns for (.+)"),
    TRUE ~ after("return\\s+for (.+)")
  )
  play_df$yds_punt_return <- ifelse(punt & !is.na(jersey), jersey, back)

  play_df$yds_fumble_return <- ifelse(fumble & !kickoff, dplyr::coalesce(
    .pbp_fumble_return_by_spots(txt),
    ifelse(has("fumbl"),
      .pbp_signed_yards(.pbp_match(txt, "(?s)fumbl.*?return(?:ed)?\\s+for (.+)")),
      .pbp_signed_yards(.pbp_match(txt, "return(?:ed)?\\s+for (.+)"))
    )
  ), NA_real_)
  .pbp_unmirror_kick_landings(play_df)
}

#' Where the receiving team snaps next, as its yards to the end zone
#'
#' From the lead columns of `.pbp_add_play_counts()`, whose `pos_team` is the
#' receiver on a kickoff and the punting team on a punt. `NA` when the next play
#' is not the receiver's snap, or on a frame without those columns.
#' @keywords internal
#' @noRd
.pbp_receiver_next_start <- function(play_df, kickoff) {
  need <- c("pos_team", "def_pos_team", "lead_pos_team", "lead_play_type", "lead_yards_to_goal")
  if (!all(need %in% names(play_df))) return(rep(NA_real_, nrow(play_df)))
  receiver <- ifelse(kickoff, play_df$pos_team, play_df$def_pos_team)
  snaps <- play_df$lead_pos_team == receiver &
    !grepl("kickoff|onside|extra point|two.point|2pt|coin toss", play_df$lead_play_type, ignore.case = TRUE)
  ifelse(snaps %in% TRUE, as.numeric(play_df$lead_yards_to_goal), NA_real_)
}

#' Re-read the kicks whose stated lengths put the landing on the wrong side
#'
#' sdv-py's `_unmirror_kick_landings()`. Where ESPN's feed filed the landing on
#' the wrong side of the field, both lengths run backward: "kickoff for a loss of
#' 34 yards returned by Brian Allbroooks for a loss of 79 yards to the Temp 20"
#' (252600218) is a 64-yard kick. The landing is `100 - (start + kick loss)` on
#' the receiver's side, taken only when the row's lengths add up that way: the
#' stated loss, run from the filed landing, ends on the end of the play or the
#' stated spot; a touchback's loss runs back to the kicker's goal line; a gain
#' ends where the play does; or a kickoff states no length and its catch would be
#' behind the kicking spot. Both sides of the field add up, so the receiver's
#' next snap says where the return ended (Temple's is at its own 20: 19 yards),
#' and without one the return is `NA`. A kickoff's stated loss that nothing
#' supports is no length; every other stated loss stands.
#' @keywords internal
#' @noRd
.pbp_unmirror_kick_landings <- function(play_df) {
  if (is.null(play_df[["yards_to_goal"]])) return(play_df)
  start <- as.numeric(play_df[["yards_to_goal"]])
  num <- function(pattern, group = 2L) as.numeric(.pbp_match(play_df$play_text, pattern, group))
  kickoff <- play_df$kickoff_play %in% c(1, TRUE)
  punt <- play_df$punt %in% c(1, TRUE) & !(play_df$punt_blocked %in% c(1, TRUE))
  touchback <- ifelse(kickoff, play_df$kickoff_tb, play_df$punt_tb) %in% c(1, TRUE)
  kick_loss <- num(.KICK_LOSS_RE)
  return_loss <- num(.RETURN_LOSS_RE)
  spot <- num(.RETURN_LOSS_RE, 3L)
  end <- .first_usable_col(play_df, "end_yards_to_endzone", "yards_to_goal_end", "end.yardsToEndzone")
  own_end <- if (is.null(end)) rep(NA_real_, nrow(play_df)) else 100 - as.numeric(end)

  # as.character(): a factor season would give its level codes
  season <- if (is.null(play_df[["season"]])) Inf else as.numeric(as.character(play_df[["season"]]))
  # without an end, the stated spot on its near side, whose catch is on the field
  behind_end <- dplyr::coalesce(own_end, pmin(spot, 100 - spot))
  behind <- (kickoff & season > 2004 & start >= 50 & is.na(play_df$yds_kickoff) &
    pmin(behind_end, 100 - behind_end) + return_loss > start) %in% TRUE
  kick_loss <- ifelse(behind, behind_end + return_loss - start, kick_loss)
  landing <- 100 - start - kick_loss
  filed_end <- start + kick_loss - return_loss
  two_sided <- own_end == filed_end
  two_sided <- two_sided %in% TRUE | (spot == filed_end) %in% TRUE | (100 - spot == filed_end) %in% TRUE
  gain_fits <- kickoff & (own_end - play_df$yds_kickoff_return == landing) %in% TRUE
  proven <- ifelse(two_sided, landing >= -10, (touchback & landing == 0) | gain_fits) %in% TRUE
  size <- dplyr::case_when(proven & start >= 50 ~ start - landing, proven & kickoff ~ kick_loss)
  size[(size < 0 | size > ifelse(kickoff, 75, 80)) %in% TRUE] <- NA_real_

  next_line <- 100 - .pbp_receiver_next_start(play_df, kickoff)
  ended <- proven & (next_line == filed_end | next_line == 100 - filed_end) %in% TRUE
  back <- ifelse(ended, next_line - landing, NA_real_)

  has_loss <- !is.na(kick_loss)
  play_df$yds_kickoff <- ifelse(kickoff & has_loss, size, play_df$yds_kickoff)
  play_df$yds_punted <- ifelse(punt & has_loss & proven, size, play_df$yds_punted)
  play_df$yds_kickoff_return <- ifelse(kickoff & two_sided, back, play_df$yds_kickoff_return)
  play_df$yds_punt_return <- ifelse(punt & two_sided & proven, back, play_df$yds_punt_return)
  play_df
}

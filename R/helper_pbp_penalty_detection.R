#' @rdname helpers_pbp
#'
#' @param raw_df (*data.frame* required): Performs data cleansing on Play-by-Play DataFrame, as pulled from `cfbd_pbp_data()`
#' @details Runs penalty detection on the play text and play types. Requires the following columns be present:
#' \describe{
#' \item{`game_id`}{Referencing game id.}
#' \item{`period`}{Game period (quarter).}
#' \item{`down`}{Down of the play.}
#' \item{`play_type`}{Categorical play type.}
#' \item{`play_text`}{A description of the play.}
#' }
#' @return The original `raw_df` with the following columns appended/redefined:
#' \describe{
#' \item{`penalty_flag`: TRUE/FALSE flag for penalty play types or penalty in play text plays.}{.}
#' \item{`penalty_declined`: TRUE/FALSE flag for 'declined' in penalty play types or penalty in play text plays.}{.}
#' \item{`penalty_no_play`: TRUE/FALSE flag for 'no play' in penalty play types or penalty in play text plays.}{.}
#' \item{`penalty_offset`: TRUE/FALSE flag for 'off-setting' in penalty play types or penalty in play text plays.}{.}
#' \item{`penalty_1st_conv`: TRUE/FALSE flag for 1st Down in penalty play types or penalty in play text plays.}{.}
#' \item{`penalty_text`: TRUE/FALSE flag for penalty in text but not a penalty play type.}{.}
#' \item{`yds_penalty`: The foul's stated yards, a number as printed (`NA` when none); `add_yardage()` fills and `.pbp_add_attribution_cols()` signs it.}{.}
#' \item{`orig_play_type`: Copy of original play_type label prior to any changes by the proceeding functions}{.}
#' \item{`down`: Defines kickoff downs and penalties on kickoffs and converts them from 5 (as from the API) to 1.}{.}
#' \item{`play_type`: Defines `play_type`, "Penalty (Kickoff)", penalties on kickoffs with a repeat kick.}{.}
#' \item{`half`: Defines the half variable (1, 2).}{.}
#' }
#' @keywords internal
#' @importFrom rlang .data
#' @importFrom stringr str_detect str_trim str_remove str_extract
#' @importFrom dplyr mutate filter case_when
#' @import tidyr
#' @export
#'

penalty_detection <- function(raw_df) {
  #-- 'Penalty' in play text ----
  pen_text <- stringr::str_detect(raw_df$play_text, regex("penalty", ignore_case = TRUE))
  #-- 'Declined' in play text ----
  pen_declined_text <- stringr::str_detect(raw_df$play_text, regex("declined", ignore_case = TRUE))
  #-- 'No Play' in play text ----
  # "nullified by penalty" is ESPN's own verdict that the play did not count and
  # is the RELIABLE negation signal; 26 of the 179 plays carrying it in 2025 say
  # nothing about "no play", so matching only "no play" silently loses them.
  pen_no_play_text <- stringr::str_detect(raw_df$play_text, regex("no play|nullified by penalty", ignore_case = TRUE))
  #-- 'Off-setting' in play text ----
  # ESPN spells this BOTH ways and overwhelmingly WITHOUT the hyphen: 44
  # "offsetting" against 1 "off-setting" in 2025. The hyphen-only pattern this
  # replaces matched exactly one of the 45.
  pen_offset_text <- stringr::str_detect(raw_df$play_text, regex("off-?setting", ignore_case = TRUE))
  #-- '1st Down' in play text ----
  pen_1st_down_text <- stringr::str_detect(raw_df$play_text, regex("1st down", ignore_case = TRUE))

  #-- Penalty play_types
  pen_type <- raw_df$play_type == "Penalty" | raw_df$play_type == "penalty"

  #-- T/F flag conditions penalty_flag
  raw_df$penalty_flag <- FALSE
  raw_df$penalty_flag[pen_type] <- TRUE
  raw_df$penalty_flag[pen_text] <- TRUE
  #-- T/F flag conditions penalty_declined
  raw_df$penalty_declined <- FALSE
  raw_df$penalty_declined[pen_text & pen_declined_text] <- TRUE
  raw_df$penalty_declined[pen_type & pen_declined_text] <- TRUE
  #-- T/F flag conditions penalty_no_play
  raw_df$penalty_no_play <- FALSE
  raw_df$penalty_no_play[pen_text & pen_no_play_text] <- TRUE
  raw_df$penalty_no_play[pen_type & pen_no_play_text] <- TRUE
  #-- T/F flag conditions penalty_offset
  raw_df$penalty_offset <- FALSE
  raw_df$penalty_offset[pen_text & pen_offset_text] <- TRUE
  raw_df$penalty_offset[pen_type & pen_offset_text] <- TRUE
  #-- T/F flag conditions penalty_1st_conv
  raw_df$penalty_1st_conv <- FALSE
  raw_df$penalty_1st_conv[pen_text & pen_1st_down_text] <- TRUE
  raw_df$penalty_1st_conv[pen_type & pen_1st_down_text] <- TRUE
  #-- T/F flag for penalty text but not penalty play type --
  raw_df$penalty_text <- FALSE
  raw_df$penalty_text[pen_text & !pen_type & !pen_declined_text &
    !pen_offset_text & !pen_no_play_text] <- TRUE

  raw_df <- raw_df |>
    dplyr::mutate(
      penalty_detail = case_when(
        stringr::str_detect(.data$play_text, regex("roughing (?:the )?passer", ignore_case = TRUE)) ~ "Roughing the Passer",
        stringr::str_detect(.data$play_text, regex(" offensive holding ", ignore_case = TRUE)) ~ "Offensive Holding",
        stringr::str_detect(.data$play_text, regex(" pass interference", ignore_case = TRUE)) ~ "Pass Interference",
        stringr::str_detect(.data$play_text, regex(" encroachment", ignore_case = TRUE)) ~ "Encroachment",
        stringr::str_detect(.data$play_text, regex(" defensive pass interference ", ignore_case = TRUE)) ~ "Defensive Pass Interference",
        stringr::str_detect(.data$play_text, regex(" offensive pass interference ", ignore_case = TRUE)) ~ "Offensive Pass Interference",
        stringr::str_detect(.data$play_text, regex(" illegal procedure ", ignore_case = TRUE)) ~ "Illegal Procedure",
        stringr::str_detect(.data$play_text, regex(" defensive holding ", ignore_case = TRUE)) ~ "Defensive Holding",
        stringr::str_detect(.data$play_text, regex(" holding ", ignore_case = TRUE)) ~ "Holding",
        stringr::str_detect(.data$play_text, regex(" offensive offside | offside offense", ignore_case = TRUE)) ~ "Offensive Offside",
        stringr::str_detect(.data$play_text, regex(" defensive offside | offside defense", ignore_case = TRUE)) ~ "Defensive Offside",
        stringr::str_detect(.data$play_text, regex(" offside ", ignore_case = TRUE)) ~ "Offside",
        stringr::str_detect(.data$play_text, regex(" illegal fair catch signal ", ignore_case = TRUE)) ~ "Illegal Fair Catch Signal",
        stringr::str_detect(.data$play_text, regex(" illegal batting ", ignore_case = TRUE)) ~ "Illegal Batting",
        stringr::str_detect(.data$play_text, regex(" neutral zone infraction ", ignore_case = TRUE)) ~ "Neutral Zone Infraction",
        stringr::str_detect(.data$play_text, regex(" ineligible downfield ", ignore_case = TRUE)) ~ "Ineligible Man Down-Field",
        stringr::str_detect(.data$play_text, regex(" illegal use of hands ", ignore_case = TRUE)) ~ "Illegal Use of Hands",
        stringr::str_detect(.data$play_text, regex(" kickoff out of bounds | kickoff out-of-bounds ", ignore_case = TRUE)) ~ "Kickoff Out-of-Bounds",
        stringr::str_detect(.data$play_text, regex(" 12 men on the field ", ignore_case = TRUE)) ~ "12 Men on the Field",
        stringr::str_detect(.data$play_text, regex(" illegal block ", ignore_case = TRUE)) ~ "Illegal Block",
        stringr::str_detect(.data$play_text, regex(" personal foul ", ignore_case = TRUE)) ~ "Personal Foul",
        stringr::str_detect(.data$play_text, regex(" false start ", ignore_case = TRUE)) ~ "False Start",
        stringr::str_detect(.data$play_text, regex(" substitution infraction ", ignore_case = TRUE)) ~ "Substitution Infraction",
        stringr::str_detect(.data$play_text, regex(" illegal formation ", ignore_case = TRUE)) ~ "Illegal Formation",
        stringr::str_detect(.data$play_text, regex(" illegal touching ", ignore_case = TRUE)) ~ "Illegal Touching",
        stringr::str_detect(.data$play_text, regex(" sideline interference ", ignore_case = TRUE)) ~ "Sideline Interference",
        stringr::str_detect(.data$play_text, regex(" clipping ", ignore_case = TRUE)) ~ "Clipping",
        stringr::str_detect(.data$play_text, regex(" sideline infraction ", ignore_case = TRUE)) ~ "Sideline Infraction",
        stringr::str_detect(.data$play_text, regex(" crackback ", ignore_case = TRUE)) ~ "Crackback",
        stringr::str_detect(.data$play_text, regex(" illegal snap ", ignore_case = TRUE)) ~ "Illegal Snap",
        stringr::str_detect(.data$play_text, regex(" illegal helmet contact ", ignore_case = TRUE)) ~ "Illegal Helmet contact",
        stringr::str_detect(.data$play_text, regex(" roughing holder ", ignore_case = TRUE)) ~ "Roughing the Holder",
        stringr::str_detect(.data$play_text, regex(" horse collar tackle ", ignore_case = TRUE)) ~ "Horse-Collar Tackle",
        stringr::str_detect(.data$play_text, regex(" illegal participation ", ignore_case = TRUE)) ~ "Illegal Participation",
        stringr::str_detect(.data$play_text, regex(" tripping ", ignore_case = TRUE)) ~ "Tripping",
        stringr::str_detect(.data$play_text, regex(" illegal shift ", ignore_case = TRUE)) ~ "Illegal Shift",
        stringr::str_detect(.data$play_text, regex(" illegal motion ", ignore_case = TRUE)) ~ "Illegal Motion",
        stringr::str_detect(.data$play_text, regex("roughing (?:the )?kicker", ignore_case = TRUE)) ~ "Roughing the Kicker",
        stringr::str_detect(.data$play_text, regex(" delay of game ", ignore_case = TRUE)) ~ "Delay of Game",
        stringr::str_detect(.data$play_text, regex(" targeting ", ignore_case = TRUE)) ~ "Targeting",
        stringr::str_detect(.data$play_text, regex(" face mask ", ignore_case = TRUE)) ~ "Face Mask",
        stringr::str_detect(.data$play_text, regex(" illegal forward pass ", ignore_case = TRUE)) ~ "Illegal Forward Pass",
        stringr::str_detect(.data$play_text, regex(" intentional grounding ", ignore_case = TRUE)) ~ "Intentional Grounding",
        stringr::str_detect(.data$play_text, regex(" illegal kicking ", ignore_case = TRUE)) ~ "Illegal Kicking",
        stringr::str_detect(.data$play_text, regex(" illegal conduct ", ignore_case = TRUE)) ~ "Illegal Conduct",
        stringr::str_detect(.data$play_text, regex(" kick catching interference ", ignore_case = TRUE)) ~ "Kick Catch Interference",
        stringr::str_detect(.data$play_text, regex(" unnecessary roughness ", ignore_case = TRUE)) ~ "Unnecessary Roughness",
        stringr::str_detect(.data$play_text, regex("Penalty, UR")) ~ "Unnecessary Roughness",
        stringr::str_detect(.data$play_text, regex(" unsportsmanlike conduct ", ignore_case = TRUE)) ~ "Unsportsmanlike Conduct",
        stringr::str_detect(.data$play_text, regex(" running into kicker ", ignore_case = TRUE)) ~ "Running Into Kicker",
        stringr::str_detect(.data$play_text, regex(" failure to wear required equipment ", ignore_case = TRUE)) ~ "Failure to Wear Required Equipment",
        stringr::str_detect(.data$play_text, regex(" player disqualification ", ignore_case = TRUE)) ~ "Player Disqualification",
        # disposition-only labels last, as sdv-py: a declined foul keeps its name,
        # which the penalized-team fallback (and so the yds_penalty sign) reads
        .data$penalty_offset ~ "Off-Setting",
        .data$penalty_declined ~ "Penalty Declined",
        .data$penalty_flag ~ "Missing",
        TRUE ~ NA_character_
      ),
      penalty_play_text = ifelse(.data$penalty_flag, stringr::str_extract(.data$play_text, regex("Penalty(.+)", ignore_case = TRUE)), NA_character_),
      yds_penalty = .pbp_penalty_text_yards(.data$play_text, .data$penalty_flag)
    )
  ## -- Kickoff down adjustment ----
  raw_df <- raw_df |>
    dplyr::mutate(
      orig_play_type = .data$play_type,
      down = ifelse(.data$down == 5 & stringr::str_detect(.data$play_type, "Kickoff"), 1, .data$down),
      play_type = ifelse(.data$down == 5 & stringr::str_detect(.data$play_type, "Penalty"),
        "Penalty (Kickoff)", .data$play_type
      ),
      down = ifelse(.data$down == 5 & stringr::str_detect(.data$play_type, "Penalty"), 1, .data$down),
      half = ifelse(.data$period <= 2, 1, 2),
      # Timeouts on kickoffs actually breaks everything
      down = ifelse(.data$down == 5 & stringr::str_detect(.data$play_type, "Timeout"), 0, .data$down),
    ) |>
    dplyr::filter(!(.data$game_id == "302610012" & .data$down == 5 & .data$play_type == "Rush"))
  return(raw_df)
}

# A foul's yards as sportsdataverse-py reads them from the text (its #1544):
# the accepted foul's "N yards, accepted" first (the nominal "(15 Yards)" sits
# before a half-distance face mask's "4 yards, accepted"), else the first
# "N yards" after "Penalty", else a parenthesized "(N Yards)". The stated
# number is the enforced yards ("15 yards to the GT6"); its printed sign is
# replaced by the fouling side in `.pbp_add_attribution_cols()`.
# @noRd
.pbp_penalty_text_yards <- function(text, flag) {
  after <- stringr::str_match(text, "(?i)Penalty(.+)")[, 2]
  y <- dplyr::coalesce(
    stringr::str_match(after, "(?i)\\b(\\d{1,3}) yards?, accepted\\b")[, 2],
    stringr::str_match(after, "\\(?(-?\\d{1,3})\\)?\\s*(?i:yards?|yds?)\\b")[, 2]
  )
  paren <- is.na(y) & stringr::str_detect(text, "(?i)ards\\)") %in% TRUE
  y[paren] <- stringr::str_match(text[paren], "\\((-?\\d{1,3})\\s*(?i:yards?|yds?)\\)")[, 2]
  y <- suppressWarnings(as.numeric(y))
  y[!(flag %in% TRUE)] <- NA_real_
  y
}

# sportsdataverse-py's `_penalty_enforced()`: whether a play with a declined /
# offsetting foul also enforces one, so its yds_penalty is not 0. Read without
# a review's "(Original Play: ...)" note. A foul is enforced when a "PENALTY"
# clause states enforcement yards and is not itself declined or offsetting
# (2014-24 lists the enforced foul first); when the text after the last
# "declined" / "offsetting" does ("PENALTY COLO Holding declined COLO Holding
# (#20 C.Thomas) 10 yards from TTU27 to TTU37"), less an offsetting foul's own
# "(-13 Yards)"; or, in 2005-13, when a comma clause says "penalty N yard ...
# accepted" ("0 yard ... off-setting accepted" does not count). A ruling that
# names no "declined" / "offsetting" itself (only the stripped note does) has no
# such tail, and a "penalty 0 yard" foul counts only when the text says
# "accepted": without it, it is half of an offsetting pair whose "off-setting"
# the feed cut off.
# @noRd
.penalty_enforced_re <- paste0(
  "(?i)\\b\\d{1,3} (?:yards?|yds?) (?:from|to|after)\\b|\\(-?\\d{1,3} yards?\\)|",
  "\\bpenalty [1-9]\\d{0,2} (?:yards?|yds?)\\b|\\bpenalty 0 (?:yards?|yds?)\\b[^,]*\\baccepted\\b|",
  "\\b\\d{1,3} yards?, accepted\\b"
)
.penalty_accepted_clause_re <- "(?i)\\bpenalty \\d{1,3} (?:yards?|yds?)\\b[^,]*\\baccepted\\b"
.not_enforced_re <- "(?i)declined|off-?setting"

.pbp_penalty_enforced <- function(text) {
  text <- stringr::str_remove(dplyr::coalesce(text, ""), "(?is)\\s*\\((?:Original|OVERTURNED) Play:.*$")
  after_last <- stringr::str_remove(text, "(?is)^.*(?:declined|off-?setting)")
  after_last <- stringr::str_remove(after_last, "(?i)^\\W*\\(-?\\d{1,3} yards?\\)")
  any_clause <- function(parts, pattern) {
    vapply(parts, function(p) {
      any(stringr::str_detect(p, pattern) & !stringr::str_detect(p, .not_enforced_re))
    }, logical(1), USE.NAMES = FALSE)
  }
  penalty_clause <- any_clause(
    lapply(stringr::str_split(text, "(?i)\\bpenalty\\b"), function(p) p[-1]),
    .penalty_enforced_re
  )
  accepted <- any_clause(stringr::str_split(text, ","), .penalty_accepted_clause_re)
  has_marker <- stringr::str_detect(text, .not_enforced_re)
  (has_marker & stringr::str_detect(after_last, .penalty_enforced_re)) | penalty_clause | accepted
}

# The text the penalized-team resolver reads (sportsdataverse-py's
# `_penalty_team_text()`): on a declined / offsetting play that enforces
# another foul (`.pbp_penalty_enforced()`), that foul's clause, so the team
# whose foul was enforced is penalized (owner, 2026-12-15); else the whole
# text. The clause is the first "PENALTY" clause that states enforcement yards
# and is not declined or offsetting, else the text after the last "declined" /
# "offsetting" when it does (2023-24's "Before the snap," dropped), else
# 2005-13's comma clause "TEAM penalty N yard ... accepted". The first two must
# open with a team and are read as "PENALTY <clause>".
# @noRd
.pbp_penalty_team_text <- function(text, declined, offset) {
  text <- dplyr::coalesce(text, "")
  out <- text
  use <- (declined %in% c(TRUE, 1) | offset %in% c(TRUE, 1))
  use[use] <- .pbp_penalty_enforced(text[use])
  if (!any(use)) return(out)
  t <- stringr::str_remove(text[use], "(?is)\\s*\\((?:Original|OVERTURNED) Play:.*$")
  first_clause <- function(parts, pattern) {
    vapply(parts, function(p) {
      k <- stringr::str_detect(p, pattern) & !stringr::str_detect(p, .not_enforced_re)
      if (any(k)) p[which(k)[1]] else NA_character_
    }, character(1), USE.NAMES = FALSE)
  }
  pen <- first_clause(lapply(stringr::str_split(t, "(?i)\\bpenalty\\b"), function(p) p[-1]), .penalty_enforced_re)
  pen <- stringr::str_remove(pen, "^\\s+")
  after <- stringr::str_remove(t, "(?is)^.*(?:declined|off-?setting)")
  after <- stringr::str_remove(after, "(?i)^\\W*\\(-?\\d{1,3} yards?\\)")
  after <- stringr::str_remove(after, "^[ ,.;]+")
  after <- stringr::str_remove(after, "(?i)^before the snap,?\\s*")
  has_marker <- stringr::str_detect(t, .not_enforced_re)
  acc <- first_clause(stringr::str_split(t, ","), .penalty_accepted_clause_re)
  team_first <- "^[A-Z]"
  clause <- dplyr::coalesce(
    ifelse(stringr::str_detect(pen, team_first) %in% TRUE, paste0("PENALTY ", pen), NA_character_),
    ifelse(has_marker & stringr::str_detect(after, .penalty_enforced_re) & stringr::str_detect(after, team_first),
           paste0("PENALTY ", after), NA_character_),
    acc
  )
  out[use] <- dplyr::coalesce(clause, text[use])
  out
}

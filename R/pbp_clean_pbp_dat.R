#' Modular PBP -- play_type normalization, rush/pass/sack flags, scoring flags
#'
#' Refactor of `clean_pbp_dat()` for the modular `.run_epa_wpa()` engine.
#' Behavior-equivalent except for: play-type vectors sourced from
#' `.pbp_play_types()`, and a Penalty-typed completion that stood booked a
#' pass, completion, attempt and target, as sdv-py does
#' (`.pbp_penalty_completion()`).
#'
#' @param play_df Single-game play data frame (post-`.pbp_add_play_counts()`).
#' @param season Scalar season, else the frame's `season` column; it decides
#'   whether a fair-caught kickoff is a touchback (2018 on).
#' @return `play_df` with play-type / scoring / pass / rush / sack flags.
#' @keywords internal
#' @noRd
#' @importFrom rlang .data
#' @importFrom stringr str_detect str_remove regex
#' @importFrom dplyr mutate if_else case_when
.pbp_clean_pbp_dat <- function(play_df, season = NULL) {
  fair_catch_tb     <- .kickoff_fair_catch_touchback(.kickoff_rule_season(season, play_df))
  tt                <- .pbp_play_types()
  scores_vec        <- tt$scores
  defense_score_vec <- tt$defense_score
  turnover_vec      <- tt$turnover
  normalplay        <- tt$normalplay
  penalty           <- tt$penalty
  offense_score_vec <- tt$offense_score
  punt_vec          <- tt$punt
  kickoff_vec       <- tt$kickoff
  int_vec           <- tt$int
  # penalty_detection() sets it; a frame without it credits no Penalty-typed
  # completion, as sdv-py does on a null penalty_no_play
  penalty_no_play   <- play_df[["penalty_no_play"]] %||% rep(NA, nrow(play_df))
  # a row with no text (2022 on) keeps ESPN's type and flags: an NA in a text test
  # below would erase both, so it reads as empty here
  no_text <- is.na(play_df$play_text)
  play_df$play_text[no_text] <- ""
  td_negated        <- .pbp_touchdown_negated(play_df$play_text)
  ruling            <- .pbp_ruling_head(play_df$play_text, rep(FALSE, nrow(play_df)))

  play_df <- play_df |>
    dplyr::mutate(
      #-- Touchdowns----
      scoring_play = ifelse(.data$play_type %in% scores_vec, 1, 0),
      # a touchdown a penalty or a replay took away is none (sdv-py's `_touchdown_negated()`)
      td_play = ifelse(stringr::str_detect(.data$play_text, regex("touchdown|for a TD", ignore_case = TRUE)) &
        !is.na(.data$play_text) & !td_negated, 1, 0),
      touchdown = ifelse(stringr::str_detect(.data$play_type, regex("touchdown", ignore_case = TRUE)), 1, 0),
      safety = ifelse(stringr::str_detect(.data$play_text, regex("safety", ignore_case = TRUE)), 1, 0),
      #-- Fumbles----
      # not one named only in a replay's account of the call it reversed (sdv-py)
      fumble_vec = ifelse(stringr::str_detect(ruling, regex("fumble", ignore_case = TRUE)), 1, 0),
      #-- Kicks/Punts----
      kickoff_play = ifelse(.data$play_type %in% kickoff_vec, 1, 0),
      # sdv-py: a touchback, a fair catch from 2018 (a fair catch of a kickoff
      # is spotted at the 25), or a bare "X kickoff" with no result. A catch
      # beyond the 25 is dead at its spot (Rule 6-5-1), so it is no touchback.
      kickoff_tb = ifelse((stringr::str_detect(.data$play_text, regex("touchback", ignore_case = TRUE)) |
        (fair_catch_tb & .is_fair_catch(.data$play_text) & !(.fair_catch_spot(.data$play_text) > 25) %in% TRUE) |
        stringr::str_detect(.data$play_text, regex("kickoff$", ignore_case = TRUE))) &
        (.data$kickoff_play == 1) & !is.na(.data$play_text), 1, 0),
      kickoff_onside = ifelse(stringr::str_detect(.data$play_text, regex("on-side|onside|on side", ignore_case = TRUE)) &
        (.data$kickoff_play == 1) & !is.na(.data$play_text), 1, 0),
      kickoff_oob = ifelse(.pbp_kick_went_out(.data$play_text) & (.data$kickoff_play == 1), 1, 0),
      kickoff_fair_catch = ifelse(.is_fair_catch(.data$play_text) &
        (.data$kickoff_play == 1) & !is.na(.data$play_text), 1, 0),
      kickoff_downed = ifelse(stringr::str_detect(.data$play_text, regex("downed", ignore_case = TRUE)) &
        (.data$kickoff_play == 1) & !is.na(.data$play_text), 1, 0),
      kick_play = ifelse(stringr::str_detect(.data$play_text, regex("kick|kickoff", ignore_case = TRUE)) &
        !is.na(.data$play_text), 1, 0),
      kickoff_safety = ifelse(!(.data$play_type %in% c("Blocked Punt", "Penalty")) & .data$safety == 1 &
        stringr::str_detect(.data$play_text, regex("kickoff", ignore_case = TRUE)), 1, 0),
      punt = ifelse(.data$play_type %in% punt_vec, 1, 0),
      punt_play = ifelse(stringr::str_detect(.data$play_text, regex("punt", ignore_case = TRUE)) &
        !is.na(.data$play_text), 1, 0),
      punt_tb = ifelse(stringr::str_detect(.data$play_text, regex("touchback", ignore_case = TRUE)) &
        (.data$punt == 1) & !is.na(.data$play_text), 1, 0),
      punt_oob = ifelse(.pbp_kick_went_out(.data$play_text) & (.data$punt == 1), 1, 0),
      punt_fair_catch = ifelse(stringr::str_detect(.data$play_text, regex("fair catch|fair caught", ignore_case = TRUE)) &
        (.data$punt == 1) & !is.na(.data$play_text), 1, 0),
      punt_downed = ifelse(stringr::str_detect(.data$play_text, regex("downed", ignore_case = TRUE)) &
        (.data$punt == 1) & !is.na(.data$play_text), 1, 0),
      ## TODO investigate order of safety definitions: think intentional grounding on a fumbled punt/penalty, which one takes precedence
      # not a "Punt Return": there the returner is downed, and the kicking team scores
      punt_safety = ifelse((.data$play_type %in% c("Blocked Punt", "Punt")) & .data$safety == 1 &
        stringr::str_detect(.data$play_text, regex("punt", ignore_case = TRUE)), 1, 0),
      penalty_safety = ifelse((.data$play_type %in% c("Penalty")) & .data$safety == 1, 1, 0),
      punt_blocked = ifelse(.data$punt == 1 & stringr::str_detect(.data$play_text, regex("blocked", ignore_case = TRUE)), 1, 0),

      #-- Pass/Rush----
      # A run that fumbled, as sdv-py's `__add_rush_pass_flags` reads it: the
      # "run for" text, ESPN's 2025+ "rush right for 6 yards gain" and the
      # stats crews' "rush middle , fumble by" all count, on the fumble types
      # and on ESPN's 2025+ "Fumble" type (a fumble with no recovery, e.g. out
      # of bounds). Case-sensitive, as in sdv-py: a defensive score's
      # appended try, "(X Run for Two-Point Conversion)", is not this play.
      .run_text = !is.na(.data$play_text) &
        stringr::str_detect(.data$play_text, .RUSH_FUMBLE_TEXT_RE),
      rush = ifelse(
        (.data$play_type == "Rush" & !is.na(.data$play_text)) |
          .data$play_type == "Rushing Touchdown" |
          (.data$play_type %in% c(
            "Safety", "Fumble Recovery (Opponent)", "Fumble Recovery (Opponent) Touchdown",
            "Fumble Recovery (Own)", "Fumble Recovery (Own) Touchdown", "Fumble Return Touchdown",
            "Fumble"
          ) & .data$.run_text) |
          .pbp_penalty_typed_run(.data$play_type, .data$play_text), 1, 0
      ),
      pass = if_else(
        .data$play_type == "Pass Reception" |
          .data$play_type == "Pass Completion" |
          .data$play_type == "Passing Touchdown" |
          .data$play_type == "Sack" |
          .data$play_type == "Pass" |
          .data$play_type == "Interception" |
          .data$play_type == "Pass Interception Return" |
          .data$play_type == "Interception Return Touchdown" |
          (.data$play_type == "Pass Incompletion" & !is.na(.data$play_text)) |
          .data$play_type == "Sack Touchdown" |
          (.data$play_type == "Safety" &
            stringr::str_detect(.data$play_text, regex("sacked",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Safety" &
            stringr::str_detect(.data$play_text, regex("pass complete",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Own)" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete|pass intercepted",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Own)" &
            stringr::str_detect(.data$play_text, regex("sacked",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Own) Touchdown" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete|pass intercepted",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Opponent)" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete|pass intercepted",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Opponent)" &
            stringr::str_detect(.data$play_text, regex("sacked",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Recovery (Opponent) Touchdown" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete|pass intercepted",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          # a strip-sack returned for a score is a pass play (a dropback and a
          # sack), as sdv-py books it
          (.data$play_type == "Fumble Recovery (Opponent) Touchdown" &
            stringr::str_detect(.data$play_text, regex("sacked",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          # An interception is a pass attempt on every interception type, as
          # sdv-py books it: ESPN's "Pass Interception" and "Interception
          # Return" (2004-2013 feeds) were neither pass nor anything else here
          (.data$play_type %in% c(
            "Interception Return", "Interception Return Touchdown",
            "Pass Interception", "Pass Interception Return"
          ) & stringr::str_detect(.data$play_text, regex("intercept", ignore_case = TRUE)) &
            !is.na(.data$play_text)) |
          # ESPN's 2025+ "Fumble" type (no recovery, e.g. out of bounds): a
          # completion, an incompletion or a pick fumbled away is a pass, as
          # sdv-py books it
          (.data$play_type == "Fumble" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete|pass intercepted",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Return Touchdown" &
            stringr::str_detect(.data$play_text, regex("pass complete|pass incomplete",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)) |
          (.data$play_type == "Fumble Return Touchdown" &
            stringr::str_detect(.data$play_text, regex("sacked",
              ignore_case = TRUE
            )) & !is.na(.data$play_text)), 1, 0
      ),
      #-- Sacks----
      sack_vec = ifelse(
        ((.data$play_type %in% c("Sack", "Sack Touchdown")) |
          (.data$play_type %in% c(
            "Fumble Recovery (Own)", "Fumble Recovery (Own) Touchdown",
            "Fumble Recovery (Opponent)", "Fumble Recovery (Opponent) Touchdown",
            "Fumble Return Touchdown"
          ) &
            .data$pass == 1 & stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE))) |
          (.data$play_type == "Safety" & stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE)))) &
          !is.na(.data$play_text), 1, 0
      ),
      # A row whose text holds two plays ("X run for 1 yard ... fumbled ... X
      # pass intercepted", or a replay's "(Original Play: ...)") reads as both
      # a rush and a pass. sdv-py's tie-break: unreviewed, it is the play its
      # text names first; reviewed, the ruling decides (a pass only when it
      # names no run). A sack stays a pass. (R's sack_vec also counts a
      # Safety whose text says "sacked", sdv-py's does not; no release row
      # 2004-2026 is such a safety with run text too.)
      .both = .data$rush == 1 & .data$pass == 1 & .data$sack_vec == 0,
      .pass_ruling = .pbp_pass_ruling(.data$play_text),
      rush = ifelse(.data$.both & .data$.pass_ruling, 0, .data$rush),
      pass = ifelse(.data$.both & !.data$.pass_ruling, 0, .data$pass),
      play_type = ifelse(stringr::str_detect(.data$play_text, regex(" coin toss ", ignore_case = TRUE)),
        "Coin Toss", .data$play_type
      ),
      ## 2025+ ESPN files a pick whose returner fumbles out of bounds as
      ## "Fumble": an interception, not a strip-sack for the fix below (sdv-py)
      play_type = ifelse(.data$play_type %in% "Fumble" &
        stringr::str_detect(.data$play_text, regex("pass intercepted", ignore_case = TRUE)) &
        !is.na(.data$play_text),
      "Interception Return", .data$play_type
      ),
      ## Fix Strip-Sacks to Fumbles----
      ## A pick whose returner fumbles already changed possession: it stays an
      ## interception, not a strip-sack (sdv-py's int_vec guard)
      play_type = ifelse(.data$fumble_vec == 1 & .data$pass == 1 &
        .data$change_of_poss == 1 & .data$td_play == 0 & (.data$down != 4) %in% TRUE &
        !(.data$play_type %in% defense_score_vec) & !(.data$play_type %in% int_vec),
      "Fumble Recovery (Opponent)", .data$play_type
      ),
      play_type = ifelse(.data$fumble_vec == 1 & .data$pass == 1 &
        .data$change_of_poss == 1 & .data$td_play == 1 & !(.data$play_type %in% int_vec),
      "Fumble Recovery (Opponent) Touchdown", .data$play_type
      ),
      ## Fix rushes with fumbles and a change of possession to fumbles----
      ## not on fourth down, as sdv-py: a run that fumbles out of bounds short
      ## of the line is a turnover on downs, not a lost fumble
      play_type = ifelse(.data$fumble_vec == 1 & .data$rush == 1 &
        .data$change_of_poss == 1 & .data$td_play == 0 & (.data$down != 4) %in% TRUE &
        !(.data$play_type %in% defense_score_vec),
      "Fumble Recovery (Opponent)", .data$play_type
      ),
      play_type = ifelse(.data$fumble_vec == 1 & .data$rush == 1 &
        .data$change_of_poss == 1 & .data$td_play == 1,
      "Fumble Recovery (Opponent) Touchdown", .data$play_type
      ),
      ## Portion of touchdown check for plays where touchdown is not listed in the play_type--
      td_check = ifelse(!str_detect(.data$play_type, "Touchdown"), 1, 0),
      #-- Fix kickoff fumble return TDs ----
      play_type = ifelse(.data$kickoff_play == 1 & .data$fumble_vec == 1 &
        .data$td_play == 1 & .data$td_check == 1,
      paste0(.data$play_type, " Touchdown"),
      .data$play_type
      ),
      #-- Fix punt return TDs ----
      play_type = ifelse(.data$punt_play == 1 & .data$td_play == 1 & .data$td_check == 1,
        paste0(.data$play_type, " Touchdown"),
        .data$play_type
      ),
      #-- Fix kick return TDs----
      play_type = ifelse(.data$kickoff_play == 1 & .data$fumble_vec == 0 &
        .data$td_play == 1 & .data$td_check == 1,
      "Kickoff Return Touchdown",
      .data$play_type
      ),
      #-- Fix rush/pass tds that aren't explicit----
      # a run ESPN typed "Penalty" had its touchdown taken back ("... TOUCHDOWN
      # nullified by penalty"), as sdv-py reads it
      play_type = ifelse(.data$td_play == 1 & .data$rush == 1 &
        .data$fumble_vec == 0 & .data$td_check == 1 & !(.data$play_type %in% "Penalty"),
      "Rushing Touchdown",
      .data$play_type
      ),
      play_type = ifelse(.data$td_play == 1 & .data$pass == 1 & .data$td_check == 1 &
        .data$fumble_vec == 0 & !(.data$play_type %in% int_vec),
      "Passing Touchdown",
      .data$play_type
      ),
      play_type = ifelse(.data$pass == 1 & .data$play_type == "Pass Reception" &
        .data$yards_gained == .data$yards_to_goal & !td_negated &
        .data$fumble_vec == 0 & !(.data$play_type %in% int_vec),
      "Passing Touchdown",
      .data$play_type
      ),
      play_type = ifelse(.data$play_type == "Blocked Field Goal" &
        stringr::str_detect(.data$play_text, regex("for a TD", ignore_case = TRUE)),
      "Blocked Field Goal Touchdown",
      .data$play_type
      ),
      #-- Fix duplicated TD play_type labels----
      play_type = ifelse(.data$play_type == "Punt Touchdown Touchdown", "Punt Touchdown", .data$play_type),
      play_type = ifelse(.data$play_type == "Fumble Return Touchdown Touchdown", "Fumble Return Touchdown", .data$play_type),
      play_type = ifelse(.data$play_type == "Rushing Touchdown Touchdown", "Rushing Touchdown", .data$play_type),
      play_type = ifelse(.data$play_type == "Uncategorized Touchdown Touchdown", "Uncategorized Touchdown", .data$play_type),
      #-- Fix Pass Interception Return TD play_type labels----
      play_type = ifelse(stringr::str_detect(.data$play_text, regex("pass intercepted for a TD", ignore_case = TRUE)) & !is.na(.data$play_text),
        "Interception Return Touchdown", .data$play_type
      ),
      #-- Fix Sack/Fumbles Touchdown play_type labels----
      play_type = ifelse(stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE)) &
        stringr::str_detect(.data$play_text, regex("fumbled", ignore_case = TRUE)) &
        stringr::str_detect(.data$play_text, regex("TD", ignore_case = TRUE)) &
        !is.na(.data$play_text),
      "Fumble Recovery (Opponent) Touchdown", .data$play_type
      ),
      #-- Fix generic pass plays ----
      ## -- first one looks for complete pass
      play_type = ifelse(.data$play_type == "Pass" & str_detect(.data$play_text, regex("pass complete", ignore_case = TRUE)),
        "Pass Completion", .data$play_type
      ),
      ## -- second one looks for incomplete pass
      play_type = ifelse(.data$play_type == "Pass" & str_detect(.data$play_text, regex("pass incomplete", ignore_case = TRUE)),
        "Pass Incompletion", .data$play_type
      ),
      ## -- third one looks for interceptions
      play_type = ifelse(.data$play_type == "Pass" & str_detect(.data$play_text, regex("pass intercepted", ignore_case = TRUE)),
        "Pass Interception", .data$play_type
      ),
      ## -- fourth one looks for sacked
      play_type = ifelse(.data$play_type == "Pass" & str_detect(.data$play_text, regex("sacked", ignore_case = TRUE)), "Sack", .data$play_type),
      ## -- fifth one play type is Passing Touchdown, but its intercepted
      play_type = ifelse(.data$play_type == "Passing Touchdown" & str_detect(.data$play_text, regex("pass intercepted for a TD", ignore_case = TRUE)),
        "Interception Return Touchdown", .data$play_type
      ),
      ## -- picks typed "Passing Touchdown" with no completion in the text
      ## (2005, 2012): returned for the score or not (sdv-py)
      play_type = ifelse(.pbp_pass_td_pick(.data$play_type, .data$play_text),
        ifelse(.pbp_returned_for_td(.data$play_text), "Interception Return Touchdown", "Interception Return"),
        .data$play_type
      ),
      #--- Moving non-Touchdown pass interceptions to one play_type: "Interception Return" -----
      play_type = ifelse(.data$play_type == "Interception", "Interception Return", .data$play_type),
      play_type = ifelse(.data$play_type == "Pass Interception", "Interception Return", .data$play_type),
      play_type = ifelse(.data$play_type == "Pass Interception Return", "Interception Return", .data$play_type),
      #--- Moving Kickoff/Punt Touchdowns without fumbles to Kickoff/Punt Return Touchdown
      play_type = ifelse(.data$play_type == "Kickoff Touchdown" & .data$fumble_vec == 0,
        "Kickoff Return Touchdown", .data$play_type
      ),
      play_type = ifelse(.data$play_type %in% c("Kickoff", "Kickoff Return (Offense)") &
        .data$fumble_vec == 1 & .data$change_of_pos_team == 1,
      "Kickoff Team Fumble Recovery", .data$play_type
      ),
      play_type = ifelse(.data$play_type == "Punt Touchdown" &
        (.data$fumble_vec == 0 | (.data$fumble_vec == 1 & .data$game_id == 401112100)),
      "Punt Return Touchdown", .data$play_type
      ),
      play_type = ifelse(.data$play_type == "Punt" & .data$fumble_vec == 1 & .data$change_of_poss == 0,
        "Punt Team Fumble Recovery", .data$play_type
      ),
      play_type = ifelse(.data$play_type == "Punt Touchdown", "Punt Team Fumble Recovery Touchdown", .data$play_type),
      play_type = ifelse(.data$play_type == "Kickoff Touchdown", "Kickoff Team Fumble Recovery Touchdown", .data$play_type),
      play_type = ifelse(.data$play_type == "Fumble Return Touchdown" & (.data$pass == 1 | .data$rush == 1),
        "Fumble Recovery (Opponent) Touchdown", .data$play_type
      ),
      #--- Safeties (kickoff, punt, penalty) ----
      play_type = ifelse(.data$play_type %in% c("Pass Reception", "Rush", "Rushing Touchdown") &
        (.data$pass == 1 | .data$rush == 1) & .data$safety == 1,
      "Safety", .data$play_type
      ),
      play_type = ifelse(.data$kickoff_safety == 1, "Kickoff (Safety)", .data$play_type),
      play_type = ifelse(.data$punt_safety == 1, paste0(.data$play_type, " (Safety)"), .data$play_type),
      play_type = ifelse(.data$penalty_safety == 1, paste0(.data$play_type, " (Safety)"), .data$play_type),
      # NB: literals are quoted to preserve character type. The legacy used
      # unquoted numeric literals here, which forced an `ifelse` type coercion
      # of `id_play` from character to numeric on the ESPN path. Numeric
      # `id_play` values (~4e17 for core-v2 play ids) exceed double precision
      # (2^53), so a downstream `as.character(id_play)` produced scientific
      # notation and broke the play-id join in `espn_cfb_pbp_v2()`. Keeping
      # the literals as character preserves the join semantics and is safe
      # for the CFBD path (its `id_play` is already character).
      id_play = ifelse(.data$id_play == "400852742102997104" & .data$play_type == "Kickoff", "400852742102997106", .data$id_play),
      id_play = ifelse(.data$id_play == "400852742102997106" & .data$play_type == "Defensive 2pt Conversion", "400852742102997104", .data$id_play),
      #--- Penalty-typed completions that stood ----
      # After the play-type fixes above, as sdv-py credits them in
      # `__add_play_category_flags`, after `__add_new_play_types`: a Penalty row
      # flagged pass any earlier would be retyped a scoring or fumble play.
      # `.pen_completion` is dropped at the end of this function.
      .pen_completion = .pbp_penalty_completion(.data$play_type, .data$play_text,
                                                penalty_no_play, .data$rush),
      pass = ifelse(.data$.pen_completion, 1, .data$pass),
      #--- Sacks ----
      sack = ifelse((.data$play_type %in% c("Sack") |
        (.data$play_type %in% c(
          "Fumble Recovery (Own)",
          "Fumble Recovery (Own) Touchdown",
          "Fumble Recovery (Opponent)",
          "Fumble Recovery (Opponent) Touchdown"
        ) &
          .data$pass == 1 & stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE))) |
        (.data$play_type == "Safety" & stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE)))) &
        !is.na(.data$play_text), 1, 0),
      #--- Interceptions ------
      # A pick whose returner then fumbled, typed a fumble recovery, is an
      # interception too, not a completion (as sdv-py books it)
      .fr_type = .data$play_type %in% c(
        "Fumble Recovery (Own)",
        "Fumble Recovery (Own) Touchdown",
        "Fumble Recovery (Opponent)",
        "Fumble Recovery (Opponent) Touchdown"
      ),
      .fr_pick = .data$.fr_type & .data$pass == 1 & !is.na(.data$play_text) &
        stringr::str_detect(.data$play_text, regex("pass intercepted", ignore_case = TRUE)),
      # a pass on a fumble type, not a sack: an attempt and a target
      .fumble_throw = (.data$.fr_type | .data$play_type %in% "Fumble") & .data$pass == 1 & !is.na(.data$play_text) &
        !stringr::str_detect(.data$play_text, regex("sacked", ignore_case = TRUE)),
      int = ifelse(.data$play_type %in% c("Interception Return", "Interception Return Touchdown") |
        .data$.fr_pick, 1, 0),
      int_td = ifelse(.data$play_type %in% c("Interception Return Touchdown"), 1, 0),
      #--- Pass Completions, Attempts and Targets -------
      completion = ifelse(.data$.pen_completion |
        .data$play_type %in% c("Pass Reception", "Pass Completion", "Passing Touchdown") |
        (.data$.fr_type & .data$.fumble_throw & !.data$.fr_pick) |
        (.data$play_type %in% "Fumble" & .data$pass == 1 & !is.na(.data$play_text) &
          stringr::str_detect(.data$play_text, regex("pass complete", ignore_case = TRUE))), 1, 0),
      pass_attempt = ifelse(.data$.pen_completion | .data$play_type %in% c(
        "Pass Reception",
        "Pass Completion",
        "Passing Touchdown",
        "Pass Incompletion",
        "Interception Return",
        "Interception Return Touchdown"
      ) | .data$.fumble_throw, 1, 0),
      target = ifelse(.data$.pen_completion | .data$play_type %in% c(
        "Pass Reception",
        "Pass Completion",
        "Passing Touchdown",
        "Pass Incompletion",
        # nflfastR credits the intended receiver a target on a pick (432 of 443
        # in 2023), and sdv-py counts it
        "Interception Return",
        "Interception Return Touchdown"
      ) | .data$.fumble_throw, 1, 0),
      #--- Pass/Rush TDs ------
      pass_td = ifelse(.data$play_type %in% c("Passing Touchdown"), 1, 0),
      rush_td = ifelse(.data$play_type %in% c("Rushing Touchdown"), 1, 0),
      #-- Change of possession via turnover
      turnover_vec = ifelse(.data$play_type %in% turnover_vec, 1, 0),
      # two safeties keep ESPN's type: a punt returner downed in his end zone scores for
      # the kicking team, a fumble out of the end zone for the defense
      offense_score_play = ifelse(.data$play_type %in% offense_score_vec |
        (.data$play_type %in% "Punt Return" & .data$safety %in% 1), 1, 0),
      defense_score_play = ifelse(.data$play_type %in% defense_score_vec |
        (.data$play_type %in% "Fumble" & .data$safety %in% 1), 1, 0),
      # ESPN's "Fumble" (no recovery) states 0 yards for some gains: only where the ball went over
      downs_turnover = ifelse((.data$play_type %in% setdiff(normalplay, "Fumble") |
        (.data$play_type %in% "Fumble" & .data$change_of_pos_team %in% 1 & .data$safety == 0)) &
        (.data$yards_gained < .data$distance) & (.data$down == 4) &
        !(.data$penalty_1st_conv), 1, 0),
      #-- Touchdowns----
      scoring_play = ifelse(.data$play_type %in% scores_vec |
        (.data$play_type %in% c("Punt Return", "Fumble") & .data$safety %in% 1), 1, 0),
      yds_punted = ifelse(.data$punt == 1, .punt_yards(.data$play_text), NA_real_),
      yds_punt_gained = ifelse(.data$punt == 1, .data$yards_gained, NA_real_),
      fg_inds = ifelse(stringr::str_detect(.data$play_type, "Field Goal"), 1, 0),
      # not a block ESPN typed "Field Goal Good" (312810024), nor a kick ruled NO PLAY
      fg_made = .data$play_type %in% "Field Goal Good" & !.pbp_field_goal_undone(.data$play_text, penalty_no_play),
      yds_fg = ifelse(.data$fg_inds == 1, as.numeric(
        stringr::str_remove(
          stringr::str_extract(
            .data$play_text,
            regex("\\d{0,2} Yd FG|\\d{0,2} Yd Field|\\d{0,2} Yard Field", ignore_case = TRUE)
          ),
          regex("yd FG|yd field|yard field", ignore_case = TRUE)
        )
      ), NA),
      yards_to_goal = ifelse(.data$fg_inds == 1 & !is.na(.data$yds_fg), .data$yds_fg - 17, .data$yards_to_goal),
      yards_to_goal = ifelse(.data$id_play == "401112476101977728", 16, .data$yards_to_goal),
      yards_to_goal = ifelse(.data$id_play == "401112476104999424", 36, .data$yards_to_goal),
      pos_unit = dplyr::case_when(
        .data$punt == 1 ~ "Punt Offense",
        .data$kickoff_play == 1 ~ "Kickoff Return",
        .data$fg_inds == 1 ~ "Field Goal Offense",
        .data$play_type == "Defensive 2pt Conversion" ~ "Offense",
        TRUE ~ "Offense"
      ),
      def_pos_unit = dplyr::case_when(
        .data$punt == 1 ~ "Punt Return",
        .data$kickoff_play == 1 ~ "Kickoff Defense",
        .data$fg_inds == 1 ~ "Field Goal Defense",
        .data$play_type == "Defensive 2pt Conversion" ~ "Defense",
        TRUE ~ "Defense"
      ),
      #--- Lags/Leads play type ----
      lag_play_type3 = dplyr::lag(.data$play_type, 3),
      lag_play_type2 = dplyr::lag(.data$play_type, 2),
      lag_play_type = dplyr::lag(.data$play_type, 1),
      lead_play_type = .lead_play(.data$play_type, .data$play_type, 1),
      lead_play_type2 = .lead_play(.data$play_type, .data$play_type, 2),
      lead_play_type3 = .lead_play(.data$play_type, .data$play_type, 3)
    )
  play_df[c(".pen_completion", ".run_text", ".both", ".pass_ruling", ".fr_type", ".fr_pick", ".fumble_throw")] <- NULL
  play_df$play_text[no_text] <- NA_character_
  return(play_df)
}

#' Whether a row read as both a rush and a pass is the pass
#'
#' sdv-py's `_pass_ruling` in `__add_rush_pass_flags`. Unreviewed (the ruling
#' is the whole text), the pass when its "pass complete / incomplete /
#' intercepted" comes before the run's text; reviewed, the pass when the
#' ruling that stood names a pass and no run, scramble or kneel. The ruling
#' drops a replay's account of the reversed call (`.QBR_REVIEW_TAIL_RE` /
#' `.QBR_REVIEW_NOTE_RE`, sdv-py's `_ruling_text()`).
#' @keywords internal
#' @noRd
.pbp_pass_ruling <- function(play_text) {
  ruling <- stringr::str_remove(play_text, .QBR_REVIEW_TAIL_RE)
  ruling <- stringr::str_remove(ruling, .QBR_REVIEW_NOTE_RE)
  pass_re <- stringr::regex("pass (?:complete|incomplete|intercepted)", ignore_case = TRUE)
  first_pass <- stringr::str_locate(play_text, pass_re)[, 1]
  first_run <- stringr::str_locate(play_text, .RUSH_FUMBLE_TEXT_RE)[, 1]
  reviewed <- stringr::str_detect(ruling, pass_re) &
    !stringr::str_detect(ruling, stringr::regex("\\b(?:rush(?:es|ed)?|runs?|scrambles?|kneels?)\\b",
                                                ignore_case = TRUE))
  ifelse(ruling == play_text, first_pass < first_run, reviewed) %in% TRUE
}

#' Whether a penalty or a replay took away the touchdown a row names
#'
#' sdv-py's `_touchdown_negated()`. The 2025+ feed writes the try after the touchdown's
#' clock, fouls included, so a marker there is the try's; a touchdown that did not stand
#' reads "TOUCHDOWN nullified by penalty, clock ...". Reading the text only up to that
#' clock gives sdv-py's answer (which also reads ESPN's `scoringPlay`) on all 45,635 rows
#' that name a touchdown in the 2014, 2016, 2018, 2020 and 2022-26 releases.
#' @return Logical, never `NA`.
#' @keywords internal
#' @noRd
.pbp_touchdown_negated <- function(play_text) {
  ruling <- .pbp_ruling_head(play_text, rep(TRUE, length(play_text)))
  whole <- .pbp_ruling_head(play_text, rep(FALSE, length(play_text)))
  names_td <- stringr::str_detect(whole, stringr::regex("touchdown|for a TD", ignore_case = TRUE))
  (stringr::str_detect(ruling, stringr::regex(.penalty_negated_text, ignore_case = TRUE)) |
     (play_text != whole & !names_td)) %in% TRUE
}

#' Whether the kick itself went out of bounds
#'
#' sdv-py's `_kick_went_out()`: not its returner stepping out ("return 12 yards to the
#' UL12, out of bounds"), and not a foul's name ("Blocking Out Of Bounds").
#' @return Logical, never `NA`.
#' @keywords internal
#' @noRd
.pbp_kick_went_out <- function(play_text) {
  ci <- function(p) stringr::regex(p, ignore_case = TRUE)
  text <- stringr::str_remove_all(play_text, ci("blocking out[- ]of[- ]bounds|return from out[- ]of[- ]bounds"))
  (stringr::str_detect(text, ci("out-of-bounds|out of bounds")) &
     !stringr::str_detect(text, ci("\\breturn\\w*\\b.*out[- ]of[- ]bounds"))) %in% TRUE
}

#' A field goal that was blocked or wiped out, whatever ESPN typed it
#'
#' sdv-py's `_fg_made()` and `_no_play_kick()`.
#' @return Logical, never `NA`.
#' @keywords internal
#' @noRd
.pbp_field_goal_undone <- function(play_text, no_play) {
  ruling <- .pbp_ruling_head(play_text, rep(FALSE, length(play_text)))
  has <- function(x, p) stringr::str_detect(x, stringr::regex(p, ignore_case = TRUE)) %in% TRUE
  has(ruling, "\\bfield goal\\b[^.]*\\bblocked\\b|\\bfg blocked\\b") |
    no_play %in% TRUE | has(play_text, .penalty_negated_text)
}

#' Credit a run or a catch to the spot of a foul, as ESPN's box does
#'
#' sdv-py's `_credit_to_spot_of_foul()`:
#'
#' * a 2025+ run whose text gives the credited yards in parentheses ("for 14 yards gain
#'   (7) ... PENALTY ARK Holding") takes them where ESPN's `statYardage` agrees (runs
#'   ESPN typed "Penalty" are `.pbp_penalty_run_yards()`'s);
#' * a 2021-24 run with an enforced offensive foul ended the play `yds_penalty` yards
#'   behind its spot, so it gained `start - end - yds_penalty`. ESPN's box credited the
#'   full gain before 2021. Needs ESPN's end spot and team;
#' * a 2025+ catch whose foul was enforced from another spot than the catch's end takes
#'   `statYardage`.
#' @param play_df Play frame after `.pbp_erase_no_play_snap()`, before the attribution
#'   stage signs `yds_penalty`.
#' @param season Season, read when the frame has no `season` column.
#' @return `play_df` with `yds_rushed` and `yds_receiving` credited.
#' @keywords internal
#' @noRd
.pbp_credit_to_spot_of_foul <- function(play_df, season = NULL) {
  if (!nrow(play_df)) return(play_df)
  text <- play_df$play_text
  yes <- function(x) x %in% c(1, TRUE)
  num <- function(x) suppressWarnings(as.numeric(x %||% NA_real_))
  stat <- num(play_df$yards_gained)
  yr <- if ("season" %in% names(play_df)) num(play_df$season) else rep_len(num(season), nrow(play_df))

  credited <- as.numeric(stringr::str_match(text, .CREDITED_RUSH_RE)[, 4])
  run <- yes(play_df$rush) & !(play_df$play_type %in% "Penalty")
  take <- (run & credited == stat) %in% TRUE
  play_df$yds_rushed[take] <- credited[take]

  if (all(c("end_yards_to_endzone", "plays_end_team_id", "plays_start_team_id") %in% names(play_df))) {
    foul <- num(play_df$yds_penalty)
    spot <- num(play_df$yards_to_goal) - num(play_df$end_yards_to_endzone) - foul
    by_spot <- (yes(play_df$rush) & is.na(credited) & yr >= 2021 & yr <= 2024 & foul < 0 &
      !yes(play_df$penalty_declined) & !yes(play_df$penalty_offset) & !yes(play_df$penalty_no_play) &
      play_df$plays_start_team_id == play_df$plays_end_team_id &
      !grepl("(?i)fumble|lateral|touchdown|safety|(?-i:\\bTD\\b)", text, perl = TRUE) &
      spot < play_df$yds_rushed & spot >= -10) %in% TRUE
    play_df$yds_rushed[by_spot] <- spot[by_spot]
  }

  # midfield is one spot whichever team's code spells it
  at <- function(re) sub("^\\D*50$", "50", stringr::str_match(text, re)[, 2])
  caught <- (yes(play_df$completion) & !yes(play_df$fumble_vec) & grepl("PENALTY", text, fixed = TRUE) &
    !grepl("NO PLAY", text, fixed = TRUE) &
    at("for -?\\d+ yards? to the (\\w+?\\d+)") != at("yards? from (\\w+?\\d+) to ") &
    stat <= play_df$yds_receiving) %in% TRUE
  play_df$yds_receiving[caught] <- stat[caught]
  play_df
}

#' A run ESPN typed "Penalty" because its foul was enforced
#'
#' sdv-py's `_PENALTY_TYPED_RUN_RE` arm: the 2025+ vendor text writes the run's
#' credited yards in parentheses ("A.Gray rush left for 59 yards gain (10) ...
#' PENALTY", 401762442), and ESPN's box counts the carry. Not a NO PLAY, nor a
#' pre-snap foul, whose snap did not count.
#' @keywords internal
#' @noRd
.pbp_penalty_typed_run <- function(play_type, play_text) {
  (play_type %in% "Penalty" &
    stringr::str_detect(play_text, .PENALTY_TYPED_RUN_RE) &
    !stringr::str_detect(play_text, "NO PLAY") &
    !stringr::str_detect(play_text, .PRE_SNAP_FOUL_RE)) %in% TRUE
}
.CREDITED_RUSH_RE <- "for (-?\\d+) yards?( gain| loss)? \\((-?\\d+)\\)"
.PENALTY_TYPED_RUN_RE <- paste0("\\brush (?:(?:left|right|middle) )?", .CREDITED_RUSH_RE)
.PRE_SNAP_FOUL_RE <- "(?i)PENALTY \\S+ (?:Offside|Encroachment|Neutral Zone|False Start|Delay of Game)"

#' The yards ESPN's box credits a run it typed "Penalty"
#'
#' The parenthetical, up to the spot of the foul ("for 59 yards gain (10)": 10),
#' unless it is no yardage at all ("for 0 yards (-94)", 401871066).
#' @keywords internal
#' @noRd
.pbp_penalty_run_yards <- function(play_type, play_text, rush, yds_rushed) {
  g <- stringr::str_match(play_text, .CREDITED_RUSH_RE)
  gain <- as.numeric(g[, 2]) * ifelse(g[, 3] %in% " loss", -1, 1)
  credited <- as.numeric(g[, 4])
  take <- (play_type %in% "Penalty" & rush %in% 1 & credited <= gain & credited >= -30) %in% TRUE
  ifelse(take, credited, yds_rushed)
}

#' A pick ESPN typed "Passing Touchdown"
#'
#' sdv-py's `__add_new_play_types`: a pick typed "Passing Touchdown" with no
#' completion in the text, nine in 2005 ("Richard Kovalcheck pass intercepted by
#' Eric Weddle at the AAL 24, returned for 24 yards for a TOUCHDOWN.",
#' 252450254161; "Reggie McNeal pass intercepted by Sergio Gilliam at the CCL
#' 19, returned for 38 yards to the TTJ 43.", 252460228083) and one in 2012
#' (322870189223). A touchdown pass whose try was picked ("... for a TD, (Kyle
#' Bolin intercepted )") names no interceptor and stays. Read on the ruling that
#' stood (`.QBR_REVIEW_TAIL_RE` / `.QBR_REVIEW_NOTE_RE`).
#' @keywords internal
#' @noRd
.pbp_pass_td_pick <- function(play_type, play_text) {
  ruling <- stringr::str_remove(play_text, .QBR_REVIEW_TAIL_RE)
  ruling <- stringr::str_remove(ruling, .QBR_REVIEW_NOTE_RE)
  (play_type %in% "Passing Touchdown" & !is.na(ruling) &
    stringr::str_detect(ruling, stringr::regex("\\bintercepted by\\b", ignore_case = TRUE)) &
    !stringr::str_detect(ruling, stringr::regex("\\bpass complete|(?:pass from|touchdown|\\btd\\b).*\\bintercepted by",
      ignore_case = TRUE
    ))) %in% TRUE
}

#' Whether the text says the ball was turned over and then scored
#'
#' sdv-py's `espn_text.returned_for_touchdown()`: the text after the first
#' interception or fumble names a touchdown ("touchdown" in any case, or "TD").
#' @keywords internal
#' @noRd
.pbp_returned_for_td <- function(play_text) {
  tail <- stringr::str_match(play_text, stringr::regex("\\b(?:intercept|fumbl)\\w*\\b(.*)$", ignore_case = TRUE))[, 2]
  (!is.na(tail) & (grepl("touchdown", tail, ignore.case = TRUE) | grepl("\\bTD\\b", tail, perl = TRUE))) %in% TRUE
}

# sdv-py's rush text on a fumble or safety type (`__add_rush_pass_flags`): the
# older "run for", ESPN's 2025+ "rush right for 6 yards gain" and the stats
# crews' "rush middle , fumble by". Case-sensitive on purpose.
.RUSH_FUMBLE_TEXT_RE <- "run for|\\brush (?:(?:left|right|middle) )?(?:for\\b|,)"

#' A completion on a Penalty-typed play that stood, or that ended in a safety
#'
#' sdv-py's `__add_play_category_flags`: such a play ("pass complete ... PENALTY
#' ... declined") is a pass, a completion, an attempt and a target. A row
#' flagged rush stays a rush, and a penalty that nullified the play
#' (`penalty_no_play`, from `penalty_detection()`) leaves it a Penalty row. So is
#' a catch downed in the passer's own end zone, typed "Safety".
#' @keywords internal
#' @noRd
.pbp_penalty_completion <- function(play_type, play_text, penalty_no_play, rush) {
  # a safety's text can also quote the call a review reversed
  own_text <- ifelse(play_type %in% "Safety", .pbp_ruling_head(play_text, rep(0, length(play_text))), play_text)
  play_type %in% c("Penalty", "Safety") & !is.na(play_text) &
    stringr::str_detect(own_text, stringr::regex("pass complete", ignore_case = TRUE)) &
    penalty_no_play %in% FALSE & rush %in% c(0, FALSE)
}

#' The text of a row's own play, for its NO PLAY ruling
#'
#' sdv-py's `_ruling_head()`: the text without a replay review's account of the
#' call it reversed (`.QBR_REVIEW_TAIL_RE` / `.QBR_REVIEW_NOTE_RE`, sdv-py's
#' `_REVIEW_TAIL_RE` / `_REVIEW_NOTE_RE`), and on a scoring row only up to the
#' touchdown's clock tail, after which the 2025+ feed appends the try.
#' @keywords internal
#' @noRd
.pbp_ruling_head <- function(play_text, scoring_play) {
  ruling <- stringr::str_remove(play_text, .QBR_REVIEW_TAIL_RE)
  ruling <- stringr::str_remove(ruling, .QBR_REVIEW_NOTE_RE)
  # PCRE's $ also matches before a final newline; Rust's does not, hence \z
  to_td <- sub("(touchdown, clock \\d{1,2}:\\d{2}).*\\z", "\\1", ruling, ignore.case = TRUE, perl = TRUE)
  ifelse(scoring_play %in% c(1, TRUE), to_td, ruling)
}

#' A snap ESPN ruled NO PLAY but typed as a play
#'
#' sdv-py's `_erase_no_play_snap()` mask: not typed "Penalty", and the play's
#' own ruling (`.pbp_ruling_head()`) says "no play". Reads `play_type` /
#' `type.text`, `play_text` / `text`, and ESPN's scoring flag
#' (`scoring_type_name` or `scoringPlay`, else R's `scoring_play`, else none).
#' @param df A play frame.
#' @return Logical, `nrow(df)` long, never `NA`.
#' @keywords internal
#' @noRd
.pbp_no_play_snap <- function(df) {
  n <- nrow(df)
  col <- function(...) {
    for (nm in c(...)) if (nm %in% names(df)) return(df[[nm]])
    NULL
  }
  ptype <- as.character(col("play_type", "type.text") %||% rep(NA_character_, n))
  text <- as.character(col("play_text", "text") %||% rep(NA_character_, n))
  # sdv-py reads ESPN's scoringPlay. The engine frame no longer carries it
  # (nor scoring_type_name) by the erase, so there R's scoring_play, derived
  # from the play type, stands in; a frame that does carry ESPN's is read first.
  scored <- if ("scoring_type_name" %in% names(df)) {
    !is.na(df$scoring_type_name)
  } else {
    toupper(as.character(col("scoringPlay", "scoring_play") %||% rep(FALSE, n))) %in% c("1", "TRUE")
  }
  ruling <- .pbp_ruling_head(text, scored)
  # an untyped row is not erased: sdv-py's `type.text != "Penalty"` is null there
  !is.na(ptype) & ptype != "Penalty" & !is.na(ruling) &
    grepl("\\bno play\\b", ruling, ignore.case = TRUE, perl = TRUE)
}

#' Erase a snap ESPN ruled NO PLAY but typed as a play
#'
#' sdv-py's `_erase_no_play_snap()`. ESPN types almost every NO PLAY snap
#' "Penalty", and those carry no rush or pass flags. The rest keep their play
#' type ("Pass Reception ... NO PLAY"), so a carry, a catch, a target or a sack
#' that was erased would count. They take the Penalty-typed convention: no rush,
#' pass, completion, attempt, target, sack or fumble, and no yards. Runs after
#' `.pbp_add_pass_direction_cols()`, as sdv-py reads `pass_depth` /
#' `pass_direction` before it erases the snap. The player names stay, as in
#' sdv-py's release; the scrimmage-play derivations leave the snap out
#' (`.qbr_scrimmage_play()`, `.pbp_add_attribution_cols()`).
#' @param play_df Play frame after `.pbp_add_pass_direction_cols()`.
#' @return `play_df` with those flags 0 and the yards `NA` on erased snaps.
#' @keywords internal
#' @noRd
.pbp_erase_no_play_snap <- function(play_df) {
  if (!nrow(play_df)) return(play_df)
  erased <- .pbp_no_play_snap(play_df)
  if (!any(erased)) return(play_df)
  flags <- c("rush", "pass", "completion", "pass_attempt", "target", "sack", "sack_vec", "fumble_vec")
  for (col in intersect(flags, names(play_df))) {
    x <- play_df[[col]]
    play_df[[col]][erased] <- if (is.logical(x)) FALSE else if (is.integer(x)) 0L else 0
  }
  # yards_after_catch too: sdv-py erases before it computes it, R after
  for (col in intersect(c("yds_rushed", "yds_receiving", "yds_sacked", "yards_after_catch"), names(play_df))) {
    play_df[[col]][erased] <- NA
  }
  play_df
}

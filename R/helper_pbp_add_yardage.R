#' @rdname helpers_pbp
#' @param play_df (*data.frame* required) Extracts yardage information from Play-by-Play data frame, as pulled from `cfbd_pbp_data()`
#' @details Cleans CFB (D-I) Drive-By-Drive Data to create yardage column. Requires the following columns be present:
#' \describe{
#'  \item{`play_text`}{.}
#'  \item{`play_type`}{.}
#'  \item{`rush`}{.}
#'  \item{`pass`}{.}
#'  \item{`int`}{.}
#'  \item{`int_td`}{.}
#'  \item{`kickoff_play`}{.}
#'  \item{`kickoff_tb`}{.}
#'  \item{`kickoff_downed`}{.}
#'  \item{`kickoff_fair_catch`}{.}
#'  \item{`fumble_vec`}{.}
#'  \item{`sack`}{.}
#'  \item{`punt`}{.}
#'  \item{`punt_tb`}{.}
#'  \item{`punt_downed`}{.}
#'  \item{`punt_fair_catch`}{.}
#'  \item{`punt_oob`}{.}
#'  \item{`punt_blocked`}{.}
#'  \item{`penalty_detail`}{.}
#' }
#' @return The original `play_df` with the following columns appended to it:
#' \describe{
#' \item{`yds_rushed`}{.}
#' \item{`yds_receiving`}{The receiver's yards, read from the text up to a lateral after the catch.}
#' \item{`yds_int_return`}{.}
#' \item{`yds_kickoff`}{.}
#' \item{`yds_kickoff_return`}{.}
#' \item{`yds_punted`}{.}
#' \item{`yds_fumble_return`}{.}
#' \item{`yds_sacked`}{.}
#' \item{`yds_penalty`}{.}
#' }
#' @keywords internal
#' @importFrom rlang .data
#' @importFrom dplyr mutate arrange case_when
#' @import stringr
#' @export
#'

add_yardage <- function(play_df, season = NULL) {
  # Kickoff return spots: touchback to the 25 and out of bounds to the 35 from
  # 2012; the 20 and the 40 through 2011.
  rules_2012 <- .kickoff_2012_rules(.kickoff_rule_season(season, play_df))
  tb_return <- if (rules_2012) 25 else 20
  oob_return <- if (rules_2012) 35 else 40
  play_df$yds_rushed <- NA_real_
  play_df$yds_receiving <- NA_real_
  play_df$yds_int_return <- NA_real_
  play_df$yds_kickoff <- NA_real_
  play_df$yds_kickoff_return <- NA_real_
  play_df$yds_punted <- NA_real_
  play_df$yds_fumble_return <- NA_real_
  play_df$yds_sacked <- NA_real_
  # penalty_detection() reads the foul's yards from the text, as sdv-py does;
  # resetting them here left only the statYardage fallbacks below
  if (!"yds_penalty" %in% names(play_df)) play_df$yds_penalty <- NA_real_

  if (!("cleaned_text" %in% colnames(play_df))) {
    play_df <- play_df |>
      clean_play_text()
  }
  # A completion's text up to a lateral that follows the catch: the lateral's
  # or "lat. to" yards ("... for 12 yards to the UTEP37 lateral to #6 K.Odom for 3 yards
  # loss") are the ball carrier's, not the receiver's (sdv-py's _catch_text)
  play_df$.catch_text <- play_df$cleaned_text
  has_lateral <- grepl("lat", play_df$cleaned_text, ignore.case = TRUE)
  play_df$.catch_text[has_lateral] <- sub(.LATERAL_AFTER_CATCH_RE, "\\1",
                                          play_df$cleaned_text[has_lateral], perl = TRUE)

  play_df <- play_df |>
    dplyr::mutate(
      yds_rushed = dplyr::case_when(
        .data$rush == 1 & stringr::str_detect(.data$cleaned_text, regex("run for no gain", ignore_case = TRUE)) ~ 0,
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("run for a loss of", ignore_case = TRUE)) ~
        -1 * as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= run for a loss of)[^,]+"), "\\d+"
        )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("run for \\d+ y.*ds? loss", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= run for)[^,]+"), "\\d+"
          )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("run for", ignore_case = TRUE)) ~
        as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= run for)[^,]+"), "\\d+"
        )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("yd run", ignore_case = TRUE)) ~
        as.numeric(
          stringr::str_remove(
            stringr::str_extract(.data$cleaned_text, regex("\\d{0,2} yd run", ignore_case = TRUE)),
            regex("yd run", ignore_case = TRUE)
          )
        ),

        # same regexes with rush instead
        .data$rush == 1 & stringr::str_detect(.data$cleaned_text, regex("rush for no gain", ignore_case = TRUE)) ~ 0,
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("rush for a loss of", ignore_case = TRUE)) ~
        -1 * as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= rush for a loss of)[^,]+"), "\\d+"
        )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("rush for \\d+ y.*ds? loss", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= rush for)[^,]+"), "\\d+"
          )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("rush for", ignore_case = TRUE)) ~
        as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$cleaned_text, "(?<= rush for)[^,]+"), "\\d+"
        )),
        .data$rush == 1 &
          stringr::str_detect(.data$cleaned_text, regex("yd rush", ignore_case = TRUE)) ~
        as.numeric(
          stringr::str_remove(
            stringr::str_extract(.data$cleaned_text, regex("\\d{0,2} yd rush", ignore_case = TRUE)),
            regex("yd rush", ignore_case = TRUE)
          )
        ),
        TRUE ~ NA_real_
      ),
      yds_receiving = dplyr::case_when(
        .data$pass == 1 & stringr::str_detect(.data$.catch_text, regex("pass complete to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex("for no gain", ignore_case = TRUE)) ~ 0,
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass complete to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex("for a loss of", ignore_case = TRUE)) ~
        -1 * as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for a loss of)[^,]+"), "\\d+"
        )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex("for a loss of", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for a loss of)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass complete to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex(" for \\d+ y\\w*ds? loss", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass complete to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex(" for \\d+ y\\w*ds?", ignore_case = TRUE)) ~
        as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
        )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass to", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex(" for \\d+ y\\w*ds?", ignore_case = TRUE)) ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("Yd pass", ignore_case = TRUE)) ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(\\d+)\\s+Yd\\s+pass"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass complete to", ignore_case = TRUE)) ~
          yards_gained, # 2024 has games that don't have yards in the PBP text but do have them in the yards_gained field.

        # 2025 has some plays list "PASSER pass" at the very end of the play_text
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass \\(\\w", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex("^to ", ignore_case = FALSE)) ~ as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("pass$", ignore_case = TRUE)) &
          stringr::str_detect(.data$.catch_text, regex("^to ", ignore_case = FALSE)) ~ as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
          )),
        # 2025 has some plays that have yards in the PBP but no listed passer. the format is the same though
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("^to ", ignore_case = FALSE)) ~ as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("^to ", ignore_case = FALSE)) &
          stringr::str_detect(.data$.catch_text, regex("for a loss of", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$.catch_text, "(?<=[\\s,]for a loss of)[^,]+"), "\\d+"
          )),
        .data$pass == 1 &
          stringr::str_detect(.data$.catch_text, regex("^to ", ignore_case = FALSE)) &
          stringr::str_detect(.data$.catch_text, regex("for no gain", ignore_case = TRUE)) ~ 0,
        TRUE ~ NA_real_
      )
    )
  suppressWarnings(
    play_df <- play_df |>
      dplyr::mutate(
        yds_int_return = dplyr::case_when(
          .data$pass == 1 & .data$int_td == 1 & stringr::str_detect(.data$play_text, regex("Yd Interception Return", ignore_case = TRUE)) ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$play_text, regex("(.+)Yd Interception Return", ignore_case = TRUE)), "\\d+"
          )),
          .data$pass == 1 & .data$int == 1 & stringr::str_detect(.data$play_text, regex("for no gain", ignore_case = TRUE)) ~ 0,
          .data$pass == 1 & .data$int == 1 & stringr::str_detect(.data$play_text, regex("for a loss of", ignore_case = TRUE)) ~
          -1 * as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$play_text, "(?<= for a loss of)[^,]+"), "\\d+"
          )),
          .data$pass == 1 & .data$int == 1 & stringr::str_detect(.data$play_text, regex("for a TD", ignore_case = TRUE)) ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$play_text, "(?<= return for)[^,]+"), "\\d+"
          )),
          .data$pass == 1 & .data$int == 1 & stringr::str_detect(.data$play_text, regex("for a TD", ignore_case = TRUE)) ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(.data$play_text, "(?<= for)[^,]+"), "\\d+"
          )),
          .data$pass == 1 & .data$int == 1 ~
          as.numeric(stringr::str_extract(
            stringi::stri_extract_first_regex(str_remove(.data$play_text, regex("for a 1st", ignore_case = TRUE)), "(?<= for)[^,]+"), "\\d+"
          )),
          TRUE ~ NA_real_
        )
      )
  )

  play_df <- play_df |>
    dplyr::mutate(
      yds_kickoff = NA_real_,
      yds_kickoff = ifelse(.data$kickoff_play == 1, as.numeric(stringr::str_extract(
        stringi::stri_extract_first_regex(.data$play_text, "(?<=kickoff for)[^,]+"), "\\d+"
      )), .data$yds_kickoff),
      yds_kickoff_return = NA_real_,
      yds_kickoff_return = dplyr::case_when(
        .data$kickoff_play == 1 & .data$kickoff_tb == 1 ~ tb_return,
        .data$kickoff_play == 1 & .data$fumble_vec == 0 &
          stringr::str_detect(.data$play_text, regex("for no gain|fair catch|fair caught", ignore_case = TRUE)) ~ 0,
        .data$kickoff_play == 1 & .data$fumble_vec == 0 &
          stringr::str_detect(.data$play_text, regex("out-of-bounds|out of bounds", ignore_case = TRUE)) ~ oob_return,
        (.data$kickoff_downed == 1 | .data$kickoff_fair_catch == 1) ~ 0,
        .data$kickoff_play == 1 ~ as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$play_text, "(?<= return for)[^,]+"), "\\d+"
        )),
        TRUE ~ NA_real_
      ),
      yds_punted = NA_real_,
      yds_punted = case_when(
        .data$punt == 1 & .data$punt_blocked == 1 ~ 0,
        .data$punt == 1 ~ .punt_yards(.data$play_text),
        TRUE ~ .data$yds_punted
      ),
      yds_punt_return = dplyr::case_when(
        .data$punt == 1 & .data$punt_tb == 1 ~ 20,
        .data$punt == 1 & stringr::str_detect(
          .data$play_text,
          regex("for no gain|fair catch|fair caught|out-of-bounds|out of bounds", ignore_case = TRUE)
        ) ~ 0,
        (.data$punt_downed == 1 | .data$punt_oob == 1 | .data$punt_fair_catch == 1) ~ 0,
        .data$punt == 1 & .data$punt_blocked == 0 ~ as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$play_text, "(?<= returns for)[^,]+"), "\\d+"
        )),
        .data$punt == 1 & .data$punt_blocked == 1 ~ as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$play_text, "(?<= return for)[^,]+"), "\\d+"
        )),
        TRUE ~ NA_real_
      ),
      yds_fumble_return = dplyr::case_when(
        .data$fumble_vec == 1 & .data$kickoff_play != 1 ~ as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$play_text, "(?<= return for)[^,]+"), "\\d+"
        )),
        TRUE ~ NA_real_
      ),
      yds_sacked = dplyr::case_when(
        .data$sack == 1 ~ -1 * as.numeric(stringr::str_extract(
          stringi::stri_extract_first_regex(.data$play_text, "(?<= sacked)[^,]+"), "\\d+"
        )),
        TRUE ~ NA_real_
      )
    )
  # A declined / offsetting foul moves no yards unless the text then enforces
  # another, as sdv-py reads it. The old test read penalty_detail labels
  # ("Penalty Offset" is never written: it is "Off-Setting"), and zeroed every
  # declined foul, enforced or not.
  on <- function(x) if (is.null(x)) rep(FALSE, nrow(play_df)) else x %in% c(TRUE, 1)
  not_enforced <- on(play_df$penalty_declined) | on(play_df$penalty_offset)
  not_enforced[not_enforced] <- !.pbp_penalty_enforced(play_df$play_text[not_enforced])
  suppressWarnings(
    play_df <- play_df |>
      dplyr::mutate(
        yds_penalty = as.numeric(dplyr::case_when(
          not_enforced ~ 0,
          !is.na(.data$yds_penalty) ~ as.numeric(.data$yds_penalty),
          !is.na(.data$penalty_detail) & is.na(.data$yds_penalty) & .data$rush == 1 ~
            as.numeric(.data$yards_gained) - as.numeric(.data$yds_rushed),
          !is.na(.data$penalty_detail) & is.na(.data$yds_penalty) & .data$int == 1 ~ as.numeric(.data$yards_gained) - as.numeric(.data$yds_int_return),
          !is.na(.data$penalty_detail) & is.na(.data$yds_penalty) & .data$pass == 1 & .data$sack == 0 &
            .data$play_type != "Pass Incompletion" ~ as.numeric(.data$yards_gained) - as.numeric(.data$yds_receiving),
          !is.na(.data$penalty_detail) & is.na(.data$yds_penalty) & .data$pass == 1 & .data$sack == 0 &
            .data$play_type == "Pass Incompletion" ~ as.numeric(.data$yards_gained),
          !is.na(.data$penalty_detail) & is.na(.data$yds_penalty) & .data$pass == 1 & .data$sack == 1 ~
          as.numeric(.data$yards_gained) - as.numeric(.data$yds_sacked),
          .data$play_type == "Penalty" ~ as.numeric(.data$yards_gained)
        ))
      )
  )
  play_df$.catch_text <- NULL
  return(play_df)
}

# A completion's text up to a lateral that follows the catch (group 1), as
# sdv-py's `_LATERAL_AFTER_CATCH_RE`. PCRE here, Rust regex there: no
# lookaround, and (*UCP) makes PCRE's \b Unicode-aware as Rust's is. ESPN
# also writes "lat. to" (2014+).
.LATERAL_AFTER_CATCH_RE <- "(*UCP)(?is)(complete\\b.*?)\\s*,?\\s*\\b(?:lateral(?:s|l?ed)?\\b|lat\\.).*"

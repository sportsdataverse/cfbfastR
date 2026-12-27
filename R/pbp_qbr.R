#' QBR from a modeled play-by-play frame
#'
#' @description Port of the bundled `qbr_model` surface by way of
#'   `sportsdataverse-py`'s `CFBPlayProcess.__process_qbr()`. Unlike the other
#'   bundle artifacts this one does not score a play: its features are per-QB
#'   per-game weighted aggregates, so it emits a different table than the
#'   play-by-play frame it is given.
#'
#' @keywords internal
#' @noRd
NULL

#' QBR model feature contract
#'
#' Uses the ONE-HOT rule era ([.cfb_era_onehot()], cuts 2006/2013/2020) -- the
#' same encoding the fourth-down and field-goal models take, not the ordinal era
#' the xpass and two-point models take.
#'
#' @keywords internal
#' @noRd
.QBR_FEATURES <- c("qbr_epa", "sack_epa", "pass_epa", "rush_epa", "pen_epa",
                   "spread", "era0", "era1", "era2", "era3")

#' Lazily load the bundled QBR model
#' @keywords internal
#' @noRd
.cfb_qbr_model <- function() {
  if (!is.null(.cfb_model_env$qbr_model)) return(.cfb_model_env$qbr_model)
  if (isTRUE(.cfb_model_env$unavailable[["qbr_model"]])) return(NULL)
  fail <- function() {
    .cfb_model_env$unavailable[["qbr_model"]] <- TRUE
    NULL
  }
  if (!.has_xgboost()) return(fail())
  f <- .cfb_model_file("qbr_model.ubj")
  if (is.null(f)) return(fail())
  b <- try(xgboost::xgb.load(f), silent = TRUE)
  if (inherits(b, "try-error") || is.null(b)) return(fail())
  .cfb_model_env$qbr_model <- b
  b
}

#' Leverage weight for a play
#'
#' QBR discounts garbage time. A play taken with the game already decided counts
#' 0.6, one taken while it is nearly decided counts 0.9, and everything in the
#' competitive middle counts fully.
#'
#' The bands are asymmetric at their edges by construction, not by oversight:
#' `home_wp_before` of exactly 0.9 falls through to 1 because the low band is
#' half-open (`>= 0.8` and `< 0.9`) and the high band is strict (`> 0.9`). That
#' is the reference implementation's own boundary and is reproduced here so the
#' aggregates agree play for play.
#'
#' @keywords internal
#' @noRd
.qbr_weight <- function(home_wp_before) {
  wp <- suppressWarnings(as.numeric(home_wp_before))
  w <- rep(1, length(wp))
  w[!is.na(wp) & wp >= 0.1 & wp < 0.2] <- 0.9
  w[!is.na(wp) & wp >= 0.8 & wp < 0.9] <- 0.9
  w[!is.na(wp) & wp < 0.1] <- 0.6
  w[!is.na(wp) & wp > 0.9] <- 0.6
  w
}

#' Clipped EPA the QBR aggregates are built from
#'
#' A single catastrophic play should not swamp a quarterback's game, so EPA is
#' floored at -5, and a fumble is charged a flat -3.5 regardless of what the
#' play's EPA came out to.
#'
#' @keywords internal
#' @noRd
.qbr_epa <- function(df) {
  epa <- suppressWarnings(as.numeric(df$EPA))
  fumble <- .qbr_flag(df, "fumble_vec")
  ifelse(!is.na(epa) & epa < -5, -5,
         ifelse(fumble, -3.5, epa))
}

#' Read a play-by-play flag as logical, absent column included
#' @keywords internal
#' @noRd
.qbr_flag <- function(df, nm) {
  if (!nm %in% names(df)) return(rep(FALSE, nrow(df)))
  v <- df[[nm]]
  if (is.logical(v)) return(!is.na(v) & v)
  suppressWarnings(as.numeric(v)) %in% 1
}

#' Weighted mean that reports "no plays" rather than inventing a zero
#'
#' A quarterback who was never sacked has no sack EPA. Returning `NA` is not a
#' gap to be filled: it is what the training frame carried for that cell (the
#' reference implementation's 0/0 produces `NaN`, which its null-fill does not
#' touch), and `xgboost` routes it down its own missing-value branch. Filling it
#' with 0 would instead assert that the quarterback was sacked for exactly zero
#' expected points.
#'
#' @keywords internal
#' @noRd
.qbr_weighted_mean <- function(x, w) {
  keep <- !is.na(x) & !is.na(w)
  denom <- sum(w[keep])
  if (!length(denom) || denom == 0) return(NA_real_)
  sum(x[keep] * w[keep]) / denom
}

#' Calculate QBR for each quarterback in a modeled play-by-play frame
#'
#' @description Aggregates a modeled play-by-play frame into the per-quarterback,
#' per-game weighted EPA components the bundled `qbr_model` takes, and scores it.
#'
#' The five EPA components are leverage-weighted means over the scrimmage plays
#' a quarterback was involved in, as sportsdataverse-py defines them: no
#' kickoff, punt or field-goal attempt, no kneel-down, and no timeout, extra
#' point, two-point try or play typed "Penalty". Over those: every play
#' (`qbr_epa`), non-fumble sacks
#' (`sack_epa`), passes (`pass_epa`), rushes (`rush_epa`) and penalties
#' (`pen_epa`). The weight discounts garbage time: a play taken with the game
#' already decided (`home_wp_before` below 0.1 or above 0.9) counts 0.6, one
#' taken while it is nearly decided (0.1 to 0.2, or 0.8 to 0.9) counts 0.9, and
#' everything in the competitive middle counts fully. The EPA feeding them is
#' clipped at -5, with a flat -3.5 charged for a fumble.
#'
#' Only players who actually threw a pass are included; a running back's carries
#' are aggregated into the quarterback's line only when that player also attempted
#' a pass in the game. Throws whose text names no passer are rated together as
#' `"TEAM"`, as sportsdataverse-py does.
#'
#' @param play_df A modeled play-by-play data frame, as returned by
#'   [cfbd_pbp_data()] or [espn_cfb_pbp()]. Must carry `EPA`, `home_wp_before`,
#'   the `pass` / `rush` / `sack_vec` / `fumble_vec` / `penalty_flag` play flags,
#'   `passer_player_name` / `rusher_player_name` and `pos_team`. Unless it
#'   carries a `scrimmage_play` flag, `play_type`, `play_text`,
#'   `kickoff_play`, `punt` and `adj_TimeSecsRem` pick out the scrimmage plays;
#'   a frame with none of them counts every play. `spread` and
#'   `home` are additionally needed for the `spread` feature, which only models
#'   trained before the 2026-09 xQBR retrain take.
#' @param qbr_model Optional pre-loaded `xgb.Booster`. Defaults to the bundled
#'   `qbr_model.ubj` from the shared `cfb_model_artifacts` release.
#' @param season Optional season, used for the one-hot rule era when the frame
#'   carries no `season` column.
#'
#' @return A data frame, one row per quarterback per game, with:
#'
#'    |col_name     |types     |description |
#'    |:------------|:---------|:-----------|
#'    |game_id      |character |Game id. |
#'    |pos_team     |character |The quarterback's team. |
#'    |athlete_name |character |Quarterback name, or `TEAM` for throws whose text names no passer. |
#'    |plays        |integer   |Scrimmage plays averaged over. |
#'    |qbr_epa      |double    |Weighted mean clipped EPA over all of those plays. |
#'    |sack_epa     |double    |Weighted mean clipped EPA on sacks without a fumble. |
#'    |pass_epa     |double    |Weighted mean clipped EPA on passes. |
#'    |rush_epa     |double    |Weighted mean clipped EPA on rushes. |
#'    |pen_epa      |double    |Weighted mean clipped EPA on plays with a penalty. |
#'    |spread       |double    |Pre-game point spread from the quarterback's team's side; positive when favored. |
#'    |era0         |double    |1 for seasons through 2006, else 0. |
#'    |era1         |double    |1 for seasons 2007 to 2013, else 0. |
#'    |era2         |double    |1 for seasons 2014 to 2020, else 0. |
#'    |era3         |double    |1 for seasons from 2021, else 0. |
#'    |exp_qbr      |double    |Expected QBR on ESPN's 0 to 100 scale, from the bundled model. |
#'
#'   A component with no qualifying plays is `NA` rather than 0 -- that is the
#'   missing-value branch the model was trained against. `exp_qbr` is `NA` when
#'   the bundled model or `xgboost` is unavailable; probabilities and ratings are
#'   never fabricated. A frame with no identifiable quarterbacks returns a
#'   zero-row frame carrying this schema.
#'
#' @examples
#' \donttest{
#'   try({
#'     pbp <- cfbfastR::cfbd_pbp_data(2021, week = 6, team = "Texas", epa_wpa = TRUE)
#'     create_qbr(pbp)
#'   })
#' }
#'
#' @export
create_qbr <- function(play_df, qbr_model = NULL, season = NULL) {
  empty <- data.frame(
    game_id = character(), pos_team = character(), athlete_name = character(),
    plays = integer(), qbr_epa = double(), sack_epa = double(),
    pass_epa = double(), rush_epa = double(), pen_epa = double(),
    spread = double(), era0 = double(), era1 = double(), era2 = double(),
    era3 = double(), exp_qbr = double(), stringsAsFactors = FALSE
  ) |>
    janitor::clean_names() |>
    make_cfbfastR_data("QBR data", Sys.time())
  if (!is.data.frame(play_df) || !nrow(play_df)) return(empty)
  if (!all(c("EPA", "passer_player_name") %in% names(play_df))) {
    cli::cli_abort(c(
      "{.arg play_df} does not look like a modeled play-by-play frame.",
      x = "It is missing {.field EPA} and/or {.field passer_player_name}.",
      i = "Pass the output of {.fn cfbd_pbp_data} or {.fn espn_cfb_pbp} with EPA/WPA enabled."
    ))
  }

  passer <- as.character(play_df$passer_player_name)
  rusher <- if ("rusher_player_name" %in% names(play_df)) {
    as.character(play_df$rusher_player_name)
  } else {
    rep(NA_character_, nrow(play_df))
  }
  is_pass <- .qbr_flag(play_df, "pass")
  is_rush <- .qbr_flag(play_df, "rush")

  # Only quarterbacks, decided PER GAME AND TEAM rather than by name across the
  # whole frame. A name-only set lets a quarterback who threw in one game but
  # only carried in another produce a QBR row for that second game with no pass
  # attempt in it, and merges two same-named players on different teams.
  gkey <- .qbr_game_key(play_df)
  pos <- as.character(play_df$pos_team)
  scrimmage <- .qbr_scrimmage_play(play_df)
  # A quarterback is someone who threw a pass on a scrimmage play: a passer seen
  # only on a two-point try is not one, as in sdv-py's passer box.
  eligible <- unique(
    paste(gkey, pos, passer, sep = "\r")[is_pass & scrimmage & !is.na(passer)]
  )
  if (!length(eligible)) return(empty)

  athlete <- ifelse(!is.na(passer), passer, rusher)
  # The plays averaged over are sdv-py's scrimmage plays, not pass-or-rush: a
  # kneel, a two-point try or a play ESPN types "Penalty" is out even when it is
  # flagged a rush or a pass, and a snap that is neither (a scramble typed as a
  # fumble recovery, say) is in.
  keep <- !is.na(athlete) & scrimmage &
    paste(gkey, pos, athlete, sep = "\r") %in% eligible
  if (!any(keep)) return(empty)

  epa <- .qbr_epa(play_df)
  weight <- .qbr_weight(if ("home_wp_before" %in% names(play_df)) {
    play_df$home_wp_before
  } else {
    rep(NA_real_, nrow(play_df))
  })
  # A sack that ends in a fumble is already charged the flat fumble penalty; it
  # is not additionally counted as a sack.
  non_fumble_sack <- .qbr_flag(play_df, "sack_vec") & !.qbr_flag(play_df, "fumble_vec")
  is_pen <- .qbr_flag(play_df, "penalty_flag")

  spread <- .wp_pos_team_spread(play_df)
  if (is.null(spread)) spread <- rep(NA_real_, nrow(play_df))
  seasons <- if ("season" %in% names(play_df)) {
    suppressWarnings(as.numeric(as.character(play_df$season)))
  } else {
    rep(suppressWarnings(as.numeric(season))[1] %||% NA_real_, nrow(play_df))
  }
  game_id <- if ("game_id" %in% names(play_df)) {
    as.character(play_df$game_id)
  } else {
    rep(NA_character_, nrow(play_df))
  }

  dat <- data.frame(
    game_id = game_id[keep],
    gkey = gkey[keep],
    pos_team = as.character(play_df$pos_team)[keep],
    athlete_name = athlete[keep],
    epa = epa[keep],
    weight = weight[keep],
    is_pass = is_pass[keep],
    is_rush = is_rush[keep],
    is_sack = non_fumble_sack[keep],
    is_pen = is_pen[keep],
    spread = spread[keep],
    season = seasons[keep],
    stringsAsFactors = FALSE
  )
  # Group on the sentinel-backed key, never on `game_id` itself: `split()` drops
  # every row whose factor level is NA, so a frame with no game id split into
  # nothing, `rbind` returned NULL, and the documented one-game fallback died on
  # the next line instead of returning a table.
  grp <- interaction(dat$gkey, dat$pos_team, dat$athlete_name,
                     drop = TRUE, sep = "\r")
  split_rows <- split(seq_len(nrow(dat)), grp)

  out <- do.call(rbind, lapply(split_rows, function(i) {
    d <- dat[i, , drop = FALSE]
    masked <- function(flag) .qbr_weighted_mean(ifelse(flag, d$epa, NA_real_),
                                                ifelse(flag, d$weight, NA_real_))
    data.frame(
      game_id = d$game_id[1], gkey = d$gkey[1], pos_team = d$pos_team[1],
      athlete_name = d$athlete_name[1], plays = nrow(d),
      qbr_epa = .qbr_weighted_mean(d$epa, d$weight),
      sack_epa = masked(d$is_sack),
      pass_epa = masked(d$is_pass),
      rush_epa = masked(d$is_rush),
      pen_epa = masked(d$is_pen),
      spread = d$spread[1],
      season = suppressWarnings(max(d$season, na.rm = TRUE)),
      stringsAsFactors = FALSE
    )
  }))
  rownames(out) <- NULL
  out$season[!is.finite(out$season)] <- NA_real_
  out <- cbind(out[, setdiff(names(out), "season")],
               .cfb_era_onehot(out$season, nrow(out)))
  out$exp_qbr <- .qbr_predict(out, qbr_model = qbr_model)
  # Order on the sentinel key so an absent game_id does not sort to the end.
  out <- out[order(out$gkey, out$pos_team, -out$plays), names(empty)]
  out |>
    janitor::clean_names() |>
    make_cfbfastR_data("QBR data", Sys.time())
}

#' Grouping key that survives an absent `game_id`
#'
#' A frame with no `game_id` is treated as ONE game rather than silently pooling
#' across games -- the aggregates are per-QB-per-GAME, and merging two games into
#' one row is a wrong number, not a missing one. The sentinel exists because
#' `split()` DROPS rows whose grouping level is `NA` rather than grouping them,
#' so keying on `game_id` directly turned that documented fallback into an
#' error. `game_id` itself stays `NA` in the returned table.
#'
#' @keywords internal
#' @noRd
.qbr_game_key <- function(df) {
  if (!"game_id" %in% names(df)) return(rep("<single-game>", nrow(df)))
  g <- as.character(df$game_id)
  ifelse(is.na(g), "<single-game>", g)
}

#' Play types that are never scrimmage plays
#'
#' sdv-py's list, plus the CFBD spellings of its two-point types: cfbfastR's
#' own play-by-play files a two-point try as "Two Point Pass" / "Two Point Rush"
#' (and "2pt Conversion" before it relabels one), not ESPN's hyphenated form.
#'
#' @keywords internal
#' @noRd
.QBR_NON_SCRIMMAGE_TYPES <- c(
  "Timeout", "Extra Point Good", "Extra Point Missed",
  "Two-Point Pass", "Two-Point Rush", "Penalty",
  "Two Point Pass", "Two Point Rush", "2pt Conversion"
)

#' A replay review's account of the call it reversed
#'
#' sdv-py's `_REVIEW_TAIL_RE` / `_REVIEW_NOTE_RE`: the "(Original Play: ...)"
#' or "The previous play is under review ..." tail, and the "originally ruled"
#' note. Kneel detection reads the text without them, so a rush that stood is
#' not a kneel because the reversed call was one.
#'
#' @keywords internal
#' @noRd
.QBR_REVIEW_TAIL_RE <- stringr::regex(
  "\\s*(?:The previous play is under|\\(\\s*(?:original|overturned) play\\s*:).*$",
  ignore_case = TRUE
)
.QBR_REVIEW_NOTE_RE <- stringr::regex(
  paste0("\\s*\\(?\\s*(?:originally ruled|initially ruled|",
         "ruled [a-z0-9 ]{1,25} on (?:the )?field|ruling on (?:the )?field of).*$"),
  ignore_case = TRUE
)

#' Scrimmage plays, as sportsdataverse-py defines them
#'
#' A play is a scrimmage play when it is not special teams (a kickoff, punt or
#' field-goal attempt), not a kneel-down, and not a timeout, extra point,
#' two-point try or a play typed "Penalty", nor a snap ESPN ruled NO PLAY
#' (`.pbp_no_play_snap()`, which sdv-py's `_erase_no_play_snap` clears). This is sdv-py's `scrimmage_play`
#' (`CFBPlayProcess`), which its QBR averages over. A frame that already carries
#' `scrimmage_play` (or `sp` / `kneel_down`) is read as is; otherwise each is
#' derived from the play type and text the way sdv-py derives it.
#'
#' @keywords internal
#' @noRd
.qbr_scrimmage_play <- function(df) {
  if ("scrimmage_play" %in% names(df)) return(.qbr_flag(df, "scrimmage_play"))
  n <- nrow(df)
  col <- function(...) {
    for (nm in c(...)) if (nm %in% names(df)) return(as.character(df[[nm]]))
    rep(NA_character_, n)
  }
  ptype <- col("play_type", "type.text")
  text <- col("play_text", "text")
  in_types <- function(v) !is.na(ptype) & ptype %in% v
  tt <- .pbp_play_types()

  sp <- if ("sp" %in% names(df)) {
    .qbr_flag(df, "sp")
  } else {
    kick <- if ("kickoff_play" %in% names(df)) .qbr_flag(df, "kickoff_play") else in_types(tt$kickoff)
    punt <- if ("punt" %in% names(df)) .qbr_flag(df, "punt") else in_types(tt$punt)
    fg <- if ("fg_attempt" %in% names(df)) {
      .qbr_flag(df, "fg_attempt")
    } else {
      fg_rx <- stringr::regex("Field Goal", ignore_case = TRUE)
      (!is.na(ptype) & stringr::str_detect(ptype, fg_rx)) |
        (!is.na(text) & stringr::str_detect(text, fg_rx))
    }
    kick | punt | fg
  }
  admin <- in_types(.QBR_NON_SCRIMMAGE_TYPES)
  # sdv-py's `type.text.is_in([...]) == False` is null on an untyped play, and
  # a null condition falls to `otherwise(False)`: an untyped play is not a
  # scrimmage play. Only its kneel guard (`when(is_in)`) lets it through, which
  # `admin` above keeps. A frame with no type column at all has nothing to read.
  untyped <- if (any(c("play_type", "type.text") %in% names(df))) {
    is.na(ptype)
  } else {
    rep(FALSE, n)
  }

  kneel <- if ("kneel_down" %in% names(df)) {
    .qbr_flag(df, "kneel_down")
  } else {
    adj <- suppressWarnings(as.numeric(col("adj_TimeSecsRem", "start.adj_TimeSecsRem")))
    # sdv-py reads the ruling that stood, formation-stripped: a replay
    # review's account of the call it reversed ("(Original Play: J. Sayin
    # takes a knee)", "originally ruled ...") goes first, then the leading
    # clock, the No-Huddle / Shotgun tags and the depth / direction words.
    clean <- text |>
      stringr::str_remove(.QBR_REVIEW_TAIL_RE) |>
      stringr::str_remove(.QBR_REVIEW_NOTE_RE) |>
      stringr::str_remove("^\\(\\d{1,2}:\\d{2}\\)\\s*") |>
      stringr::str_replace_all(stringr::regex("\\s*No Huddle-Shotgun\\s+", ignore_case = TRUE), " ") |>
      stringr::str_replace_all(stringr::regex("No Huddle-", ignore_case = TRUE), "") |>
      stringr::str_replace_all(stringr::regex("\\s*Shotgun\\s+", ignore_case = TRUE), " ") |>
      stringr::str_replace_all(stringr::regex(" (short|deep) ", ignore_case = TRUE), " ") |>
      stringr::str_replace_all(stringr::regex(" (left|middle|right) ", ignore_case = TRUE), " ") |>
      stringr::str_squish()
    said <- !is.na(clean) & stringr::str_detect(
      clean, stringr::regex("kneel|takes a knee", ignore_case = TRUE)
    )
    # An anonymous TEAM loss of one or two yards in the last minute of either
    # half: the kneel ESPN files without the word.
    late <- !is.na(adj) & ((adj >= 1800 & adj <= 1860) | (adj >= 0 & adj <= 60))
    team_loss <- !is.na(clean) & stringr::str_detect(
      clean, stringr::regex("^team run for a loss of (1 yard|2 yards)", ignore_case = TRUE)
    )
    !sp & !admin & !.qbr_flag(df, "pass") & (said | (late & team_loss))
  }
  # a snap ruled NO PLAY is no scrimmage play, as sdv-py's _erase_no_play_snap
  !sp & !kneel & !admin & !untyped & !.pbp_no_play_snap(df)
}

#' Score the bundled QBR model on an aggregate frame
#'
#' @return Numeric, `nrow(agg)` long; all `NA` when the model is unavailable or
#'   the era could not be determined.
#' @keywords internal
#' @noRd
.qbr_predict <- function(agg, qbr_model = NULL) {
  n <- nrow(agg)
  if (!n) return(numeric(0))
  model <- if (is.null(qbr_model)) .cfb_qbr_model() else qbr_model
  # Anything that is not a booster -- an unavailable bundle, or a caller passing
  # the wrong object -- yields NA ratings rather than a partly-scored table.
  if (!inherits(model, "xgb.Booster") || !.has_xgboost()) return(rep(NA_real_, n))
  # Score the columns the booster itself declares, so a retrain that changes the
  # contract (the 2026-09 xQBR dropped `spread`) still scores instead of the
  # predict() below failing into an all-NA column.
  feats <- .booster_feature_names(model)
  if (!length(feats)) feats <- .QBR_FEATURES
  missing <- setdiff(feats, names(agg))
  if (length(missing)) {
    cli::cli_warn(c(
      "The QBR model expects feature{?s} {.val {missing}}, which {.fn create_qbr} does not build.",
      "i" = "{.field exp_qbr} is {.code NA}; update cfbfastR to match the bundled model."
    ))
    return(rep(NA_real_, n))
  }
  x <- as.matrix(agg[, feats, drop = FALSE])
  storage.mode(x) <- "double"
  colnames(x) <- feats
  p <- try(as.numeric(stats::predict(model, x)), silent = TRUE)
  if (inherits(p, "try-error") || length(p) != n) return(rep(NA_real_, n))
  p
}

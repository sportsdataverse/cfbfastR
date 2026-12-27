#' @rdname helpers_pbp
#'
#' @description Resolve **which team** each play event belongs to. Ported from
#'   sdv-py's `CFBPlayProcess.__add_attribution_cols`.
#'
#' @details cfbfastR knew *what* happened on a play and *who* did it, but not
#'   which side to credit. That gap is why every special-teams role in
#'   `.pbp_attach_player_ids()` matched against a team column that did not
#'   exist, and why no turnover column could be derived at all.
#'
#'   Three ideas do the work:
#'
#'   \describe{
#'     \item{The special-teams flip}{`pos_team` means the receiving team on a
#'       kickoff and the kicking team on a punt or field goal. Every kicking /
#'       return column follows from getting that one convention right.}
#'     \item{The possession chain}{A play can change hands more than once --
#'       offense fumbles, defense recovers and returns, defense fumbles back --
#'       so the text is walked as an ordered list of `recovered by {TEAM}`
#'       clauses. Each change of holder charges one fumble-lost, and the flags
#'       are framed **per side** so both teams can register a turnover on the
#'       same play, matching the official box's per-event accounting.}
#'     \item{Overturned plays are stripped first}{ESPN appends the *reversed*
#'       description in a trailing `(Original Play: ...)` clause. Parsing
#'       recoveries out of that counts a reversed fumble as a real turnover.}
#'   }
#'
#'   Blocked punts and blocked field goals get their own flags rather than
#'   joining `is_turnover`, because ESPN's official box counts only giveaways
#'   (interceptions and fumbles lost). Folding them in would break the
#'   reconciliation against that box while looking more complete.
#'
#' @param play_df (*data.frame* required): play-by-play frame carrying the play
#'   flags, text and the home/away team identifiers.
#' @param season (*integer* optional): the season, read when `play_df` carries
#'   no `season` column; it sets the `yds_penalty` bound (25 yards from 2014, 50
#'   before).
#' @param box_teams (*character* optional): `.boxscore_recoverer_teams()` of the
#'   game, which names each fumble's recovering team where the text is wrong.
#' @return `play_df` with the attribution columns appended -- `kicking_team`,
#'   `return_team`, `fumble_or_muff`, `fumbling_team`, `recovery_team`,
#'   `recovery_team_2`, `turnover_team`, `is_turnover`, `is_st_turnover`,
#'   `int_turnover`, `pos_fumble_lost`, `def_fumble_lost`,
#'   `is_pos_team_turnover`, `is_def_pos_team_turnover`,
#'   `is_blocked_punt_turnover`, `is_blocked_fg_turnover`, `sack_team`,
#'   `interception_team`, `pass_breakup_team`, `forced_fumble_team`,
#'   `fumble_recovery_team`, `punt_return_team`, `kick_return_team`, `fg_team`,
#'   `punt_team`, `penalized_team`, `penalty_team_id` and
#'   `penalty_yards_signed`, and `yds_penalty` signed by the fouling side (in the
#'   offense's frame: positive when the defense was flagged). Team columns are
#'   character team ids.
#' @keywords internal
#' @importFrom stringr str_detect str_match_all str_match str_remove regex
#' @noRd

# Trailing "(Original Play: ...)" clause on a reviewed/overturned play.
.overturned_pattern <- "(?is)\\(Original Play:.*?\\)\\s*$"

# Penalty-detail labels that indicate a DEFENSIVE foul. "Pass Interference" is
# here because the upstream detector emits that generic label for BOTH offensive
# and defensive PI, so a bare "Pass Interference" cannot be assumed offensive.
# "Encroachment" is deliberately absent: in NCAA usage it is an OFFENSIVE foul
# (lineman in the neutral zone), unlike the NFL's defensive usage.
.defensive_penalties <- c(
  "Defensive Holding", "Defensive Pass Interference", "Defensive Offside",
  "Roughing the Passer", "Roughing the Kicker", "Roughing the Holder",
  "Roughing the Snapper", "12 Men on the Field", "Neutral Zone Infraction",
  "Targeting", "Pass Interference"
)

# (pattern, direction). Direction controls the word-shrink order: "prefix" puts
# the team first after "PENALTY" ("BAYLOR Pass Interference" -> "BAYLOR"),
# "suffix" puts it last before "Penalty," ("for a TD Vanderbilt Penalty," ->
# "Vanderbilt"). The suffix form also admits "(" so "Miami (OH) Penalty,"
# captures whole.
.penalty_token_patterns <- list(
  # 2021-25 also writes "PENALTY Before the snap, TOW Illegal Formation"
  c("PENALTY[,:]?\\s+(?:on\\s+|Before the snap,\\s+)?([A-Z][\\w.&'-]*(?:\\s+[A-Z][\\w.&'-]*){0,2})", "prefix"),
  c("([A-Z(][\\w.&'()-]*(?:\\s+[A-Z(][\\w.&'()-]*){0,2})\\s+Penalty,", "suffix"),
  # 2004-13: "HAWAII penalty 15 yard personal foul accepted", "Ucla penalty 32
  # yard ...", as sdv-py reads it. Without it that era's flags fell to the
  # foul-label fallback, which charges a non-defensive foul to the offense.
  c("([A-Z(][\\w.&'()-]*(?:\\s+[A-Z(][\\w.&'()-]*){0,2})\\s+penalty\\s+-?\\d+\\s+yard", "suffix")
)

# Uppercase and strip non-alphanumerics for team-token comparison.
.squash_team <- function(x) {
  if (is.null(x) || length(x) == 0L || is.na(x)) return("")
  gsub("[^A-Z0-9]", "", toupper(as.character(x)))
}

# TRUE when `needle`'s characters appear in `hay` in order. Handles ESPN's
# vowel-dropped spellings ("WESTMICH" vs "Western Michigan") that neither
# equality nor a prefix test matches.
.is_char_subseq <- function(needle, hay) {
  n <- strsplit(needle, "", fixed = TRUE)[[1]]
  h <- strsplit(hay, "", fixed = TRUE)[[1]]
  j <- 1L
  for (ch in n) {
    hit <- FALSE
    while (j <= length(h)) {
      if (h[j] == ch) { hit <- TRUE; j <- j + 1L; break }
      j <- j + 1L
    }
    if (!hit) return(FALSE)
  }
  TRUE
}

# 0 = no match, 1 = subsequence/alias, 2 = prefix either way, 3 = exact.
.score_team_match <- function(tok, cands) {
  best <- 0L
  for (cand in cands) {
    if (!nzchar(cand)) next
    if (identical(tok, cand)) return(3L)
    if (startsWith(cand, tok) || startsWith(tok, cand)) {
      best <- max(best, 2L)
    } else if (nchar(tok) >= 3L && .is_char_subseq(tok, cand)) {
      best <- max(best, 1L)
    }
  }
  best
}

# Derived initialism aliases ("UT" for Texas, "OSU" for Ohio State) that the
# payload never carries. Single-word names already in all caps are skipped --
# prefixing "TCU" would invent the OPPONENT's alias. Weak tier only.
.team_alias_initialisms <- function(name) {
  if (is.null(name) || is.na(name) || !nzchar(name)) return(character(0))
  # the feed's own short names no payload spelling gives: 2012-16 cuts "TEXAS-SAN
  # ANTONIO" to "TEXASSAN", and Merrimack is "MC"
  tok <- .squash_team(name)
  feed <- c(switch(tok, UTSANANTONIO = , UTSA = "TEXASSAN", MERRIMACK = "MC"), .FEED_TEAM_CODES[[tok]])
  words <- strsplit(trimws(name), "\\s+")[[1]]
  if (length(words) == 1L) {
    if (identical(name, toupper(name))) return(as.character(feed))
    first <- substr(tok, 1L, 1L)
    return(c(paste0("U", first), paste0(first, "U"), feed))
  }
  initials <- toupper(paste(substr(words, 1L, 1L), collapse = ""))
  c(initials, paste0(initials, "U"), paste0("U", initials), feed)
}

# Resolve the PENALIZED team from play text to "home" / "away" / NA. Attribution
# is a binary choice per game, so the extracted token only has to match one
# side's candidates BETTER than the other's; a tie returns NA so the caller
# falls back to the foul-direction heuristic rather than guessing.
.parse_penalty_team_side <- function(text, tc) {
  if (is.na(text) || !nzchar(text)) return(NA_character_)
  for (pat in .penalty_token_patterns) {
    hits <- stringr::str_match_all(text, pat[1])[[1]]
    for (r in seq_len(nrow(hits))) {
      words <- strsplit(trimws(hits[r, 2]), "\\s+")[[1]]
      side <- .penalty_run_side(words, pat[2], tc)
      if (!is.na(side)) return(side)
    }
  }
  NA_character_
}

# The longest school spelling or code in the words next to a penalty. A code in
# any run comes first ("ASU HL" is a letter subsequence of GEORGIASOUTHERNEAGLES),
# up to a run that spells a school ("NC State" is not North Carolina's "NC").
.penalty_run_side <- function(words, direction, tc) {
  toks <- vapply(rev(seq_along(words)), function(k) {
    .squash_team(paste(if (direction == "prefix") words[seq_len(k)] else utils::tail(words, k), collapse = " "))
  }, character(1))
  toks <- toks[nchar(toks) >= 2L]
  for (tok in toks) {
    if (!is.na(.spelled_side(tok, tc))) break
    side <- .code_side(tok, tc)
    if (!is.na(side)) return(side)
  }
  for (tok in toks) {
    side <- .token_side(tok, tc)
    if (!is.na(side)) return(side)
  }
  NA_character_
}

# Score one squashed team token against both sides: "home" / "away" / NA
# (sdv-py `_resolve_team_side`). A tie falls to the weak alias tier, and an
# unbroken tie is NA rather than a guess. Shared by the penalty-team parser and
# the timeout charger (`.espn_timeouts()`).
.resolve_team_side <- function(tok, home, away, home_alias, away_alias) {
  if (nchar(tok) < 2L) return(NA_character_)
  # also try the U-university prefix stripped ("UMass" -> "MASS")
  toks <- c(tok, if (startsWith(tok, "U") && nchar(tok) >= 4L) substring(tok, 2L))
  for (t in toks) {
    hs <- .score_team_match(t, home)
    as_ <- .score_team_match(t, away)
    if (hs == as_) {
      hs  <- as.integer(t %in% home_alias)
      as_ <- as.integer(t %in% away_alias)
    }
    if (hs > as_) return("home")
    if (as_ > hs) return("away")
  }
  NA_character_
}

# Prefix-tolerant team-abbreviation match. ESPN ships two abbreviation forms for
# some teams -- the play text says "recovered by BUF" while awayTeamAbbrev
# carries "BUFF". In a two-team game cross-opponent collisions are effectively
# nonexistent.
.abbrev_compat <- function(abbr, team) {
  !is.na(abbr) & !is.na(team) & nzchar(abbr) & nzchar(team) &
    (abbr == team | startsWith(team, abbr) | startsWith(abbr, team))
}

# First column present and not entirely NA, else NULL. Two frames reach this
# helper -- the engine's (play_text / play_type / home_team_id) and sdv-py's
# (text / type.text / homeTeamId) -- and aliasing here is what lets one oracle
# test the code that actually runs.
.attr_col <- function(df, ...) {
  for (nm in c(...)) {
    if (nm %in% names(df)) return(df[[nm]])
  }
  NULL
}

# Row -> `.team_candidates()`, worked out once per pair of teams in the frame.
.game_team_candidates <- function(play_df) {
  chr <- function(...) {
    x <- .attr_col(play_df, ...)
    if (is.null(x)) rep(NA_character_, nrow(play_df)) else as.character(x)
  }
  # the engine frame calls the school `home` and the mascot `home_team_mascot`
  alt <- function(school) sub("Stat(.+)", "St", school)
  cols <- list(chr("home_team_abbreviation", "homeTeamAbbrev"), chr("away_team_abbreviation", "awayTeamAbbrev"),
               chr("homeTeamName", "home_team_name", "home"), chr("awayTeamName", "away_team_name", "away"),
               dplyr::coalesce(chr("homeTeamNameAlt"), alt(chr("homeTeamName", "home_team_name", "home"))),
               dplyr::coalesce(chr("awayTeamNameAlt"), alt(chr("awayTeamName", "away_team_name", "away"))),
               chr("home_team_mascot", "homeTeamMascot"), chr("away_team_mascot", "awayTeamMascot"))
  key <- do.call(paste, c(cols, sep = "\r"))
  known <- list()
  function(i) {
    k <- key[i]
    if (is.null(known[[k]])) known[[k]] <<- do.call(.team_candidates, lapply(cols, `[`, i))
    known[[k]]
  }
}

# `.boxscore_recoverer_teams()` as sides of the game's two teams.
.box_sides <- function(box_teams, home_id, away_id) {
  if (!length(box_teams)) return(NULL)
  side <- ifelse(box_teams %in% home_id, "home", ifelse(box_teams %in% away_id, "away", NA_character_))
  stats::setNames(side, names(box_teams))[!is.na(side)]
}

# 2004 names the fouling team by its nickname alone, last in the text: "15 yard
# penalty on Sooners."
.PENALTY_ON_NICKNAME_RE <- "\\byard penalty on (?:the )?([A-Z][\\w &'-]*)\\.?\\s*$"
# the 2004 nicknames ESPN's team records no longer carry, by team id: Hawai'i,
# Syracuse, North Texas, Arkansas State, Louisiana Monroe
.NICKNAMES_2004 <- c("62" = "WARRIORS", "183" = "ORANGEMEN", "249" = "EAGLES", "2032" = "INDIANS", "2433" = "INDIANS")

# "home" / "away" for those texts, NA for any other: sdv-py's
# `_side_named_by_nickname()`. The nickname has to be exactly one team's, today's
# or its 2004 one; when both share it (two Tigers) the ball decides, having moved
# against the side that fouled.
.side_named_by_nickname <- function(play_df, text, home_id, away_id) {
  side <- rep(NA_character_, nrow(play_df))
  said <- stringr::str_match(text, .PENALTY_ON_NICKNAME_RE)[, 2]
  at <- which(!is.na(said))
  if (!length(at)) return(side)
  squash <- function(x) gsub("[^A-Z0-9]", "", toupper(x))
  col <- function(...) {
    x <- .attr_col(play_df, ...)
    if (is.null(x)) rep(NA_character_, length(at)) else as.character(x)[at]
  }
  name <- squash(said[at])
  is_team <- function(mascot, id) (name == squash(mascot)) %in% TRUE | (name == .NICKNAMES_2004[as.character(id)]) %in% TRUE
  home <- is_team(col("home_team_mascot", "homeTeamMascot"), home_id[at])
  away <- is_team(col("away_team_mascot", "awayTeamMascot"), away_id[at])

  yards <- function(...) suppressWarnings(as.numeric(col(...)))
  lost <- yards("end_yards_to_endzone", "end.yardsToEndzone") - yards("yards_to_goal", "start.yardsToEndzone")
  ball <- col("plays_start_team_id", "start.pos_team.id")
  kept <- ball == col("plays_end_team_id", "end.pos_team.id")
  by_ball <- ifelse((ball == as.character(home_id[at])) == (lost > 0), "home", "away")
  side[at] <- ifelse(home & !away, "home", ifelse(away & !home, "away",
    ifelse(home & away & kept %in% TRUE & (lost != 0) %in% TRUE, by_ball, NA_character_)))
  side
}

.pbp_add_attribution_cols <- function(play_df, season = NULL, box_teams = NULL) {
  n <- nrow(play_df)
  if (!n) return(play_df)

  chr <- function(x) if (is.null(x)) rep(NA_character_, n) else as.character(x)
  # ESPN flags arrive as logical from sdv-py and 1/0 numeric from cfbfastR's
  # own taxonomy; both must read as TRUE, and an absent flag as FALSE.
  flag <- function(x) {
    if (is.null(x)) return(rep(FALSE, n))
    if (is.logical(x)) return(!is.na(x) & x)
    !is.na(x) & suppressWarnings(as.numeric(x)) > 0
  }

  pos  <- chr(.attr_col(play_df, "pos_team_id", "pos_team"))
  def  <- chr(.attr_col(play_df, "def_pos_team_id", "def_pos_team"))
  txt  <- chr(.attr_col(play_df, "play_text", "text"))
  ptyp <- chr(.attr_col(play_df, "play_type", "type.text"))
  home_id <- chr(.attr_col(play_df, "home_team_id", "homeTeamId"))
  away_id <- chr(.attr_col(play_df, "away_team_id", "awayTeamId"))

  kickoff <- flag(.attr_col(play_df, "kickoff_play"))
  punt    <- flag(.attr_col(play_df, "punt"))
  fumble  <- flag(.attr_col(play_df, "fumble_vec"))
  is_int  <- flag(.attr_col(play_df, "int"))
  coposs  <- flag(.attr_col(play_df, "change_of_poss", "change_of_pos_team"))

  # `fg_attempt`, `sp` and `scrimmage_play` are sdv-py flags that cfbfastR's
  # pipeline never produced. Letting them default to FALSE would not fail
  # anything -- it would silently drop field goals out of `kicking_team`, strand
  # the special-teams branch of `fumbling_team`, and make the `is_st_turnover`
  # and possession-change fallbacks unreachable. So when the frame does not
  # carry them they are derived from the shared play-type taxonomy, which is the
  # same definition sdv-py uses.
  tt <- .pbp_play_types()
  in_types <- function(v) !is.na(ptyp) & ptyp %in% v
  fg_att <- if ("fg_attempt" %in% names(play_df)) {
    flag(play_df$fg_attempt)
  } else {
    in_types(tt$field_goal)
  }
  sp <- if ("sp" %in% names(play_df)) {
    flag(play_df$sp)
  } else {
    kickoff | punt | fg_att
  }
  scrim <- if ("scrimmage_play" %in% names(play_df)) {
    flag(play_df$scrimmage_play)
  } else {
    # Everything that is neither special teams nor an administrative row.
    # NOTE: not sdv-py's full `scrimmage_play` (no kneel-down or try
    # exclusion); `.qbr_scrimmage_play()` in pbp_qbr.R is. Unifying the two
    # is a follow-up.
    # A snap ruled NO PLAY is not one either (sdv-py's _erase_no_play_snap).
    !sp & !in_types(c(tt$penalty, "End Period", "End of Half", "End of Game",
                      "Timeout", "Coin Toss")) & !.pbp_no_play_snap(play_df)
  }

  ci <- function(p) stringr::regex(p, ignore_case = TRUE)

  # --- special-teams flip -------------------------------------------------
  kicking_team <- ifelse(kickoff, def, ifelse(punt | fg_att, pos, NA_character_))
  return_team  <- ifelse(kickoff, pos, ifelse(punt | fg_att, def, NA_character_))

  fumble_or_muff <- fumble | (!is.na(txt) & stringr::str_detect(txt, ci("muff")))

  # --- recovery chain, on the ruled portion of the text only --------------
  clean_txt <- trimws(stringr::str_remove(txt, .overturned_pattern))
  tc <- .game_team_candidates(play_df)
  box_sides <- .box_sides(box_teams, home_id[1], away_id[1])
  rec <- vector("list", n)
  for (i in which(!is.na(clean_txt) & grepl("recovered by", clean_txt, ignore.case = TRUE))) {
    rec[[i]] <- .recovery_sides(clean_txt[i], tc(i), box_sides)
  }
  nth <- function(k) {
    side <- vapply(rec, function(v) if (length(v) >= k) v[k] else NA_character_, character(1))
    ifelse(side %in% "home", home_id, ifelse(side %in% "away", away_id, NA_character_))
  }
  recovery_team   <- nth(1L)
  recovery_team_2 <- nth(2L)

  # --- special-teams RETURN detection (flag OR text) ----------------------
  # ESPN sometimes reclassifies a return fumble to "Fumble Recovery (...)" and
  # DROPS the punt/kickoff flags, so a text fallback is required to recover the
  # special-teams nature and attribute the fumble to the returning team.
  has <- function(p) !is.na(txt) & stringr::str_detect(txt, ci(p))
  is_kick_return <- kickoff | (has("kickoff") & has("return|muff"))
  is_punt_return <- punt | (has("punt") & has("return|muff|fair catch"))

  # --- fumbling team ------------------------------------------------------
  # A kickoff ESPN types as a fumble or a penalty keeps the kicker as pos_team, so
  # its returner is def (401756940); one a flag wiped out has no fumble
  # (401531379), and a run with a kickoff glued on is the run (401869966).
  rush_or_pass <- flag(.attr_col(play_df, "rush")) | flag(.attr_col(play_df, "pass"))
  no_play <- flag(.attr_col(play_df, "penalty_no_play"))
  fumbling_team <- ifelse(
    !fumble_or_muff, NA_character_,
    ifelse(is_int, def,
           ifelse(is_kick_return,
                  ifelse(kickoff | rush_or_pass, pos, ifelse(no_play, NA_character_, def)),
                  ifelse(is_punt_return, def,
                         ifelse(sp, return_team, pos)))))

  # --- possession-chain turnover model ------------------------------------
  same <- function(a, b) !is.na(a) & !is.na(b) & a == b
  diff <- function(a, b) !is.na(a) & !is.na(b) & a != b

  # The feed's team at the end of the play says who has the ball where the next
  # row does not: a fumble returned for the last score is followed by the closing
  # marker. A zeroed end block states no team.
  end_team <- chr(.attr_col(play_df, "plays_end_team_id", "end.pos_team.id"))
  end_spot <- suppressWarnings(as.numeric(chr(.attr_col(play_df, "end_yards_to_endzone", "end.yardsToEndzone"))))
  no_spot <- (end_spot == 0) %in% TRUE &
    !flag(.attr_col(play_df, "scoring_play")) & !flag(.attr_col(play_df, "change_of_pos_team"))
  lost_ball <- coposs | (diff(end_team, pos) & !no_spot)

  loser_1 <- ifelse(
    fumble_or_muff & !is.na(recovery_team) & !is.na(fumbling_team) &
      diff(recovery_team, fumbling_team),
    fumbling_team,
    # last-resort possession-change fallback: scrimmage offense fumbles only
    ifelse(fumble_or_muff & is.na(recovery_team) & scrim & !is_int &
             !is_punt_return & !is_kick_return & same(fumbling_team, pos) & lost_ball,
           fumbling_team, NA_character_))

  loser_2 <- ifelse(
    fumble_or_muff & !is.na(recovery_team_2) & !is.na(recovery_team) &
      diff(recovery_team_2, recovery_team),
    recovery_team, NA_character_)

  int_turnover    <- is_int
  pos_fumble_lost <- same(loser_1, pos) | same(loser_2, pos)
  def_fumble_lost <- same(loser_1, def) | same(loser_2, def)

  is_pos_team_turnover <- int_turnover | pos_fumble_lost
  is_def_pos_team_turnover <- def_fumble_lost
  is_turnover <- is_pos_team_turnover | is_def_pos_team_turnover
  turnover_team <- ifelse(is_pos_team_turnover, pos,
                          ifelse(is_def_pos_team_turnover, def, NA_character_))
  # Interceptions are never special teams.
  is_st_turnover <- (pos_fumble_lost | def_fumble_lost) &
    (sp | is_punt_return | is_kick_return)

  # Blocked kicks stay OUT of is_turnover: ESPN's official box counts only
  # giveaways, and folding them in breaks the reconciliation against it. These
  # standalone flags surface the possession loss the giveaway derivation misses.
  blocked <- function(td_label, plain_label) {
    ifelse(!is.na(ptyp) & ptyp == td_label, TRUE,
           !is.na(ptyp) & ptyp == plain_label & coposs)
  }
  is_blocked_punt_turnover <- blocked("Blocked Punt Touchdown", "Blocked Punt")
  is_blocked_fg_turnover <- blocked("Blocked Field Goal Touchdown", "Blocked Field Goal")

  # --- event -> credited team --------------------------------------------
  # A recovery is never dropped just because the abbreviation failed to match:
  # fall back to the gaining side on a turnover, the fumbling side on an own
  # recovery.
  fumble_recovery_team <- ifelse(
    !is.na(recovery_team), recovery_team,
    ifelse(!fumble_or_muff, NA_character_,
           ifelse(is_turnover,
                  ifelse(same(fumbling_team, pos), def, pos),
                  fumbling_team)))

  # --- penalties ----------------------------------------------------------
  pen_detail <- chr(.attr_col(play_df, "penalty_detail"))
  # on a play that declines one foul and enforces another, the enforced foul's
  # clause names the penalized team, as sdv-py reads it
  pen_txt <- .pbp_penalty_team_text(txt, flag(.attr_col(play_df, "penalty_declined")),
                                    flag(.attr_col(play_df, "penalty_offset")))
  side <- .side_named_by_nickname(play_df, txt, home_id, away_id)
  for (i in which(!is.na(pen_detail) & is.na(side))) side[i] <- .parse_penalty_team_side(pen_txt[i], tc(i))

  penalty_from_text <- ifelse(is.na(side), NA_character_,
                              ifelse(side == "home", home_id, away_id))
  # Best evidence first: the binary home/away text resolver, then the
  # foul-direction heuristic, then the offense.
  penalized_team <- ifelse(
    is.na(pen_detail), NA_character_,
    ifelse(!is.na(penalty_from_text), penalty_from_text,
           ifelse(pen_detail %in% .defensive_penalties, def, pos)))

  # yds_penalty as sdv-py publishes it: a magnitude no enforcement produces
  # (the parser seized another number) is NA -- above 25 yards from 2014, above
  # 50 before (that era's text states a net figure) -- and the text's own sign
  # gives way to the fouling side's, in the offense's frame: positive when the
  # defense was flagged, negative when the offense was.
  yds_pen <- suppressWarnings(as.numeric(
    stringr::str_match(chr(.attr_col(play_df, "yds_penalty", "penalty_yards")), "(-?\\d+)")[, 2]
  ))
  num <- function(x) suppressWarnings(as.numeric(if (is.null(x)) NA else x))
  yr <- dplyr::coalesce(num(.attr_col(play_df, "season")), rep_len(num(season), n))
  cap <- ifelse(!is.na(yr) & yr >= 2014, 25, 50)
  yds_pen[!is.na(yds_pen) & abs(yds_pen) > cap] <- NA_real_
  yds_pen <- ifelse(same(penalized_team, def), abs(yds_pen),
                    ifelse(same(penalized_team, pos), 0 - abs(yds_pen), yds_pen))
  if ("yds_penalty" %in% names(play_df)) play_df$yds_penalty <- yds_pen
  signed <- as.integer(yds_pen)
  signed[is.na(signed)] <- 0L

  play_df$kicking_team <- kicking_team
  play_df$return_team <- return_team
  play_df$fumble_or_muff <- fumble_or_muff
  play_df$fumbling_team <- fumbling_team
  play_df$recovery_team <- recovery_team
  play_df$recovery_team_2 <- recovery_team_2
  play_df$int_turnover <- int_turnover
  play_df$pos_fumble_lost <- pos_fumble_lost
  play_df$def_fumble_lost <- def_fumble_lost
  play_df$is_pos_team_turnover <- is_pos_team_turnover
  play_df$is_def_pos_team_turnover <- is_def_pos_team_turnover
  play_df$is_turnover <- is_turnover
  play_df$turnover_team <- turnover_team
  play_df$is_st_turnover <- is_st_turnover
  play_df$is_blocked_punt_turnover <- is_blocked_punt_turnover
  play_df$is_blocked_fg_turnover <- is_blocked_fg_turnover
  play_df$sack_team <- def
  play_df$interception_team <- def
  play_df$pass_breakup_team <- def
  # a forced fumble belongs to the side opposite the fumbler, who on a return is
  # not the offense
  play_df$forced_fumble_team <- ifelse(is.na(fumbling_team) | same(fumbling_team, pos), def, pos)
  play_df$fumble_recovery_team <- fumble_recovery_team
  play_df$punt_return_team <- return_team
  play_df$kick_return_team <- return_team
  play_df$fg_team <- kicking_team
  play_df$punt_team <- kicking_team
  play_df$penalized_team <- penalized_team
  play_df$penalty_team_id <- penalized_team
  play_df$penalty_yards_signed <- signed

  play_df$plays_end_team_id <- NULL
  play_df
}

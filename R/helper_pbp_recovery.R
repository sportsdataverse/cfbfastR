#' Which team recovered each fumble, read from the play text
#'
#' Port of sportsdataverse-py's `_parse_recovery_sides()` and
#' `_recovery_sides_by_recoverer()` (`cfb/cfb_pbp.py`). The feed writes the
#' recovering school in many spellings ("recovered by IowSt", "NC STATE",
#' "Omar Jacobs (BGSU)", "UKY #91 J.Williams"), so a token is scored against both
#' teams rather than compared with ESPN's abbreviation. The recoverer is a named
#' athlete, and the box score, when there is one, says which team he plays for:
#' it wins over the token, which ESPN sometimes gets wrong (401752674).
#' @name helpers_pbp_recovery
#' @keywords internal
#' @noRd
NULL

.recovery_token_re <- "(?i)recovered by\\s+(?:the\\s+)?([A-Za-z&][A-Za-z&.'\\-]*)"
# the run of capitalized words starting at the token ("AlbSt Kimar Martin")
.capitalised_run_re <- "^[A-Z][A-Za-z&.'\\-]*(?:\\s+[A-Z][A-Za-z&.'\\-]*){0,2}"
# 2004-06 put the school in parentheses after the name: "Omar Jacobs (BGSU)"
.recoverer_team_paren_re <- "^[A-Za-z.' \\-]{0,40}?\\(([A-Za-z&.]{2,10})\\)"
.recoverer_run_re <- "^[A-Za-z&][A-Za-z&.'\\-]*(?:\\s+[A-Z][A-Za-z.'\\-]*){0,4}"
.recoverer_jersey_re <- "^(?:[A-Za-z&][A-Za-z&.'\\-]*\\s+)?#(\\d{1,2})\\s+([A-Za-z])\\.\\s?([A-Za-z][A-Za-z'\\-]*)"
# an enforced kick-catch interference: the receiving team keeps the ball
.catch_interference_re <- paste0(
  "(?i)\\bkick catch(?:ing)? interference\\b",
  "(?!(?:(?!\\bpenalty\\b).)*\\b(?:declined|off-?set(?:ting)?)\\b)"
)

# Capture group `i` of the first match, or NA.
.re_group <- function(x, re, i = 1L) {
  m <- regmatches(x, regexec(re, x, perl = TRUE))[[1]]
  if (length(m) <= i) NA_character_ else m[i + 1L]
}

# The spellings, initials and names one game's text tokens are scored against.
.team_candidates <- function(home_ab, away_ab, home_nm, away_nm, home_alt, away_alt, home_msc, away_msc) {
  nz <- function(x) if (is.null(x) || is.na(x)) "" else x
  side <- function(ab, nm, alt, msc) {
    list(cands = c(.squash_team(ab), .squash_team(nm), .squash_team(alt), .squash_team(paste0(nz(nm), nz(msc)))),
         alias = .team_alias_initialisms(nm), name = .squash_team(nm), abbrev = .squash_team(ab),
         mascot = .squash_team(msc))
  }
  list(home = side(home_ab, home_nm, home_alt, home_msc), away = side(away_ab, away_nm, away_alt, away_msc))
}

# "home" / "away" for a token that is one school's spelling letter for letter
# ("FLORIDAST" is Florida State's), "both" when it spells both, else NA.
.spelled_side <- function(tok, tc) {
  forms <- c(tok, if (endsWith(tok, "ST")) paste0(substr(tok, 1L, nchar(tok) - 2L), "STATE"))
  h <- any(forms %in% tc$home$cands)
  a <- any(forms %in% tc$away$cands)
  if (h && a) "both" else if (h) "home" else if (a) "away" else NA_character_
}

# "home" / "away" for a token that is one school's whole `.EXACT_TEAM_CODES`
# code. One that is also the opponent's initials or the start of its name ("UT"
# for Tennessee against Texas) counts only where `.SETTLED_OPPONENTS` says so.
.code_side <- function(tok, tc) {
  is_code <- function(own, other) {
    if (!tok %in% .EXACT_TEAM_CODES[[own$name]]) return(FALSE)
    shared <- tok %in% other$alias || any(startsWith(other$cands, tok))
    !shared || other$name %in% .SETTLED_OPPONENTS[[tok]]
  }
  h <- nzchar(tc$home$name) && is_code(tc$home, tc$away)
  a <- nzchar(tc$away$name) && is_code(tc$away, tc$home)
  if (h == a) NA_character_ else if (h) "home" else "away"
}

.exact_side <- function(tok, tc) {
  side <- .spelled_side(tok, tc)
  if (is.na(side)) side <- .code_side(tok, tc)
  if (side %in% "both") NA_character_ else side
}

# An exact spelling or code first, else the scored match.
.token_side <- function(tok, tc) {
  side <- .exact_side(tok, tc)
  if (!is.na(side)) return(side)
  .resolve_team_side(tok, tc$home$cands, tc$away$cands, tc$home$alias, tc$away$alias)
}

# One "recovered by" token. A plain capitalized word may be the recoverer's first
# name ("Omar Jacobs"), and a parenthesized 2004-06 code is an initialism, so both
# take a stricter score than a vendor code ("AlbSt", "SFLA").
.recovery_token_side <- function(tok, tc, paren = FALSE) {
  u <- .squash_team(tok)
  if (nchar(u) < 2L) return(NA_character_)
  side <- .exact_side(u, tc)
  if (!is.na(side)) return(side)
  plain <- grepl("^[A-Z][a-z]+$", tok)
  if (!paren && !(plain && nchar(u) < 3L)) {
    fits <- function(code) nzchar(code) && (startsWith(code, u) || startsWith(u, code))
    h <- fits(tc$home$abbrev)
    a <- fits(tc$away$abbrev)
    if (h != a) return(if (h) "home" else "away")
  }
  if (!plain && !paren) {
    return(.resolve_team_side(u, tc$home$cands, tc$away$cands, tc$home$alias, tc$away$alias))
  }
  score <- function(t) {
    x <- t$cands[nzchar(t$cands)]
    best <- if (u %in% x) 3L else if ((!paren || nchar(u) >= 3L) && any(startsWith(x, u) | startsWith(rep(u, length(x)), x))) 2L else 0L
    if (identical(u, t$mascot)) best <- max(best, 2L)
    # the school name itself, not name and mascot, from the same initial
    nm <- t$cands[1:3]
    nm <- nm[nzchar(nm) & substr(nm, 1L, 1L) == substr(u, 1L, 1L)]
    if (plain && best == 0L && nchar(u) >= 4L && any(vapply(nm, function(z) .is_char_subseq(u, z), logical(1)))) best <- 1L
    best
  }
  hs <- score(tc$home)
  as_ <- score(tc$away)
  if (hs == as_) {
    hs <- as.integer(u %in% tc$home$alias)
    as_ <- as.integer(u %in% tc$away$alias)
  }
  if (hs == as_) NA_character_ else if (hs > as_) "home" else "away"
}

# A two-word run that spells one side's school name ("Eastrn Michigan"), else NA.
.two_word_school_side <- function(run, tc) {
  u <- .squash_team(run)
  fits <- function(t) {
    x <- t$cands[2:3]
    x <- x[nzchar(x) & substr(x, 1L, 1L) == substr(u, 1L, 1L)]
    any(vapply(x, function(z) startsWith(z, u) || .is_char_subseq(u, z), logical(1)))
  }
  h <- fits(tc$home)
  a <- fits(tc$away)
  if (h == a) NA_character_ else if (h) "home" else "away"
}

# The team of the recoverer named at the start of `tail`, from `box_sides` (a
# named "home" / "away" vector keyed by name and by jersey key), or NA.
.box_recoverer_side <- function(tail, box_sides) {
  jersey <- .re_group(tail, .recoverer_jersey_re, 1L)
  if (!is.na(jersey)) {
    key <- .jersey_key(jersey, .re_group(tail, .recoverer_jersey_re, 2L), .re_group(tail, .recoverer_jersey_re, 3L))
    side <- unname(box_sides[key])
    if (!is.na(side)) return(side)
  }
  words <- strsplit(.re_group(paste0(tail, " "), paste0("(", .recoverer_run_re, ")")), "\\s+")[[1]]
  if (length(words) < 2L || anyNA(words)) return(NA_character_)
  for (k in length(words):2) {
    # the whole run before the one without its first word, which may be the team's code
    for (cand in list(words[1:k], words[2:k])) {
      side <- unname(box_sides[.norm_player_name(paste(cand, collapse = " "))])
      if (!is.na(side)) return(side)
    }
  }
  NA_character_
}

# "#91 j williams": jersey, first initial and first word of the surname, as the
# box score and the 2025+ text both spell it. NA when one is missing.
.jersey_key <- function(jersey, first, last) {
  number <- trimws(as.character(jersey %||% NA))
  surname <- strsplit(.norm_player_name(last %||% NA), " ", fixed = TRUE)[[1]][1]
  initial <- substr(.norm_player_name(first %||% NA), 1L, 1L)
  if (anyNA(c(number, surname)) || !nzchar(number) || !nzchar(surname) || !nzchar(initial)) return(NA_character_)
  if (grepl("^[0-9]+$", number)) number <- as.character(as.integer(number))
  paste0("#", number, " ", initial, " ", surname)
}

# Box-score player -> team id, for players listed on one team only, keyed as the
# text names a recoverer. `players`: `boxscore$players`, simplifyVector = FALSE.
.boxscore_recoverer_teams <- function(players) {
  key <- list()
  team <- list()
  for (pg in players) {
    tid <- as.character(pg[["team"]][["id"]] %||% NA)
    for (cat in pg[["statistics"]]) {
      for (a in cat[["athletes"]]) {
        ath <- a[["athlete"]]
        k <- c(.norm_player_name(ath[["displayName"]] %||% NA),
               .jersey_key(ath[["jersey"]], ath[["firstName"]], ath[["lastName"]]))
        k <- k[!is.na(k) & nzchar(k)]
        key[[length(key) + 1L]] <- k
        team[[length(team) + 1L]] <- rep(tid, length(k))
      }
    }
  }
  key <- unlist(key)
  if (is.null(key)) return(stats::setNames(character(0), character(0)))
  pairs <- unique(data.frame(key = key, team = unlist(team), stringsAsFactors = FALSE))
  pairs <- pairs[!is.na(pairs$team) & !(pairs$key %in% pairs$key[duplicated(pairs$key)]), , drop = FALSE]
  stats::setNames(pairs$team, pairs$key)
}

# The team a kick-catch interference foul was called on.
.interference_side <- function(before, tc) {
  text <- gsub(.recovery_token_re, "", before, perl = TRUE)
  clauses <- strsplit(text, "(?i)\\b(?:declined|off-?set(?:ting)?)\\b", perl = TRUE)[[1]]
  if (grepl("(?i)\\b(?:declined|off-?set(?:ting)?)\\b", text, perl = TRUE)) {
    # ESPN can omit a second PENALTY after a declined or offsetting foul
    last <- if (grepl("(?i)\\b(?:declined|off-?set(?:ting)?)$", text, perl = TRUE)) "" else utils::tail(clauses, 1L)
    text <- gsub("^[ ,.;]+|[ ,.;]+$", "", last)
    if (!grepl("(?i)\\bpenalty\\b", text, perl = TRUE)) text <- paste("PENALTY", text)
  }
  at <- gregexpr("(?i)\\bpenalty\\b", text, perl = TRUE)[[1]]
  if (length(at) > 1L) {
    i <- utils::tail(at, 1L)
    rest <- substring(text, i)
    text <- if (startsWith(rest, "PENALTY")) rest else paste0(sub("^.*,", "", substr(text, 1L, i - 1L)), rest)
  }
  .parse_penalty_team_side(text, tc)
}

#' The recovering side of each "recovered by" clause of one play, in text order
#'
#' @param text Play text without an overturned call's account.
#' @param tc `.team_candidates()` of the game.
#' @param box_sides Named "home" / "away" vector, see `.box_recoverer_side()`.
#' @return Character vector, one entry per clause: "home", "away" or `NA`.
#' @keywords internal
#' @noRd
.recovery_sides <- function(text, tc, box_sides = NULL) {
  if (is.na(text) || !nzchar(text)) return(character(0))
  at <- gregexpr(.recovery_token_re, text, perl = TRUE)[[1]]
  if (at[1] == -1L) return(character(0))
  starts <- attr(at, "capture.start")[, 1]
  toks <- substring(text, starts, starts + attr(at, "capture.length")[, 1] - 1L)
  sides <- vapply(seq_along(toks), function(i) {
    tail <- substring(text, starts[i])
    if (length(box_sides)) {
      side <- .box_recoverer_side(tail, box_sides)
      if (!is.na(side)) return(side)
    }
    # "(OH)" in "Miami (OH)" is part of the name: only a parenthesis that resolves wins
    paren <- .re_group(substring(tail, nchar(toks[i]) + 1L), .recoverer_team_paren_re)
    side <- if (is.na(paren)) NA_character_ else .recovery_token_side(paren, tc, paren = TRUE)
    if (!is.na(side)) return(side)
    run <- .re_group(tail, paste0("(", .capitalised_run_re, ")"))
    words <- if (is.na(run)) toks[i] else strsplit(run, "\\s+")[[1]]
    for (k in rev(seq_along(words))[-length(words)]) {
      side <- .exact_side(.squash_team(paste(words[seq_len(k)], collapse = " ")), tc)
      if (!is.na(side)) return(side)
    }
    # exactly two capitalized words before a clause are the recoverer's name
    # ("Troy Smith at the ..."), a team only as a whole school name
    if (length(words) == 2L && toks[i] != toupper(toks[i])) {
      return(.two_word_school_side(paste(words, collapse = ""), tc))
    }
    .recovery_token_side(toks[i], tc)
  }, character(1))
  foul <- regexpr(.catch_interference_re, text, perl = TRUE)
  if (foul > 0L) {
    sides[sides %in% .interference_side(substr(text, 1L, foul - 1L), tc)] <- NA_character_
  }
  sides
}

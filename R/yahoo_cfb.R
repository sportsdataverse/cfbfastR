# yahoo_cfb.R -- Yahoo Sports college football wrappers.
#
# Read-only wrappers over Yahoo's shangrila stats graph
# (graphite-secure.sports.yahoo.com/v1/query/shangrila). Yahoo retired its
# editorial feed (api-secure.sports.yahoo.com/v1/editorial/s) on 2026-11-20, so
# the scoreboard and box score read shangrila queries too, as sportsdataverse-py
# does. Reverse-engineering notes are kept in internal notes. NCAAF vertical
# slice. No auth: the host only needs Origin/Referer.

.YAHOO_SHANGRILA <- "https://graphite-secure.sports.yahoo.com/v1/query/shangrila/"

# valid legacy categories (from an internal catalog crawl)
.YAHOO_LEGACY_PLAYER_CATS <- c("Passing", "Rushing", "Receiving", "Defense",
                               "Kicking", "Punting", "Returns")
.YAHOO_LEGACY_TEAM_CATS <- c(.YAHOO_LEGACY_PLAYER_CATS, "Kickoffs", "Offense")

.yahoo_or <- function(a, b) if (is.null(a) || length(a) == 0) b else a

#' @keywords internal
#' @importFrom httr2 request req_url_query req_headers req_retry req_perform resp_body_string
#' @importFrom jsonlite fromJSON
.yahoo_get <- function(base, path, query = list()) {
  query[["lang"]]   <- .yahoo_or(query[["lang"]], "en-US")
  query[["region"]] <- .yahoo_or(query[["region"]], "US")
  query[["tz"]]     <- .yahoo_or(query[["tz"]], "America/Chicago")
  res <- httr2::request(paste0(base, path)) |>
    httr2::req_url_query(!!!query) |>
    httr2::req_headers(Origin = "https://sports.yahoo.com",
                       Referer = "https://sports.yahoo.com/") |>
    httr2::req_retry(max_tries = 3, backoff = ~ 2) |>
    httr2::req_perform()
  .cfbd_check_empty(res) # a 204 or an empty body is no data, not a parse error
  res |>
    httr2::resp_body_string(encoding = "UTF-8") |>
    jsonlite::fromJSON(simplifyDataFrame = FALSE, simplifyVector = FALSE, simplifyMatrix = FALSE)
}

# player|team header -> flat named list of id/name columns
#' @importFrom janitor make_clean_names
.yahoo_entity_cols <- function(row) {
  ent <- .yahoo_or(row[["player"]], row[["team"]])
  if (is.null(ent)) return(list())
  if (!is.null(ent[["playerId"]])) {
    team_node <- .yahoo_or(ent[["team"]], list())
    list(player_id = .yahoo_or(ent[["playerId"]], NA_character_),
         display_name = .yahoo_or(ent[["displayName"]], NA_character_),
         team = .yahoo_or(team_node[["displayName"]], NA_character_),
         team_abbreviation = .yahoo_or(team_node[["abbreviation"]], NA_character_))
  } else {
    list(team = .yahoo_or(ent[["displayName"]], NA_character_),
         team_abbreviation = .yahoo_or(ent[["abbreviation"]], NA_character_))
  }
}

# one row's stats list -> append statId=value pairs (cleaned names) to a record
.yahoo_add_stats <- function(rec, row) {
  for (s in .yahoo_or(row[["stats"]], list())) {
    sid <- s[["statId"]]
    if (!is.null(sid)) {
      rec[[.clean_name(sid)]] <- .yahoo_or(s[["value"]], NA_character_)
    }
  }
  rec
}

# modern envelope: data.leagues[[1]][[sport_key]] -> list of wide records
.yahoo_modern_rows <- function(payload, sport_key) {
  leagues <- .yahoo_or(payload[["data"]][["leagues"]], list())
  if (!length(leagues)) return(list())
  rows_in <- .yahoo_or(leagues[[1]][[sport_key]], list())
  lapply(rows_in, function(row) .yahoo_add_stats(.yahoo_entity_cols(row), row))
}

# legacy envelope: data.leagues[[1]].leaders -> list of wide records
.yahoo_legacy_rows <- function(payload) {
  leagues <- .yahoo_or(payload[["data"]][["leagues"]], list())
  if (!length(leagues)) return(list())
  leaders <- .yahoo_or(leagues[[1]][["leaders"]], list())
  lapply(leaders, function(row) .yahoo_add_stats(.yahoo_entity_cols(row), row))
}

# list-of-named-lists -> tibble (bind_rows fills missing cols with NA)
#' @importFrom dplyr bind_rows
#' @importFrom tibble as_tibble
.yahoo_bind <- function(rows) {
  if (!length(rows)) return(data.frame())
  dplyr::bind_rows(lapply(rows, function(r) as.data.frame(r, stringsAsFactors = FALSE)))
}

#' **Get Yahoo Sports college football player season stats (modern)**
#'
#' Flattens the shangrila `leagueStatsIndividual` response (all stat groups in
#' one call) into one wide tibble with one row per player. NCAAF data is
#' available 2013-present.
#'
#' @param season (integer): Season year (e.g. `2024`). Defaults to `most_recent_cfb_season()`.
#' @param league_structure (character): Division filter. Defaults to `"ncaaf.struct.div.1"` (FBS).
#' @param count (integer): Max players. Defaults to `200`.
#' @param qualified (logical): Must be `FALSE` (the default). Any other value
#'   stops with an error before any request: Yahoo answers 400 to
#'   `qualified = TRUE` for every season, because its query wants a sort stat
#'   that no URL parameter supplies.
#' @return A `cfbfastR`-tagged tibble with one row per player. Core columns:
#'
#' * `player_id`: character.: Yahoo player id (`ncaaf.p.*`).
#' * `display_name`: character.: Player name.
#' * `team`: character.: Team display name.
#' * `team_abbreviation`: character.: Team abbreviation.
#' * `season`: integer.: Season echoed back.
#'
#' Remaining columns are one per `statId` (e.g. `passing_yards`, `rushing_yards`,
#' `receptions`, ...), value as displayed (character). Column set grows over time.
#'
#' @keywords Stats Data
#' @importFrom janitor clean_names
#' @importFrom tibble as_tibble
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_player_season_stats(season = 2024, count = 10))
#' }
yahoo_cfb_player_season_stats <- function(season = most_recent_cfb_season(),
                                          league_structure = "ncaaf.struct.div.1",
                                          count = 200, qualified = FALSE) {
  if (!isFALSE(qualified)) {
    cli::cli_abort(c(
      "{.arg qualified} must be {.code FALSE}.",
      "i" = "Yahoo answers 400 to {.code qualified = TRUE} for every season: its query wants a sort stat that no URL parameter supplies."
    ))
  }
  out <- data.frame()
  tryCatch(
    expr = {
      raw <- .yahoo_get(.YAHOO_SHANGRILA, "leagueStatsIndividual",
                        query = list(leagues = "ncaaf", season = season, count = count,
                                     leagueStructureId = league_structure,
                                     qualified = "false"))
      out <- .yahoo_bind(.yahoo_modern_rows(raw, "footballStats")) |>
        tibble::as_tibble() |>
        janitor::clean_names()
      if (nrow(out)) out[["season"]] <- season
      out <- make_cfbfastR_data(out, "Player season stats from Yahoo Sports (shangrila)", Sys.time())
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_player_season_stats", e)
  )
  return(.attach_query_meta_auto(out))
}

#' **Get Yahoo Sports college football team season stats (modern)**
#'
#' Flattens the shangrila `leagueStatsByTeam` response into one wide tibble with
#' one row per team (all stat groups in one call).
#'
#' @param season (integer): Season year. Defaults to `most_recent_cfb_season()`.
#' @param league_structure (character): Division filter. Defaults to `"ncaaf.struct.div.1"`.
#' @param count (integer): Max teams. Defaults to `200`.
#' @return A `cfbfastR`-tagged tibble with one row per team: `team`,
#'   `team_abbreviation`, `season`, plus one column per `statId`.
#'
#' @keywords Stats Data
#' @importFrom janitor clean_names
#' @importFrom tibble as_tibble
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_team_season_stats(season = 2024, count = 10))
#' }
yahoo_cfb_team_season_stats <- function(season = most_recent_cfb_season(),
                                        league_structure = "ncaaf.struct.div.1",
                                        count = 200) {
  out <- data.frame()
  tryCatch(
    expr = {
      raw <- .yahoo_get(.YAHOO_SHANGRILA, "leagueStatsByTeam",
                        query = list(leagues = "ncaaf", season = season, count = count,
                                     leagueStructureId = league_structure))
      out <- .yahoo_bind(.yahoo_modern_rows(raw, "footballStats")) |>
        tibble::as_tibble() |>
        janitor::clean_names()
      if (nrow(out)) out[["season"]] <- season
      out <- make_cfbfastR_data(out, "Team season stats from Yahoo Sports (shangrila)", Sys.time())
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_team_season_stats", e)
  )
  return(.attach_query_meta_auto(out))
}

#' **Get Yahoo Sports CFB legacy per-category player leaders**
#'
#' Flattens a legacy `seasonStatsFootball{Category}Ncaaf` query (one category per
#' call) into a wide player tibble.
#'
#' @param season (integer): Season year. Defaults to `most_recent_cfb_season()`.
#' @param category (character): One of `Passing`, `Rushing`, `Receiving`,
#'   `Defense`, `Kicking`, `Punting`, `Returns`. Defaults to `"Passing"`.
#' @param sort_stat (character): Required sort stat id (a `FootballStatId`, e.g.
#'   `"PASSING_YARDS"`). Defaults to `"PASSING_YARDS"`.
#' @param league_structure (character): Defaults to `"ncaaf.struct.div.1"`.
#' @param count (integer): Defaults to `200`.
#' @return A `cfbfastR`-tagged tibble: `player_id`, `display_name`, `team`,
#'   `team_abbreviation`, `season`, `category`, plus one column per `statId`.
#'
#' @keywords Stats Data
#' @importFrom janitor clean_names
#' @importFrom tibble as_tibble
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_player_season_stats_legacy(season = 2024, category = "Rushing",
#'                                            sort_stat = "RUSHING_YARDS", count = 10))
#' }
yahoo_cfb_player_season_stats_legacy <- function(season = most_recent_cfb_season(), category = "Passing",
                                                 sort_stat = "PASSING_YARDS",
                                                 league_structure = "ncaaf.struct.div.1",
                                                 count = 200) {
  if (!category %in% .YAHOO_LEGACY_PLAYER_CATS) {
    stop(glue::glue("category must be one of: {paste(.YAHOO_LEGACY_PLAYER_CATS, collapse = ', ')}"))
  }
  out <- data.frame()
  tryCatch(
    expr = {
      raw <- .yahoo_get(.YAHOO_SHANGRILA, paste0("seasonStatsFootball", category, "Ncaaf"),
                        query = list(season = season, league = "ncaaf",
                                     leagueStructure = league_structure,
                                     count = count, sortStatId = sort_stat))
      out <- .yahoo_bind(.yahoo_legacy_rows(raw)) |>
        tibble::as_tibble() |>
        janitor::clean_names()
      if (nrow(out)) { out[["season"]] <- season; out[["category"]] <- category }
      out <- make_cfbfastR_data(out, "Legacy player season stats from Yahoo Sports (shangrila)", Sys.time())
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_player_season_stats_legacy", e)
  )
  return(.attach_query_meta_auto(out))
}

#' **Get Yahoo Sports CFB legacy per-category team stats**
#'
#' Flattens a legacy `seasonTeamStatsFootball{Category}` query into a wide team tibble.
#'
#' @param season (integer): Season year. Defaults to `most_recent_cfb_season()`.
#' @param category (character): One of `Passing`, `Rushing`, `Receiving`,
#'   `Defense`, `Kicking`, `Punting`, `Returns`, `Kickoffs`, `Offense`.
#'   Defaults to `"Passing"`.
#' @param sort_stat (character): Required sort stat id. Defaults to `"PASSING_YARDS"`.
#' @param league_structure (character): Defaults to `"ncaaf.struct.div.1"`.
#' @param count (integer): Defaults to `200`.
#' @return A `cfbfastR`-tagged tibble: `team`, `team_abbreviation`, `season`,
#'   `category`, plus one column per `statId`.
#'
#' @keywords Stats Data
#' @importFrom janitor clean_names
#' @importFrom tibble as_tibble
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_team_season_stats_legacy(season = 2024, category = "Rushing",
#'                                          sort_stat = "RUSHING_YARDS", count = 10))
#' }
yahoo_cfb_team_season_stats_legacy <- function(season = most_recent_cfb_season(), category = "Passing",
                                               sort_stat = "PASSING_YARDS",
                                               league_structure = "ncaaf.struct.div.1",
                                               count = 200) {
  if (!category %in% .YAHOO_LEGACY_TEAM_CATS) {
    stop(glue::glue("category must be one of: {paste(.YAHOO_LEGACY_TEAM_CATS, collapse = ', ')}"))
  }
  out <- data.frame()
  tryCatch(
    expr = {
      raw <- .yahoo_get(.YAHOO_SHANGRILA, paste0("seasonTeamStatsFootball", category),
                        query = list(season = season, league = "ncaaf",
                                     leagueStructure = league_structure,
                                     count = count, sortStatId = sort_stat))
      out <- .yahoo_bind(.yahoo_legacy_rows(raw)) |>
        tibble::as_tibble() |>
        janitor::clean_names()
      if (nrow(out)) { out[["season"]] <- season; out[["category"]] <- category }
      out <- make_cfbfastR_data(out, "Legacy team season stats from Yahoo Sports (shangrila)", Sys.time())
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_team_season_stats_legacy", e)
  )
  return(.attach_query_meta_auto(out))
}

# scoreboardGame takes a comma-joined gameId list; a full week (~140 games)
# fits one call, so chunk only well past that.
.YAHOO_SCOREBOARD_CHUNK <- 150L

# "a, b, c (+2 more)": the first three ids of a long list, for messages
.yahoo_id_list <- function(ids) {
  out <- paste(utils::head(ids, 3), collapse = ", ")
  if (length(ids) > 3) paste0(out, " (+", length(ids) - 3, " more)") else out
}

# one shangrila scoreboardGame entry -> one flat row. Types are set here, like
# sdv-py's _SCOREBOARD_SCHEMA, not left to how jsonlite read the JSON: a "24"
# or 24.0 score stays integer. Unlike sdv-py, which raises, a nested list in a
# scalar field becomes NA (no live payload has one).
.yahoo_scoreboard_row <- function(g) {
  chr <- function(x) if (is.null(x) || is.list(x) || !length(x)) NA_character_ else as.character(x[[1]])
  int <- function(x) if (is.null(x) || is.list(x) || !length(x)) NA_integer_ else suppressWarnings(as.integer(x[[1]]))
  # like Python's `a or b`: an empty fullName falls back too
  team_name <- function(t) {
    full <- chr(t[["fullName"]])
    if (is.na(full) || !nzchar(full)) chr(t[["displayName"]]) else full
  }
  home <- .yahoo_or(g[["homeTeam"]], list())
  away <- .yahoo_or(g[["awayTeam"]], list())
  list(
    game_id = chr(g[["gameId"]]),
    display_name = chr(g[["displayName"]]),
    start_time = chr(g[["startTime"]]),
    start_date = chr(g[["startDate"]]),
    status = chr(g[["status"]]),
    status_display_name = chr(g[["statusDisplayName"]]),
    season = int(g[["season"]]),
    season_phase = chr(g[["seasonPhase"]]),
    week = int(g[["week"]]),
    home_team_id = chr(g[["homeTeamId"]]),
    home_team = team_name(home),
    home_abbreviation = chr(home[["abbreviation"]]),
    home_score = int(g[["homeScore"]]),
    away_team_id = chr(g[["awayTeamId"]]),
    away_team = team_name(away),
    away_abbreviation = chr(away[["abbreviation"]]),
    away_score = int(g[["awayScore"]]),
    winning_team_id = chr(g[["winningTeamId"]]),
    display_result = chr(g[["displayResult"]]),
    venue = chr(g[["venue"]][["displayName"]])
  )
}

#' **Get Yahoo Sports college football scoreboard**
#'
#' Two shangrila calls: `leagueGameIdsByDate` lists the week's game ids (games
#' with an FBS or FCS team, including their D2, D3 and NAIA opponents), then
#' `scoreboardGame` fetches
#' those games. Postseason games carry on the week count (bowls and the CFP
#' run to about week 21). Unscheduled postseason slots are listed too, as
#' `TBD @ TBD` games whose team ids are both `ncaaf.t.0`. Yahoo retired the
#' editorial scoreboard this used to wrap on 2026-11-20; the columns changed
#' with it (they match `sportsdataverse-py`).
#'
#' @param season (integer): Season year. Defaults to `most_recent_cfb_season()`.
#' @param week (integer): Schedule week. Defaults to `1`.
#' @param count (integer): Ignored, kept so existing calls still work;
#'   `leagueGameIdsByDate` returns the whole week.
#' @return A `cfbfastR`-tagged tibble with one row per game:
#'
#' * `game_id`: character.: Yahoo game id (`ncaaf.g.*`).
#' * `display_name`: character.: Game name ("Away @ Home").
#' * `start_time`: character.: Kickoff, ISO 8601 with offset.
#' * `start_date`: character.: Game date.
#' * `status`: character.: Game status (e.g. `FINAL`).
#' * `status_display_name`: character.: Display status.
#' * `season`: integer.: Season.
#' * `season_phase`: character.: Season phase (e.g. regular season, postseason).
#' * `week`: integer.: Week.
#' * `home_team_id`, `away_team_id`: character.: Yahoo team ids (`ncaaf.t.*`).
#' * `home_team`, `away_team`: character.: Team names.
#' * `home_abbreviation`, `away_abbreviation`: character.: Team abbreviations.
#' * `home_score`, `away_score`: integer.: Points.
#' * `winning_team_id`: character.: Winner's team id.
#' * `display_result`: character.: Result line.
#' * `venue`: character.: Venue name.
#'
#' A week with no games is no data: a message and an empty frame with these
#' columns. If Yahoo lists the week's games but `scoreboardGame` then returns
#' none of a batch of them (an HTTP error, a 204, an empty body or no games),
#' the call raises a `cfbfastR_error`; if it returns only some, the call warns
#' (`cfbfastR_warning`) with the missing ids and returns the rest.
#'
#' @keywords Schedule Data
#' @importFrom janitor clean_names
#' @importFrom tibble as_tibble
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_scoreboard(season = 2024, week = 1))
#' }
yahoo_cfb_scoreboard <- function(season = most_recent_cfb_season(), week = 1, count = 500) {
  # an empty week returns this: the 20 typed columns, no rows
  out <- make_cfbfastR_data(tibble::as_tibble(.yahoo_scoreboard_row(list()))[0, ],
                            "Scoreboard from Yahoo Sports (shangrila)", Sys.time())
  tryCatch(
    expr = {
      ids_raw <- .yahoo_get(.YAHOO_SHANGRILA, "leagueGameIdsByDate",
                            query = list(leagues = "ncaaf", season = season, week = week))
      leagues <- .yahoo_or(ids_raw[["data"]][["leagues"]], list())
      listed <- if (length(leagues)) .yahoo_or(leagues[[1]][["games"]], list()) else list()
      ids <- unlist(lapply(listed, function(g) g[["gameId"]]))
      ids <- unique(ids[nzchar(ids)])
      if (!length(ids)) {
        .cfbd_abort_no_data(sprintf("Yahoo lists no games for %s week %s.", season, week))
      }
      games <- list()
      for (chunk in split(ids, ceiling(seq_along(ids) / .YAHOO_SCOREBOARD_CHUNK))) {
        # leagueGameIdsByDate listed these games, so "no data" here (a 204 or
        # an empty body) is a failed fetch, not an empty week.
        raw <- tryCatch(
          .yahoo_get(.YAHOO_SHANGRILA, "scoreboardGame",
                     query = list(gameId = paste(chunk, collapse = ","))),
          cfbfastR_no_data = function(e) {
            cli::cli_abort("scoreboardGame sent no body for {length(chunk)} listed game{?s}.",
                           parent = e, call = NULL)
          }
        )
        got <- .yahoo_or(raw[["data"]][["games"]], list())
        # keep only the games asked for, once each: a null, repeated or
        # unrequested gameId is not a row of this week
        gid <- vapply(got, function(g) {
          x <- g[["gameId"]]
          if (is.character(x) && length(x) == 1L) x else NA_character_
        }, character(1))
        got <- got[gid %in% chunk & !duplicated(gid)]
        if (!length(got)) {
          shown <- .yahoo_id_list(chunk)
          cli::cli_abort("scoreboardGame returned none of the {length(chunk)} listed game{?s} ({shown}).",
                         call = NULL)
        }
        missing <- setdiff(chunk, gid)
        if (length(missing)) {
          shown <- .yahoo_id_list(missing)
          cli::cli_warn(
            c("!" = "yahoo_cfb_scoreboard(): scoreboardGame returned {length(chunk) - length(missing)} of {length(chunk)} listed games; missing: {shown}."),
            class = "cfbfastR_warning", call = NULL
          )
        }
        games <- c(games, got)
      }
      out <- .yahoo_bind(lapply(games, .yahoo_scoreboard_row)) |>
        tibble::as_tibble() |>
        janitor::clean_names()
      out <- make_cfbfastR_data(out, "Scoreboard from Yahoo Sports (shangrila)", Sys.time())
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_scoreboard", e)
  )
  return(.attach_query_meta_auto(out))
}

#' **Get Yahoo Sports college football boxscore (raw JSON)**
#'
#' Returns the raw shangrila `playbookBoxscore` JSON as a nested list. The game
#' is `data$games[[1]]`: each side's lineup lists the players Yahoo features,
#' with up to 12 headline stats each; stat names are in `data$footballStatTypes`
#' and positions in `data$footballPositions`. The payload also carries drives,
#' play-by-play and the win-probability timeline. Shangrila has no full box
#' score (no team-stat rows). Yahoo retired the editorial box score this used
#' to wrap on 2026-11-20.
#'
#' @param game_id (character, required): Dotted game id (e.g. `"ncaaf.g.202509200023"`).
#' @return The full parsed JSON response as a nested list; `NULL`, with a
#'   message, when Yahoo has no such game (HTTP 204, an empty body, or an empty
#'   `data$games`). A failed request raises a `cfbfastR_error`.
#'
#' @keywords Boxscore Data
#' @export
#' @family Yahoo CFB Functions
#' @examples
#' \donttest{
#'   try(yahoo_cfb_boxscore(game_id = "ncaaf.g.202509200023"))
#' }
yahoo_cfb_boxscore <- function(game_id) {
  raw <- NULL
  tryCatch(
    expr = {
      res <- .yahoo_get(.YAHOO_SHANGRILA, "playbookBoxscore",
                        query = list(gameId = game_id, isFootball = "true"))
      # an unknown id answers 200 with the lookup tables and no game
      if (!length(res[["data"]][["games"]])) {
        .cfbd_abort_no_data(sprintf("Yahoo has no box score for game %s.", game_id))
      }
      raw <- res
    },
    error = function(e) .cfb_handle_error("yahoo_cfb_boxscore", e)
  )
  return(raw)
}

#' Fetch ESPN's play-by-play sidecar as a name + identity source
#'
#' @description One request to ESPN's CDN play-by-play payload, yielding the two
#'   things cfbfastR's own sources cannot supply. Ports the pair sdv-py reads
#'   from the same endpoint: `_download_athlete_lookup` (full athlete names) and
#'   `CFBPlayProcess.__boxscore_records` / `_parse_espn_player_box` (a second
#'   identity source).
#'
#' @details Why it is worth a request:
#'
#'   * **The core-v2 roster renders `displayName` in short form** (`"J.
#'     Mitchell"`), while ESPN's `participants[]` names -- and sdv-py -- use the
#'     full form (`"Jalen Mitchell"`). Matching short against full forces the id
#'     resolver onto its weaker initial+surname fallback tier, and leaves the
#'     emitted `*_player_name` columns diverged from the Python.
#'   * **The game roster resource 404s for a large share of games** -- 376 of 898
#'     in 2018, 142 of 706 in 2020. On those there is nothing to resolve against
#'     at all. The box score ships the same ESPN athlete-id namespace (measured:
#'     zero id conflicts on the overlap across 2004-2025), so the two compose.
#'
#'   The response carries them in two different places, which is easy to get
#'   wrong because the *archived* form of this payload (what `cfbfastR-cfb-raw`
#'   stores) is the unwrapped game package:
#'
#'   \describe{
#'     \item{`__gamepackage__$playerHash`}{athlete id -> full display name, for
#'       **every** athlete in the game including those with no stat line. This is
#'       the naming source.}
#'     \item{`gamepackageJSON$boxscore$players`}{per-team, per-category stat
#'       lines. Only athletes who recorded a stat, but it is the only one that
#'       carries `team_id`, which team-aware id matching needs.}
#'   }
#'
#'   `.espn_cfb_pbp_sidecar_fetch()` is memoized by `game_id` (see
#'   `.espn_memoised_helpers` in `zzz.R`; a failure is not cached), so the two
#'   uses inside one `espn_cfb_pbp_v2()` call cost one request between them.
#'
#' @param game_id (*Integer* required): ESPN game identifier.
#' @return A list of three data frames, each possibly zero-row, and a vector:
#' \describe{
#' \item{`names`}{`athlete_id` / `display_name` -- the naming lookup.}
#' \item{`records`}{`athlete_id` / `display_name` / `team_id` -- the identity
#'   records, shaped for `.pbp_attach_player_ids()`'s `roster` argument.}
#' \item{`box`}{`athlete_id` / `display_name` / `team_id` / `category` / `count`
#'   -- each player's official count in the categories of `.box_counts`.}
#' \item{`teams`}{Named character: the team id of each player listed for one team
#'   only, keyed by name and by jersey, for the recovering team of a fumble.}
#' }
#' Any failure degrades to empty frames -- "no extra source", never an error.
#' @keywords internal
#' @importFrom rlang "%||%"
#' @importFrom httr2 request req_timeout req_retry req_perform resp_body_string
#' @noRd
.espn_cfb_pbp_sidecar <- function(game_id) {
  tryCatch(
    .espn_cfb_pbp_sidecar_fetch(game_id = game_id),
    error = function(e) {
      # Degrade, but say so. Silently returning empty frames here is how the
      # site.api 403 went unnoticed: every consumer just saw NA.
      cli::cli_alert_warning(
        "ESPN play-by-play sidecar unavailable for game {game_id}:
         {conditionMessage(e)}. Falling back to roster-only names and ids."
      )
      # game_id = NULL returns the empty frames without a request.
      .espn_cfb_pbp_sidecar_fetch(NULL)
    }
  )
}

# Memoised in .onLoad() (see .espn_memoised_helpers). It raises on a failure,
# and memoise caches only returned values, so an outage is not cached for the
# cache's lifetime: the next call retries. .espn_cfb_pbp_sidecar() degrades.
.espn_cfb_pbp_sidecar_fetch <- function(game_id) {
  empty <- list(
    names   = data.frame(athlete_id = character(0), display_name = character(0),
                         stringsAsFactors = FALSE),
    records = data.frame(athlete_id = character(0), display_name = character(0),
                         team_id = character(0), stringsAsFactors = FALSE),
    box     = .boxscore_counts(list()),
    teams   = .boxscore_recoverer_teams(list())
  )
  if (is.null(game_id)) return(empty)
  `%||%` <- rlang::`%||%`

  out <- empty
  .cfb_with_warnings(".espn_cfb_pbp_sidecar", {
      url <- paste0(
        "https://cdn.espn.com/core/college-football/playbyplay?xhr=1&gameId=",
        game_id
      )
      # Through httr2, not `jsonlite::fromJSON(url)`: a bare URL connection has
      # no timeout and no retry, and espn_cfb_pbp_v2() issues this once per game
      # -- one stalled ESPN connection would hang a whole season sweep.
      #
      # Deliberately NO User-Agent. cdn.espn.com answers a spoofed browser UA
      # with HTTP 200 and a ZERO-BYTE body, which is worse than the 403
      # site.api returns: nothing raises and the parse silently yields nothing.
      # See tests/testthat/test-espn_http_headers.R.
      resp <- httr2::request(url) |>
        httr2::req_timeout(30) |>
        httr2::req_retry(max_tries = 3, backoff = ~ 2) |>
        httr2::req_perform() |>
        httr2::resp_body_string(encoding = "UTF-8") |>
        # simplifyVector = FALSE keeps the ragged statistics/athletes arrays as
        # lists; letting jsonlite simplify them collapses categories with
        # different key sets into a malformed frame.
        jsonlite::fromJSON(simplifyVector = FALSE)

      # --- naming: playerHash ---------------------------------------------
      ph <- (resp[["__gamepackage__"]] %||% list())[["playerHash"]] %||% list()
      if (length(ph)) {
        nm <- vapply(ph, function(e) {
          a <- (e[["json"]] %||% list())[["athlete"]] %||% list()
          as.character(a[["displayName"]] %||% a[["fullName"]] %||% NA)
        }, character(1))
        keep <- !is.na(nm) & nzchar(nm)
        if (any(keep)) {
          out$names <- data.frame(athlete_id = names(ph)[keep],
                                  display_name = unname(nm[keep]),
                                  row.names = NULL, stringsAsFactors = FALSE)
        }
      }

      # --- identity: boxscore ---------------------------------------------
      # Live responses nest the game package under `gamepackageJSON`; the
      # archived form in cfbfastR-cfb-raw is already unwrapped.
      pkg <- resp[["gamepackageJSON"]] %||% resp
      players <- (pkg[["boxscore"]] %||% list())[["players"]] %||% list()
      out$box <- .boxscore_counts(players)
      out$teams <- .boxscore_recoverer_teams(players)

      ids <- character(0); nms <- character(0); tids <- character(0)
      for (pg in players) {
        tid <- as.character((pg[["team"]] %||% list())[["id"]] %||% NA)
        for (cat in pg[["statistics"]] %||% list()) {
          for (a in cat[["athletes"]] %||% list()) {
            ath <- a[["athlete"]] %||% list()
            aid <- as.character(ath[["id"]] %||% NA)
            anm <- as.character(ath[["displayName"]] %||% NA)
            if (is.na(aid) || !nzchar(aid) || is.na(anm) || !nzchar(anm)) next
            ids <- c(ids, aid); nms <- c(nms, anm); tids <- c(tids, tid)
          }
        }
      }
      if (length(ids)) {
        # An athlete appears once per stat category (passing, rushing, ...).
        dup <- duplicated(ids)
        out$records <- data.frame(athlete_id = ids[!dup],
                                  display_name = nms[!dup],
                                  team_id = tids[!dup],
                                  row.names = NULL, stringsAsFactors = FALSE)
      }
  })
  out
}

# One row per player and box category of `.box_counts`: his official count, the
# last number of ESPN's stat ("12/23" passing is 23 attempts).
# players: `boxscore$players` as parsed with simplifyVector = FALSE.
.boxscore_counts <- function(players) {
  text <- function(x) if (is.null(x)) NA_character_ else as.character(x)
  key_of <- stats::setNames(vapply(.box_counts, `[`, character(1), 2), vapply(.box_counts, `[`, character(1), 1))
  rows <- list()
  for (team in players) {
    for (cat in team[["statistics"]]) {
      category <- text(cat[["name"]])
      if (!category %in% names(key_of)) next
      at <- match(key_of[[category]], unlist(cat[["keys"]]))
      for (a in cat[["athletes"]]) {
        stat <- if (is.na(at) || at > length(a[["stats"]])) NA_character_ else text(a[["stats"]][[at]])
        n <- suppressWarnings(as.integer(sub("^.*?([0-9]+)$", "\\1", stat, perl = TRUE)))
        rows[[length(rows) + 1L]] <- data.frame(
          athlete_id = text(a[["athlete"]][["id"]]), display_name = text(a[["athlete"]][["displayName"]]),
          team_id = text(team[["team"]][["id"]]), category = category,
          count = if (is.na(n)) 0L else n, stringsAsFactors = FALSE
        )
      }
    }
  }
  if (length(rows)) return(do.call(rbind, rows))
  data.frame(athlete_id = character(0), display_name = character(0), team_id = character(0),
             category = character(0), count = integer(0), stringsAsFactors = FALSE)
}

#' Rewrite participant names to their full form using an id -> name lookup
#'
#' @description ESPN's `participants[]` names on the core-v2 frame are resolved
#'   through the game roster, whose `displayName` is abbreviated. Every
#'   participant column ships alongside its `{type}_player_id`, so the full name
#'   can be substituted by id without another request.
#'
#' @param participants_df (*data.frame*): `play_id` plus `{type}_player_name`
#'   columns, and the matching `{type}_player_id` columns.
#' @param lookup (*data.frame*): `athlete_id` / `display_name`, from
#'   `.espn_cfb_pbp_sidecar()$names`.
#' @return `participants_df` with names replaced wherever the id resolves. An
#'   id the lookup misses keeps its short name rather than becoming `NA` -- a
#'   worse name still beats no name.
#' @keywords internal
#' @noRd
.espn_cfb_expand_participant_names <- function(participants_df, lookup) {
  if (!is.data.frame(lookup) || !nrow(lookup) ||
      !is.data.frame(participants_df) || !nrow(participants_df)) {
    return(participants_df)
  }
  full <- stats::setNames(as.character(lookup$display_name),
                          as.character(lookup$athlete_id))

  for (nm_col in grep("_player_name$", names(participants_df), value = TRUE)) {
    id_col <- sub("_player_name$", "_player_id", nm_col)
    if (!id_col %in% names(participants_df)) next
    hit <- unname(full[as.character(participants_df[[id_col]])])
    participants_df[[nm_col]] <- ifelse(
      is.na(hit), as.character(participants_df[[nm_col]]), hit
    )
  }
  participants_df
}

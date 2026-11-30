#' **How the winner won it: a college football game story in expected points**
#'
#' @description
#' Turns the ESPN-processed plays of one or many games into six tidy frames
#' that explain the result: the winner's edges in expected points, the play
#' that swung the game, the score by quarter, each side's longest unanswered
#' run and each side's top performer. It returns the same frames, column for
#' column, as sportsdataverse-py's `cfb_game_story()` (the play id is
#' character here), and a parity test replays that function's output on real
#' games.
#'
#' Each side's value for an edge is the sum of its offense's `EPA` over the
#' edge's plays, so a defense's work shows as the other offense's lower EPA.
#' `points_worth` is the winner's points less the loser's.
#'
#' * **Accounting** edges cover every play with an `EPA` once: `passing`
#'   (`pass` scrimmage plays), `rushing` (`rush` scrimmage plays),
#'   `special_teams` (kickoffs, punts and field goals) and `other` (penalties
#'   without a play, kneels, conversions). Their sum is the net EPA, which
#'   telescopes to the margin less the expected points that halves start and
#'   end with: close to it, not equal.
#' * **Splits** are overlapping cuts: `turnovers` (plays the offense turned
#'   over), `explosive_plays` (`EPA_explosive`), `red_zone` (scrimmage plays
#'   from 20 yards out or closer), `late_downs` (third and fourth down) and
#'   `success_rate`. The success rate's value is each offense's rate on
#'   scrimmage plays (`EPA_success`); its points are
#'   `(rate - game rate) * plays * (e_s - e_f)`: the successes above the
#'   game's pooled rate, priced at the game's own mean EPA of a successful
#'   play less an unsuccessful one.
#'
#' The moment is the play with the largest absolute `wpa`, turned to the home
#' side (earliest on ties). A game with no `wpa` falls back to the winner's
#' first score after the last play it was level or behind after, so the
#' winner leads on every play from there to the end. The top performer is the player with the
#' most EPA as passer, rusher or receiver combined (a target credits both the
#' passer and the receiver; ties go to touchdowns, then the smaller id).
#'
#' The final score is the release's `homeFinalScore` / `awayFinalScore` where
#' present, else the last running score. The quarters are rebuilt from the
#' running score, so `periods_agree` is `FALSE` when the plays end on another
#' score than the official final. A tie has no winner: `winner_team_id` and
#' `loser_team_id` are `NA` and the edges read from the home side's view.
#'
#' @param pbp The ESPN-processed plays of one or many games, as returned by
#'   [load_espn_cfb_pbp()] (a `data.frame`, tibble or `data.table`). Needs
#'   `game_id`, `id`, `game_play_number`, `period.number`,
#'   `clock.displayValue`, `text`, `pos_team_id` (or `pos_team` holding the
#'   team id), `homeTeamId`, `awayTeamId`, `homeScore`, `awayScore`, `EPA`,
#'   `wpa`, `scrimmage_play`, `pass`, `rush`, `type.text`,
#'   `is_pos_team_turnover`, `EPA_explosive`, `EPA_success`,
#'   `start.yardsToEndzone` and `late_down`. The `passer_*`, `rusher_*` and
#'   `receiver_*` `_player_id` / `_player_name` pairs, `pass_td`, `rush_td`,
#'   `homeFinalScore` and `awayFinalScore` are used where present. Plays
#'   without a `game_id` are dropped with a warning.
#'
#' @return A named list of six tibbles, each sorted by `game_id`. A game whose
#'   final is missing is dropped; a game without plays has no `periods`,
#'   `runs` or `moment` rows, and one without an `EPA` has no `edges` or
#'   `performers` rows. Without `wpa`, a tie has no `moment` row, nor does a
#'   game whose plays end with the winner level or behind or whose winner
#'   never scores again after it was last level or behind. Integer ids are R integers except the play id,
#'   which is character (ESPN play ids pass 2^53), as in [load_espn_cfb_pbp()].
#'
#'   `summary`: one row per game.
#'
#'    |col_name       |types     |description |
#'    |:--------------|:---------|:-----------|
#'    |game_id        |integer   |The game's ESPN game id. |
#'    |home_team_id   |integer   |Home team's ESPN team id. |
#'    |away_team_id   |integer   |Away team's ESPN team id. |
#'    |home_score     |integer   |Home team's official final score. |
#'    |away_score     |integer   |Away team's official final score. |
#'    |winner_team_id |integer   |Winning team's id; `NA` on a tie. |
#'    |loser_team_id  |integer   |Losing team's id; `NA` on a tie. |
#'    |margin         |integer   |Winner's final score less the loser's; 0 on a tie. |
#'    |decided        |logical   |`TRUE` when the game has a winner (`FALSE` on a tie). |
#'    |periods_agree  |logical   |`TRUE` when the quarter sums (from the running score) equal the official final; `FALSE` flags plays that end on another score. |
#'    |n_periods      |integer   |Periods played, overtimes included. |
#'    |overtime       |logical   |`TRUE` when the game went past regulation. |
#'
#'   `edges`: one row per game and edge, ranked.
#'
#'    |col_name       |types     |description |
#'    |:--------------|:---------|:-----------|
#'    |game_id        |integer   |The game's ESPN game id. |
#'    |winner_team_id |integer   |Winning team's id (`NA` on a tie, where the edges read from the home side's view). |
#'    |loser_team_id  |integer   |Losing team's id (`NA` on a tie). |
#'    |edge           |character |Edge name. Accounting: `passing`, `rushing`, `special_teams`, `other`. Splits: `turnovers`, `explosive_plays`, `success_rate`, `red_zone`, `late_downs`. |
#'    |kind           |character |`accounting` for the edges that partition the game's EPA, `split` for overlapping cuts. |
#'    |unit           |character |Always `points`: expected points, the unit the edges are priced in. |
#'    |winner_value   |double    |Winner's value for the edge: its offense's EPA, or its success rate for `success_rate`. |
#'    |loser_value    |double    |Loser's value for the edge, in the same unit as `winner_value`. |
#'    |points_worth   |double    |The winner's edge in points: the winner's points from the edge less the loser's. Positive favours the winner. |
#'    |rank           |integer   |Rank of the edge within the game by `points_worth`, 1 = largest; equal worths keep the edge list's order. |
#'
#'   `moment`: the play that decided each game.
#'
#'    |col_name   |types     |description |
#'    |:----------|:---------|:-----------|
#'    |game_id    |integer   |The game's ESPN game id. |
#'    |play_id    |character |ESPN play id of the deciding moment. |
#'    |order      |integer   |The play's `game_play_number`. |
#'    |period     |integer   |Quarter of the play (5 and up: overtime). |
#'    |clock      |character |Game clock of the play as ESPN shows it. |
#'    |team_id    |integer   |The offense's team id. |
#'    |text       |character |Play description as ESPN writes it. |
#'    |wpa        |double    |Home win probability after the play less before it. |
#'    |winner_wpa |double    |The same change from the winner's side (`NA` on a tie). |
#'    |home_score |integer   |Home score after the play. |
#'    |away_score |integer   |Away score after the play. |
#'    |rule       |character |`max_abs_wpa`: the play with the largest absolute win-probability change (earliest on ties); `deciding_score` where no play has one: the winner's first score after it was last level or behind, so it leads from there to the end. |
#'
#'   `periods`: one row per game and quarter.
#'
#'    |col_name     |types     |description |
#'    |:------------|:---------|:-----------|
#'    |game_id      |integer   |The game's ESPN game id. |
#'    |period       |integer   |Period number, from 1; overtimes follow regulation. |
#'    |period_label |character |`Q1`-`Q4`, then `OT`, `OT2`, ... |
#'    |is_overtime  |logical   |`TRUE` for a period after regulation. |
#'    |home_pts     |integer   |Home points in the period: its last running score less the previous period's. |
#'    |away_pts     |integer   |Away points in the period. |
#'    |home_cum     |integer   |Home running score at the end of the period. |
#'    |away_cum     |integer   |Away running score at the end of the period. |
#'
#'   `runs`: each side's largest unanswered run (home first).
#'
#'    |col_name         |types   |description |
#'    |:----------------|:-------|:-----------|
#'    |game_id          |integer |The game's ESPN game id. |
#'    |team_id          |integer |Team that made the run. |
#'    |points           |integer |Points the side scored in a row with no score by the other side (a score correction stays in the run and counts against its side; both sides scoring on one play ends any run). Earliest on ties. |
#'    |start_order      |integer |Play order of the run's first score. |
#'    |end_order        |integer |Play order of the run's last score. |
#'    |start_period     |integer |Period of the run's first score. |
#'    |end_period       |integer |Period of the run's last score. |
#'    |home_score_after |integer |Home score at the end of the run. |
#'    |away_score_after |integer |Away score at the end of the run. |
#'
#'   `performers`: each side's top player.
#'
#'    |col_name    |types     |description |
#'    |:-----------|:---------|:-----------|
#'    |game_id     |integer   |The game's ESPN game id. |
#'    |team_id     |integer   |Team of the top performer. |
#'    |player_id   |integer   |ESPN athlete id of the side's top performer. |
#'    |player_name |character |Player's display name. |
#'    |metric      |character |Always `epa`: the expected points added the performer is chosen by. |
#'    |value       |double    |The player's EPA as passer, rusher and receiver combined. |
#'
#' @seealso [load_espn_cfb_pbp()] for the plays.
#' @export
#' @examplesIf interactive()
#' # Downloads a whole season of play-by-play (about 500 columns).
#' pbp <- load_espn_cfb_pbp(2024)
#' story <- cfb_game_story(pbp[pbp$game_id == 401628333, ])
#' story$summary
#' head(story$edges, 3)
#' story$moment[, c("text", "winner_wpa")]
cfb_game_story <- function(pbp) {
  pbp <- as.data.frame(pbp)
  if (!"pos_team_id" %in% names(pbp) && "pos_team" %in% names(pbp)) {
    names(pbp)[names(pbp) == "pos_team"] <- "pos_team_id"
  }
  absent <- setdiff(.GS_REQUIRED, names(pbp))
  if (length(absent)) {
    cli::cli_abort(
      "{.arg pbp} is missing {length(absent)} column{?s}: {.field {absent}}."
    )
  }
  p <- .gs_plays(pbp)
  .gs_core(.gs_games(p), .gs_edges(p), p[, .GS_PLAY_COLS], .gs_players(p))
}

# ---- the football adapter: the ESPN play frame onto the core's four inputs ----

.GS_REQUIRED <- c(
  "game_id", "id", "game_play_number", "period.number", "clock.displayValue", "text",
  "pos_team_id", "homeTeamId", "awayTeamId", "homeScore", "awayScore", "EPA", "wpa",
  "scrimmage_play", "pass", "rush", "type.text", "is_pos_team_turnover", "EPA_explosive",
  "EPA_success", "start.yardsToEndzone", "late_down"
)
.GS_PLAY_COLS <- c(
  "game_id", "play_id", "order", "period", "clock", "team_id", "text",
  "home_score", "away_score", "wpa"
)
.GS_EDGE_ORDER <- c(
  "passing", "rushing", "special_teams", "other", "turnovers", "explosive_plays",
  "success_rate", "red_zone", "late_downs"
)
.GS_ACCOUNTING <- c("passing", "rushing", "special_teams", "other")
.GS_REGULATION <- 4L

#' The plays, ids cast, each with its accounting phase and split flags, in
#' `game_id`, `game_play_number` order
#' @keywords internal
#' @noRd
.gs_plays <- function(pbp) {
  scrim <- .gs_true(pbp$scrimmage_play)
  is_pass <- .gs_true(pbp[["pass"]])
  is_rush <- .gs_true(pbp[["rush"]])
  special <- grepl(
    "kickoff|punt|field goal", as.character(pbp[["type.text"]]),
    ignore.case = TRUE
  )
  phase <- ifelse(
    scrim & is_pass, "passing",
    ifelse(
      scrim & is_rush & !is_pass, "rushing",
      ifelse(!scrim & special, "special_teams", "other")
    )
  )
  home_id <- .gs_int(pbp$homeTeamId)
  team_id <- .gs_int(pbp$pos_team_id)
  wpa <- as.double(pbp$wpa)
  p <- data.frame(
    game_id = .gs_int(pbp$game_id),
    play_id = .gs_id_chr(pbp$id),
    order = .gs_int(pbp$game_play_number),
    period = .gs_int(pbp[["period.number"]]),
    clock = as.character(pbp[["clock.displayValue"]]),
    team_id = team_id,
    text = as.character(pbp$text),
    home_score = .gs_int(pbp$homeScore),
    away_score = .gs_int(pbp$awayScore),
    # the offense's win-probability change, turned to the home side
    wpa = ifelse(is.na(team_id), NA_real_, ifelse(.gs_same(team_id, home_id), wpa, -wpa)),
    home_id = home_id,
    away_id = .gs_int(pbp$awayTeamId),
    epa = as.double(pbp$EPA),
    phase = phase,
    scrim = scrim,
    turnover = .gs_true(pbp$is_pos_team_turnover),
    explosive = .gs_true(pbp$EPA_explosive),
    success = .gs_true(pbp$EPA_success),
    # a yard line, not an id: compared as it comes, never truncated
    red_zone = scrim & (as.double(pbp[["start.yardsToEndzone"]]) <= 20) %in% TRUE,
    late_down = scrim & .gs_true(pbp$late_down),
    stringsAsFactors = FALSE
  )
  for (role in c("passer", "rusher", "receiver")) {
    id_col <- paste0(role, "_player_id")
    if (!id_col %in% names(pbp)) next
    name_col <- paste0(role, "_player_name")
    if (!name_col %in% names(pbp)) {
      cli::cli_abort("{.arg pbp} has {.field {id_col}} but not {.field {name_col}}.")
    }
    td_col <- if (role == "rusher") "rush_td" else "pass_td"
    td <- if (td_col %in% names(pbp)) .gs_true(pbp[[td_col]]) else rep(FALSE, nrow(p))
    p[[id_col]] <- .gs_int(pbp[[id_col]])
    p[[name_col]] <- as.character(pbp[[name_col]])
    p[[paste0(role, "_td")]] <- as.double(td)
  }
  for (col in c("homeFinalScore", "awayFinalScore")) {
    p[[col]] <- if (col %in% names(pbp)) .gs_int(pbp[[col]]) else rep(NA_integer_, nrow(p))
  }
  n_na <- sum(is.na(p$game_id))
  if (n_na) cli::cli_warn("game_story: dropped rows without a {.field game_id} ({n_na} pbp)")
  p <- p[!is.na(p$game_id), , drop = FALSE]
  p <- p[order(p$game_id, p$order, na.last = FALSE), , drop = FALSE]
  rownames(p) <- NULL
  p
}

#' One row per game: the teams and the official final (the release's, else
#' the last running score)
#' @keywords internal
#' @noRd
.gs_games <- function(p) {
  gi <- .gs_gid(p$game_id)
  first_nn <- function(x) .gs_agg(x, gi, function(v) v[!is.na(v)][1L], NA_integer_)
  last_nn <- function(x) .gs_agg(x, gi, function(v) utils::tail(v[!is.na(v)], 1L)[1L], NA_integer_)
  hf <- first_nn(p$homeFinalScore)
  af <- first_nn(p$awayFinalScore)
  h <- last_nn(p$home_score)
  a <- last_nn(p$away_score)
  data.frame(
    game_id = unique(p$game_id),
    home_team_id = first_nn(p$home_id),
    away_team_id = first_nn(p$away_id),
    home_score = ifelse(is.na(hf), h, hf),
    away_score = ifelse(is.na(af), a, af),
    regulation_periods = rep(.GS_REGULATION, length(hf))
  )
}

#' Edge rows for every game and offense: the EPA edges (0 when a side had none
#' of an edge's plays) and the priced success rate
#' @keywords internal
#' @noRd
.gs_edges <- function(p) {
  off <- p[!is.na(p$team_id) & !is.na(p$epa), , drop = FALSE]
  teams <- unique(off[, c("game_id", "team_id")])
  epa_edges <- setdiff(.GS_EDGE_ORDER, "success_rate")
  grid <- data.frame(
    game_id = rep(teams$game_id, each = length(epa_edges)),
    team_id = rep(teams$team_id, each = length(epa_edges)),
    edge = rep(epa_edges, times = nrow(teams)),
    stringsAsFactors = FALSE
  )
  masks <- list(
    turnovers = off$turnover, explosive_plays = off$explosive,
    red_zone = off$red_zone, late_downs = off$late_down
  )
  sums <- c(
    .gs_sum_by(off$epa, off$game_id, off$team_id, off$phase),
    unlist(lapply(names(masks), function(nm) {
      m <- masks[[nm]]
      .gs_sum_by(off$epa[m], off$game_id[m], off$team_id[m], rep(nm, sum(m)))
    }))
  )
  value <- unname(sums[paste(grid$game_id, grid$team_id, grid$edge, sep = "\r")])
  value[is.na(value)] <- 0
  epa <- data.frame(grid, value = value, points = value, stringsAsFactors = FALSE)

  scrim <- off[off$scrim, , drop = FALSE]
  g <- .gs_gid(scrim$game_id)
  na_nan <- function(x) ifelse(is.nan(x), NA_real_, x)
  g_rate <- .gs_agg(scrim$success, g, mean, NA_real_)
  e_gap <- .gs_agg(seq_along(g), g, function(i) {
    na_nan(mean(scrim$epa[i][scrim$success[i]]) - mean(scrim$epa[i][!scrim$success[i]]))
  }, NA_real_)
  side <- .gs_gid(paste(scrim$game_id, scrim$team_id))
  first <- !duplicated(side)
  rate <- .gs_agg(scrim$success, side, mean, NA_real_)
  n <- .gs_agg(scrim$success, side, length, NA_integer_)
  gpos <- g[first]
  sr <- data.frame(
    game_id = scrim$game_id[first],
    team_id = scrim$team_id[first],
    edge = rep("success_rate", sum(first)),
    value = rate,
    points = (rate - g_rate[gpos]) * n * e_gap[gpos],
    stringsAsFactors = FALSE
  )
  out <- rbind(epa, sr)
  out$edge_order <- match(out$edge, .GS_EDGE_ORDER) - 1L
  out$kind <- ifelse(out$edge %in% .GS_ACCOUNTING, "accounting", "split")
  out$unit <- rep("points", nrow(out))
  out
}

#' Each player's EPA as passer, rusher or receiver, and touchdowns (the
#' tiebreak)
#' @keywords internal
#' @noRd
.gs_players <- function(p) {
  roles <- lapply(c("passer", "rusher", "receiver"), function(role) {
    id_col <- paste0(role, "_player_id")
    if (!id_col %in% names(p)) return(NULL)
    # a NaN EPA stays in (and makes the player's sum NaN), as the null filter does in polars
    keep <- !is.na(p[[id_col]]) & (!is.na(p$epa) | is.nan(p$epa))
    data.frame(
      game_id = p$game_id[keep],
      team_id = p$team_id[keep],
      player_id = p[[id_col]][keep],
      player_name = p[[paste0(role, "_player_name")]][keep],
      epa = p$epa[keep],
      td = p[[paste0(role, "_td")]][keep],
      stringsAsFactors = FALSE
    )
  })
  r <- do.call(rbind, roles)
  if (is.null(r) || !nrow(r)) {
    return(data.frame(
      game_id = integer(), team_id = integer(), player_id = integer(), player_name = character(),
      metric = character(), value = double(), tiebreak = double(), stringsAsFactors = FALSE
    ))
  }
  k <- .gs_gid(paste(r$game_id, r$team_id, r$player_id))
  first <- !duplicated(k)
  data.frame(
    game_id = r$game_id[first],
    team_id = r$team_id[first],
    player_id = r$player_id[first],
    player_name = .gs_agg(r$player_name, k, function(v) v[!is.na(v)][1L], NA_character_),
    metric = rep("epa", sum(first)),
    value = .gs_agg(r$epa, k, sum, NA_real_),
    tiebreak = .gs_agg(r$td, k, sum, NA_real_),
    stringsAsFactors = FALSE
  )
}

# ---- the core: four normalized inputs onto the six frames ----

.GS_SCHEMAS <- list(
  summary = c(
    game_id = "integer", home_team_id = "integer", away_team_id = "integer",
    home_score = "integer", away_score = "integer", winner_team_id = "integer",
    loser_team_id = "integer", margin = "integer", decided = "logical",
    periods_agree = "logical", n_periods = "integer", overtime = "logical"
  ),
  edges = c(
    game_id = "integer", winner_team_id = "integer", loser_team_id = "integer",
    edge = "character", kind = "character", unit = "character", winner_value = "double",
    loser_value = "double", points_worth = "double", rank = "integer"
  ),
  moment = c(
    game_id = "integer", play_id = "character", order = "integer", period = "integer",
    clock = "character", team_id = "integer", text = "character", wpa = "double",
    winner_wpa = "double", home_score = "integer", away_score = "integer", rule = "character"
  ),
  periods = c(
    game_id = "integer", period = "integer", period_label = "character",
    is_overtime = "logical", home_pts = "integer", away_pts = "integer",
    home_cum = "integer", away_cum = "integer"
  ),
  runs = c(
    game_id = "integer", team_id = "integer", points = "integer", start_order = "integer",
    end_order = "integer", start_period = "integer", end_period = "integer",
    home_score_after = "integer", away_score_after = "integer"
  ),
  performers = c(
    game_id = "integer", team_id = "integer", player_id = "integer",
    player_name = "character", metric = "character", value = "double"
  )
)

#' The six frames from the normalized inputs (sdv-py
#' `sportsdataverse._common.game_story.game_story`)
#' @keywords internal
#' @noRd
.gs_core <- function(games, edges, plays, players) {
  # a game without both finals has no winner to explain
  games <- games[!is.na(games$home_score) & !is.na(games$away_score), , drop = FALSE]
  games <- games[!duplicated(games$game_id), , drop = FALSE]
  if (!nrow(games)) return(.gs_empty())
  home_won <- games$home_score >= games$away_score
  sides <- data.frame(
    games,
    decided = games$home_score != games$away_score,
    w = ifelse(home_won, games$home_team_id, games$away_team_id),
    l = ifelse(home_won, games$away_team_id, games$home_team_id),
    margin = abs(games$home_score - games$away_score)
  )
  sc <- .gs_scores(plays[plays$game_id %in% games$game_id, , drop = FALSE])
  periods <- .gs_periods(sides, sc)
  gp <- .gs_gid(periods$game_id)
  ix <- match(sides$game_id, unique(periods$game_id))
  home_sum <- .gs_agg(periods$home_pts, gp, sum, NA_integer_)[ix]
  away_sum <- .gs_agg(periods$away_pts, gp, sum, NA_integer_)[ix]
  agree <- home_sum == sides$home_score & away_sum == sides$away_score
  any_ot <- function(v) any(v, na.rm = TRUE)
  overtime <- .gs_agg(periods$is_overtime, gp, any_ot, NA)[ix]
  in_games <- players$game_id %in% games$game_id
  summary <- data.frame(
    sides[, c("game_id", "home_team_id", "away_team_id", "home_score", "away_score")],
    winner_team_id = ifelse(sides$decided, sides$w, NA_integer_),
    loser_team_id = ifelse(sides$decided, sides$l, NA_integer_),
    margin = sides$margin,
    decided = sides$decided,
    periods_agree = agree %in% TRUE,
    n_periods = .gs_agg(periods$period, gp, max, NA_integer_)[ix],
    overtime = overtime %in% TRUE
  )
  list(
    summary = .gs_frame(summary[order(summary$game_id), , drop = FALSE], "summary"),
    edges = .gs_frame(.gs_core_edges(sides, edges), "edges"),
    moment = .gs_frame(.gs_moment(sides, sc), "moment"),
    periods = .gs_frame(periods, "periods"),
    runs = .gs_frame(.gs_runs(sides, sc), "runs"),
    performers = .gs_frame(.gs_performers(players[in_games, , drop = FALSE]), "performers")
  )
}

#' Plays in order, the running score carried forward (0-0 before the first),
#' with each side's change
#' @keywords internal
#' @noRd
.gs_scores <- function(plays) {
  sc <- plays[order(plays$game_id, plays$order, na.last = FALSE), , drop = FALSE]
  g <- sc$game_id
  for (col in c("home_score", "away_score")) {
    x <- .gs_ffill(sc[[col]], g)
    x[is.na(x)] <- 0L
    sc[[col]] <- x
  }
  sc$period <- .gs_ffill(sc$period, g)
  prev <- function(x) {
    y <- .gs_lag(x, g)
    y[is.na(y)] <- 0L
    y
  }
  sc$dh <- sc$home_score - prev(sc$home_score)
  sc$da <- sc$away_score - prev(sc$away_score)
  rownames(sc) <- NULL
  sc
}

#' Each period's points from the running score: its last score less the
#' previous period's
#' @keywords internal
#' @noRd
.gs_periods <- function(sides, sc) {
  ok <- !is.na(sc$period)
  s <- sc[ok, , drop = FALSE]
  last <- !duplicated(paste(s$game_id, s$period), fromLast = TRUE)
  per <- data.frame(
    game_id = s$game_id[last], period = s$period[last],
    home_cum = s$home_score[last], away_cum = s$away_score[last]
  )
  per <- per[order(per$game_id, per$period), , drop = FALSE]
  g <- per$game_id
  reg <- sides$regulation_periods[match(g, sides$game_id)]
  lag0 <- function(x) {
    y <- .gs_lag(x, g)
    y[is.na(y)] <- 0L
    y
  }
  per$home_pts <- per$home_cum - lag0(per$home_cum)
  per$away_pts <- per$away_cum - lag0(per$away_cum)
  per$is_overtime <- per$period > reg
  per$period_label <- .gs_period_labels(per$period, reg)
  rownames(per) <- NULL
  per
}

#' `Q1`... within regulation (`H` for halves, `P` for hockey periods, bare
#' innings), then `OT`, `OT2`, ...
#' @keywords internal
#' @noRd
.gs_period_labels <- function(period, regulation) {
  prefix <- unname(c("2" = "H", "3" = "P", "4" = "Q", "9" = "")[as.character(regulation)])
  prefix[is.na(prefix)] <- ""
  ot <- period - regulation
  out <- ifelse(ot == 1L, "OT", paste0("OT", ot))
  out <- ifelse(period <= regulation, paste0(prefix, period), out)
  out[is.na(period) | is.na(regulation)] <- NA_character_
  out
}

#' The winner's edges, `points_worth` = the winner's points less the loser's,
#' ranked
#' @keywords internal
#' @noRd
.gs_core_edges <- function(sides, edges) {
  key <- function(g, t) ifelse(is.na(t), NA_character_, paste(g, t))
  ek <- key(edges$game_id, edges$team_id)
  w <- edges[!is.na(ek) & ek %in% key(sides$game_id, sides$w), , drop = FALSE]
  lo <- edges[!is.na(ek) & ek %in% key(sides$game_id, sides$l), , drop = FALSE]
  wk <- paste(w$game_id, w$edge, sep = "\r")
  lk <- paste(lo$game_id, lo$edge, sep = "\r")
  keys <- unique(c(wk, lk))
  wi <- match(keys, wk)
  li <- match(keys, lk)
  coal <- function(col) ifelse(is.na(wi), lo[[col]][li], w[[col]][wi])
  out <- data.frame(
    game_id = coal("game_id"), edge = coal("edge"), edge_order = coal("edge_order"),
    kind = coal("kind"), unit = coal("unit"),
    winner_value = w$value[wi], loser_value = lo$value[li],
    points_worth = w$points[wi] - lo$points[li],
    stringsAsFactors = FALSE
  )
  si <- match(out$game_id, sides$game_id)
  decided <- sides$decided[si]
  # on a tie there is no winner: the home side's view, with NA team ids so it is never read as one
  out$winner_team_id <- ifelse(decided, sides$w[si], NA_integer_)
  out$loser_team_id <- ifelse(decided, sides$l[si], NA_integer_)
  pw <- ifelse(is.na(out$points_worth), -Inf, out$points_worth)
  out <- out[order(out$game_id, -pw, out$edge_order), , drop = FALSE]
  out$rank <- .gs_seq(out$game_id)
  out
}

#' The play with the largest `|wpa|` (earliest on ties); with no `wpa`, the
#' winner's first score after the last play it was level or behind after
#' @keywords internal
#' @noRd
.gs_moment <- function(sides, sc) {
  v <- sc[!is.na(sc$wpa), , drop = FALSE]
  v <- v[order(v$game_id, -abs(v$wpa), v$order, na.last = FALSE), , drop = FALSE]
  wp <- v[!duplicated(v$game_id), , drop = FALSE]
  wp$rule <- rep("max_abs_wpa", nrow(wp))
  no_wp <- sides$game_id[sides$decided & !sides$game_id %in% wp$game_id]
  lead <- sc[sc$game_id %in% no_wp, , drop = FALSE]
  si <- match(lead$game_id, sides$game_id)
  w_home <- .gs_same(sides$w[si], sides$home_team_id[si])
  g <- lead$game_id
  m <- ifelse(w_home, lead$home_score - lead$away_score, lead$away_score - lead$home_score)
  i <- .gs_seq(g)
  # the last play the winner was level or behind after (0: 0-0 before the first play)
  # ponytail: a stale row that reads level or behind late in a game moves the moment to the winner's
  # next score; skipping rows whose running score goes back would keep it, at the cost of real corrections
  k <- if (length(g)) stats::ave(ifelse(m <= 0, i, 0L), g, FUN = max) else integer()
  # the winner's first own score after it: the winner leads on every play from there to the end,
  # and a correction to the other side's score is not a score; plays that end level or behind give none
  own <- ifelse(w_home, lead$dh, lead$da)
  hit <- lead[i > k & own > 0, , drop = FALSE]
  deciding <- hit[!duplicated(hit$game_id), , drop = FALSE]
  deciding$rule <- rep("deciding_score", nrow(deciding))
  cols <- c(.GS_PLAY_COLS, "rule")
  both <- rbind(wp[, cols, drop = FALSE], deciding[, cols, drop = FALSE])
  bi <- match(both$game_id, sides$game_id)
  both$winner_wpa <- ifelse(
    !sides$decided[bi], NA_real_,
    ifelse(.gs_same(sides$w[bi], sides$home_team_id[bi]), both$wpa, -both$wpa)
  )
  both[order(both$game_id), , drop = FALSE]
}

#' Each side's largest unanswered run (earliest on ties). A score correction
#' stays in the run in progress and counts against its side; both sides
#' scoring on one row answers any run.
#' @keywords internal
#' @noRd
.gs_runs <- function(sides, sc) {
  ch <- sc[sc$dh != 0L | sc$da != 0L, , drop = FALSE]
  if (!nrow(ch)) return(data.frame())
  dh <- ch$dh
  da <- ch$da
  s <- ifelse(
    dh > 0 & da <= 0, "home",
    ifelse(da > 0 & dh <= 0, "away", ifelse(dh > 0 | da > 0, "both", NA_character_))
  )
  g <- ch$game_id
  prev <- .gs_lag(.gs_ffill(s, g), g)
  new <- !is.na(s) & (is.na(prev) | s != prev)
  run <- stats::ave(as.integer(new), g, FUN = cumsum)
  side <- .gs_ffill(s, g)
  keep <- side %in% c("home", "away")
  ch <- ch[keep, , drop = FALSE]
  side <- side[keep]
  pts <- ifelse(side == "home", ch$dh, ch$da)
  k <- .gs_gid(paste(ch$game_id, run[keep]))
  first <- !duplicated(k)
  last <- .gs_last_idx(k)[first]
  runs <- data.frame(
    game_id = ch$game_id[first],
    side = side[first],
    points = .gs_agg(pts, k, sum, NA_integer_),
    start_order = ch$order[first],
    end_order = ch$order[last],
    start_period = ch$period[first],
    end_period = ch$period[last],
    home_score_after = ch$home_score[last],
    away_score_after = ch$away_score[last],
    stringsAsFactors = FALSE
  )
  o <- order(runs$game_id, runs$side, -runs$points, runs$start_order, na.last = FALSE)
  runs <- runs[o, , drop = FALSE]
  runs <- runs[!duplicated(paste(runs$game_id, runs$side)), , drop = FALSE]
  si <- match(runs$game_id, sides$game_id)
  runs$team_id <- ifelse(runs$side == "home", sides$home_team_id[si], sides$away_team_id[si])
  runs[order(runs$game_id, runs$side != "home"), , drop = FALSE]
}

#' Each side's top player by EPA, then touchdowns, then the smaller id
#' @keywords internal
#' @noRd
.gs_performers <- function(players) {
  x <- players[!is.na(players$value) & !is.na(players$team_id), , drop = FALSE]
  tb <- ifelse(is.na(x$tiebreak), -Inf, x$tiebreak)
  x <- x[order(x$game_id, x$team_id, -x$value, -tb, x$player_id, na.last = FALSE), , drop = FALSE]
  x[!duplicated(paste(x$game_id, x$team_id)), , drop = FALSE]
}

# ---- small vector helpers (rows sorted by group; group ids never NA) ----

#' `x %in% TRUE` after `as.logical()`: NA and FALSE are both FALSE
#' @keywords internal
#' @noRd
.gs_true <- function(x) as.logical(x) %in% TRUE

#' An id column as R integer (an `integer64` converts exactly or to NA)
#' @keywords internal
#' @noRd
.gs_int <- function(x) {
  if (inherits(x, "integer64")) {
    rlang::check_installed("bit64")
    return(bit64::as.integer.integer64(x))
  }
  as.integer(x)
}

#' A play id as character, never through scientific notation
#' @keywords internal
#' @noRd
.gs_id_chr <- function(x) {
  if (inherits(x, "integer64")) {
    rlang::check_installed("bit64")
    return(bit64::as.character.integer64(x))
  }
  if (is.double(x)) {
    if (any(abs(x) > 2^53, na.rm = TRUE)) {
      cli::cli_warn("{.field id} arrived as a double; ids above 2^53 may already be rounded.")
    }
    return(ifelse(is.na(x), NA_character_, sprintf("%.0f", x)))
  }
  as.character(x)
}

#' Both non-NA and equal
#' @keywords internal
#' @noRd
.gs_same <- function(a, b) !is.na(a) & !is.na(b) & a == b

#' Group index in order of first appearance
#' @keywords internal
#' @noRd
.gs_gid <- function(k) match(k, unique(k))

#' One value per group (first-appearance order), `f` applied to the group's
#' elements; `empty` sets the type
#' @keywords internal
#' @noRd
.gs_agg <- function(x, gi, f, empty) {
  if (!length(gi)) return(empty[0])
  unname(vapply(split(x, gi), f, empty))
}

#' Sum of `x` per `(game, team, edge)`, named by the `\r`-joined key
#' @keywords internal
#' @noRd
.gs_sum_by <- function(x, game_id, team_id, edge) {
  if (!length(x)) return(double())
  k <- paste(game_id, team_id, edge, sep = "\r")
  vapply(split(x, factor(k, levels = unique(k))), sum, double(1))
}

#' 1, 2, ... within each run of equal `g`
#' @keywords internal
#' @noRd
.gs_seq <- function(g) {
  if (!length(g)) return(integer())
  stats::ave(rep(1L, length(g)), g, FUN = cumsum)
}

#' For each element, the index of its group's last element
#' @keywords internal
#' @noRd
.gs_last_idx <- function(g) {
  if (!length(g)) return(integer())
  ends <- which(!duplicated(g, fromLast = TRUE))
  ends[match(g, g[ends])]
}

#' The previous element within the group (NA at each group's start)
#' @keywords internal
#' @noRd
.gs_lag <- function(x, g) {
  n <- length(x)
  if (!n) return(x)
  out <- x[c(NA_integer_, seq_len(n - 1L))]
  out[c(TRUE, g[-1L] != g[-n])] <- NA
  out
}

#' The last non-NA value carried forward within the group
#' @keywords internal
#' @noRd
.gs_ffill <- function(x, g) {
  n <- length(x)
  if (!n) return(x)
  i <- cummax(ifelse(is.na(x), 0L, seq_len(n)))
  i[i == 0L] <- NA_integer_
  i[!is.na(i) & g[i] != g] <- NA_integer_
  x[i]
}

#' Select a frame's schema columns in order, cast, as a tibble
#' @keywords internal
#' @noRd
.gs_frame <- function(df, name) {
  schema <- .GS_SCHEMAS[[name]]
  cast <- list(
    integer = as.integer, double = as.double,
    character = as.character, logical = as.logical
  )
  cols <- lapply(names(schema), function(col) cast[[schema[[col]]]](df[[col]]))
  names(cols) <- names(schema)
  tibble::as_tibble(cols)
}

#' The six frames with zero rows
#' @keywords internal
#' @noRd
.gs_empty <- function() {
  lapply(.GS_SCHEMAS, function(schema) {
    cols <- lapply(schema, function(type) vector(type, 0L))
    tibble::as_tibble(cols)
  })
}

# ESPN college football injury and usage release loaders, ported from
# sportsdataverse-py (sportsdataverse/cfb/cfb_loaders.py, and
# sportsdataverse/football/_usage_split.py for the usage_players /
# usage_position_groups post hook). Each reads one parquet per season from
# the espn_cfb_injuries / espn_cfb_usage_* tags on sportsdataverse-data.

# One loader body for every tag here and in load_cfb_releases.R: the file is
# <tag>/<tag minus espn_cfb_>_<season>.parquet, and `source` names the data in messages.
.load_cfb_espn_release <- function(tag, seasons, first_season, label, ...,
                                   dbConnection = NULL, tablename = NULL, post = identity,
                                   default = FALSE, source = "ESPN college football") {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)

  in_db <- !is.null(dbConnection) && !is.null(tablename)

  current <- most_recent_cfb_season()
  # `seasons = TRUE` or the loader's default season (`default = missing(seasons)`).
  default <- isTRUE(default) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- first_season:current

  stopifnot(is.numeric(seasons),
            all(seasons >= first_season),
            all(seasons <= current))

  # No seasons, no URLs: paste0() would otherwise build one file name with no season.
  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 tag, "/", sub("^espn_cfb_", "", tag), "_", seasons, ".parquet", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, parquet_from_url, seasons, in_db = in_db, default = default,
                             tablename = tablename, release = paste(source, label),
                             call = rlang::caller_env())
  read_any <- ncol(out) > 0L
  out <- post(out)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (read_any) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data(paste(source, label, "from the SportsDataverse data repo"), Sys.time())
  }
  return(out)
}

# sdv-py casts these ESPN ids to Int64 whatever dtype a release stored them as.
.cfb_injury_ids_to_integer <- function(df) {
  for (col in intersect(c("team_id", "athlete_id"), names(df))) {
    x <- df[[col]]
    if (is.integer(x)) next
    # Cast only when every non-missing value is a whole number ("" reads as
    # missing); otherwise leave the column as the file stored it.
    chr <- trimws(as.character(x))
    chr[chr %in% ""] <- NA_character_
    ok <- is.na(chr) | grepl("^-?[0-9]+(\\.0+)?$", chr)
    if (all(ok)) data.table::set(df, j = col, value = as.integer(sub("\\.0+$", "", chr)))
  }
  df
}

# The usage_players / usage_position_groups columns in documented order, with
# their R types (sdv-py loader_schemas; player_id is published as an integer).
.load_cfb_usage_players_cols <- c(
  season = "integer",
  pos_team_id = "integer",
  pos_team = "character",
  player_id = "integer",
  player_name = "character",
  position_group = "character",
  rushes = "integer",
  targets = "integer",
  receptions = "integer",
  touches = "integer",
  opportunities = "integer",
  rush_yards = "double",
  receiving_yards = "double",
  first_downs = "integer",
  touchdowns = "integer",
  fd_or_td = "integer",
  explosive_plays = "integer",
  successful_plays = "integer",
  epa = "double",
  rush_epa = "double",
  target_epa = "double",
  rz_rushes = "integer",
  rz_targets = "integer",
  rz_touches = "integer",
  rz_touchdowns = "integer",
  so_rushes = "integer",
  so_targets = "integer",
  so_touches = "integer",
  so_touchdowns = "integer",
  third_down_opportunities = "integer",
  third_down_conversions = "integer",
  third_down_expected = "double",
  team_targets = "integer",
  team_first_downs = "integer",
  team_touches = "integer",
  games = "integer",
  fd_td_rate = "double",
  explosive_rate = "double",
  success_rate = "double",
  epa_per_opportunity = "double",
  rz_touchdown_rate = "double",
  so_touchdown_rate = "double",
  third_down_rate = "double",
  third_down_over_expected = "double",
  epa_per_rush = "double",
  epa_per_target = "double",
  target_share = "double",
  first_down_share = "double",
  touch_share = "double",
  air_yards = "double",
  air_yards_targets = "integer",
  team_rz_touches = "integer",
  team_rz_targets = "integer",
  adot = "double",
  rz_touch_share = "double",
  rz_target_share = "double"
)

.load_cfb_usage_position_groups_cols <- c(
  season = "integer",
  pos_team_id = "integer",
  pos_team = "character",
  position_group = "character",
  rushes = "integer",
  targets = "integer",
  receptions = "integer",
  touches = "integer",
  opportunities = "integer",
  rush_yards = "double",
  receiving_yards = "double",
  first_downs = "integer",
  touchdowns = "integer",
  fd_or_td = "integer",
  explosive_plays = "integer",
  successful_plays = "integer",
  epa = "double",
  rush_epa = "double",
  target_epa = "double",
  rz_rushes = "integer",
  rz_targets = "integer",
  rz_touches = "integer",
  rz_touchdowns = "integer",
  so_rushes = "integer",
  so_targets = "integer",
  so_touches = "integer",
  so_touchdowns = "integer",
  third_down_opportunities = "integer",
  third_down_conversions = "integer",
  third_down_expected = "double",
  team_targets = "integer",
  team_first_downs = "integer",
  team_touches = "integer",
  games = "integer",
  fd_td_rate = "double",
  explosive_rate = "double",
  success_rate = "double",
  epa_per_opportunity = "double",
  rz_touchdown_rate = "double",
  so_touchdown_rate = "double",
  third_down_rate = "double",
  third_down_over_expected = "double",
  epa_per_rush = "double",
  epa_per_target = "double",
  target_share = "double",
  first_down_share = "double",
  touch_share = "double",
  air_yards = "double",
  air_yards_targets = "integer",
  team_rz_touches = "integer",
  team_rz_targets = "integer",
  adot = "double",
  rz_touch_share = "double",
  rz_target_share = "double"
)

# Documented columns and R types of the other ten loaders, in the order their
# roxygen tables list them (sdv-py loader_schemas). .cfb_conform() returns them
# with zero rows when no season is read, and puts them first otherwise.
.cfb_espn_cols <- list(
  load_cfb_injuries = c(
    as_of_date = "Date",
    league = "character",
    season = "integer",
    team_id = "integer",
    team_display_name = "character",
    injury_id = "integer",
    athlete_id = "integer",
    athlete_display_name = "character",
    athlete_short_name = "character",
    athlete_position = "character",
    athlete_position_name = "character",
    status = "character",
    injury_date = "character",
    type_id = "integer",
    type_name = "character",
    type_abbreviation = "character",
    type_description = "character",
    detail_type = "character",
    detail_location = "character",
    detail_detail = "character",
    detail_side = "character",
    detail_return_date = "character",
    detail_fantasy_status = "character",
    short_comment = "character",
    long_comment = "character",
    source_id = "integer",
    source_description = "character"
  ),
  load_cfb_usage_tackles = c(
    season = "integer",
    def_pos_team_id = "integer",
    def_pos_team = "character",
    player_id = "integer",
    player_name = "character",
    position_group = "character",
    tackles = "integer",
    assists = "integer",
    scrimmage_tackle_points = "double",
    tackle_points = "double",
    games = "integer",
    team_tackle_points = "double",
    team_scrimmage_tackle_points = "double",
    tackle_share = "double"
  ),
  load_cfb_usage_position_group_tackles = c(
    season = "integer",
    def_pos_team_id = "integer",
    def_pos_team = "character",
    position_group = "character",
    tackles = "integer",
    assists = "integer",
    scrimmage_tackle_points = "double",
    tackle_points = "double",
    games = "integer",
    team_tackle_points = "double",
    team_scrimmage_tackle_points = "double",
    tackle_share = "double"
  ),
  load_cfb_usage_teams = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    plays = "integer",
    rushes = "integer",
    targets = "integer",
    completions = "integer",
    first_downs = "integer",
    touchdowns = "integer",
    explosive_plays = "integer",
    successful_plays = "integer",
    epa = "double",
    third_down_opportunities = "integer",
    third_down_conversions = "integer",
    third_down_expected = "double",
    rz_plays = "integer",
    rz_successes = "integer",
    rz_epa = "double",
    rz_touchdowns = "integer",
    rz_targets = "integer",
    rz_rushes = "integer",
    rz_trips = "integer",
    rz_points = "double",
    so_plays = "integer",
    so_successes = "integer",
    so_epa = "double",
    so_touchdowns = "integer",
    so_targets = "integer",
    so_rushes = "integer",
    so_trips = "integer",
    so_points = "double",
    games = "integer",
    success_rate = "double",
    explosive_rate = "double",
    epa_per_play = "double",
    third_down_rate = "double",
    third_down_over_expected = "double",
    rz_touchdown_rate = "double",
    rz_points_per_trip = "double",
    rz_success_rate = "double",
    rz_epa_per_play = "double",
    so_touchdown_rate = "double",
    so_points_per_trip = "double",
    so_success_rate = "double",
    so_epa_per_play = "double",
    touches = "integer",
    rz_touches = "integer",
    so_touches = "integer"
  ),
  load_cfb_usage_drive_scripting = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    script = "character",
    drives = "integer",
    plays = "integer",
    epa = "double",
    successes = "integer",
    yards = "double",
    points = "double",
    touchdowns = "integer",
    scoring_opps = "integer",
    games = "integer",
    epa_per_play = "double",
    success_rate = "double",
    yards_per_play = "double",
    points_per_drive = "double",
    touchdown_rate = "double",
    scoring_opp_rate = "double"
  ),
  load_cfb_usage_st_kickers = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    player_id = "integer",
    player_name = "character",
    kickoffs = "integer",
    kickoff_yards = "double",
    kickoff_touchbacks = "integer",
    kickoff_onside = "integer",
    kickoff_out_of_bounds = "integer",
    kickoff_returns_allowed = "integer",
    kickoff_return_yards_allowed = "double",
    kickoff_return_tds_allowed = "integer",
    kickoff_epa = "double",
    fg_attempts = "integer",
    fg_made = "integer",
    fg_blocked = "integer",
    fg_0_39_attempts = "integer",
    fg_0_39_made = "integer",
    fg_40_49_attempts = "integer",
    fg_40_49_made = "integer",
    fg_50_plus_attempts = "integer",
    fg_50_plus_made = "integer",
    fg_epa = "double",
    xp_attempts = "integer",
    xp_made = "integer",
    fg_long = "double",
    games = "integer",
    kickoff_avg = "double",
    kickoff_touchback_rate = "double",
    kickoff_return_avg_allowed = "double",
    fg_pct = "double",
    xp_pct = "double"
  ),
  load_cfb_usage_st_punters = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    player_id = "integer",
    player_name = "character",
    punts = "integer",
    punt_yards = "double",
    punt_touchbacks = "integer",
    punt_inside_20 = "integer",
    punt_fair_catches = "integer",
    punt_downed = "integer",
    punt_out_of_bounds = "integer",
    punt_blocked = "integer",
    punt_returns_allowed = "integer",
    punt_return_yards_allowed = "double",
    punt_return_tds_allowed = "integer",
    punt_epa = "double",
    punt_long = "double",
    games = "integer",
    punt_net_yards = "double",
    punt_avg = "double",
    punt_net_avg = "double",
    punt_inside_20_rate = "double",
    punt_return_avg_allowed = "double"
  ),
  load_cfb_usage_st_returners = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    player_id = "integer",
    player_name = "character",
    kick_returns = "integer",
    kick_return_yards = "double",
    kick_return_tds = "integer",
    kick_return_epa = "double",
    punt_returns = "integer",
    punt_return_yards = "double",
    punt_return_tds = "integer",
    punt_return_epa = "double",
    kick_return_long = "double",
    punt_return_long = "double",
    games = "integer",
    kick_return_avg = "double",
    punt_return_avg = "double"
  ),
  load_cfb_usage_st_blocks = c(
    season = "integer",
    def_pos_team_id = "integer",
    def_pos_team = "character",
    player_id = "integer",
    player_name = "character",
    punt_blocks = "integer",
    fg_blocks = "integer",
    blocks = "integer",
    games = "integer"
  ),
  load_cfb_usage_st_team = c(
    season = "integer",
    pos_team_id = "integer",
    pos_team = "character",
    kickoffs = "integer",
    kickoff_touchbacks = "integer",
    kickoff_returns_allowed = "integer",
    kickoff_return_yards_allowed = "double",
    kickoff_return_tds_allowed = "integer",
    kickoff_epa = "double",
    kick_returns = "integer",
    kick_return_yards = "double",
    kick_return_tds = "integer",
    kick_return_epa = "double",
    punts = "integer",
    punt_yards = "double",
    punt_touchbacks = "integer",
    punts_blocked = "integer",
    punt_returns_allowed = "integer",
    punt_return_yards_allowed = "double",
    punt_return_tds_allowed = "integer",
    punt_epa = "double",
    punt_returns = "integer",
    punt_return_yards = "double",
    punt_return_tds = "integer",
    punt_return_epa = "double",
    fg_attempts = "integer",
    fg_made = "integer",
    fgs_blocked = "integer",
    fg_epa = "double",
    punt_blocks_by = "integer",
    fg_blocks_by = "integer",
    games = "integer",
    punt_net_yards = "double",
    kickoff_touchback_rate = "double",
    kickoff_return_avg_allowed = "double",
    fg_pct = "double",
    punt_avg = "double",
    punt_net_avg = "double",
    punt_return_avg_allowed = "double",
    kick_return_avg = "double",
    punt_return_avg = "double"
  )
)

# A zero-length vector of a documented type.
.cfb_empty_col <- function(type) {
  if (identical(type, "Date")) as.Date(character()) else vector(type, 0L)
}

# Shape a loaded frame like sdv-py's loaders: a load that read no file returns
# the documented columns with zero rows; an all-NA logical column (a column a
# season published untyped) takes its documented type; the documented columns
# come first, in order, and any undocumented column after them. Seasons whose
# files list the same columns in another order (st_team 2013 and 2023) come
# back in one order.
.cfb_conform <- function(df, documented) {
  if (!ncol(df)) {
    return(data.table::as.data.table(lapply(documented, .cfb_empty_col)))
  }
  for (col in intersect(names(documented), names(df))) {
    x <- df[[col]]
    if (is.logical(x) && documented[[col]] != "logical" && all(is.na(x))) {
      data.table::set(df, j = col, value = match.fun(paste0("as.", documented[[col]]))(x))
    }
  }
  keep <- intersect(names(documented), names(df))
  data.table::setcolorder(df, c(keep, setdiff(names(df), keep)))
  df
}

# The columns a file built before each was added lacks: the rush / target EPA
# split, then aDOT and the red-zone shares, on players and position groups; the
# touch totals on teams. The 2004 texts never name a kicker ("Razorbacks kickoff"),
# so that season's kickers file leaves out four kickoff columns.
.cfb_usage_late_cols <- c(
  "rush_epa", "target_epa", "epa_per_rush", "epa_per_target", "air_yards", "air_yards_targets",
  "adot", "team_rz_touches", "team_rz_targets", "rz_touch_share", "rz_target_share"
)
.cfb_team_touch_cols <- c("touches", "rz_touches", "so_touches")
.cfb_kickoff_cols <- c(
  "kickoff_onside", "kickoff_out_of_bounds", "kickoff_return_tds_allowed", "kickoff_epa"
)

# Port of sdv-py's _with_split(): add the `fill` columns a file lacks as NA of
# their documented type; give an all-NA column (the untyped position_group of
# 2004-2013) its documented type; put the documented columns first, in order, and
# any undocumented column after them. Only `fill` is added: any other documented
# column a release drops stays missing.
.cfb_usage_fill <- function(df, documented, fill = .cfb_usage_late_cols) {
  if (ncol(df)) {
    for (col in setdiff(fill, names(df))) {
      data.table::set(df, j = col, value = .cfb_empty_col(documented[[col]])[rep(1L, nrow(df))])
    }
  }
  .cfb_conform(df, documented)
}

#' **Load ESPN college football injury reports from the SportsDataverse data repo**
#' @name load_cfb_injuries
NULL
#' @title
#' **Load ESPN college football injury reports from the SportsDataverse data repo**
#' @rdname load_cfb_injuries
#' @author Saiem Gilani
#' @description
#'   Loads ESPN's college football injury list as captured daily (a few days missed): one row per
#'   listed injury per `as_of_date`, so an injury that stays listed repeats on every snapshot.
#'   Filter to one `as_of_date` for the list on that day. ESPN lists few college injuries (3 teams
#'   in 2026). Capture began 2026-09-03; ESPN serves only the current list, so earlier dates cannot
#'   be backfilled. `team_id` and `athlete_id` are cast to integer. Published to the
#'   `espn_cfb_injuries` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2026 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2026)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name              |types     |description |
#'    |----------------------|----------|:-----------|
#'    |as_of_date            |Date      |UTC date the snapshot was taken. ESPN reports current state only, so the file stacks one snapshot per day (a rerun replaces that day's rows). |
#'    |league                |character |League slug of the ESPN injuries endpoint (always cfb here). |
#'    |season                |integer   |Season year ESPN's injuries payload reports. |
#'    |team_id               |integer   |ESPN team id (Int64; joins to the ESPN roster and schedule assets). |
#'    |team_display_name     |character |Team's full display name on ESPN (e.g. Florida Gators). |
#'    |injury_id             |integer   |ESPN identifier of the injury record. |
#'    |athlete_id            |integer   |ESPN athlete id (Int64), recovered from the player-card link (or the headshot URL) because ESPN omits athlete.id on this endpoint. |
#'    |athlete_display_name  |character |Athlete's full name on ESPN. |
#'    |athlete_short_name    |character |Athlete's short name on ESPN (e.g. K. Jackson). |
#'    |athlete_position      |character |Position abbreviation (e.g. WR, PK). |
#'    |athlete_position_name |character |Position name (e.g. Wide Receiver). |
#'    |status                |character |Injury status as displayed (e.g. Out, Active). |
#'    |injury_date           |character |Date and time ESPN gives the injury record, ISO 8601 in UTC (e.g. 2020-11-21T18:31Z); can be seasons older than as_of_date. |
#'    |type_id               |integer   |ESPN identifier of the injury status type. |
#'    |type_name             |character |ESPN constant naming the injury status (e.g. INJURY_STATUS_OUT). |
#'    |type_abbreviation     |character |Injury status abbreviation (e.g. O, A). |
#'    |type_description      |character |Injury status in lower case (e.g. out, active). |
#'    |detail_type           |character |Body part or kind of injury from ESPN's details object; null in every CFB row published so far (ESPN sends no details for these records). |
#'    |detail_location       |character |Body region of the injury; null in every CFB row published so far. |
#'    |detail_detail         |character |Finer detail of the injury; null in every CFB row published so far. |
#'    |detail_side           |character |Side of the body injured; null in every CFB row published so far. |
#'    |detail_return_date    |character |Expected return date; null in every CFB row published so far. |
#'    |detail_fantasy_status |character |Fantasy-game status description; null in every CFB row published so far. |
#'    |short_comment         |character |Short news note on the injury. |
#'    |long_comment          |character |Longer news note on the injury. |
#'    |source_id             |integer   |ESPN identifier of the injury record's source. |
#'    |source_description    |character |Where ESPN's injury record came from (e.g. basic/manual). |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_injuries(2026))
#' }
#' @export
load_cfb_injuries <- function(seasons = most_recent_cfb_season(), ...,
                              dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_injuries", seasons, 2026, "injury reports", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(.cfb_injury_ids_to_integer(df), .cfb_espn_cols$load_cfb_injuries))
}


#' **Load ESPN college football player usage from the SportsDataverse data repo**
#' @name load_cfb_usage_players
NULL
#' @title
#' **Load ESPN college football player usage from the SportsDataverse data repo**
#' @rdname load_cfb_usage_players
#' @author Saiem Gilani
#' @description
#'   Loads season-level offensive usage, one row per player and team: rushes, targets, touches,
#'   red-zone and scoring-opportunity usage, third downs, EPA (split into rush and target EPA),
#'   depth of target and the player's share of the team's targets, first downs, touches and red-zone
#'   work. `position_group` is null for seasons whose play-by-play carried no participant positions
#'   (2004-2013). ESPN's text names the spot a throw went to from 2025, so `air_yards` is 0 and
#'   `adot` is `NA` for nearly every player before then. The rush / target EPA split, depth of target
#'   and red-zone shares are added as `NA` when a season's file predates them, and the documented
#'   columns come first in the documented order. Published to the `espn_cfb_usage_players` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                 |types     |description |
#'    |-------------------------|----------|:-----------|
#'    |season                   |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id              |integer   |ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                 |character |Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |player_id                |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name              |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |position_group           |character |Position group of the player (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...) resolved from the play participants' ESPN position ids; null when no participant row carried a position for the player; the season row carries his most frequent non-null group, so a game with no group does not split his season. |
#'    |rushes                   |integer   |Rushing attempts on which the player was the rusher, on standing scrimmage plays (plays nullified by penalty are excluded). |
#'    |targets                  |integer   |Pass targets on which the player was the receiver, complete or not, on standing scrimmage plays. |
#'    |receptions               |integer   |Targets the player caught (completed passes). |
#'    |touches                  |integer   |Rushes plus receptions. |
#'    |opportunities            |integer   |Rushes plus targets -- the denominator of the per-opportunity rates. |
#'    |rush_yards               |double    |Yards gained on the player's rushes (yds_rushed, falling back to the play's statYardage). |
#'    |receiving_yards          |double    |Yards gained on the player's receptions (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
#'    |first_downs              |integer   |Rushes and targets of the player that created a first down (first_down_created). |
#'    |touchdowns               |integer   |Rushes and targets of the player that scored an offensive touchdown. |
#'    |fd_or_td                 |integer   |Rushes and targets of the player that produced a first down or an offensive touchdown (a play counts once even when both flags are set). |
#'    |explosive_plays          |integer   |Rushes and targets of the player flagged EPA_explosive on the play-by-play. |
#'    |successful_plays         |integer   |Rushes and targets of the player flagged EPA_success (positive EPA) on the play-by-play. |
#'    |epa                      |double    |Play EPA summed over the player's rushes and targets. |
#'    |rush_epa                 |double    |Play EPA summed over the player's rushes, the rush part of epa (a rush with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
#'    |target_epa               |double    |Play EPA summed over the player's targets, the target part of epa (a target with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
#'    |rz_rushes                |integer   |Rushes by the player snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
#'    |rz_targets               |integer   |Targets of the player snapped in the red zone. |
#'    |rz_touches               |integer   |Touches (rushes plus receptions) by the player snapped in the red zone. |
#'    |rz_touchdowns            |integer   |Red-zone rushes and targets of the player that scored an offensive touchdown. |
#'    |so_rushes                |integer   |Rushes by the player snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
#'    |so_targets               |integer   |Targets of the player snapped in scoring-opportunity territory. |
#'    |so_touches               |integer   |Touches (rushes plus receptions) by the player snapped in scoring-opportunity territory. |
#'    |so_touchdowns            |integer   |Scoring-opportunity rushes and targets of the player that scored an offensive touchdown. |
#'    |third_down_opportunities |integer   |Rushes and targets of the player that came on third down. |
#'    |third_down_conversions   |integer   |Third-down rushes and targets of the player that converted (a first down or an offensive touchdown). |
#'    |third_down_expected      |double    |Expected third-down conversions for the player: the league's bundled third-down yards-to-go conversion curve summed over the third-down opportunities; null when no curve was available. |
#'    |team_targets             |integer   |The team's targets over the same games, counting every standing scrimmage target whether or not a receiver was attributed -- the denominator of target_share. |
#'    |team_first_downs         |integer   |The team's first downs created on standing scrimmage plays over the same games -- the denominator of first_down_share. |
#'    |team_touches             |integer   |The team's rushes plus completions over the same games -- the denominator of touch_share. |
#'    |games                    |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |fd_td_rate               |double    |fd_or_td / opportunities: the share of opportunities that produced a first down or an offensive touchdown; null with no opportunities. |
#'    |explosive_rate           |double    |explosive_plays / opportunities; null with no opportunities. |
#'    |success_rate             |double    |successful_plays / opportunities; null with no opportunities. |
#'    |epa_per_opportunity      |double    |epa / opportunities; null with no opportunities. |
#'    |rz_touchdown_rate        |double    |rz_touchdowns / rz_touches; null with no red-zone touches. |
#'    |so_touchdown_rate        |double    |so_touchdowns / so_touches; null with no scoring-opportunity touches. |
#'    |third_down_rate          |double    |third_down_conversions / third_down_opportunities; null with no third downs. |
#'    |third_down_over_expected |double    |third_down_conversions minus third_down_expected: conversions above the distance-adjusted expectation; null when no curve was available. |
#'    |epa_per_rush             |double    |rush_epa / rushes; null with no rushes or when rush_epa is null. |
#'    |epa_per_target           |double    |target_epa / targets; null with no targets or when target_epa is null. It counts only targets with a named receiver. The play-by-play names the receiver on nearly every completion but not on every incompletion, so it runs above a rate over all of the team's targets in every season; the named targets are 65-71% caught in most seasons (the team completion rate is 56-62%), 74-89% in 2008 and 2021-2024, and 99.7% in 2004. |
#'    |target_share             |double    |targets / team_targets: the player's share of the team's targets over the same games. |
#'    |first_down_share         |double    |first_downs / team_first_downs: the player's share of the team's first downs. |
#'    |touch_share              |double    |touches / team_touches: the player's share of the team's touches. |
#'    |air_yards                |double    |Air yards summed over the player's targets that carry them (the play's air_yards: yards from the line of scrimmage to the catch or thrown-to spot the play text names); a target with no spot, such as most interceptions, adds nothing -- the numerator of adot. |
#'    |air_yards_targets        |integer   |The player's targets that carry air yards -- the denominator of adot; at most targets, fewer where the play text names no catch or thrown-to spot. |
#'    |team_rz_touches          |integer   |The team's red-zone touches (rushes plus completions on standing scrimmage plays snapped 20 or fewer yards from the end zone, the rz_touches definition) over the same games, whether or not a player was attributed -- the denominator of rz_touch_share. |
#'    |team_rz_targets          |integer   |The team's red-zone targets (standing scrimmage targets snapped 20 or fewer yards from the end zone) over the same games, whether or not a receiver was attributed -- the denominator of rz_target_share. |
#'    |adot                     |double    |Average depth of target: air_yards / air_yards_targets, the summed air yards over the targets that carry them (a season value is never a mean of game averages); null with no such target. |
#'    |rz_touch_share           |double    |rz_touches / team_rz_touches: the player's share of the team's red-zone touches; null with no team red-zone touches. |
#'    |rz_target_share          |double    |rz_targets / team_rz_targets: the player's share of the team's red-zone targets; null with no team red-zone targets. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_players(2024))
#' }
#' @export
load_cfb_usage_players <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_players", seasons, 2004, "player usage", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_usage_fill(df, .load_cfb_usage_players_cols))
}


#' **Load ESPN college football position group usage from the SportsDataverse data repo**
#' @name load_cfb_usage_position_groups
NULL
#' @title
#' **Load ESPN college football position group usage from the SportsDataverse data repo**
#' @rdname load_cfb_usage_position_groups
#' @author Saiem Gilani
#' @description
#'   Loads season-level offensive usage, one row per position group and team: the same counts, rates
#'   and shares as [load_cfb_usage_players()] summed over each group. Needs ESPN play participants,
#'   so rows exist only for seasons whose play-by-play carried player positions (2014 on). The rush
#'   / target EPA split, depth of target and red-zone shares are added as `NA` when a season's file
#'   predates them, and the documented columns come first in the documented order. Published to the
#'   `espn_cfb_usage_position_groups` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2014 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2014)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                 |types     |description |
#'    |-------------------------|----------|:-----------|
#'    |season                   |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id              |integer   |ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                 |character |Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |position_group           |character |Position group the row sums (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...), resolved from the play participants' ESPN position ids; null collects the players whose participant rows carried no position. |
#'    |rushes                   |integer   |Rushing attempts on which the position group was the rusher, on standing scrimmage plays (plays nullified by penalty are excluded). |
#'    |targets                  |integer   |Pass targets on which the position group was the receiver, complete or not, on standing scrimmage plays. |
#'    |receptions               |integer   |Targets the position group caught (completed passes). |
#'    |touches                  |integer   |Rushes plus receptions. |
#'    |opportunities            |integer   |Rushes plus targets -- the denominator of the per-opportunity rates. |
#'    |rush_yards               |double    |Yards gained on the position group's rushes (yds_rushed, falling back to the play's statYardage). |
#'    |receiving_yards          |double    |Yards gained on the position group's receptions (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
#'    |first_downs              |integer   |Rushes and targets of the position group that created a first down (first_down_created). |
#'    |touchdowns               |integer   |Rushes and targets of the position group that scored an offensive touchdown. |
#'    |fd_or_td                 |integer   |Rushes and targets of the position group that produced a first down or an offensive touchdown (a play counts once even when both flags are set). |
#'    |explosive_plays          |integer   |Rushes and targets of the position group flagged EPA_explosive on the play-by-play. |
#'    |successful_plays         |integer   |Rushes and targets of the position group flagged EPA_success (positive EPA) on the play-by-play. |
#'    |epa                      |double    |Play EPA summed over the position group's rushes and targets. |
#'    |rush_epa                 |double    |Play EPA summed over the position group's rushes, the rush part of epa (a rush with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
#'    |target_epa               |double    |Play EPA summed over the position group's targets, the target part of epa (a target with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
#'    |rz_rushes                |integer   |Rushes by the position group snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
#'    |rz_targets               |integer   |Targets of the position group snapped in the red zone. |
#'    |rz_touches               |integer   |Touches (rushes plus receptions) by the position group snapped in the red zone. |
#'    |rz_touchdowns            |integer   |Red-zone rushes and targets of the position group that scored an offensive touchdown. |
#'    |so_rushes                |integer   |Rushes by the position group snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
#'    |so_targets               |integer   |Targets of the position group snapped in scoring-opportunity territory. |
#'    |so_touches               |integer   |Touches (rushes plus receptions) by the position group snapped in scoring-opportunity territory. |
#'    |so_touchdowns            |integer   |Scoring-opportunity rushes and targets of the position group that scored an offensive touchdown. |
#'    |third_down_opportunities |integer   |Rushes and targets of the position group that came on third down. |
#'    |third_down_conversions   |integer   |Third-down rushes and targets of the position group that converted (a first down or an offensive touchdown). |
#'    |third_down_expected      |double    |Expected third-down conversions for the position group: the league's bundled third-down yards-to-go conversion curve summed over the third-down opportunities; null when no curve was available. |
#'    |team_targets             |integer   |The team's targets over the same games, counting every standing scrimmage target whether or not a receiver was attributed -- the denominator of target_share. |
#'    |team_first_downs         |integer   |The team's first downs created on standing scrimmage plays over the same games -- the denominator of first_down_share. |
#'    |team_touches             |integer   |The team's rushes plus completions over the same games -- the denominator of touch_share. |
#'    |games                    |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |fd_td_rate               |double    |fd_or_td / opportunities: the share of opportunities that produced a first down or an offensive touchdown; null with no opportunities. |
#'    |explosive_rate           |double    |explosive_plays / opportunities; null with no opportunities. |
#'    |success_rate             |double    |successful_plays / opportunities; null with no opportunities. |
#'    |epa_per_opportunity      |double    |epa / opportunities; null with no opportunities. |
#'    |rz_touchdown_rate        |double    |rz_touchdowns / rz_touches; null with no red-zone touches. |
#'    |so_touchdown_rate        |double    |so_touchdowns / so_touches; null with no scoring-opportunity touches. |
#'    |third_down_rate          |double    |third_down_conversions / third_down_opportunities; null with no third downs. |
#'    |third_down_over_expected |double    |third_down_conversions minus third_down_expected: conversions above the distance-adjusted expectation; null when no curve was available. |
#'    |epa_per_rush             |double    |rush_epa / rushes; null with no rushes or when rush_epa is null. |
#'    |epa_per_target           |double    |target_epa / targets; null with no targets or when target_epa is null. It counts only targets whose named receiver has a position group. The play-by-play names the receiver on nearly every completion but not on every incompletion, so it runs above a rate over all of the team's targets in every season; the named targets are 65-68% caught in 2014-2020 and 2025 (the team completion rate is 56-62%) and 74-89% in 2021-2024. |
#'    |target_share             |double    |targets / team_targets: the position group's share of the team's targets over the same games. |
#'    |first_down_share         |double    |first_downs / team_first_downs: the position group's share of the team's first downs. |
#'    |touch_share              |double    |touches / team_touches: the position group's share of the team's touches. |
#'    |air_yards                |double    |Air yards summed over the position group's targets that carry them (the play's air_yards: yards from the line of scrimmage to the catch or thrown-to spot the play text names); a target with no spot, such as most interceptions, adds nothing -- the numerator of adot. |
#'    |air_yards_targets        |integer   |The position group's targets that carry air yards -- the denominator of adot; at most targets, fewer where the play text names no catch or thrown-to spot. |
#'    |team_rz_touches          |integer   |The team's red-zone touches (rushes plus completions on standing scrimmage plays snapped 20 or fewer yards from the end zone, the rz_touches definition) over the same games, whether or not a player was attributed -- the denominator of rz_touch_share. |
#'    |team_rz_targets          |integer   |The team's red-zone targets (standing scrimmage targets snapped 20 or fewer yards from the end zone) over the same games, whether or not a receiver was attributed -- the denominator of rz_target_share. |
#'    |adot                     |double    |Average depth of target: air_yards / air_yards_targets, the summed air yards over the targets that carry them (a season value is never a mean of game averages); null with no such target. |
#'    |rz_touch_share           |double    |rz_touches / team_rz_touches: the position group's share of the team's red-zone touches; null with no team red-zone touches. |
#'    |rz_target_share          |double    |rz_targets / team_rz_targets: the position group's share of the team's red-zone targets; null with no team red-zone targets. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_position_groups(2024))
#' }
#' @export
load_cfb_usage_position_groups <- function(seasons = most_recent_cfb_season(), ...,
                                           dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_position_groups", seasons, 2014, "position group usage", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_usage_fill(df, .load_cfb_usage_position_groups_cols))
}


#' **Load ESPN college football player tackles from the SportsDataverse data repo**
#' @name load_cfb_usage_tackles
NULL
#' @title
#' **Load ESPN college football player tackles from the SportsDataverse data repo**
#' @rdname load_cfb_usage_tackles
#' @author Saiem Gilani
#' @description
#'   Loads season-level tackles, one row per defender and team: solo tackles, assists, tackle points
#'   and the player's share of the defense's scrimmage tackle points. Needs ESPN play participants
#'   (tackler and assist ids), so the files start in 2014; `position_group` is null when no
#'   participant carried a position. Published to the `espn_cfb_usage_tackles` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2014 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2014)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                     |types     |description |
#'    |-----------------------------|----------|:-----------|
#'    |season                       |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |def_pos_team_id              |integer   |ESPN team id of the tackler's own team (his game-roster team, else the play's defense); joins to the ESPN teams dataset on team_id. |
#'    |def_pos_team                 |character |Display name of the tackler's own team -- the team the game roster lists him under (a punt-coverage tackle or a tackle after a turnover belongs to the play's offense), else the play's defense. |
#'    |player_id                    |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name                  |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |position_group               |character |Position group of the player (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...) resolved from the play participants' ESPN position ids; null when no participant row carried a position for the player; the season row carries his most frequent non-null group, so a game with no group does not split his season. |
#'    |tackles                      |integer   |Solo tackles credited to the player in the play participants (tackler_player_ids). |
#'    |assists                      |integer   |Assisted tackles credited to the player in the play participants (assisted_by_player_ids). |
#'    |scrimmage_tackle_points      |double    |tackle_points (tackles plus 0.5 times assists) earned on the defense's own standing scrimmage snaps only -- kickoff, punt and field-goal coverage, plays a penalty wiped out and tackles after a turnover are excluded; tackle_share's numerator. |
#'    |tackle_points                |double    |tackles plus 0.5 times assists. |
#'    |games                        |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |team_tackle_points           |double    |tackle_points summed over every player on the team for the season, special-teams and post-turnover tackles included; tackle_share's denominator is the scrimmage-only total. |
#'    |team_scrimmage_tackle_points |double    |scrimmage_tackle_points summed over every player credited to the defense for the season; tackle_share's denominator. |
#'    |tackle_share                 |double    |scrimmage_tackle_points / team_scrimmage_tackle_points: the player's share of the defense's tackle points on its own standing scrimmage snaps -- kickoff, punt and field-goal coverage, plays a penalty wiped out and the offense's tackles after a turnover are left out; null when the defense has none. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_tackles(2024))
#' }
#' @export
load_cfb_usage_tackles <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_tackles", seasons, 2014, "player tackles", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_tackles))
}


#' **Load ESPN college football position group tackles from the SportsDataverse data repo**
#' @name load_cfb_usage_position_group_tackles
NULL
#' @title
#' **Load ESPN college football position group tackles from the SportsDataverse data repo**
#' @rdname load_cfb_usage_position_group_tackles
#' @author Saiem Gilani
#' @description
#'   Loads season-level tackles, one row per defensive position group and team, the group totals of
#'   [load_cfb_usage_tackles()]. Needs ESPN play participants with player positions, so the files
#'   start in 2014. Published to the `espn_cfb_usage_position_group_tackles` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2014 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2014)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                     |types     |description |
#'    |-----------------------------|----------|:-----------|
#'    |season                       |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |def_pos_team_id              |integer   |ESPN team id of the tackler's own team (his game-roster team, else the play's defense); joins to the ESPN teams dataset on team_id. |
#'    |def_pos_team                 |character |Display name of the tackler's own team -- the team the game roster lists him under (a punt-coverage tackle or a tackle after a turnover belongs to the play's offense), else the play's defense. |
#'    |position_group               |character |Position group the row sums (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...), resolved from the play participants' ESPN position ids; null collects the players whose participant rows carried no position. |
#'    |tackles                      |integer   |Solo tackles credited to the position group in the play participants (tackler_player_ids). |
#'    |assists                      |integer   |Assisted tackles credited to the position group in the play participants (assisted_by_player_ids). |
#'    |scrimmage_tackle_points      |double    |tackle_points (tackles plus 0.5 times assists) earned by the position group on the defense's own standing scrimmage snaps only -- kickoff, punt and field-goal coverage, plays a penalty wiped out and tackles after a turnover are excluded; tackle_share's numerator. |
#'    |tackle_points                |double    |tackles plus 0.5 times assists. |
#'    |games                        |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |team_tackle_points           |double    |tackle_points summed over every player on the team for the season, special-teams and post-turnover tackles included; tackle_share's denominator is the scrimmage-only total. |
#'    |team_scrimmage_tackle_points |double    |scrimmage_tackle_points summed over every position group credited to the defense for the season; tackle_share's denominator. |
#'    |tackle_share                 |double    |scrimmage_tackle_points / team_scrimmage_tackle_points: the position group's share of the defense's tackle points on its own standing scrimmage snaps -- kickoff, punt and field-goal coverage, plays a penalty wiped out and the offense's tackles after a turnover are left out; null when the defense has none. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_position_group_tackles(2024))
#' }
#' @export
load_cfb_usage_position_group_tackles <- function(seasons = most_recent_cfb_season(), ...,
                                                  dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_position_group_tackles", seasons, 2014, "position group tackles", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_position_group_tackles))
}


#' **Load ESPN college football team usage from the SportsDataverse data repo**
#' @name load_cfb_usage_teams
NULL
#' @title
#' **Load ESPN college football team usage from the SportsDataverse data repo**
#' @rdname load_cfb_usage_teams
#' @author Saiem Gilani
#' @description
#'   Loads season-level offensive usage, one row per team: plays, rushes and passes, red-zone and
#'   scoring-opportunity plays, third downs, EPA and rates per play. Published to the
#'   `espn_cfb_usage_teams` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                 |types     |description |
#'    |-------------------------|----------|:-----------|
#'    |season                   |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id              |integer   |ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                 |character |Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |plays                    |integer   |Standing scrimmage plays the offense ran (plays nullified by penalty are excluded). |
#'    |rushes                   |integer   |Rushing plays among the standing scrimmage plays. |
#'    |targets                  |integer   |Pass plays with a targeted receiver (the target flag). |
#'    |completions              |integer   |Completed passes among the standing scrimmage plays. |
#'    |first_downs              |integer   |Scrimmage plays that created a first down (first_down_created). |
#'    |touchdowns               |integer   |Scrimmage plays that scored an offensive touchdown. |
#'    |explosive_plays          |integer   |Scrimmage plays flagged EPA_explosive on the play-by-play. |
#'    |successful_plays         |integer   |Scrimmage plays flagged EPA_success (positive EPA) on the play-by-play. |
#'    |epa                      |double    |Play EPA summed over the standing scrimmage plays. |
#'    |third_down_opportunities |integer   |Third-down scrimmage plays with a known distance. |
#'    |third_down_conversions   |integer   |Third-down plays that produced a first down or an offensive touchdown. |
#'    |third_down_expected      |double    |Expected third-down conversions: the league's bundled third-down yards-to-go conversion curve summed over the third-down plays; null when no curve was available. |
#'    |rz_plays                 |integer   |Scrimmage plays snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
#'    |rz_successes             |integer   |Red-zone plays flagged EPA_success. |
#'    |rz_epa                   |double    |Play EPA summed over the red-zone plays. |
#'    |rz_touchdowns            |integer   |Red-zone plays that scored an offensive touchdown. |
#'    |rz_targets               |integer   |Red-zone pass plays with a targeted receiver. |
#'    |rz_rushes                |integer   |Red-zone rushing plays. |
#'    |rz_trips                 |integer   |Drives with at least one red-zone play. |
#'    |rz_points                |double    |Drive points (touchdown 7, field goal 3, from drive.result) summed over the drives that reached the red zone. |
#'    |so_plays                 |integer   |Scrimmage plays snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
#'    |so_successes             |integer   |Scoring-opportunity plays flagged EPA_success. |
#'    |so_epa                   |double    |Play EPA summed over the scoring-opportunity plays. |
#'    |so_touchdowns            |integer   |Scoring-opportunity plays that scored an offensive touchdown. |
#'    |so_targets               |integer   |Scoring-opportunity pass plays with a targeted receiver. |
#'    |so_rushes                |integer   |Scoring-opportunity rushing plays. |
#'    |so_trips                 |integer   |Drives with at least one play snapped in scoring-opportunity territory (the opponent's 40). |
#'    |so_points                |double    |Drive points (touchdown 7, field goal 3, from drive.result) summed over the drives that reached the opponent's 40. |
#'    |games                    |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |success_rate             |double    |successful_plays / plays; null with no plays. |
#'    |explosive_rate           |double    |explosive_plays / plays; null with no plays. |
#'    |epa_per_play             |double    |epa / plays; null with no plays. |
#'    |third_down_rate          |double    |third_down_conversions / third_down_opportunities; null with no third downs. |
#'    |third_down_over_expected |double    |third_down_conversions minus third_down_expected: conversions above the distance-adjusted expectation; null when no curve was available. |
#'    |rz_touchdown_rate        |double    |rz_touchdowns / rz_trips: touchdowns per red-zone trip; null with no trips. |
#'    |rz_points_per_trip       |double    |rz_points / rz_trips; null with no trips. |
#'    |rz_success_rate          |double    |rz_successes / rz_plays; null with no red-zone plays. |
#'    |rz_epa_per_play          |double    |rz_epa / rz_plays; null with no red-zone plays. |
#'    |so_touchdown_rate        |double    |so_touchdowns / so_trips: touchdowns per scoring-opportunity trip; null with no trips. |
#'    |so_points_per_trip       |double    |so_points / so_trips; null with no trips. |
#'    |so_success_rate          |double    |so_successes / so_plays; null with no scoring-opportunity plays. |
#'    |so_epa_per_play          |double    |so_epa / so_plays; null with no scoring-opportunity plays. |
#'    |touches                  |integer   |Rushes plus completions among the standing scrimmage plays -- the team's total over the season's games; a player's team_touches is the same total over the player's games with an attributed rush or target. |
#'    |rz_touches               |integer   |Red-zone rushes plus completions (rz_play: 20 or fewer yards to the end zone at the snap) -- the team's total over the season's games; a player's team_rz_touches is the same total over the player's games with an attributed rush or target. |
#'    |so_touches               |integer   |Scoring-opportunity rushes plus completions (scoring_opp: 40 or fewer yards to the end zone at the snap). |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_teams(2024))
#' }
#' @export
load_cfb_usage_teams <- function(seasons = most_recent_cfb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_teams", seasons, 2004, "team usage", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_usage_fill(df, .cfb_espn_cols$load_cfb_usage_teams, .cfb_team_touch_cols))
}


#' **Load ESPN college football drive scripting from the SportsDataverse data repo**
#' @name load_cfb_usage_drive_scripting
NULL
#' @title
#' **Load ESPN college football drive scripting from the SportsDataverse data repo**
#' @rdname load_cfb_usage_drive_scripting
#' @author Saiem Gilani
#' @description
#'   Loads season-level offense split by drive script, two rows per team: the scripted drives (the
#'   offense's first two drives of each half) and every other drive, with plays, EPA and success
#'   rates on each. Published to the `espn_cfb_usage_drive_scripting` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name         |types     |description |
#'    |-----------------|----------|:-----------|
#'    |season           |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id      |integer   |ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team         |character |Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |script           |character |"scripted" for the offense's first two drives of each half, "non_scripted" for every other drive. |
#'    |drives           |integer   |Drives of this script type (distinct drive.id values with at least one standing scrimmage play). |
#'    |plays            |integer   |Standing scrimmage plays on those drives. |
#'    |epa              |double    |Play EPA summed over those drives. |
#'    |successes        |integer   |Plays flagged EPA_success on those drives. |
#'    |yards            |double    |statYardage summed over the plays on those drives. |
#'    |points           |double    |Drive points (touchdown 7, field goal 3, from drive.result) summed over those drives. |
#'    |touchdowns       |integer   |Drives that included an offensive touchdown play. |
#'    |scoring_opps     |integer   |Drives that reached scoring-opportunity territory (a play snapped 40 or fewer yards from the end zone). |
#'    |games            |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |epa_per_play     |double    |epa / plays; null with no plays. |
#'    |success_rate     |double    |successes / plays; null with no plays. |
#'    |yards_per_play   |double    |yards / plays; null with no plays. |
#'    |points_per_drive |double    |points / drives; null with no drives. |
#'    |touchdown_rate   |double    |touchdowns / drives: the share of drives that scored a touchdown; null with no drives. |
#'    |scoring_opp_rate |double    |scoring_opps / drives: the share of drives that reached the opponent's 40; null with no drives. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_drive_scripting(2024))
#' }
#' @export
load_cfb_usage_drive_scripting <- function(seasons = most_recent_cfb_season(), ...,
                                           dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_drive_scripting", seasons, 2004, "drive scripting", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_drive_scripting))
}


#' **Load ESPN college football special teams kickers from the SportsDataverse data repo**
#' @name load_cfb_usage_st_kickers
NULL
#' @title
#' **Load ESPN college football special teams kickers from the SportsDataverse data repo**
#' @rdname load_cfb_usage_st_kickers
#' @author Saiem Gilani
#' @description
#'   Loads season-level kicking, one row per kicker and team: kickoffs (touchbacks, onside kicks,
#'   returns allowed and EPA), field goals and extra points. ESPN's 2004 text names no
#'   kicker on a kickoff, so that season's kickoff columns are 0 or `NA`. Published to the
#'   `espn_cfb_usage_st_kickers` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                     |types     |description |
#'    |-----------------------------|----------|:-----------|
#'    |season                       |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id                  |integer   |ESPN team id of the kicking team (the kicker's own team); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                     |character |Display name of the kicking team (the kicker's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |player_id                    |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name                  |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |kickoffs                     |integer   |Kickoffs by the kicker that stood (kicks nullified by penalty are excluded). |
#'    |kickoff_yards                |double    |Kickoff distance summed over the kickoffs (yds_kickoff). |
#'    |kickoff_touchbacks           |integer   |Kickoffs that resulted in a touchback. |
#'    |kickoff_onside               |integer   |Onside kicks attempted by the kicker. |
#'    |kickoff_out_of_bounds        |integer   |Kickoffs that went out of bounds. |
#'    |kickoff_returns_allowed      |integer   |Kickoffs that were returned: not a touchback, onside, out of bounds or fair catch, and with a named returner. |
#'    |kickoff_return_yards_allowed |double    |Return yards allowed on the returned kickoffs. |
#'    |kickoff_return_tds_allowed   |integer   |Returned kickoffs that were taken back for a touchdown. |
#'    |kickoff_epa                  |double    |Play EPA summed over the kickoffs from the kicking side (the play EPA negated, because the receiving team is the possession team on a kickoff). |
#'    |fg_attempts                  |integer   |Field-goal attempts by the kicker that stood (attempts nullified by penalty are excluded). |
#'    |fg_made                      |integer   |Field goals made by the kicker. |
#'    |fg_blocked                   |integer   |Field-goal attempts that were blocked (the play's type or text says so, whether or not a blocker is named). |
#'    |fg_0_39_attempts             |integer   |Field-goal attempts from under 40 yards. |
#'    |fg_0_39_made                 |integer   |Field goals made from under 40 yards. |
#'    |fg_40_49_attempts            |integer   |Field-goal attempts from 40 to 49 yards. |
#'    |fg_40_49_made                |integer   |Field goals made from 40 to 49 yards. |
#'    |fg_50_plus_attempts          |integer   |Field-goal attempts from 50 yards or more. |
#'    |fg_50_plus_made              |integer   |Field goals made from 50 yards or more. |
#'    |fg_epa                       |double    |Play EPA summed over the field-goal attempts. |
#'    |xp_attempts                  |integer   |Extra-point kick attempts by the kicker that stood. |
#'    |xp_made                      |integer   |Extra-point kicks made by the kicker. |
#'    |fg_long                      |double    |Longest field goal made, in yards (a season maximum, not a sum). |
#'    |games                        |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |kickoff_avg                  |double    |kickoff_yards / kickoffs; null with no kickoffs. |
#'    |kickoff_touchback_rate       |double    |kickoff_touchbacks / kickoffs; null with no kickoffs. |
#'    |kickoff_return_avg_allowed   |double    |kickoff_return_yards_allowed / kickoff_returns_allowed; null with no returns allowed. |
#'    |fg_pct                       |double    |fg_made / fg_attempts; null with no attempts. |
#'    |xp_pct                       |double    |xp_made / xp_attempts; null with no attempts. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_st_kickers(2024))
#' }
#' @export
load_cfb_usage_st_kickers <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_st_kickers", seasons, 2004, "special teams kickers", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_usage_fill(df, .cfb_espn_cols$load_cfb_usage_st_kickers, .cfb_kickoff_cols))
}


#' **Load ESPN college football special teams punters from the SportsDataverse data repo**
#' @name load_cfb_usage_st_punters
NULL
#' @title
#' **Load ESPN college football special teams punters from the SportsDataverse data repo**
#' @rdname load_cfb_usage_st_punters
#' @author Saiem Gilani
#' @description
#'   Loads season-level punting, one row per punter and team: punts, gross yards, returns allowed
#'   and EPA. Published to the `espn_cfb_usage_st_punters` release tag on the sportsdataverse-data
#'   repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                  |types     |description |
#'    |--------------------------|----------|:-----------|
#'    |season                    |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id               |integer   |ESPN team id of the punting team (the punter's own team); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                  |character |Display name of the punting team (the punter's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |player_id                 |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name               |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |punts                     |integer   |Punts by the punter that stood (punts nullified by penalty are excluded). |
#'    |punt_yards                |double    |Gross punt distance summed over the punts (yds_punted). |
#'    |punt_touchbacks           |integer   |Punts that resulted in a touchback. |
#'    |punt_inside_20            |integer   |Punts that landed inside the receiving team's 20: yards to the end zone at the snap minus punt distance between 0 and 20, touchbacks excluded. |
#'    |punt_fair_catches         |integer   |Punts that were fair caught. |
#'    |punt_downed               |integer   |Punts downed by the coverage team. |
#'    |punt_out_of_bounds        |integer   |Punts that went out of bounds. |
#'    |punt_blocked              |integer   |Punts by the punter that were blocked. |
#'    |punt_returns_allowed      |integer   |Punts that were returned: not a touchback, fair catch, downed, out of bounds or blocked, and with a named returner. |
#'    |punt_return_yards_allowed |double    |Return yards allowed on the returned punts. |
#'    |punt_return_tds_allowed   |integer   |Returned punts that were taken back for a touchdown. |
#'    |punt_epa                  |double    |Play EPA summed over the punts (the punting team is the possession team on a punt, so this already reads from the punter's side). |
#'    |punt_long                 |double    |Longest punt, in yards (a season maximum, not a sum). |
#'    |games                     |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |punt_net_yards            |double    |punt_yards minus punt_return_yards_allowed minus 20 yards per touchback. |
#'    |punt_avg                  |double    |punt_yards / punts: gross punting average; null with no punts. |
#'    |punt_net_avg              |double    |punt_net_yards / punts: net punting average; null with no punts. |
#'    |punt_inside_20_rate       |double    |punt_inside_20 / punts; null with no punts. |
#'    |punt_return_avg_allowed   |double    |punt_return_yards_allowed / punt_returns_allowed; null with no returns allowed. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_st_punters(2024))
#' }
#' @export
load_cfb_usage_st_punters <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_st_punters", seasons, 2004, "special teams punters", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_st_punters))
}


#' **Load ESPN college football special teams returners from the SportsDataverse data repo**
#' @name load_cfb_usage_st_returners
NULL
#' @title
#' **Load ESPN college football special teams returners from the SportsDataverse data repo**
#' @rdname load_cfb_usage_st_returners
#' @author Saiem Gilani
#' @description
#'   Loads season-level kickoff and punt returns, one row per returner and team: returns, yards,
#'   touchdowns, EPA and the longest return. Published to the `espn_cfb_usage_st_returners` release
#'   tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name          |types     |description |
#'    |------------------|----------|:-----------|
#'    |season            |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id       |integer   |ESPN team id of the returning team (the returner's own team); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team          |character |Display name of the returning team (the returner's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |player_id         |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name       |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |kick_returns      |integer   |Kickoff returns by the returner (kickoffs that were neither a touchback, onside, out of bounds nor fair caught). |
#'    |kick_return_yards |double    |Kickoff return yards summed over the returns (yds_kickoff_return). |
#'    |kick_return_tds   |integer   |Kickoff returns that scored a touchdown. |
#'    |kick_return_epa   |double    |Play EPA summed over the kickoff returns (the returning team is the possession team on a kickoff, so this reads from the returner's side). |
#'    |punt_returns      |integer   |Punt returns by the returner (punts that were neither a touchback, fair catch, downed, out of bounds nor blocked). |
#'    |punt_return_yards |double    |Punt return yards summed over the returns (yds_punt_return). |
#'    |punt_return_tds   |integer   |Punt returns that scored a touchdown. |
#'    |punt_return_epa   |double    |Play EPA summed over the punt returns, negated so it reads from the return team's side (the punting team is the possession team on a punt). |
#'    |kick_return_long  |double    |Longest kickoff return, in yards (a season maximum, not a sum). |
#'    |punt_return_long  |double    |Longest punt return, in yards (a season maximum, not a sum). |
#'    |games             |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |kick_return_avg   |double    |kick_return_yards / kick_returns; null with no kickoff returns. |
#'    |punt_return_avg   |double    |punt_return_yards / punt_returns; null with no punt returns. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_st_returners(2024))
#' }
#' @export
load_cfb_usage_st_returners <- function(seasons = most_recent_cfb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_st_returners", seasons, 2004, "special teams returners", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_st_returners))
}


#' **Load ESPN college football special teams blocks from the SportsDataverse data repo**
#' @name load_cfb_usage_st_blocks
NULL
#' @title
#' **Load ESPN college football special teams blocks from the SportsDataverse data repo**
#' @rdname load_cfb_usage_st_blocks
#' @author Saiem Gilani
#' @description
#'   Loads season-level blocked kicks, one row per player and team: blocked punts and field-goal
#'   attempts. The files start in 2008. Published to the `espn_cfb_usage_st_blocks` release tag on
#'   the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2008 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2008)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name        |types     |description |
#'    |----------------|----------|:-----------|
#'    |season          |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |def_pos_team_id |integer   |ESPN team id of the team that made the block (the defense on the kick). |
#'    |def_pos_team    |character |Display name of the team that made the block (the defense on the kick). |
#'    |player_id       |integer   |ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
#'    |player_name     |character |Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
#'    |punt_blocks     |integer   |Punts the player blocked (credited as the punt_block_player on the play). |
#'    |fg_blocks       |integer   |Field-goal attempts the player blocked (credited as the fg_block_player on the play). |
#'    |blocks          |integer   |punt_blocks plus fg_blocks. |
#'    |games           |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_st_blocks(2024))
#' }
#' @export
load_cfb_usage_st_blocks <- function(seasons = most_recent_cfb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_st_blocks", seasons, 2008, "special teams blocks", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_st_blocks))
}


#' **Load ESPN college football team special teams from the SportsDataverse data repo**
#' @name load_cfb_usage_st_team
NULL
#' @title
#' **Load ESPN college football team special teams from the SportsDataverse data repo**
#' @rdname load_cfb_usage_st_team
#' @author Saiem Gilani
#' @description
#'   Loads season-level special teams, one row per team: its own kickoffs, field goals, punts and
#'   returns, plus the returns it allowed. Published to the `espn_cfb_usage_st_team` release tag on
#'   the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are
#'   supplied, the rows are appended to that table and `NULL` is returned instead.
#'   In that mode, if a requested season's file cannot be read, the load stops and
#'   nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                     |types     |description |
#'    |-----------------------------|----------|:-----------|
#'    |season                       |integer   |Season the rows were summed over, keyed by the season's starting calendar year -- the same season stamp the released play-by-play carries. |
#'    |pos_team_id                  |integer   |ESPN team id of the team (its own kicking, punting and returns, plus what it allowed); joins to the ESPN teams and schedule datasets on team_id. |
#'    |pos_team                     |character |Display name of the team (its own kicking, punting and returns, plus what it allowed), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
#'    |kickoffs                     |integer   |Kickoffs by the team that stood (kicks nullified by penalty are excluded). |
#'    |kickoff_touchbacks           |integer   |The team's kickoffs that resulted in a touchback. |
#'    |kickoff_returns_allowed      |integer   |Kickoffs that were returned: not a touchback, onside, out of bounds or fair catch, and with a named returner. |
#'    |kickoff_return_yards_allowed |double    |Return yards allowed on the team's returned kickoffs. |
#'    |kickoff_return_tds_allowed   |integer   |The team's kickoffs that were returned for a touchdown. |
#'    |kickoff_epa                  |double    |Play EPA summed over the kickoffs from the kicking side (the play EPA negated, because the receiving team is the possession team on a kickoff). |
#'    |kick_returns                 |integer   |Kickoff returns by the team (kickoffs received that were neither a touchback, onside, out of bounds nor fair caught). |
#'    |kick_return_yards            |double    |Kickoff return yards summed over the team's returns (yds_kickoff_return). |
#'    |kick_return_tds              |integer   |The team's kickoff returns that scored a touchdown. |
#'    |kick_return_epa              |double    |Play EPA summed over the team's kickoff returns (the returning team is the possession team on a kickoff). |
#'    |punts                        |integer   |Punts by the team that stood (punts nullified by penalty are excluded). |
#'    |punt_yards                   |double    |Gross punt distance summed over the team's punts (yds_punted). |
#'    |punt_touchbacks              |integer   |The team's punts that resulted in a touchback. |
#'    |punts_blocked                |integer   |The team's punts that were blocked. |
#'    |punt_returns_allowed         |integer   |Punts that were returned: not a touchback, fair catch, downed, out of bounds or blocked, and with a named returner. |
#'    |punt_return_yards_allowed    |double    |Return yards allowed on the team's returned punts. |
#'    |punt_return_tds_allowed      |integer   |The team's punts that were returned for a touchdown. |
#'    |punt_epa                     |double    |Play EPA summed over the team's punts (the punting team is the possession team on a punt). |
#'    |punt_returns                 |integer   |Punt returns by the team (punts received that were neither a touchback, fair catch, downed, out of bounds nor blocked). |
#'    |punt_return_yards            |double    |Punt return yards summed over the team's returns (yds_punt_return). |
#'    |punt_return_tds              |integer   |The team's punt returns that scored a touchdown. |
#'    |punt_return_epa              |double    |Play EPA summed over the team's punt returns, negated so it reads from the return team's side. |
#'    |fg_attempts                  |integer   |The team's field-goal attempts that stood. |
#'    |fg_made                      |integer   |The team's field goals made. |
#'    |fgs_blocked                  |integer   |The team's field-goal attempts that were blocked. |
#'    |fg_epa                       |double    |Play EPA summed over the team's field-goal attempts. |
#'    |punt_blocks_by               |integer   |Opponent punts the team blocked. |
#'    |fg_blocks_by                 |integer   |Opponent field-goal attempts the team blocked. |
#'    |games                        |integer   |Per-game rows summed into this season row -- the games in which this key appeared in the section -- so it counts games with activity, not games played. |
#'    |punt_net_yards               |double    |punt_yards minus punt_return_yards_allowed minus 20 yards per touchback. |
#'    |kickoff_touchback_rate       |double    |kickoff_touchbacks / kickoffs; null with no kickoffs. |
#'    |kickoff_return_avg_allowed   |double    |kickoff_return_yards_allowed / kickoff_returns_allowed; null with no returns allowed. |
#'    |fg_pct                       |double    |fg_made / fg_attempts; null with no attempts. |
#'    |punt_avg                     |double    |punt_yards / punts: gross punting average; null with no punts. |
#'    |punt_net_avg                 |double    |punt_net_yards / punts: net punting average; null with no punts. |
#'    |punt_return_avg_allowed      |double    |punt_return_yards_allowed / punt_returns_allowed; null with no returns allowed. |
#'    |kick_return_avg              |double    |kick_return_yards / kick_returns; null with no kickoff returns. |
#'    |punt_return_avg              |double    |punt_return_yards / punt_returns; null with no punt returns. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_usage_st_team(2024))
#' }
#' @export
load_cfb_usage_st_team <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_usage_st_team", seasons, 2004, "team special teams", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_espn_cols$load_cfb_usage_st_team))
}

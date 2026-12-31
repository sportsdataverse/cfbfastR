# Six release loaders reading each tag's parquet files, each the R twin of a
# sportsdataverse-py loader (sportsdataverse/cfb/cfb_loaders.py): the schedule
# file, player WAR, the per-game player and team usage tables, the matchup line
# table and the roster-to-roster transfer counts. They read through
# .load_cfb_espn_release() and .cfb_conform() in R/load_cfb_usage.R.

# Every published column with its R type, in the order the files list them. A
# season that leaves a column empty can publish it with no type (adot in 18
# seasons and position_group in 2004-2013 of adv_player_usage), and
# .cfb_conform() gives it the type written here, so seasons bind.
.cfb_release_cols <- list(
  load_cfb_schedules_release = c(
    game_id = "integer", season = "integer", week = "integer", season_type = "character", season_type_id = "integer",
    start_date = "character", start_time_tbd = "logical", completed = "logical", neutral_site = "logical",
    conference_game = "logical", conference_competition = "logical", attendance = "integer", venue_id = "integer",
    venue = "character", status = "character", home_id = "integer", home_team = "character",
    home_abbreviation = "character", home_division = "character", home_conference = "character",
    home_points = "integer", home_winner = "logical", away_id = "integer", away_team = "character",
    away_abbreviation = "character", away_division = "character", away_conference = "character",
    away_points = "integer", away_winner = "logical", fbs_game = "logical", fbs_participant = "logical",
    highlights = "character", notes = "character", playoff_competition = "character", playoff_format = "character",
    playoff_round = "character", playoff_round_name = "character", playoff_bracket_slot = "character",
    playoff_home_seed = "integer", playoff_away_seed = "integer", playoff_bowl_name = "character",
    home_rank = "integer", away_rank = "integer"
  ),
  load_cfb_player_war = c(
    season = "integer", player_id = "integer", player_name = "character", position = "character", team = "character",
    team_id = "integer", model_set = "character", n_teams = "integer", pass_attempts = "integer", sacks = "integer",
    rush_attempts = "integer", targets = "integer", replacement_passer = "logical",
    replacement_receiver = "logical", replacement_rusher = "logical", air_ipa = "double", yac_ipa = "double",
    pass_ipa = "double", rush_ipa = "double", air_war = "double", yac_war = "double", pass_war = "double",
    rush_war = "double", war = "double", war_sd = "double", war_lower = "double", war_upper = "double", n_boot = "integer"
  ),
  load_espn_cfb_adv_player_usage = c(
    pos_team_id = "integer", pos_team = "character", rushes = "integer", targets = "integer", receptions = "integer",
    touches = "integer", opportunities = "integer", rush_yards = "double", receiving_yards = "double",
    first_downs = "integer", touchdowns = "integer", fd_or_td = "integer", explosive_plays = "integer",
    successful_plays = "integer", epa = "double", rush_epa = "double", target_epa = "double", rz_rushes = "integer",
    rz_targets = "integer", rz_touches = "integer", rz_touchdowns = "integer", air_yards = "double",
    air_yards_targets = "integer", so_rushes = "integer", so_targets = "integer", so_touches = "integer",
    so_touchdowns = "integer", third_down_opportunities = "integer", third_down_conversions = "integer",
    third_down_expected = "double", fd_td_rate = "double", explosive_rate = "double", success_rate = "double",
    epa_per_opportunity = "double", epa_per_rush = "double", epa_per_target = "double", adot = "double",
    rz_touchdown_rate = "double", so_touchdown_rate = "double", third_down_rate = "double",
    third_down_over_expected = "double", team_targets = "integer", team_first_downs = "integer",
    team_touches = "integer", team_rz_touches = "integer", team_rz_targets = "integer", target_share = "double",
    first_down_share = "double", touch_share = "double", rz_touch_share = "double", rz_target_share = "double",
    player_id = "integer", player_name = "character", position_group = "character", game_id = "integer",
    season = "integer", week = "integer"
  ),
  load_espn_cfb_adv_team_usage = c(
    pos_team_id = "integer", pos_team = "character", plays = "integer", rushes = "integer", targets = "integer",
    completions = "integer", touches = "integer", first_downs = "integer", touchdowns = "integer",
    explosive_plays = "integer", successful_plays = "integer", epa = "double", third_down_opportunities = "integer",
    third_down_conversions = "integer", third_down_expected = "double", rz_plays = "integer",
    rz_successes = "integer", rz_epa = "double", rz_touchdowns = "integer", rz_targets = "integer",
    rz_rushes = "integer", rz_touches = "integer", rz_trips = "integer", rz_points = "double",
    rz_touchdown_rate = "double", rz_points_per_trip = "double", rz_success_rate = "double",
    rz_epa_per_play = "double", so_plays = "integer", so_successes = "integer", so_epa = "double",
    so_touchdowns = "integer", so_targets = "integer", so_rushes = "integer", so_touches = "integer",
    so_trips = "integer", so_points = "double", so_touchdown_rate = "double", so_points_per_trip = "double",
    so_success_rate = "double", so_epa_per_play = "double", success_rate = "double", explosive_rate = "double",
    epa_per_play = "double", third_down_rate = "double", third_down_over_expected = "double", game_id = "integer",
    season = "integer", week = "integer"
  ),
  load_cfb_matchup_line = c(
    game_id = "integer", season = "integer", week = "integer", season_type = "character", start_date = "Date",
    venue_id = "integer", neutral_site = "logical", conference_game = "logical", notes = "character",
    home_team_id = "integer", home_team = "character", away_team_id = "integer", away_team = "character",
    home_conference = "character", away_conference = "character", home_division = "character",
    away_division = "character", home_pregame_elo = "double", away_pregame_elo = "double", home_points = "integer",
    away_points = "integer", home_mov = "integer", home_join_name = "character",
    home_team_talent_weighted = "double", home_talent = "double", home_off_rtprod = "double",
    home_def_rtprod = "double", home_ovr_rtprod = "double", home_head_coach = "character",
    home_hc_tenure = "integer", home_oc_cont = "integer", home_dc_cont = "integer", home_athlete_id = "integer",
    home_qb_name = "character", home_returning_qb = "integer", home_qb_starter_years = "integer",
    home_qb_games = "integer", away_join_name = "character", away_team_talent_weighted = "double",
    away_talent = "double", away_off_rtprod = "double", away_def_rtprod = "double", away_ovr_rtprod = "double",
    away_head_coach = "character", away_hc_tenure = "integer", away_oc_cont = "integer", away_dc_cont = "integer",
    away_athlete_id = "integer", away_qb_name = "character", away_returning_qb = "integer",
    away_qb_starter_years = "integer", away_qb_games = "integer", home_off_plays_per_game = "double",
    home_off_3d_per_game = "double", home_off_epa = "double", home_off_pass_epa = "double",
    home_off_rush_epa = "double", home_off_rroe = "double", home_off_1st_down_rush_rate = "double",
    home_off_scoring_opp_rate_oe = "double", home_off_pts_per_scoring_opp = "double",
    home_off_starting_fp = "double", home_off_wepa = "double", home_off_success_rate = "double",
    home_off_early_success_rate = "double", home_off_late_success_rate = "double",
    home_off_pass_success_rate = "double", home_off_rush_success_rate = "double",
    home_off_3rd_down_pct = "double", home_def_plays_per_game = "double", home_def_3d_per_game = "double",
    home_def_epa = "double", home_def_pass_epa = "double", home_def_rush_epa = "double", home_def_rroe = "double",
    home_def_1st_down_rush_rate = "double", home_def_scoring_opp_rate_oe = "double",
    home_def_pts_per_scoring_opp = "double", home_def_starting_fp = "double", home_def_wepa = "double",
    home_def_success_rate = "double", home_def_early_success_rate = "double",
    home_def_late_success_rate = "double", home_def_pass_success_rate = "double",
    home_def_rush_success_rate = "double", home_def_3rd_down_pct = "double", away_off_plays_per_game = "double",
    away_off_3d_per_game = "double", away_off_epa = "double", away_off_pass_epa = "double",
    away_off_rush_epa = "double", away_off_rroe = "double", away_off_1st_down_rush_rate = "double",
    away_off_scoring_opp_rate_oe = "double", away_off_pts_per_scoring_opp = "double",
    away_off_starting_fp = "double", away_off_wepa = "double", away_off_success_rate = "double",
    away_off_early_success_rate = "double", away_off_late_success_rate = "double",
    away_off_pass_success_rate = "double", away_off_rush_success_rate = "double",
    away_off_3rd_down_pct = "double", away_def_plays_per_game = "double", away_def_3d_per_game = "double",
    away_def_epa = "double", away_def_pass_epa = "double", away_def_rush_epa = "double", away_def_rroe = "double",
    away_def_1st_down_rush_rate = "double", away_def_scoring_opp_rate_oe = "double",
    away_def_pts_per_scoring_opp = "double", away_def_starting_fp = "double", away_def_wepa = "double",
    away_def_success_rate = "double", away_def_early_success_rate = "double",
    away_def_late_success_rate = "double", away_def_pass_success_rate = "double",
    away_def_rush_success_rate = "double", away_def_3rd_down_pct = "double",
    prev_home_off_plays_per_game = "double", prev_home_off_3d_per_game = "double", prev_home_off_epa = "double",
    prev_home_off_pass_epa = "double", prev_home_off_rush_epa = "double", prev_home_off_rroe = "double",
    prev_home_off_1st_down_rush_rate = "double", prev_home_off_scoring_opp_rate_oe = "double",
    prev_home_off_pts_per_scoring_opp = "double", prev_home_off_starting_fp = "double",
    prev_home_off_wepa = "double", prev_home_off_success_rate = "double",
    prev_home_off_early_success_rate = "double", prev_home_off_late_success_rate = "double",
    prev_home_off_pass_success_rate = "double", prev_home_off_rush_success_rate = "double",
    prev_home_off_3rd_down_pct = "double", prev_home_def_plays_per_game = "double",
    prev_home_def_3d_per_game = "double", prev_home_def_epa = "double", prev_home_def_pass_epa = "double",
    prev_home_def_rush_epa = "double", prev_home_def_rroe = "double",
    prev_home_def_1st_down_rush_rate = "double", prev_home_def_scoring_opp_rate_oe = "double",
    prev_home_def_pts_per_scoring_opp = "double", prev_home_def_starting_fp = "double",
    prev_home_def_wepa = "double", prev_home_def_success_rate = "double",
    prev_home_def_early_success_rate = "double", prev_home_def_late_success_rate = "double",
    prev_home_def_pass_success_rate = "double", prev_home_def_rush_success_rate = "double",
    prev_home_def_3rd_down_pct = "double", prev_away_off_plays_per_game = "double",
    prev_away_off_3d_per_game = "double", prev_away_off_epa = "double", prev_away_off_pass_epa = "double",
    prev_away_off_rush_epa = "double", prev_away_off_rroe = "double",
    prev_away_off_1st_down_rush_rate = "double", prev_away_off_scoring_opp_rate_oe = "double",
    prev_away_off_pts_per_scoring_opp = "double", prev_away_off_starting_fp = "double",
    prev_away_off_wepa = "double", prev_away_off_success_rate = "double",
    prev_away_off_early_success_rate = "double", prev_away_off_late_success_rate = "double",
    prev_away_off_pass_success_rate = "double", prev_away_off_rush_success_rate = "double",
    prev_away_off_3rd_down_pct = "double", prev_away_def_plays_per_game = "double",
    prev_away_def_3d_per_game = "double", prev_away_def_epa = "double", prev_away_def_pass_epa = "double",
    prev_away_def_rush_epa = "double", prev_away_def_rroe = "double",
    prev_away_def_1st_down_rush_rate = "double", prev_away_def_scoring_opp_rate_oe = "double",
    prev_away_def_pts_per_scoring_opp = "double", prev_away_def_starting_fp = "double",
    prev_away_def_wepa = "double", prev_away_def_success_rate = "double",
    prev_away_def_early_success_rate = "double", prev_away_def_late_success_rate = "double",
    prev_away_def_pass_success_rate = "double", prev_away_def_rush_success_rate = "double",
    prev_away_def_3rd_down_pct = "double", home_off_sec_per_play_mean = "double",
    home_off_sec_per_play_median = "double", home_def_sec_per_play_mean = "double",
    home_def_sec_per_play_median = "double", away_off_sec_per_play_mean = "double",
    away_off_sec_per_play_median = "double", away_def_sec_per_play_mean = "double",
    away_def_sec_per_play_median = "double", spread_open = "double", spread = "double", over_under = "double",
    over_under_open = "double", temperature = "double", dew_point = "double", humidity = "double",
    precipitation = "double", snowfall = "integer", wind_direction = "integer", wind_speed = "double",
    pressure = "double", weather_condition_code = "integer", weather_condition = "character",
    prev_season = "integer", home_mascot = "character", home_abbreviation = "character",
    home_alt_name1 = "character", home_alt_name2 = "character", home_alt_name3 = "character",
    home_classification = "character", home_color = "character", home_alt_color = "character",
    home_logo = "character", home_logo_2 = "character", home_twitter = "character", home_venue_id = "integer",
    home_venue_name = "character", home_city = "character", home_state = "character", home_zip = "character",
    home_country_code = "character", home_timezone = "character", home_latitude = "double",
    home_longitude = "double", home_elevation = "double", home_capacity = "integer",
    home_year_constructed = "integer", home_grass = "logical", home_dome = "logical", away_mascot = "character",
    away_abbreviation = "character", away_alt_name1 = "character", away_alt_name2 = "character",
    away_alt_name3 = "character", away_classification = "character", away_color = "character",
    away_alt_color = "character", away_logo = "character", away_logo_2 = "character", away_twitter = "character",
    away_venue_id = "integer", away_venue_name = "character", away_city = "character", away_state = "character",
    away_zip = "character", away_country_code = "character", away_timezone = "character", away_latitude = "double",
    away_longitude = "double", away_elevation = "double", away_capacity = "integer",
    away_year_constructed = "integer", away_grass = "logical", away_dome = "logical",
    home_opp_elo_roll_avg = "double", home_opp_elo_roll_median = "double", home_opp_elo_roll_sum = "double",
    away_opp_elo_roll_avg = "double", away_opp_elo_roll_median = "double", away_opp_elo_roll_sum = "double",
    game_type = "character"
  ),
  load_cfb_team_portal = c(
    season = "integer", team_id = "integer", roster_n = "integer", transfers_in_n = "integer",
    transfers_out_n = "integer", portal_share = "double", transfer_talent_in = "double",
    transfer_talent_out = "double", net_transfer_talent = "double"
  )
)

#' **Load college football schedules from the SportsDataverse data repo**
#' @name load_cfb_schedules_release
NULL
#' @title
#' **Load college football schedules from the SportsDataverse data repo**
#' @rdname load_cfb_schedules_release
#' @author Saiem Gilani
#' @description
#'   Loads one row per game from the published schedule files: teams, ids, conferences, scores,
#'   venue, kickoff, playoff round and ranks, with no API key. The files hold only games with an
#'   FBS team in 2001 and 2002, add FCS games from 2003 and Division II and III games from 2020, so
#'   filter on `fbs_game` or `fbs_participant` for FBS schedules.
#'
#'   [load_cfb_schedules()] is a different function: it calls the CollegeFootballData API (it needs
#'   a `CFBD_API_KEY`) and returns the columns of [cfbd_game_info()]. [load_espn_cfb_schedules()]
#'   has ESPN's own schedule columns, broadcasts included, from 2004. Published to the
#'   `cfb_schedules` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2001 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2001)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name               |types     |description |
#'    |:----------------------|:---------|:-----------|
#'    |game_id                |integer   |ESPN game id; one row per game. |
#'    |season                 |integer   |Season the game belongs to; bowl and playoff games played in January carry the prior calendar year. |
#'    |week                   |integer   |ESPN week number within the season type; it restarts at 1 for the postseason, so pair it with season_type. |
#'    |season_type            |character |"regular", "postseason", "offseason" (all-star games), and 2020's "spring_regular" / "spring_postseason". ESPN labels many FCS, Division II and Division III playoff rounds "regular"; notes names the round. |
#'    |season_type_id         |integer   |ESPN's number for season_type: 2 regular, 3 postseason, 4 offseason, 5 spring regular, 6 spring postseason. |
#'    |start_date             |character |Scheduled kickoff, ISO 8601 text in UTC (not local time). |
#'    |start_time_tbd         |logical   |TRUE while ESPN has announced the date but not the kickoff time; the time in start_date is then a placeholder. |
#'    |completed              |logical   |TRUE once the game is final. FALSE covers future, postponed and canceled games; status tells them apart. |
#'    |neutral_site           |logical   |TRUE when neither team was hosting; the home and away labels are still filled. |
#'    |conference_game        |logical   |TRUE when the two teams share a conference that season, from their conference membership. |
#'    |conference_competition |logical   |ESPN's own conference flag on the game record; it differs from conference_game on some games. NA for games ESPN's native feed does not carry. |
#'    |attendance             |integer   |Announced attendance; NA when no figure was announced (unknown, not zero). |
#'    |venue_id               |integer   |ESPN venue id; stable when a stadium is renamed. |
#'    |venue                  |character |Venue name as ESPN spells it that season. |
#'    |status                 |character |ESPN game status, such as "STATUS_FINAL", "STATUS_POSTPONED" or "STATUS_CANCELED"; NA for games ESPN's native feed does not carry. |
#'    |home_id                |integer   |ESPN team id of the home team. |
#'    |home_team              |character |School name of the home team as ESPN spells it; join on home_id instead. |
#'    |home_abbreviation      |character |ESPN abbreviation of the home team; not unique across college football. NA for games ESPN's native feed does not carry. |
#'    |home_division          |character |Classification of the home team: "fbs", "fcs", "ii" or "iii"; NA when ESPN publishes none. |
#'    |home_conference        |character |Conference of the home team that season. |
#'    |home_points            |integer   |Final points of the home team; NA until the game is played. |
#'    |home_winner            |logical   |TRUE when the home team won: ESPN's winner flag, else from the final score. NA when the game is not completed or has no score. |
#'    |away_id                |integer   |ESPN team id of the away team. |
#'    |away_team              |character |School name of the away team as ESPN spells it; join on away_id instead. |
#'    |away_abbreviation      |character |ESPN abbreviation of the away team; same notes as home_abbreviation. |
#'    |away_division          |character |Classification of the away team; same values as home_division. |
#'    |away_conference        |character |Conference of the away team that season. |
#'    |away_points            |integer   |Final points of the away team; NA until the game is played. |
#'    |away_winner            |logical   |TRUE when the away team won; same rules as home_winner. |
#'    |fbs_game               |logical   |TRUE when both teams are FBS; FALSE, never NA, when a division is unknown. |
#'    |fbs_participant        |logical   |TRUE when at least one team is FBS; FALSE, never NA, when a division is unknown. |
#'    |highlights             |character |ESPN highlights link; empty or NA in every season published so far. |
#'    |notes                  |character |ESPN's note on the game, usually the bowl, event or playoff round name. |
#'    |playoff_competition    |character |Playoff the game belongs to ("cfp"); NA for every other game. |
#'    |playoff_format         |character |Playoff format in effect, such as "four_team" or "twelve_team_2025". |
#'    |playoff_round          |character |Playoff round: "first_round", "quarterfinal", "semifinal" or "championship". |
#'    |playoff_round_name     |character |Playoff round as ESPN displays it, such as "Semifinal". |
#'    |playoff_bracket_slot   |character |Bracket slot of the game, such as "FR4", "QF1", "SF1" or "CH". |
#'    |playoff_home_seed      |integer   |Playoff seed of the home team; NA outside the playoff. |
#'    |playoff_away_seed      |integer   |Playoff seed of the away team; NA outside the playoff. |
#'    |playoff_bowl_name      |character |Bowl that hosts the playoff game, such as "Rose Bowl". |
#'    |home_rank              |integer   |ESPN's displayed Top 25 rank of the home team at kickoff (as of the last capture for an unplayed game): the AP poll until that season's CFP ranking (BCS standings through 2013) is out. NA when unranked, before 2004, and in games with no FBS team. |
#'    |away_rank              |integer   |Top 25 rank of the away team; same rules as home_rank. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_schedules_release(2024))
#' }
#' @export
load_cfb_schedules_release <- function(seasons = most_recent_cfb_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("cfb_schedules", seasons, 2001, "schedules", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         source = "College football",
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_cfb_schedules_release))
}

#' **Load college football player wins above replacement (WAR) from the SportsDataverse data repo**
#' @name load_cfb_player_war
NULL
#' @title
#' **Load college football player wins above replacement (WAR) from the SportsDataverse data repo**
#' @rdname load_cfb_player_war
#' @author Saiem Gilani
#' @description
#'   Loads wins above replacement for the offensive players of FBS teams, one row per season and
#'   rated player, regular season only. The method is nflWAR's (Yurko, Ventura and Horowitz, 2019):
#'   multilevel models of win probability added (WPA) per play, compared with replacement-level
#'   players, with intervals from resampled drives. Each season is fit on its own.
#'
#'   `model_set` says what a season holds: quarterbacks only in 2004-2013, all four positions with
#'   one pass model in 2014-2025, and air yards and yards after catch split from 2026. Published to
#'   the `cfb_player_war` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name             |types     |description |
#'    |:--------------------|:---------|:-----------|
#'    |season               |integer   |CFB season the WAR was fit on (FBS regular season only; each season is fit on its own). |
#'    |player_id            |integer   |ESPN athlete id of the rated player. |
#'    |player_name          |character |The name the play-by-play gives the player most often that season. |
#'    |position             |character |"QB", `RB` (RB and FB), `WR` or `TE`, from the roster; "QB" for every rated player in a QB-only season (2004-2013). |
#'    |team                 |character |Team the player made the most model plays for that season. |
#'    |team_id              |integer   |ESPN team id of `team`. |
#'    |model_set            |character |Pass models the season was fit with: `split` (air/YAC, 2026), `pass` (one pass model, 2014-2025) or `qb` (QBs only, 2004-2013). |
#'    |n_teams              |integer   |FBS offenses in the season, the base of the replacement depths. |
#'    |pass_attempts        |integer   |Passes in the QB pass model, sacks excluded (QBs; 0 for others). |
#'    |sacks                |integer   |Sacks taken, rated as rushes (QBs; 0 for others). |
#'    |rush_attempts        |integer   |Rushes in the rush models, scrambles included, sacks excluded. |
#'    |targets              |integer   |Targets in the receiver pass models (RB, WR, TE; 0 for QBs). |
#'    |replacement_passer   |logical   |QB pooled into the replacement level (under 10% of every team's QB plays); NA for others. |
#'    |replacement_receiver |logical   |Receiver past the position's per-season FBS depth by targets; NA for QBs. |
#'    |replacement_rusher   |logical   |Non-QB rusher past the per-season FBS depth by rushes of their rushing pool (RBs alone; WRs and TEs ranked together); NA for QBs. |
#'    |air_ipa              |double    |Air-yards WPA added per target: the model intercept (receivers in `split`; NA otherwise). |
#'    |yac_ipa              |double    |Yards-after-catch WPA added per target (receivers in `split`; NA otherwise). |
#'    |pass_ipa             |double    |Whole-play WPA added per pass or target from the one pass model (QBs in every season, receivers in `pass`; NA for receivers in `split`). |
#'    |rush_ipa             |double    |WPA added per rush (QBs: rushes and sacks). |
#'    |air_war              |double    |Air wins above replacement: plays times (`air_ipa` - replacement level's); receivers in `split`, NA otherwise. |
#'    |yac_war              |double    |Yards-after-catch wins above replacement (receivers in `split`; NA otherwise). |
#'    |pass_war             |double    |Passing or receiving wins above replacement; `air_war + yac_war` for receivers in `split`. |
#'    |rush_war             |double    |Rushing wins above replacement. |
#'    |war                  |double    |Total wins above replacement, `pass_war + rush_war`. |
#'    |war_sd               |double    |Standard deviation of `war` over the drive resamples. |
#'    |war_lower            |double    |2.5th percentile of `war` over the drive resamples. |
#'    |war_upper            |double    |97.5th percentile of `war` over the drive resamples. |
#'    |n_boot               |integer   |Drive resamples behind the interval (a resample too thin to fit is not counted). |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_player_war(2024))
#' }
#' @export
load_cfb_player_war <- function(seasons = most_recent_cfb_season(), ...,
                                dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("cfb_player_war", seasons, 2004, "player WAR", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         source = "College football",
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_cfb_player_war))
}

#' **Load ESPN college football player usage by game from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_player_usage
NULL
#' @title
#' **Load ESPN college football player usage by game from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_player_usage
#' @author Saiem Gilani
#' @description
#'   Loads rushing and receiving usage from ESPN play-by-play, one row per game, offense and rusher
#'   or receiver: rushes, targets, yards, first downs, touchdowns, EPA, red-zone and
#'   scoring-opportunity work, third downs, and shares of the team's totals.
#'   [load_cfb_usage_players()] has the same plays summed by season.
#'
#'   Shares and rates use that game's counts; for a season rate, sum the counts and divide. A
#'   player the plays name without an id is kept by name with an `NA` `player_id`. `adot` needs air
#'   yards, which the play text gives in nearly every game from 2026, some of 2025 and almost none
#'   before; it is `NA` elsewhere. `position_group` is `NA` in 2004-2013. Both keep their type in
#'   every season. Published to the `espn_cfb_adv_player_usage` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                 |types     |description |
#'    |:------------------------|:---------|:-----------|
#'    |pos_team_id              |integer   |ESPN team id of the offense (possession team) on the plays counted. |
#'    |pos_team                 |character |Display name of the offense, from the season's schedule, such as "Georgia Bulldogs". |
#'    |rushes                   |integer   |Rushes by the player in this game, on standing scrimmage plays (scrimmage_play true, not NAified by a penalty). |
#'    |targets                  |integer   |Pass targets on which the player was the named receiver in this game, complete or not, on standing scrimmage plays. |
#'    |receptions               |integer   |Targets the player caught (completions) in this game. |
#'    |touches                  |integer   |Rushes plus receptions in this game. |
#'    |opportunities            |integer   |Rushes plus targets in this game -- the denominator of the per-opportunity rates (at least 1 on every row). |
#'    |rush_yards               |double    |Yards on the player's rushes in this game (yds_rushed, falling back to the play's statYardage); can be negative. |
#'    |receiving_yards          |double    |Yards on the player's receptions in this game (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
#'    |first_downs              |integer   |The player's rushes and targets in this game that created a first down (first_down_created); a touchdown is one only past the line to gain. |
#'    |touchdowns               |integer   |The player's rushes and targets in this game that scored an offensive touchdown (a defensive return score is excluded). |
#'    |fd_or_td                 |integer   |The player's rushes and targets in this game that produced a first down or an offensive touchdown, each play counted once. |
#'    |explosive_plays          |integer   |The player's rushes and targets in this game flagged EPA_explosive on the play-by-play. |
#'    |successful_plays         |integer   |The player's rushes and targets in this game flagged EPA_success on the play-by-play. |
#'    |epa                      |double    |Play EPA summed over the player's rushes and targets in this game (a play with no EPA adds 0). |
#'    |rush_epa                 |double    |Play EPA summed over the player's rushes in this game -- the rush part of epa. |
#'    |target_epa               |double    |Play EPA summed over the player's targets in this game, incompletions included -- the target part of epa. |
#'    |rz_rushes                |integer   |The player's rushes in this game snapped in the red zone (rz_play: 20 or fewer yards to the end zone). |
#'    |rz_targets               |integer   |The player's targets in this game snapped in the red zone. |
#'    |rz_touches               |integer   |The player's touches (rushes plus receptions) in this game snapped in the red zone. |
#'    |rz_touchdowns            |integer   |The player's red-zone rushes and targets in this game that scored an offensive touchdown. |
#'    |air_yards                |double    |Air yards summed over the player's targets in this game that carry them (yards from the line of scrimmage to the catch or thrown-to spot the play text names) -- the numerator of adot. 0 when no target carries one: the play text names the spot in nearly every game of 2026, in under half the games of 2025, and in almost none before. |
#'    |air_yards_targets        |integer   |The player's targets in this game that carry air yards -- the denominator of adot. 0 in nearly every game before 2025, where the play text names no spot. |
#'    |so_rushes                |integer   |The player's rushes in this game snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone). |
#'    |so_targets               |integer   |The player's targets in this game snapped in scoring-opportunity territory. |
#'    |so_touches               |integer   |The player's touches (rushes plus receptions) in this game snapped in scoring-opportunity territory. |
#'    |so_touchdowns            |integer   |The player's scoring-opportunity rushes and targets in this game that scored an offensive touchdown. |
#'    |third_down_opportunities |integer   |The player's rushes and targets in this game that came on third down. |
#'    |third_down_conversions   |integer   |Of those third-down plays, the ones that converted (a first down or an offensive touchdown). |
#'    |third_down_expected      |double    |Expected conversions on those third-down plays: a third-down curve (conversion rate by yards to go, clipped to 1-25) summed over them; NA when there was no third-down play in this game. The curve is fitted on 2022-2025: on third and 1-3 it is 3.6 points too high in 2004-2013 and 1.4 in 2014-2021, and on third and 8 or more 1.2 too high in 2026 so far. |
#'    |fd_td_rate               |double    |fd_or_td / opportunities for this game: the share of opportunities that produced a first down or an offensive touchdown. |
#'    |explosive_rate           |double    |explosive_plays / opportunities for this game. |
#'    |success_rate             |double    |successful_plays / opportunities for this game. |
#'    |epa_per_opportunity      |double    |epa / opportunities for this game. |
#'    |epa_per_rush             |double    |rush_epa / rushes for this game; NA when there was no rush. |
#'    |epa_per_target           |double    |target_epa / targets for this game; NA when there was no target. |
#'    |adot                     |double    |Average depth of target: air_yards / air_yards_targets for this game; NA when no target carries air yards, which is nearly every row before 2025. |
#'    |rz_touchdown_rate        |double    |rz_touchdowns / rz_touches for this game; NA when there was no red-zone touch. |
#'    |so_touchdown_rate        |double    |so_touchdowns / so_touches for this game; NA when there was no scoring-opportunity touch. |
#'    |third_down_rate          |double    |third_down_conversions / third_down_opportunities for this game; NA when there was no third-down play. |
#'    |third_down_over_expected |double    |third_down_conversions minus third_down_expected for this game; NA when there was no third-down play. |
#'    |team_targets             |integer   |The offense's targets in this game on every standing scrimmage play, whether or not a receiver was named -- the denominator of target_share. |
#'    |team_first_downs         |integer   |The offense's first downs created on standing scrimmage plays in this game -- the denominator of first_down_share. |
#'    |team_touches             |integer   |The offense's rushes plus completions in this game -- the denominator of touch_share. |
#'    |team_rz_touches          |integer   |The offense's rushes plus completions snapped in the red zone in this game (20 or fewer yards to the end zone), whether or not a player was named -- the denominator of rz_touch_share. |
#'    |team_rz_targets          |integer   |The offense's targets snapped in the red zone in this game, whether or not a receiver was named -- the denominator of rz_target_share. |
#'    |target_share             |double    |targets / team_targets: the player's share of the offense's targets in this game. |
#'    |first_down_share         |double    |first_downs / team_first_downs: the player's share of the offense's first downs in this game. |
#'    |touch_share              |double    |touches / team_touches: the player's share of the offense's touches in this game. |
#'    |rz_touch_share           |double    |rz_touches / team_rz_touches: the player's share of the offense's red-zone touches in this game; NA when the offense had none. |
#'    |rz_target_share          |double    |rz_targets / team_rz_targets: the player's share of the offense's red-zone targets in this game; NA when the offense had none. |
#'    |player_id                |integer   |ESPN athlete id of the rusher or receiver; NA when the play-by-play named him without an id. |
#'    |player_name              |character |Rusher or receiver name as carried on the plays; can be abbreviated ("C.Kouemi") or a team name. |
#'    |position_group           |character |Position group: QB, RB, WR, TE, OL, DL, LB, DB or ST, from the play participants or the game roster; NA when neither lists the player, which is every row of 2004-2013. |
#'    |game_id                  |integer   |ESPN game id. |
#'    |season                   |integer   |Season of the game (the calendar year it started in). |
#'    |week                     |integer   |ESPN week number of the game; the table has no season_type column. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_player_usage(2024))
#' }
#' @export
load_espn_cfb_adv_player_usage <- function(seasons = most_recent_cfb_season(), ...,
                                           dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_adv_player_usage", seasons, 2004, "player usage by game", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_espn_cfb_adv_player_usage))
}

#' **Load ESPN college football team usage by game from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_team_usage
NULL
#' @title
#' **Load ESPN college football team usage by game from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_team_usage
#' @author Saiem Gilani
#' @description
#'   Loads offensive usage from ESPN play-by-play, one row per game and offense: plays, rushes,
#'   targets, EPA, success, third downs against an expected rate, and red-zone and
#'   scoring-opportunity trips and points. [load_cfb_usage_teams()] has the same plays summed by
#'   season, and [load_espn_cfb_adv_player_usage()] the players' part of each game. Published to
#'   the `espn_cfb_adv_team_usage` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name                 |types     |description |
#'    |:------------------------|:---------|:-----------|
#'    |pos_team_id              |integer   |ESPN team id of the offense (possession team) on the plays counted. |
#'    |pos_team                 |character |Display name of the offense, from the season's schedule, such as "Georgia Bulldogs". |
#'    |plays                    |integer   |The offense's standing scrimmage plays (scrimmage_play true, not NAified by a penalty) in this game. |
#'    |rushes                   |integer   |Of those plays, the rushes (rush flag). |
#'    |targets                  |integer   |Of those plays, the pass targets (target flag), whether or not a receiver was named. |
#'    |completions              |integer   |Of those plays, the completed passes (completion flag). |
#'    |touches                  |integer   |The offense's rushes plus completions in this game on standing scrimmage plays, a play flagged as both counting once -- team_touches on the game's player rows. |
#'    |first_downs              |integer   |Of those plays, the ones that created a first down (first_down_created); a touchdown is one only past the line to gain. |
#'    |touchdowns               |integer   |Offensive touchdowns scored on those plays (a defensive return score is excluded). |
#'    |explosive_plays          |integer   |Of those plays, the ones flagged EPA_explosive on the play-by-play. |
#'    |successful_plays         |integer   |Of those plays, the ones flagged EPA_success on the play-by-play. |
#'    |epa                      |double    |Play EPA summed over those plays. |
#'    |third_down_opportunities |integer   |Third-down standing scrimmage plays with a known yards to go in this game. |
#'    |third_down_conversions   |integer   |Of those third downs, the ones converted (a first down or an offensive touchdown). |
#'    |third_down_expected      |double    |Expected conversions on those third downs: a third-down curve (conversion rate by yards to go, clipped to 1-25) summed over them; NA when the team had no third down or no curve was loaded. The curve is fitted on 2022-2025: on third and 1-3 it is 3.6 points too high in 2004-2013 and 1.4 in 2014-2021, and on third and 8 or more 1.2 too high in 2026 so far. |
#'    |rz_plays                 |integer   |Standing scrimmage plays the offense snapped in the red zone (20 or fewer yards to the end zone) in this game; every rz_* column except rz_touches is NA when it ran none. |
#'    |rz_successes             |integer   |Red-zone plays flagged EPA_success. |
#'    |rz_epa                   |double    |Play EPA summed over the red-zone plays. |
#'    |rz_touchdowns            |integer   |Red-zone plays that scored an offensive touchdown. |
#'    |rz_targets               |integer   |Red-zone plays that were pass targets. |
#'    |rz_rushes                |integer   |Red-zone plays that were rushes. |
#'    |rz_touches               |integer   |The offense's rushes plus completions snapped in the red zone in this game -- team_rz_touches on the game's player rows; 0 when it ran no red-zone play. |
#'    |rz_trips                 |integer   |Drives with at least one standing scrimmage play in the red zone. |
#'    |rz_points                |double    |Drive points summed over the red-zone trips: 7 for a drive whose drive.result is TD, 3 for FG, else 0. |
#'    |rz_touchdown_rate        |double    |rz_touchdowns / rz_trips: red-zone touchdowns per trip. |
#'    |rz_points_per_trip       |double    |rz_points / rz_trips. |
#'    |rz_success_rate          |double    |rz_successes / rz_plays. |
#'    |rz_epa_per_play          |double    |Red-zone EPA per play in this game, rz_epa / rz_plays; NA when the offense ran no red-zone play. |
#'    |so_plays                 |integer   |Standing scrimmage plays the offense snapped in scoring-opportunity territory (40 or fewer yards to the end zone) in this game; every so_* column except so_touches is NA when it ran none. |
#'    |so_successes             |integer   |Scoring-opportunity plays flagged EPA_success. |
#'    |so_epa                   |double    |Play EPA summed over the scoring-opportunity plays. |
#'    |so_touchdowns            |integer   |Scoring-opportunity plays that scored an offensive touchdown. |
#'    |so_targets               |integer   |Scoring-opportunity plays that were pass targets. |
#'    |so_rushes                |integer   |Scoring-opportunity plays that were rushes. |
#'    |so_touches               |integer   |The offense's rushes plus completions snapped in scoring-opportunity territory in this game (scoring_opp: 40 or fewer yards to the end zone); 0 when it ran no play there. |
#'    |so_trips                 |integer   |Drives with at least one standing scrimmage play in scoring-opportunity territory. |
#'    |so_points                |double    |Drive points summed over the scoring-opportunity trips: 7 for a drive whose drive.result is TD, 3 for FG, else 0. |
#'    |so_touchdown_rate        |double    |so_touchdowns / so_trips: scoring-opportunity touchdowns per trip. |
#'    |so_points_per_trip       |double    |so_points / so_trips. |
#'    |so_success_rate          |double    |so_successes / so_plays. |
#'    |so_epa_per_play          |double    |Scoring-opportunity EPA per play in this game, so_epa / so_plays; NA when the offense ran no play at or inside the opponent's 40. |
#'    |success_rate             |double    |successful_plays / plays for this game. |
#'    |explosive_rate           |double    |explosive_plays / plays for this game. |
#'    |epa_per_play             |double    |epa / plays for this game. |
#'    |third_down_rate          |double    |third_down_conversions / third_down_opportunities for this game; NA with no third down. |
#'    |third_down_over_expected |double    |third_down_conversions minus third_down_expected for this game: conversions above the distance-adjusted expectation. |
#'    |game_id                  |integer   |ESPN game id. |
#'    |season                   |integer   |Season of the game (the calendar year it started in). |
#'    |week                     |integer   |ESPN week number of the game; the table has no season_type column. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_team_usage(2024))
#' }
#' @export
load_espn_cfb_adv_team_usage <- function(seasons = most_recent_cfb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("espn_cfb_adv_team_usage", seasons, 2004, "team usage by game", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_espn_cfb_adv_team_usage))
}

#' **Load college football matchup lines from the SportsDataverse data repo**
#' @name load_cfb_matchup_line
NULL
#' @title
#' **Load college football matchup lines from the SportsDataverse data repo**
#' @rdname load_cfb_matchup_line
#' @author Saiem Gilani
#' @description
#'   Loads one wide row (268 columns) per game between two FBS teams: both teams' form before the
#'   game and over last season, coaches, talent, returning production, pace, Elo, betting lines,
#'   weather and venue. Bowl games are left out; College Football Playoff games are kept.
#'
#'   Some parts start later than the table: totals and spreads in 2013, opening lines in 2021,
#'   talent and returning production in 2015. `home_points`, `away_points` and `home_mov` are the
#'   result, and the quarterback columns name each season's actual main quarterback, which is known
#'   only afterwards (`NA` for every 2026 game), so leave them out of a pregame model. Published to
#'   the `cfb_matchup_line` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @section The team block:
#'
#' 43 columns describe a team and are repeated for each side with the prefix `home_` or `away_`, as
#' in `home_talent` and `away_talent`. Team details (`mascot` to `dome`) are the current ones for
#' each school, not those of the season.
#'
#'    |col_name             |types     |description |
#'    |:--------------------|:---------|:-----------|
#'    |join_name            |character |Name of the team as the joins between sources use it. |
#'    |team_talent_weighted |double    |Recruiting talent of the team's roster: a sum of player ratings that counts the best players most. A roster still being filled sums low. |
#'    |talent               |double    |CollegeFootballData talent composite of the team for the season; 0 for the service academies, which it does not rate. |
#'    |off_rtprod           |double    |Share of the team's offensive production that returned from last season, 0 to 1. |
#'    |def_rtprod           |double    |Share of the team's defensive production that returned from last season, 0 to 1. |
#'    |ovr_rtprod           |double    |Share of the team's production that returned from last season, both sides of the ball, 0 to 1. |
#'    |head_coach           |character |Head coach of the team at the start of the season. |
#'    |hc_tenure            |integer   |Seasons that coach had led the team before this one; 0 in the first. |
#'    |oc_cont              |integer   |1 when the team's offensive coordinator was the same as last season, else 0. |
#'    |dc_cont              |integer   |1 when the team's defensive coordinator was the same as last season, else 0. |
#'    |athlete_id           |integer   |ESPN athlete id of the team's main quarterback over the season. Known only after the season, so leave it out of a pregame model. |
#'    |qb_name              |character |Name of the team's main quarterback over the season. Known only after the season, so leave it out of a pregame model. |
#'    |returning_qb         |integer   |1 when the team's main quarterback also started for it last season (the opener, or the most games), else 0; NA for all of 2026. Known only after the season, so leave it out of a pregame model. |
#'    |qb_starter_years     |integer   |Earlier seasons in which the team's main quarterback was a starter. Known only after the season, so leave it out of a pregame model. |
#'    |qb_games             |integer   |College games in which the team's main quarterback had thrown a pass before the season began. Known only after the season, so leave it out of a pregame model. |
#'    |mascot               |character |Mascot of the team. |
#'    |abbreviation         |character |Abbreviation of the team. |
#'    |alt_name1            |character |First alternate name of the team. |
#'    |alt_name2            |character |Second alternate name of the team. |
#'    |alt_name3            |character |Third alternate name of the team. |
#'    |classification       |character |Classification of the team ("fbs"). |
#'    |color                |character |Primary color of the team, as a hex code. |
#'    |alt_color            |character |Secondary color of the team, as a hex code. |
#'    |logo                 |character |Address of the team's logo. |
#'    |logo_2               |character |Address of the team's logo for dark backgrounds. |
#'    |twitter              |character |Twitter handle of the team. |
#'    |venue_id             |integer   |ESPN id of the team's home venue. |
#'    |venue_name           |character |Name of the team's home venue. |
#'    |city                 |character |City of the team's home venue. |
#'    |state                |character |State of the team's home venue. |
#'    |zip                  |character |ZIP code of the team's home venue. |
#'    |country_code         |character |Country code of the team's home venue. |
#'    |timezone             |character |Time zone of the team's home venue. |
#'    |latitude             |double    |Latitude of the team's home venue. |
#'    |longitude            |double    |Longitude of the team's home venue. |
#'    |elevation            |double    |Elevation of the team's home venue, in meters. |
#'    |capacity             |integer   |Capacity of the team's home venue. |
#'    |year_constructed     |integer   |Year the team's home venue was built. |
#'    |grass                |logical   |Whether the team's home venue has natural grass. |
#'    |dome                 |logical   |Whether the team's home venue has a dome. |
#'    |opp_elo_roll_avg     |double    |Mean of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |
#'    |opp_elo_roll_median  |double    |Median of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |
#'    |opp_elo_roll_sum     |double    |Sum of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |
#'
#' @section The form block:
#'
#' 19 measures describe how a team had played, each named side, then unit, then measure:
#' `home_off_`, `home_def_`, `away_off_` or `away_def_`, as in `home_off_epa`. The `_off_` columns
#' are the team's own offense; the `_def_` columns are what its opponents did against it. They
#' cover the team's earlier games of the season, and last season's figure in its opener.
#'
#' The first 17 are repeated with `prev_` in front for the whole of last season, as in
#' `prev_home_off_epa`; the two `sec_per_play` columns are not. 2004 has no `prev_`
#' values, so a 2004 opener has no form.
#'
#'    |col_name            |types     |description |
#'    |:-------------------|:---------|:-----------|
#'    |plays_per_game      |double    |Median rush and pass plays per game. |
#'    |3d_per_game         |double    |Median third-down plays per game. |
#'    |epa                 |double    |Mean EPA per rush or pass, from the EPA model of [load_espn_cfb_adv_team_gamelog()] (one model for every season). |
#'    |pass_epa            |double    |Mean EPA per pass, from the same model. |
#'    |rush_epa            |double    |Mean EPA per rush, from the same model. |
#'    |rroe                |double    |Rush rate over expected: the mean of rush (1 or 0) minus the modeled chance of a rush in that situation. |
#'    |1st_down_rush_rate  |double    |Share of first-down plays that were rushes. |
#'    |scoring_opp_rate_oe |double    |Scoring-opportunity rate over expected: the mean over drives started more than 40 yards out of reaching a first down inside the 40 (or scoring a touchdown) minus the modeled chance of it. |
#'    |pts_per_scoring_opp |double    |Mean points on the drives that became a scoring opportunity. |
#'    |starting_fp         |double    |Mean yards to the end zone at the start of drives that followed a punt; lower is better field position for the offense. |
#'    |wepa                |double    |Mean weighted EPA per play: play-by-play EPA scaled by 120 fitted situational weights. Its 2026 values come from a newer expected-points model and run higher than earlier seasons. |
#'    |success_rate        |double    |Share of plays that were successful, 0 to 1. |
#'    |early_success_rate  |double    |Success rate on first and second down, 0 to 1. |
#'    |late_success_rate   |double    |Success rate on third down, 0 to 1. |
#'    |pass_success_rate   |double    |Success rate on passes, 0 to 1. |
#'    |rush_success_rate   |double    |Success rate on rushes, 0 to 1. |
#'    |3rd_down_pct        |double    |Share of first-, second- and third-down plays that were third downs; how often third down came up, not a conversion rate. |
#'    |sec_per_play_mean   |double    |Mean game-clock seconds between consecutive rush or pass plays of a drive. |
#'    |sec_per_play_median |double    |Median game-clock seconds between consecutive rush or pass plays of a drive. |
#'
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'   The table lists the columns that appear once. The rest are the *team block* (43 columns,
#'   twice) and the *form block* (17 measures, eight times, and 2 more, four times) described
#'   above.
#'
#'    |col_name               |types     |description |
#'    |:----------------------|:---------|:-----------|
#'    |game_id                |integer   |ESPN game id; the row's key. |
#'    |season                 |integer   |Season of the game, the calendar year it started in. |
#'    |week                   |integer   |Week of the game as CollegeFootballData numbers it. |
#'    |season_type            |character |"regular" or "postseason". |
#'    |start_date             |Date      |Day of the game. |
#'    |venue_id               |integer   |ESPN venue id where the game was played. |
#'    |neutral_site           |logical   |Whether the game was at a neutral site. |
#'    |conference_game        |logical   |Whether it was a conference game. |
#'    |notes                  |character |Name or note of the game, such as a bowl or kickoff game; NA for most. |
#'    |home_team_id           |integer   |ESPN id of the home team. |
#'    |home_team              |character |School name of the home team. |
#'    |away_team_id           |integer   |ESPN id of the away team. |
#'    |away_team              |character |School name of the away team. |
#'    |home_conference        |character |Conference of the home team that season. |
#'    |away_conference        |character |Conference of the away team that season. |
#'    |home_division          |character |Subdivision of the home team ("fbs"). |
#'    |away_division          |character |Subdivision of the away team ("fbs"). |
#'    |home_pregame_elo       |double    |CollegeFootballData Elo rating of the home team before the game. |
#'    |away_pregame_elo       |double    |CollegeFootballData Elo rating of the away team before the game. |
#'    |home_points            |integer   |Final score of the home team; NA until the game is played. |
#'    |away_points            |integer   |Final score of the away team; NA until the game is played. |
#'    |home_mov               |integer   |Margin for the home team: home_points minus away_points; NA until the game is played. |
#'    |spread_open            |double    |Opening point spread, home team's side (negative = home team favored): mean over the sportsbooks CollegeFootballData lists. |
#'    |spread                 |double    |Latest point spread, home team's side (negative = home team favored): mean over the sportsbooks CollegeFootballData lists. |
#'    |over_under             |double    |Latest total points line: mean over the sportsbooks CollegeFootballData lists. |
#'    |over_under_open        |double    |Opening total points line: mean over the sportsbooks CollegeFootballData lists. |
#'    |temperature            |double    |Temperature at the game, in degrees Fahrenheit. |
#'    |dew_point              |double    |Dew point at the game, in degrees Fahrenheit. |
#'    |humidity               |double    |Relative humidity, 0 to 100. |
#'    |precipitation          |double    |Precipitation, in inches. |
#'    |snowfall               |integer   |Snowfall, in inches. |
#'    |wind_direction         |integer   |Direction the wind came from, in degrees. |
#'    |wind_speed             |double    |Wind speed, in miles per hour. |
#'    |pressure               |double    |Air pressure, in millibars. The source writes 0 where it has none, so read 0 as missing. |
#'    |weather_condition_code |integer   |Weather condition code of the source. |
#'    |weather_condition      |character |Weather condition in words ("Clear", "Fog"). |
#'    |prev_season            |integer   |The season before: season minus 1. |
#'    |game_type              |character |"regular", or "playoff" for a College Football Playoff game. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_matchup_line(2024))
#' }
#' @export
load_cfb_matchup_line <- function(seasons = most_recent_cfb_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("cfb_matchup_line", seasons, 2004, "matchup lines", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         source = "College football",
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_cfb_matchup_line))
}

#' **Load college football team transfer counts from the SportsDataverse data repo**
#' @name load_cfb_team_portal
NULL
#' @title
#' **Load college football team transfer counts from the SportsDataverse data repo**
#' @rdname load_cfb_team_portal
#' @author Saiem Gilani
#' @description
#'   Loads incoming and outgoing Division I transfers, one row per season and team, counted by
#'   comparing ESPN rosters: a player counts as a transfer when his ESPN athlete id was on a
#'   different Division I team's roster the season before. FBS and FCS teams are mixed. Arrivals
#'   from junior colleges and lower divisions are not counted.
#'
#'   The talent columns match players to recruiting stars by name; a player with no match gets the
#'   0-star value. Published to the `cfb_team_portal` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2015 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2015)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. When both `dbConnection` and `tablename` are supplied, the rows are appended to that table and `NULL` is returned instead. In that mode, if a requested season's file cannot be read, the load stops and nothing is written; a default load skips the current season until its file is published.
#'
#'    |col_name            |types     |description |
#'    |:-------------------|:---------|:-----------|
#'    |season              |integer   |Destination season of the roster comparison: the prior season's rosters are diffed against this one's. |
#'    |team_id             |integer   |ESPN team id of the team whose roster is counted. |
#'    |roster_n            |integer   |Distinct ESPN athletes on the team's roster this season (the portal_share denominator). |
#'    |transfers_in_n      |integer   |Players on this season's roster whose ESPN athlete id sat on a different D-I team's roster the prior season. |
#'    |transfers_out_n     |integer   |Players from the team's prior-season roster whose ESPN athlete id sits on a different D-I team's roster this season. |
#'    |portal_share        |double    |Incoming D-I transfers as a share of the roster (transfers_in_n / roster_n); JUCO and non-D-I arrivals are not counted. |
#'    |transfer_talent_in  |double    |Recruit-star talent points summed over incoming transfers, name-joined to cfb_recruits (unmatched players count the 0-star default). |
#'    |transfer_talent_out |double    |Recruit-star talent points summed over outgoing transfers, name-joined to cfb_recruits (unmatched players count the 0-star default). |
#'    |net_transfer_talent |double    |Incoming minus outgoing transfer talent points (transfer_talent_in - transfer_talent_out); positive means the team gained talent. |
#'
#' @examples
#' \donttest{
#'   try(load_cfb_team_portal(2024))
#' }
#' @export
load_cfb_team_portal <- function(seasons = most_recent_cfb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_cfb_espn_release("cfb_team_portal", seasons, 2015, "team transfer portal counts", ...,
                         dbConnection = dbConnection, tablename = tablename, default = missing(seasons),
                         source = "College football",
                         post = function(df) .cfb_conform(df, .cfb_release_cols$load_cfb_team_portal))
}

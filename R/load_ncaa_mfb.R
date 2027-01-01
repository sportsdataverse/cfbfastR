# Release-dataset loaders -- thin wrappers around rds_from_url() /
# parquet_from_url() following the wehoop load_ncaa_wbb.R shape. Backed by
# the sportsdataverse-data release tags produced by the cfbfastR-cfb-data /
# cfbfastR-cfb-raw pipelines. GENERATED once from sdv-py loader schemas
# (tools/codegen/schemas/loader_schemas.yaml) on 2026-08-24; maintained by
# hand from here on.

#' **Load NCAA men's football play-by-play (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_pbp
NULL
#' @title
#' **Load NCAA men's football play-by-play (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_pbp
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football play-by-play parsed from
#'   stats.ncaa.org by the sdv-py cfb_ncaa_pbp parser. Covers FCS and lower
#'   divisions that ESPN's feed misses; one row per play with drive and
#'   participant context. Published to the `ncaa_mfb_pbp` release tag on the
#'   sportsdataverse-data repo.
#'
#'   For the same plays reshaped onto cfbfastR pbp column conventions (for
#'   binding with [load_cfb_pbp()] / [load_espn_cfb_pbp()] output), use
#'   [load_ncaa_mfb_pbp_cfbfastr()].
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name         |types     |description |
#'    |-----------------|----------|:-----------|
#'    |contest_id       |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |drive_number     |integer   |Sequence number of the drive within the game, starting at 1 and counting both teams' possessions. |
#'    |play_number      |integer   |Sequence number of the play within its drive, starting at 1. |
#'    |offense          |character |Name of the team in possession on the drive, such as Boise St. |
#'    |drive_result     |character |Short code for how the drive containing the play ended, such as TD, PUNT or DOWNS. |
#'    |drive_scored     |logical   |Whether the possession containing this play ended in points for the offense. |
#'    |down             |integer   |Down on which the play was run, from 1 to 4. |
#'    |distance         |integer   |Yards to gain for a first down (or to the goal line in goal-to-go situations). |
#'    |yard_line        |character |Ball position at the snap, written as the abbreviation of the team whose side it is on plus the yard line, such as BSU42. |
#'    |yard_line_side   |character |Abbreviation of the team whose side of the field the ball is on at the snap, such as MSU. |
#'    |yard_line_number |integer   |Yard line at the snap (0-50), on the side given by `yard_line_side`. |
#'    |play_type        |character |Play type as a lower-case label, such as `rush`, `pass`, `kickoff`, `punt`, `extra_point` or `drive_start`. |
#'    |clock            |character |Game clock display value at the play (`MM:SS`). |
#'    |yards_gained     |integer   |Yards gained by the offense on the play, negative for a loss. |
#'    |formation        |character |Formation named in the play text: "Shotgun", "No Huddle" or "No Huddle-Shotgun". |
#'    |passer           |character |Name of the player who threw the pass on the play, usually in "Last,First" form (e.g., "Rourke,Kurtis"). |
#'    |rusher           |character |Name of the ball carrier on a rushing play, usually in "Last,First" form (e.g., "Joseph,Lexington"). |
#'    |receiver         |character |Name of the targeted or receiving player on a pass play, usually in "Last,First" form (e.g., "Sarratt,Elijah"). |
#'    |kicker           |character |Name of the player who kicked off, punted, or attempted the field goal/PAT on this play. |
#'    |punter           |character |Name of the player who punted on this play. |
#'    |returner         |character |Name of the player who fielded or returned the kickoff or punt on this play. |
#'    |run_direction    |character |Direction of the run: "left", "middle" or "right"; null when the play text omits it. |
#'    |qb_scramble      |logical   |Whether the play was a quarterback scramble; null on plays where it does not apply. |
#'    |pass_complete    |logical   |Whether a pass attempt on this play was completed. |
#'    |pass_depth       |character |Depth of the pass, such as "short" or "deep"; null when the play text omits it. |
#'    |pass_direction   |character |Direction of the pass: "left", "middle" or "right"; null when the play text omits it. |
#'    |tackler_1        |character |Name of the primary (first-listed) tackler on the play. |
#'    |tackler_2        |character |Name of the second tackler, when the play text names one. |
#'    |kick_yards       |integer   |Yards traveled on a kickoff. |
#'    |return_yards     |integer   |Return yards on a kickoff or punt; null on all other plays and on kicks with no return. |
#'    |punt_yards       |integer   |Gross yards traveled on a punt, before any return. |
#'    |fg_distance      |integer   |Distance in yards of a field goal attempt. |
#'    |fg_made          |logical   |TRUE when the play was a successful field goal. |
#'    |is_first_down    |logical   |Whether the play resulted in a first down for the offense. |
#'    |is_touchdown     |logical   |Whether the play resulted in a touchdown. |
#'    |is_safety        |logical   |Whether the play resulted in a safety. |
#'    |is_fumble        |logical   |Whether a fumble occurred on the play, regardless of which team recovered it. |
#'    |is_turnover      |logical   |TRUE when the play is a turnover; null on most other plays. |
#'    |turnover_type    |character |Kind of turnover: `interception`, `fumble` or `downs`; null when there was none. |
#'    |out_of_bounds    |logical   |TRUE when the play text mentions "out of bounds"; null on rows that are not plays. |
#'    |no_play          |logical   |Whether the play was wiped out by a penalty. |
#'    |fair_catch       |logical   |Whether the returner called a fair catch on a kickoff or punt. |
#'    |penalty_flag     |logical   |TRUE when a penalty was called on the play. |
#'    |penalty_team     |character |Abbreviation of the penalized team (e.g., "IND"); null when no penalty was recorded. |
#'    |penalty_type     |character |Name of the penalty called on the play (e.g., "False Start", "Personal Foul"); null when no penalty occurred. |
#'    |penalty_player   |character |Name of the penalized player. |
#'    |penalty_yards    |integer   |Yards assessed for the penalty on the play; null when no penalty occurred. |
#'    |end_yard_line    |character |Ball position at the end of the play, written as the abbreviation of the team whose side it is on plus the yard line, such as BSU34. |
#'    |play_text        |character |Play description as written on stats.ncaa.org. |
#'    |espn_game_id     |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season           |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_pbp(2013))
#' }
#' @export
load_ncaa_mfb_pbp <- function(seasons = most_recent_cfb_season(), ...,
                              dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_pbp/ncaa_mfb_pbp_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football play-by-play (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football play-by-play, cfbfastR-shaped from the SportsDataverse data repo**
#' @name load_ncaa_mfb_pbp_cfbfastr
NULL
#' @title
#' **Load NCAA men's football play-by-play, cfbfastR-shaped from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_pbp_cfbfastr
#' @author Saiem Gilani
#' @description
#'   Loads the cfbfastR-schema-shaped variant of the stats.ncaa.org men's
#'   football play-by-play -- the same plays as `load_ncaa_mfb_pbp()` reshaped
#'   onto cfbfastR pbp column conventions for cross-source binds. Published to
#'   the `ncaa_mfb_pbp_cfbfastr` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name                     |types     |description |
#'    |-----------------------------|----------|:-----------|
#'    |game_id                      |integer   |stats.ncaa.org contest id of the game, as an integer. The ESPN id is in `espn_game_id`. |
#'    |id_play                      |character |Play id, returned as character (the release stores it as Int64) to match the other pbp loaders. |
#'    |drive_id                     |integer   |Drive id: the `game_id` followed by the `drive_number` padded to two digits. |
#'    |game_play_number             |integer   |Sequential play number within the game (excludes timeouts/end markers). |
#'    |half_play_number             |integer   |Sequential play number within the half. |
#'    |drive_play_number            |integer   |Sequential play number within the drive. |
#'    |drive_number                 |integer   |Sequential drive number within the game, counting both teams' drives. |
#'    |season                       |integer   |Season, as the year it starts in. |
#'    |year                         |integer   |Season, as the year it starts in. |
#'    |week                         |integer   |Game week of the season. |
#'    |period                       |integer   |Period (quarter) number. |
#'    |half                         |integer   |Half of the game: 1 or 2, and 3 for overtime. |
#'    |clock.minutes                |integer   |Minutes left on the game clock at the start of the play. |
#'    |clock.seconds                |integer   |Seconds left on the game clock within the minute at the start of the play. |
#'    |TimeSecsRem                  |integer   |Seconds remaining in regulation at the start of the play, counting down from 3600 across all four quarters. |
#'    |Under_two                    |logical   |TRUE when under two minutes remain in the half. |
#'    |pos_team                     |character |Name of the team with possession on the play. |
#'    |def_pos_team                 |character |Name of the team defending against the team with possession (`pos_team`). |
#'    |offense_play                 |character |Name of the team on offense for the play. |
#'    |defense_play                 |character |Name of the team on defense for the play. |
#'    |home                         |character |Home team name. |
#'    |away                         |character |Away team name. |
#'    |pos_team_score               |integer   |Game score of the team with possession (`pos_team`). |
#'    |def_pos_team_score           |integer   |Game score of the team defending against the team with possession (`def_pos_team`). |
#'    |offense_score                |integer   |Game score of the team on offense (`offense_play`). |
#'    |defense_score                |integer   |Game score of the team on defense (`defense_play`). |
#'    |pos_score_diff               |integer   |Score margin for the team with possession, `pos_team_score` minus `def_pos_team_score`, negative when it trails. |
#'    |score_pts                    |integer   |Net points on the play for the team in `offense_play` (the kicking team on a kickoff), its points minus the opponent's, such as 6, 3 or 1. Negative when the opponent scores, as on a defensive touchdown or a safety, and 0 when neither team scores. |
#'    |scoring_play                 |logical   |TRUE if the play resulted in a score. |
#'    |scoring                      |logical   |TRUE when the play results in a score (TD, FG, safety, two-point conversion). |
#'    |down                         |integer   |Down of the play, from 1 to 4. |
#'    |distance                     |integer   |Yards to gain for a first down (or to the goal line in goal-to-go situations). |
#'    |yard_line                    |character |Field position at the start of the play, as the abbreviation of the team whose side of the field it is on plus the yard line, such as ISU35. |
#'    |yards_to_goal                |integer   |Yards from the line of scrimmage to the opponent's goal line at the start of the play. |
#'    |yards_to_goal_end            |integer   |Yards remaining to the goal line at the end of the play. |
#'    |Goal_To_Go                   |logical   |TRUE when the play is a goal-to-go situation. |
#'    |log_ydstogo                  |double    |Natural logarithm of the yards to go, so 0.0 means 1 yard to go. |
#'    |yards_gained                 |integer   |Yards gained on the play, negative for a loss. |
#'    |play_type                    |character |Play type label, such as "Rush" or "Pass Reception". |
#'    |orig_play_type               |character |Play type as a lowercase category label, such as `rush`, `extra_point` or `period_marker`. |
#'    |play_text                    |character |Play description as written on stats.ncaa.org. |
#'    |rush                         |logical   |TRUE when the play is a rush. |
#'    |rush_td                      |logical   |TRUE when the play is a rushing touchdown. |
#'    |pass                         |logical   |TRUE when the play is a pass play. |
#'    |pass_td                      |logical   |TRUE when the play is a passing touchdown. |
#'    |pass_attempt                 |logical   |TRUE when the play counts as a pass attempt. |
#'    |completion                   |logical   |TRUE when the play is a completed pass. |
#'    |target                       |logical   |TRUE when the play has a pass target, meaning a pass thrown to a receiver. |
#'    |sack                         |logical   |TRUE when the quarterback was sacked on the play. |
#'    |sack_vec                     |logical   |TRUE when the quarterback was sacked on the play. |
#'    |int                          |logical   |TRUE when a pass was intercepted on the play. |
#'    |int_td                       |logical   |TRUE when the play had both an interception and a touchdown. Which team scored is not checked. |
#'    |turnover_vec                 |logical   |TRUE when the play is flagged as a turnover. |
#'    |downs_turnover               |logical   |TRUE when the play ended in a turnover on downs. |
#'    |touchdown                    |logical   |TRUE when a touchdown was scored on the play. |
#'    |td_play                      |logical   |TRUE when a touchdown was scored on the play. |
#'    |safety                       |logical   |TRUE when the play resulted in a safety. |
#'    |fumble_vec                   |logical   |TRUE when there was a fumble on the play. |
#'    |punt                         |logical   |TRUE when the play was a punt. |
#'    |punt_play                    |logical   |TRUE when the play was a punting play. |
#'    |kickoff_play                 |logical   |TRUE when the play was a kickoff. |
#'    |kick_play                    |logical   |TRUE for a kicking play. |
#'    |fg_inds                      |logical   |TRUE when the play was a field goal attempt. |
#'    |fg_made                      |logical   |TRUE when the field goal attempt was good, and FALSE when it was not. |
#'    |punt_blocked                 |logical   |TRUE when the punt was blocked. |
#'    |punt_fair_catch              |logical   |TRUE when the punt was fielded with a fair catch. |
#'    |firstD_by_yards              |logical   |TRUE when the play was a first down and no penalty was flagged on it. |
#'    |firstD_by_penalty            |logical   |TRUE when the play was a first down and a penalty was flagged on it. Whether the penalty caused the first down is not checked. |
#'    |penalty_flag                 |logical   |TRUE when a penalty was called on the play. |
#'    |penalty_no_play              |logical   |TRUE when a penalty caused the down to be ruled no play. |
#'    |penalty_declined             |logical   |TRUE when a penalty on the play was declined. |
#'    |penalty_offset               |logical   |TRUE when penalties on the play offset each other. |
#'    |penalty_text                 |character |Name of the penalty called on the play, such as Pass Interference. |
#'    |yds_penalty                  |integer   |Length of the penalty on the play, in yards. |
#'    |rusher_player_name           |character |Player who ran the ball on the play, as First Last. |
#'    |passer_player_name           |character |Player who threw the pass on the play, as First Last. |
#'    |receiver_player_name         |character |Receiver the play text names on a pass play, as First Last. |
#'    |interception_player_name     |character |Defender who intercepted the pass, as First Last. |
#'    |punter_player_name           |character |Player who punted the ball, as First Last. |
#'    |punt_returner_player_name    |character |Player named as the returner on a punt, as First Last; can be filled when `yds_punt_return` is null. |
#'    |fg_kicker_player_name        |character |Kicker on a field goal attempt, as First Last; can also be filled on rows where `yds_fg` is null. |
#'    |kickoff_player_name          |character |Player who kicked off, as First Last. |
#'    |kickoff_returner_player_name |character |Player named as the returner on a kickoff, as First Last. |
#'    |yds_rushed                   |integer   |Yards gained on the rush, negative when the play lost yardage. |
#'    |yds_receiving                |integer   |Receiving yards gained on the play, negative when the catch lost yardage. |
#'    |yds_sacked                   |integer   |Yards lost on the sack, given as a positive number. |
#'    |yds_punted                   |integer   |Distance of the punt in yards, separate from any return yardage in `yds_punt_return`. |
#'    |yds_punt_return              |integer   |Yards gained on the punt return. |
#'    |yds_kickoff                  |integer   |Distance of the kickoff in yards, separate from any return yardage in `yds_kickoff_return`. |
#'    |yds_kickoff_return           |integer   |Yards gained on the kickoff return. |
#'    |yds_int_return               |integer   |Yards gained on the interception return. |
#'    |yds_fg                       |integer   |Distance of the field goal attempt in yards. |
#'    |drive_result                 |character |Short code for how the drive ended, such as PUNT, TD or DOWNS. |
#'    |drive_scoring                |logical   |TRUE when the drive ended in a score. |
#'    |ot_synthesized               |logical   |Whether the clock and period on an overtime row were filled in, since stats.ncaa.org gives no clock in overtime. |
#'    |lag_pos_team                 |character |Team in possession on the previous play, the prior row's `pos_team`. |
#'    |lead_pos_team                |character |Name of the team in `pos_team` on the next play. |
#'    |lag_play_type                |character |Play type description of the previous play, such as Pass Reception. |
#'    |lead_play_type               |character |Play type description of the next play, such as Pass Incompletion. |
#'    |lag_play_text                |character |Play description text of the previous play. |
#'    |lead_play_text               |character |Play description text of the next play. |
#'    |change_of_pos_team           |logical   |TRUE when possession changes on the play. |
#'    |play_after_turnover          |logical   |TRUE when the play comes right after a turnover. |
#'    |n_plays_in_game              |integer   |Number of plays in the game, repeated on every row. |
#'    |espn_game_id                 |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'
#' @examplesIf interactive()
#' # Downloads and parses a whole season of play-by-play.
#' try(load_ncaa_mfb_pbp_cfbfastr(2013))
#' @export
load_ncaa_mfb_pbp_cfbfastr <- function(seasons = most_recent_cfb_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- function(url) ids_to_character(rds_from_url(url), "id_play")

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_pbp_cfbfastr/ncaa_mfb_pbp_cfbfastr_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football play-by-play, cfbfastR-shaped from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football drives (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_drives
NULL
#' @title
#' **Load NCAA men's football drives (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_drives
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football drive summaries parsed from
#'   stats.ncaa.org; one row per drive. Published to the `ncaa_mfb_drives`
#'   release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name        |types     |description |
#'    |----------------|----------|:-----------|
#'    |contest_id      |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |drive_number    |integer   |Sequence number of the drive within the game, counted across both teams and starting at 1. |
#'    |quarter         |integer   |Quarter in which the drive started (1-4 for regulation, 5+ for overtime periods). |
#'    |period          |integer   |Period of the drive; 5 and up are overtime. |
#'    |team            |character |Name of the team in possession on the drive. |
#'    |start_period    |integer   |Period of the game in which the drive started, with 1-4 for the four quarters. |
#'    |start_how       |character |How the drive began: KO (kickoff), PUNT, DOWNS, INT (interception), FUMB (fumble), FGA (field goal attempt) or UNKNOWN. |
#'    |start_clock     |character |Game clock when the drive started, as time remaining in the period in MM:SS format. |
#'    |start_yard_line |character |Field position where the drive started, as a team abbreviation for the side of the field followed by the yard line, such as MSU25. |
#'    |end_period      |integer   |Period of the game in which the drive ended, with 1-4 for the four quarters. |
#'    |end_how         |character |How the drive ended, such as PUNT, TD, FG, DOWNS, INT, FUMB or HALF. |
#'    |end_clock       |character |Game clock when the drive ended, as time remaining in the period in MM:SS format. |
#'    |end_yard_line   |character |Field position where the drive ended, as a team abbreviation for the side of the field followed by the yard line, such as DUQ31. |
#'    |n_plays         |integer   |Number of plays run during the drive. |
#'    |yards           |integer   |Net yards gained on the drive, negative when the team lost ground. |
#'    |espn_game_id    |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season          |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_drives(2013))
#' }
#' @export
load_ncaa_mfb_drives <- function(seasons = most_recent_cfb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_drives/ncaa_mfb_drives_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football drives (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football linescores (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_linescore
NULL
#' @title
#' **Load NCAA men's football linescores (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_linescore
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football period linescores parsed from
#'   stats.ncaa.org; one row per team-period. Published to the
#'   `ncaa_mfb_linescore` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name     |types     |description |
#'    |-------------|----------|:-----------|
#'    |contest_id   |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |team         |character |Team name. |
#'    |home_away    |character |`home` or `away`. |
#'    |period       |character |Period: 1 to 4 for the quarters, then `1OT`, `2OT` and so on. |
#'    |points       |integer   |Points the team scored in the period. |
#'    |final        |integer   |Final score of the team, repeated on each period row. |
#'    |game_date    |character |Scheduled kickoff as listed on stats.ncaa.org, as text ("MM/DD/YYYY HH:MM AM/PM"). |
#'    |venue        |character |Stadium and city. |
#'    |attendance   |integer   |Reported attendance at the game. |
#'    |espn_game_id |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season       |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_linescore(2013))
#' }
#' @export
load_ncaa_mfb_linescore <- function(seasons = most_recent_cfb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_linescore/ncaa_mfb_linescore_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football linescores (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football officials (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_officials
NULL
#' @title
#' **Load NCAA men's football officials (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_officials
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football game officials parsed from
#'   stats.ncaa.org; one row per game-official. Published to the
#'   `ncaa_mfb_officials` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name     |types     |description |
#'    |-------------|----------|:-----------|
#'    |contest_id   |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |role         |character |Role of the official; empty in the published files. |
#'    |official     |character |Name of the official. |
#'    |espn_game_id |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season       |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_officials(2013))
#' }
#' @export
load_ncaa_mfb_officials <- function(seasons = most_recent_cfb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_officials/ncaa_mfb_officials_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football officials (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football player stats (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_player_stats
NULL
#' @title
#' **Load NCAA men's football player stats (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_player_stats
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football player box statistics parsed from
#'   stats.ncaa.org; one row per player-game-category. Published to the
#'   `ncaa_mfb_player_stats` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name            |types     |description |
#'    |--------------------|----------|:-----------|
#'    |contest_id          |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |team_id             |character |stats.ncaa.org team id, which changes every season; not the ESPN team id. |
#'    |number              |character |Jersey number. |
#'    |name                |character |Player name; "TEAM" and team-name rows hold team totals. |
#'    |position            |character |Position of the player as listed in the box score. |
#'    |rush_attempts       |character |Rushing attempts. |
#'    |rush_yds_gained     |character |Rushing yards gained, before yards lost are taken off. |
#'    |rush_yds_lost       |character |Rushing yards lost. |
#'    |yds_rush            |character |Net rushing yards (rush_yds_gained minus rush_yds_lost). |
#'    |rush_tds            |character |Rushing touchdowns. |
#'    |rush_long           |character |Longest single rush of the game. |
#'    |category            |character |stats.ncaa.org box-score section of the row, such as passing, rushing, receiving, defense, kicking or other. Columns of other sections are null. |
#'    |espn_game_id        |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |pass_attempts       |character |Pass attempts. |
#'    |completions         |character |Pass completions. |
#'    |pass_yards          |character |Passing yards. |
#'    |interceptions       |character |Interceptions thrown. |
#'    |pass_tds            |character |Passing touchdowns. |
#'    |pass_eff            |character |Passer efficiency rating for the game (NCAA formula). |
#'    |yds_per_completion  |character |Passing yards divided by completions. |
#'    |pct                 |character |Completion percentage as a fraction (0.500 = 50%). |
#'    |long_pass           |character |Longest completed pass of the game. |
#'    |rec                 |character |Receptions. |
#'    |receiving_yards     |character |Receiving yards. |
#'    |yards_per_reception |character |Receiving yards divided by receptions. |
#'    |rec_td              |character |Receiving touchdowns. |
#'    |long_rec            |character |Longest reception of the game. |
#'    |yds                 |character |Total offense yards, rushing and passing together (can be negative). |
#'    |plays               |character |Total offense plays. |
#'    |pbu                 |character |Passes broken up. |
#'    |int                 |character |Interceptions made on defense. |
#'    |intyds              |character |Interception return yards (can be negative). |
#'    |int_ret_tds         |character |Touchdowns scored on interception returns. |
#'    |pdef                |character |Passes defended. |
#'    |ko_ret              |character |Kickoff returns. |
#'    |ko_ret_yds          |character |Kickoff return yards. |
#'    |kick_ret_tds        |character |Touchdowns scored on kick returns. |
#'    |long_kor            |character |Longest kickoff return, in yards. |
#'    |sacks               |character |Sacks, with a shared sack counted as 0.5. |
#'    |solo_tack           |character |Solo (unassisted) tackles. |
#'    |asst_tack           |character |Assisted tackles. |
#'    |tackles             |character |Tackles, solo and assisted together. |
#'    |fgm                 |character |Field goals made. |
#'    |fga                 |character |Field goals attempted. |
#'    |fg_blocks_allowed   |character |Field goal attempts that were blocked. |
#'    |punt_ret            |character |Punt returns fielded by the player. |
#'    |punt_ret_yds        |character |Punt return yards (can be negative). |
#'    |punt_ret_tds        |character |Touchdowns scored on punt returns. |
#'    |long_pr             |character |Longest punt return, in yards. |
#'    |season              |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_player_stats(2013))
#' }
#' @export
load_ncaa_mfb_player_stats <- function(seasons = most_recent_cfb_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_player_stats/ncaa_mfb_player_stats_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football player stats (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football rosters (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_rosters
NULL
#' @title
#' **Load NCAA men's football rosters (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_rosters
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football rosters from stats.ncaa.org; one
#'   row per player-team-season. Published to the `ncaa_mfb_rosters` release
#'   tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name        |types     |description |
#'    |----------------|----------|:-----------|
#'    |team_id         |character |stats.ncaa.org team id for the season; not the ESPN team id. |
#'    |team_name       |character |Team name. |
#'    |player_id       |character |stats.ncaa.org player id. |
#'    |player_name     |character |Name of the player as listed on the roster. |
#'    |jersey          |character |Jersey number. |
#'    |statcrew_jersey |character |Jersey number in the NCAA StatCrew feed; it can differ from the number worn. |
#'    |player_class    |character |Class year, such as "Fr.", "So.", "Jr." or "Sr."; "---" when not listed. |
#'    |position        |character |Position listed on the roster. |
#'    |height          |character |Height as feet and inches ("6-2"); "-" when not listed. |
#'    |weight          |integer   |Listed weight (lbs). |
#'    |hometown        |character |Hometown, such as "Houston, TX". |
#'    |high_school     |character |High school the player attended; null when not listed. |
#'    |games_played    |integer   |Games played in the season. |
#'    |games_started   |integer   |Games started in the season. |
#'    |academic_year   |integer   |Academic year of the roster, as the year it ends in; `season` is the year it starts in. |
#'    |season          |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_rosters(2013))
#' }
#' @export
load_ncaa_mfb_rosters <- function(seasons = most_recent_cfb_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_rosters/ncaa_mfb_rosters_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football rosters (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football schedules (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_schedule
NULL
#' @title
#' **Load NCAA men's football schedules (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_schedule
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football schedules from stats.ncaa.org; one
#'   row per game. Published to the `ncaa_mfb_schedule` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name       |types     |description |
#'    |---------------|----------|:-----------|
#'    |team_id        |character |stats.ncaa.org team id for the season; not the ESPN team id. |
#'    |team_name      |character |Team name as shown on its stats.ncaa.org page, which can include the record and a bowl note. |
#'    |date           |character |Game date (MM/DD/YYYY). |
#'    |opponent_id    |character |stats.ncaa.org team id of the opponent; not the ESPN team id. |
#'    |opponent       |character |Opponent as listed on the schedule, with "@ " in front for road games. |
#'    |result         |character |Result as text, such as "L 21-24". |
#'    |outcome        |character |W when the row's team won, L when it lost. |
#'    |team_score     |integer   |Final score of the row's team. |
#'    |opponent_score |integer   |Final score of the opponent. |
#'    |contest_id     |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |attendance     |integer   |Reported attendance at the game. |
#'    |academic_year  |integer   |Academic year of the game, as the year it ends in; `season` is the year it starts in. |
#'    |espn_game_id   |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season         |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_schedule(2013))
#' }
#' @export
load_ncaa_mfb_schedule <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_schedule/ncaa_mfb_schedule_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football schedules (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football team stats (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_team_stats
NULL
#' @title
#' **Load NCAA men's football team stats (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_team_stats
#' @author Saiem Gilani
#' @description
#'   Loads season-level NCAA men's football team box statistics parsed from
#'   stats.ncaa.org; one row per team-game-category. Published to the
#'   `ncaa_mfb_team_stats` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name     |types     |description |
#'    |-------------|----------|:-----------|
#'    |contest_id   |character |stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
#'    |category     |character |stats.ncaa.org box-score section the stat belongs to, such as Passing, Rushing or First Downs. |
#'    |stat         |character |Name of the stat as shown on stats.ncaa.org, such as "Yds" or "Completions". |
#'    |period       |character |Period the value covers: "total", or a quarter such as "1st Quarter". |
#'    |away_team    |character |Away team name. |
#'    |away_value   |character |Value of the stat for the away team. |
#'    |home_team    |character |Home team name. |
#'    |home_value   |character |Value of the stat for the home team. |
#'    |espn_game_id |character |ESPN game id matched to the NCAA contest; null when no match was found. |
#'    |season       |integer   |Season, as the year it starts in. |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_team_stats(2013))
#' }
#' @export
load_ncaa_mfb_team_stats <- function(seasons = most_recent_cfb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_team_stats/ncaa_mfb_team_stats_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football team stats (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load NCAA men's football teams (stats.ncaa.org) from the SportsDataverse data repo**
#' @name load_ncaa_mfb_teams
NULL
#' @title
#' **Load NCAA men's football teams (stats.ncaa.org) from the SportsDataverse data repo**
#' @rdname load_ncaa_mfb_teams
#' @author Saiem Gilani
#' @description
#'   Loads the stats.ncaa.org men's football team list for each season: one
#'   row per team-season with the stats.ncaa.org team id, the team name, and
#'   the NCAA division (FBS or FCS). The table has no conference column; for
#'   conference membership by season use [load_cfb_team_group_seasons()].
#'   Published to the `ncaa_mfb_teams` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2013 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2013)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'    |col_name      |types     |description |
#'    |--------------|----------|:-----------|
#'    |team_id       |character |stats.ncaa.org team id. It is issued per season, so a school's id changes from year to year. |
#'    |team_name     |character |School name as stats.ncaa.org lists it, without the mascot. |
#'    |academic_year |integer   |Academic year the record covers, the ENDING year (`season + 1`). |
#'    |division      |integer   |stats.ncaa.org division code: `11` = FBS, `12` = FCS. |
#'    |season        |integer   |Season (fall year; 2025 = fall 2025). |
#'
#' @examples
#' \donttest{
#'   try(load_ncaa_mfb_teams(2013))
#' }
#' @export
load_ncaa_mfb_teams <- function(seasons = most_recent_cfb_season(), ...,
                                dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2013:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2013),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "ncaa_mfb_teams/ncaa_mfb_teams_", seasons, ".rds", recycle0 = TRUE)

  # A database load writes nothing unless every season's file was read.
  out <- .read_release_files(urls, loader, seasons, in_db = in_db, default = default,
                             tablename = tablename)
  if (in_db) {
    # nothing to write when no file was read (the season was skipped, or none asked for)
    if (ncol(out) > 0L) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("cfbfastR_data", "tbl_df", "tbl", "data.frame")
    out <- out |>
      make_cfbfastR_data("NCAA men's football teams (stats.ncaa.org) from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}

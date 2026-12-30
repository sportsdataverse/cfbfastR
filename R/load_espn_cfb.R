# Release-dataset loaders -- thin wrappers around rds_from_url() /
# parquet_from_url() following the wehoop load_ncaa_wbb.R shape. Backed by
# the sportsdataverse-data release tags produced by the cfbfastR-cfb-data /
# cfbfastR-cfb-raw pipelines. GENERATED once from sdv-py loader schemas
# (tools/codegen/schemas/loader_schemas.yaml) on 2026-08-24; maintained by
# hand from here on.

#' **Load ESPN college football play-by-play from the SportsDataverse data repo**
#' @name load_espn_cfb_pbp
NULL
#' @title
#' **Load ESPN college football play-by-play from the SportsDataverse data repo**
#' @rdname load_espn_cfb_pbp
#' @author Saiem Gilani
#' @description
#'   Loads season-level ESPN-derived college football play-by-play -- one row
#'   per play with the full EPA/WPA model columns and participant ids,
#'   covering 2004 to present. Published to the `espn_cfb_pbp` release tag on
#'   the sportsdataverse-data repo.
#'
#'   Delineation from the sibling pbp loaders: [load_cfb_pbp()] is the
#'   classic cfbfastR EPA/WPA pbp (2014+; FBS games, plus FCS games from 2022);
#'   `load_espn_cfb_pbp()` is this ESPN-derived build with deeper history;
#'   [load_ncaa_mfb_pbp()] is the stats.ncaa.org parse covering FCS and
#'   lower divisions (2013+).
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'   ESPN names the players on a play from 2014. Player columns of earlier
#'   seasons come from the play text and the rosters, so the ones described as
#'   "from 2014" are empty before then. `wallclock`, the `pointAfterAttempt.*`
#'   columns, `extra_point_result` and `two_point_conv_result` are not in the
#'   2004-2013 files at all. A column with no value in any season you load can
#'   come back as logical `NA`, whatever type is listed here. The 2011 file also
#'   has one unused helper column, `_own_fumble_td`.
#'
#'    |col_name                                |types     |description |
#'    |----------------------------------------|----------|:-----------|
#'    |season                                  |integer   |Season (4-digit year). |
#'    |game_id                                 |integer   |ESPN game identifier. |
#'    |game_play_number                        |integer   |Sequential play number within the game (excludes timeouts/end markers). |
#'    |pos_team_id                             |integer   |Team id of the offense (possession team) on the play. |
#'    |pos_team                                |character |Team name in possession at the start of the play (offense, kickoff-aware). |
#'    |def_pos_team_id                         |integer   |Team id of the defense on the play. |
#'    |def_pos_team                            |character |Name of the team on defense at the start of the play. |
#'    |pos_team_score                          |integer   |Score for the team in possession at the start of the play. |
#'    |def_pos_team_score                      |integer   |Score for the defensive team at the start of the play. |
#'    |half                                    |integer   |Half of the game: 1 or 2. Overtime counts as 2. |
#'    |period                                  |integer   |Period (quarter) number. |
#'    |down                                    |integer   |Down of the play, 1 to 4; 0 on plays without a down, such as kickoffs. |
#'    |distance                                |integer   |Yards to gain for a first down (or to the goal line in goal-to-go situations). |
#'    |EPA                                     |double    |Expected points added on the play for the team in possession. |
#'    |wpa                                     |double    |Win probability added on the play for the team in possession. |
#'    |wp_before                               |double    |Win probability for the possession team before the play (0-1). |
#'    |wp_after                                |double    |Win probability for the possession team after the play (0-1). |
#'    |def_wp_before                           |double    |Win probability for the defensive team before the play (0-1). |
#'    |def_wp_after                            |double    |Win probability for the defensive team after the play (0-1). |
#'    |penalty_detail                          |character |Parsed penalty description extracted from play text. |
#'    |yds_penalty                             |integer   |Enforced penalty yards, from the offense's side: positive when the defense was penalized, negative when the offense was; 0 when every foul was declined or offset, NA without a penalty. |
#'    |penalty_1st_conv                        |logical   |TRUE when the penalty resulted in a first down conversion. |
#'    |new_series                              |logical   |TRUE on the first play of a new series of downs: a half's first play, a new drive, or the play after a first down. |
#'    |firstD_by_kickoff                       |logical   |TRUE on a kickoff play. |
#'    |firstD_by_poss                          |logical   |TRUE on a drive's first play from scrimmage: after a kickoff, a score, a punt, a turnover or a turnover on downs. |
#'    |firstD_by_penalty                       |logical   |TRUE on the first play of a series the previous play's penalty opened with a first down. |
#'    |firstD_by_yards                         |logical   |TRUE on the first play of a series the previous play's yardage opened with a first down. |
#'    |def_EPA                                 |double    |Expected points added on the play for the defense (`EPA` with the sign flipped). |
#'    |rz_play                                 |logical   |TRUE when the play started 20 yards or fewer from the opponent's end zone. |
#'    |scoring_opp                             |logical   |TRUE when the play started 40 yards or fewer from the opponent's end zone. |
#'    |middle_8                                |logical   |TRUE for plays in the last four minutes of the first half or the first four minutes of the second. |
#'    |stuffed_run                             |logical   |TRUE on a rush, kneels aside, that gained zero or fewer yards. |
#'    |change_of_pos_team                      |logical   |TRUE when possession changes on the play. |
#'    |downs_turnover                          |logical   |TRUE for a turnover on downs. |
#'    |pos_score_diff_start                    |integer   |Score differential for the possession team at the start of the play. |
#'    |pos_score_pts                           |integer   |Points scored on the play attributed to the possession team. |
#'    |home_wp_before                          |double    |Home team win probability before the play (0-1). |
#'    |away_wp_before                          |double    |Away team win probability before the play (0-1). |
#'    |home_wp_after                           |double    |Home team win probability after the play (0-1). |
#'    |away_wp_after                           |double    |Away team win probability after the play (0-1). |
#'    |end_of_half                             |logical   |TRUE for the last play of a half. |
#'    |orig_play_type                          |character |ESPN's play type before it was corrected. |
#'    |offense_score_play                      |logical   |TRUE for an offensive scoring play. |
#'    |defense_score_play                      |logical   |TRUE for a defensive scoring play. |
#'    |pos_score_diff                          |integer   |Score differential from the possession team's perspective. |
#'    |change_of_poss                          |logical   |TRUE when the team in possession after the play differs from the one before it. |
#'    |rusher_player_name                      |character |Name of the rusher on a rushing play. |
#'    |yds_rushed                              |integer   |Rushing yards gained on the play. |
#'    |passer_player_name                      |character |Name of the passer on a passing play: ESPN's participant from 2014, else taken from the play text. "TEAM" when no passer could be identified. |
#'    |receiver_player_name                    |character |Name of the receiver on a passing play. |
#'    |yds_receiving                           |integer   |Receiving yards gained on the play. |
#'    |yds_sacked                              |integer   |Yards lost on the sack. |
#'    |sack_players                            |character |Combined names of all sack participants. |
#'    |sack_player_name                        |character |Primary sack player name. |
#'    |sack_player_name2                       |character |Secondary sack player name (when split between two defenders). |
#'    |pass_breakup_player_name                |character |Name of the defender credited with the pass breakup. |
#'    |interception_player_name                |character |Name of the defender credited with the interception. |
#'    |yds_int_return                          |integer   |Yards gained on an interception return. |
#'    |fumble_player_name                      |character |Name of the player who fumbled. |
#'    |fumble_forced_player_name               |character |Name of the player who forced the fumble. |
#'    |fumble_recovered_player_name            |character |Name of the player who recovered the fumble. |
#'    |yds_fumble_return                       |integer   |Yards gained on a fumble return; almost none from 2005 to 2013. |
#'    |punter_player_name                      |character |Name of the player who punted. |
#'    |yds_punted                              |integer   |Yards the ball traveled on the punt. |
#'    |yds_punt_return                         |integer   |Yards gained on the punt return. |
#'    |yds_punt_gained                         |integer   |ESPN's yardage for the punt play (its `statYardage`). When the punt is returned this is the return yardage, so it is not the net punting distance. |
#'    |punt_block_player_name                  |character |Name of the player credited with blocking the punt. |
#'    |punt_block_return_player_name           |character |Name of the player returning a blocked punt. |
#'    |fg_kicker_player_name                   |character |Name of the field goal kicker. |
#'    |yds_fg                                  |integer   |Distance of the field goal attempt in yards. |
#'    |fg_block_player_name                    |character |Name of the player credited with blocking the field goal, from 2014. |
#'    |fg_return_player_name                   |character |Name of the player returning the blocked/missed field goal. |
#'    |kickoff_player_name                     |character |Name of the kickoff specialist. |
#'    |yds_kickoff                             |integer   |Yards the ball traveled on the kickoff. |
#'    |yds_kickoff_return                      |integer   |Yards gained on the kickoff return. |
#'    |rush                                    |logical   |TRUE for a rushing play. |
#'    |rush_td                                 |logical   |TRUE for a rushing touchdown. |
#'    |pass                                    |logical   |TRUE for a passing play (includes sacks). |
#'    |pass_td                                 |logical   |TRUE for a passing touchdown. |
#'    |completion                              |logical   |TRUE for a completed pass. |
#'    |pass_attempt                            |logical   |TRUE for a pass attempt. |
#'    |target                                  |logical   |TRUE for a targeted receiver on the play. |
#'    |sack                                    |logical   |TRUE for a sack. |
#'    |int                                     |logical   |TRUE for an interception. |
#'    |int_td                                  |logical   |TRUE when the play had both an interception and a touchdown. |
#'    |turnover_vec                            |logical   |TRUE for any play classified as a turnover. |
#'    |kickoff_play                            |logical   |TRUE for a kickoff play. |
#'    |scoring_play                            |logical   |TRUE if the play resulted in a score. |
#'    |td_play                                 |logical   |TRUE for a touchdown play. |
#'    |touchdown                               |logical   |TRUE for a touchdown; same values as `td_play`. |
#'    |safety                                  |logical   |TRUE for a safety. |
#'    |fumble_vec                              |logical   |TRUE for a play involving a fumble. |
#'    |kickoff_tb                              |logical   |TRUE for a kickoff touchback. |
#'    |kickoff_onside                          |logical   |TRUE for an onside kickoff attempt. |
#'    |kickoff_oob                             |logical   |TRUE for a kickoff out of bounds. |
#'    |kickoff_fair_catch                      |logical   |TRUE for a kickoff fair catch. |
#'    |kickoff_downed                          |logical   |TRUE for a kickoff downed in the field of play. |
#'    |kickoff_safety                          |logical   |TRUE for a kickoff safety. |
#'    |punt                                    |logical   |TRUE for a punt play. |
#'    |punt_play                               |logical   |TRUE for any punt-related play (includes blocks/returns). |
#'    |punt_tb                                 |logical   |TRUE for a punt touchback. |
#'    |punt_oob                                |logical   |TRUE for a punt out of bounds. |
#'    |punt_fair_catch                         |logical   |TRUE for a punt fair catch. |
#'    |punt_downed                             |logical   |TRUE for a punt downed in the field of play. |
#'    |punt_safety                             |logical   |TRUE for a punt safety. |
#'    |punt_blocked                            |logical   |TRUE for a blocked punt. |
#'    |penalty_safety                          |logical   |TRUE for a safety scored on a penalty. |
#'    |fg_made                                 |logical   |TRUE when the field goal attempt was successful. |
#'    |fg_make_prob                            |double    |Modeled probability of making the field goal (0-1). |
#'    |penalty_flag                            |logical   |TRUE when a penalty was flagged on the play. |
#'    |penalty_declined                        |logical   |TRUE when the penalty was declined. |
#'    |penalty_no_play                         |logical   |TRUE when the penalty nullified the play (no play counted). |
#'    |penalty_offset                          |logical   |TRUE when offsetting penalties were called. |
#'    |penalty_text                            |character |The part of the play text that describes the penalty; NA without one. |
#'    |lead_wp_before2                         |double    |Value of wp_before 2 plays ahead, used for sequence-aware derivations. |
#'    |lead_wp_before                          |double    |Value of wp_before on the next play, used for sequence-aware derivations. |
#'    |lead_pos_team2                          |integer   |Value of pos_team 2 plays ahead, used for sequence-aware derivations. |
#'    |id                                      |character |ESPN play id, kept exact as character (up to 18 digits, beyond double precision). |
#'    |play_id                                 |character |ESPN play id, the same value as `id`. NA in 17 games of 2006-2009, 2011, 2012, 2014 and 2016 stored only as ESPN's raw plays, which also have no EPA or other processed columns. |
#'    |sequenceNumber                          |integer   |ESPN sequence number of the play within the game, which can differ from `game_play_number`. |
#'    |text                                    |character |Full play description. |
#'    |awayScore                               |integer   |Away team's running score after the play, with errors in ESPN's feed repaired. |
#'    |homeScore                               |integer   |Home team's running score after the play, with errors in ESPN's feed repaired. |
#'    |scoringPlay                             |logical   |ESPN flag marking the play as a scoring play. |
#'    |priority                                |logical   |TRUE when ESPN marks the play as a priority play. |
#'    |modified                                |character |ISO timestamp the play record was last modified. |
#'    |wallclock                               |character |Real-world ISO timestamp of the play. |
#'    |teamParticipants                        |character |ESPN's team-level participants for the play, stored as text. |
#'    |isPenalty                               |logical   |ESPN's per-play flag that a penalty occurred on the play. |
#'    |statYardage                             |integer   |Yardage ESPN credits to the play for statistical purposes. |
#'    |isTurnover                              |logical   |ESPN's own turnover flag for the play, broader than `is_turnover`. |
#'    |type.id                                 |character |ESPN's numeric identifier for the play type. |
#'    |type.text                               |character |ESPN's text label for the play type. |
#'    |type.abbreviation                       |character |ESPN's abbreviation for the play type. |
#'    |period.number                           |integer   |Period (quarter) number in which the play occurred. |
#'    |clock.displayValue                      |character |Game clock at the play, as the displayed mm:ss string. |
#'    |start.down                              |integer   |ESPN's `down` value for the play state at the start of the play. |
#'    |start.distance                          |integer   |ESPN's `distance` value for the play state at the start of the play. |
#'    |start.yardLine                          |integer   |ESPN's `yardLine` value for the play state at the start of the play. |
#'    |start.yardsToEndzone                    |integer   |ESPN's `yardsToEndzone` value for the play state at the start of the play. |
#'    |start.team.id                           |integer   |ESPN's `team.id` value for the play state at the start of the play. |
#'    |end.down                                |integer   |ESPN's `down` value for the play state at the end of the play. |
#'    |end.distance                            |integer   |ESPN's `distance` value for the play state at the end of the play. |
#'    |end.yardLine                            |integer   |ESPN's `yardLine` value for the play state at the end of the play. |
#'    |end.yardsToEndzone                      |integer   |ESPN's `yardsToEndzone` value for the play state at the end of the play. |
#'    |end.downDistanceText                    |character |ESPN's `downDistanceText` value for the play state at the end of the play. |
#'    |end.shortDownDistanceText               |character |ESPN's `shortDownDistanceText` value for the play state at the end of the play. |
#'    |end.possessionText                      |character |ESPN's `possessionText` value for the play state at the end of the play. |
#'    |end.team.id                             |integer   |ESPN's `team.id` value for the play state at the end of the play. |
#'    |start.downDistanceText                  |character |ESPN's `downDistanceText` value for the play state at the start of the play. |
#'    |start.shortDownDistanceText             |character |ESPN's `shortDownDistanceText` value for the play state at the start of the play. |
#'    |start.possessionText                    |character |ESPN's `possessionText` value for the play state at the start of the play. |
#'    |scoringType.name                        |character |ESPN's name for the scoring type (e.g. touchdown, field goal). |
#'    |scoringType.displayName                 |character |ESPN's display label for the scoring type. |
#'    |scoringType.abbreviation                |character |ESPN's abbreviation for the scoring type. |
#'    |pointAfterAttempt.id                    |integer   |ESPN identifier for the point-after attempt type on the scoring play. |
#'    |pointAfterAttempt.text                  |character |ESPN description of the point-after attempt and its result. |
#'    |pointAfterAttempt.abbreviation          |character |ESPN abbreviation of the point-after attempt type. |
#'    |pointAfterAttempt.value                 |integer   |Points ESPN credits for the point-after attempt (1.0 made extra point, 2.0 made two-point try). |
#'    |drive.id                                |character |ESPN's `id` field for the drive containing this play. |
#'    |drive.displayResult                     |character |ESPN's `displayResult` field for the drive containing this play. |
#'    |drive.isScore                           |logical   |ESPN's `isScore` field for the drive containing this play. |
#'    |drive.team.shortDisplayName             |character |ESPN's `team.shortDisplayName` field for the drive containing this play. |
#'    |drive.team.displayName                  |character |ESPN's `team.displayName` field for the drive containing this play. |
#'    |drive.team.name                         |character |ESPN's `team.name` field for the drive containing this play. |
#'    |drive.team.abbreviation                 |character |ESPN's `team.abbreviation` field for the drive containing this play. |
#'    |drive.yards                             |integer   |ESPN's `yards` field for the drive containing this play. |
#'    |drive.offensivePlays                    |integer   |ESPN's `offensivePlays` field for the drive containing this play. |
#'    |drive.result                            |character |ESPN's `result` field for the drive containing this play. |
#'    |drive.description                       |character |ESPN's `description` field for the drive containing this play. |
#'    |drive.shortDisplayResult                |character |ESPN's `shortDisplayResult` field for the drive containing this play. |
#'    |drive.timeElapsed.displayValue          |character |ESPN's `timeElapsed.displayValue` field for the drive containing this play. |
#'    |drive.start.period.number               |integer   |ESPN's `start.period.number` field for the drive containing this play. |
#'    |drive.start.period.type                 |character |ESPN's `start.period.type` field for the drive containing this play. |
#'    |drive.start.yardLine                    |integer   |ESPN's `start.yardLine` field for the drive containing this play. |
#'    |drive.start.clock.displayValue          |character |ESPN's `start.clock.displayValue` field for the drive containing this play. |
#'    |drive.start.text                        |character |ESPN's `start.text` field for the drive containing this play. |
#'    |drive.end.period.number                 |integer   |ESPN's `end.period.number` field for the drive containing this play. |
#'    |drive.end.period.type                   |character |ESPN's `end.period.type` field for the drive containing this play. |
#'    |drive.end.yardLine                      |integer   |ESPN's `end.yardLine` field for the drive containing this play. |
#'    |drive.end.clock.displayValue            |character |ESPN's `end.clock.displayValue` field for the drive containing this play. |
#'    |seasonType                              |integer   |ESPN season type for the game (2 = regular season, 3 = postseason). |
#'    |season_type                             |character |Season type of the game: "regular", "postseason", "offseason" (all-star games) and 2020's "spring_regular". ESPN restarts `week` at 1 for the postseason, so sort and group by both. |
#'    |season_type_id                          |integer   |Integer code of `season_type`: 2 regular, 3 postseason, 4 offseason, 5 spring regular season (2020). |
#'    |week                                    |integer   |Game week of the season. |
#'    |status_type_completed                   |logical   |TRUE when the game's status is completed. |
#'    |homeTeamId                              |integer   |ESPN's home-team Id for the game, stamped on every play. |
#'    |awayTeamId                              |integer   |ESPN's away-team Id for the game, stamped on every play. |
#'    |homeFinalScore                          |integer   |Final score of the home team, repeated on every play of the game. |
#'    |awayFinalScore                          |integer   |Final score of the away team, repeated on every play of the game. |
#'    |homeTeamName                            |character |ESPN's home-team Name for the game, stamped on every play. |
#'    |awayTeamName                            |character |ESPN's away-team Name for the game, stamped on every play. |
#'    |homeTeamMascot                          |character |ESPN's home-team Mascot for the game, stamped on every play. |
#'    |awayTeamMascot                          |character |ESPN's away-team Mascot for the game, stamped on every play. |
#'    |homeTeamAbbrev                          |character |ESPN's home-team Abbrev for the game, stamped on every play. |
#'    |awayTeamAbbrev                          |character |ESPN's away-team Abbrev for the game, stamped on every play. |
#'    |homeTeamNameAlt                         |character |ESPN's home-team NameAlt for the game, stamped on every play. |
#'    |awayTeamNameAlt                         |character |ESPN's away-team NameAlt for the game, stamped on every play. |
#'    |gameSpread                              |double    |Size of the point spread, never negative; `homeFavorite` says which team it favors. Used as an input to the win-probability model. |
#'    |homeFavorite                            |logical   |True when the home team was favored by the spread. |
#'    |gameSpreadAvailable                     |logical   |True when a spread was available for the game. |
#'    |overUnder                               |double    |Over/under total used as a model input. |
#'    |overUnderAvailable                      |logical   |TRUE when `overUnder` is a market total, FALSE when it is the 55.5 default the models use without one. |
#'    |homeTeamSpread                          |double    |Point spread from the home team's side: positive when the home team is favored, the opposite sign to `home_team_spread` in [load_espn_cfb_betting()]. The same on every play. |
#'    |clock.minutes                           |integer   |Minutes remaining on the game clock at the play. |
#'    |clock.seconds                           |integer   |Seconds component of the game clock at the play. |
#'    |lag_half                                |integer   |Value of half on the previous play, used for sequence-aware derivations. |
#'    |lead_half                               |integer   |Value of half on the next play, used for sequence-aware derivations. |
#'    |start.TimeSecsRem                       |integer   |Seconds remaining in the half from ESPN's clock stamp for this play -- the end-of-play time in 2005 and 2007+, the snap time in 2004 and most of 2006; tops out at 1800. |
#'    |start.adj_TimeSecsRem                   |integer   |`start.TimeSecsRem` adjusted to seconds remaining in the game (EPA/WP model input); same clock stamp, so the same per-era meaning. |
#'    |lead_text                               |character |Value of text on the next play, used for sequence-aware derivations. |
#'    |lead_start_team                         |character |Value of start_team on the next play, used for sequence-aware derivations. |
#'    |lead_start_yardsToEndzone               |integer   |Value of start_yardsToEndzone on the next play, used for sequence-aware derivations. |
#'    |lead_start_down                         |integer   |Value of start_down on the next play, used for sequence-aware derivations. |
#'    |lead_start_distance                     |integer   |Value of start_distance on the next play, used for sequence-aware derivations. |
#'    |lead_scoringPlay                        |logical   |Value of scoringPlay on the next play, used for sequence-aware derivations. |
#'    |text_dupe                               |logical   |True when the play description duplicates the previous row's text. |
#'    |end_state_missing                       |logical   |TRUE when ESPN gave no end-of-play state and it was filled in. |
#'    |start.pos_team.id                       |integer   |ESPN's `pos_team.id` value for the play state at the start of the play. |
#'    |start.def_pos_team.id                   |integer   |ESPN's `def_pos_team.id` value for the play state at the start of the play. |
#'    |end.def_pos_team.id                     |integer   |ESPN's `def_pos_team.id` value for the play state at the end of the play. |
#'    |end.pos_team.id                         |integer   |ESPN's `pos_team.id` value for the play state at the end of the play. |
#'    |start.pos_team.name                     |character |ESPN's `pos_team.name` value for the play state at the start of the play. |
#'    |start.def_pos_team.name                 |character |ESPN's `def_pos_team.name` value for the play state at the start of the play. |
#'    |end.pos_team.name                       |character |ESPN's `pos_team.name` value for the play state at the end of the play. |
#'    |end.def_pos_team.name                   |character |ESPN's `def_pos_team.name` value for the play state at the end of the play. |
#'    |start.is_home                           |logical   |ESPN's `is_home` value for the play state at the start of the play. |
#'    |end.is_home                             |logical   |ESPN's `is_home` value for the play state at the end of the play. |
#'    |homeTimeoutCalled                       |logical   |True when the home team called a timeout on the play. |
#'    |awayTimeoutCalled                       |logical   |True when the away team called a timeout on the play. |
#'    |end.homeTeamTimeouts                    |integer   |ESPN's `homeTeamTimeouts` value for the play state at the end of the play. |
#'    |end.awayTeamTimeouts                    |integer   |ESPN's `awayTeamTimeouts` value for the play state at the end of the play. |
#'    |start.homeTeamTimeouts                  |integer   |ESPN's `homeTeamTimeouts` value for the play state at the start of the play. |
#'    |start.awayTeamTimeouts                  |integer   |ESPN's `awayTeamTimeouts` value for the play state at the start of the play. |
#'    |end.TimeSecsRem                         |integer   |Seconds remaining in the half carried as this play's end state; currently the preceding row's clock stamp. |
#'    |end.adj_TimeSecsRem                     |integer   |`end.TimeSecsRem` adjusted to seconds remaining in the game; same caveat -- currently the preceding row's clock stamp. |
#'    |start.posTeamTimeouts                   |integer   |ESPN's `posTeamTimeouts` value for the play state at the start of the play. |
#'    |start.defPosTeamTimeouts                |integer   |ESPN's `defPosTeamTimeouts` value for the play state at the start of the play. |
#'    |end.posTeamTimeouts                     |integer   |ESPN's `posTeamTimeouts` value for the play state at the end of the play. |
#'    |end.defPosTeamTimeouts                  |integer   |ESPN's `defPosTeamTimeouts` value for the play state at the end of the play. |
#'    |firstHalfKickoffTeamId                  |integer   |ESPN id of the team that received the opening kickoff. |
#'    |start.yard                              |integer   |ESPN's `yard` value for the play state at the start of the play. |
#'    |end.yard                                |integer   |ESPN's `yard` value for the play state at the end of the play. |
#'    |lag_scoringPlay                         |logical   |Value of scoringPlay on the previous play, used for sequence-aware derivations. |
#'    |down_1                                  |logical   |True when it is 1st down at the start of the play. |
#'    |down_2                                  |logical   |True when it is 2nd down at the start of the play. |
#'    |down_3                                  |logical   |True when it is 3rd down at the start of the play. |
#'    |down_4                                  |logical   |True when it is 4th down at the start of the play. |
#'    |down_1_end                              |logical   |True when it is 1st down at the end of the play. |
#'    |down_2_end                              |logical   |True when it is 2nd down at the end of the play. |
#'    |down_3_end                              |logical   |True when it is 3rd down at the end of the play. |
#'    |down_4_end                              |logical   |True when it is 4th down at the end of the play. |
#'    |td_check                                |logical   |Internal flag used while reconciling whether the play produced a touchdown. |
#'    |forced_fumble                           |logical   |True when the defense forced a fumble on the play. |
#'    |is_home                                 |logical   |TRUE when the team in possession is the home team. |
#'    |lag_HA_score_diff                       |integer   |Value of HA_score_diff on the previous play, used for sequence-aware derivations. |
#'    |HA_score_diff                           |integer   |Home score minus away score for the play. |
#'    |net_HA_score_pts                        |integer   |Net points the play added to the home-minus-away score margin. |
#'    |H_score_diff                            |integer   |Home team's score minus the away team's, from the home perspective. |
#'    |A_score_diff                            |integer   |Away team's score minus the home team's, from the away perspective. |
#'    |lag_homeScore                           |integer   |Value of homeScore on the previous play, used for sequence-aware derivations. |
#'    |lag_awayScore                           |integer   |Value of awayScore on the previous play, used for sequence-aware derivations. |
#'    |start.homeScore                         |integer   |ESPN's `homeScore` value for the play state at the start of the play. |
#'    |start.awayScore                         |integer   |ESPN's `awayScore` value for the play state at the start of the play. |
#'    |end.homeScore                           |integer   |ESPN's `homeScore` value for the play state at the end of the play. |
#'    |end.awayScore                           |integer   |ESPN's `awayScore` value for the play state at the end of the play. |
#'    |start.pos_team_score                    |integer   |ESPN's `pos_team_score` value for the play state at the start of the play. |
#'    |start.def_pos_team_score                |integer   |ESPN's `def_pos_team_score` value for the play state at the start of the play. |
#'    |start.pos_score_diff                    |integer   |ESPN's `pos_score_diff` value for the play state at the start of the play. |
#'    |end.pos_team_score                      |integer   |ESPN's `pos_team_score` value for the play state at the end of the play. |
#'    |end.def_pos_team_score                  |integer   |ESPN's `def_pos_team_score` value for the play state at the end of the play. |
#'    |end.pos_score_diff                      |integer   |ESPN's `pos_score_diff` value for the play state at the end of the play. |
#'    |start.pos_team_receives_2H_kickoff      |logical   |ESPN's `pos_team_receives_2H_kickoff` value for the play state at the start of the play. |
#'    |end.pos_team_receives_2H_kickoff        |logical   |ESPN's `pos_team_receives_2H_kickoff` value for the play state at the end of the play. |
#'    |penalty_in_text                         |logical   |True when the play description mentions a penalty. |
#'    |penalty_count                           |integer   |Number of penalties flagged on the play. |
#'    |penalty_declined_count                  |integer   |Number of the flagged penalties that were declined. |
#'    |penalty_all_declined                    |logical   |Whether every penalty flagged on the play was declined. |
#'    |penalty_enforcement                     |character |How the penalty was resolved: "no_play", "declined", "offsetting", "negating_foul", "play_stands" or "unknown"; NA on a play without one. |
#'    |penalty_negated_play                    |logical   |Whether the penalty negated the play's result. |
#'    |pass_breakup                            |logical   |True when a defender broke up the pass. |
#'    |pass_depth                              |character |Thrown-pass depth parsed from ESPN play text ("short" or "deep"); NA when the text omits it (sacks, screens, pre-2025 text). |
#'    |pass_direction                          |character |Pass direction parsed from ESPN play text ("left", "middle", or "right"); NA when the text omits it, as nearly all do from 2005 to 2024. |
#'    |rush_direction                          |character |Rush direction parsed from ESPN play text ("left", "middle", or "right"); NA when the text omits it, as nearly all do in 2005, 2006 and 2014 to 2024. |
#'    |qb_hurry                                |logical   |Whether the play text says the quarterback was hurried into the throw. Mostly recorded on incompletions, so a count of it is a floor, not a pressure rate. |
#'    |fg_attempt                              |logical   |True when the play was a field-goal attempt. |
#'    |qb_hurry_player_name                    |character |Player the play text says hurried the throw, as written ("B.Mohr"). Texts name hurriers in 2007-2013 and from 2025. |
#'    |qb_hurry_player_jersey                  |character |Jersey number of the hurrier, as text, in 2007-2013 and from 2025: from the play text, else the roster or box score. |
#'    |qb_hurry_player_id                      |integer   |ESPN athlete id of `qb_hurry_player_name`, matched on the defense's roster by jersey and surname, else by name; NA when unmatched. Same seasons as the name. |
#'    |qb_hurry_player_name2                   |character |Second hurrier on a play that names two, from 2025. |
#'    |qb_hurry_player_jersey2                 |character |Jersey number of the second hurrier, as text, from 2025: from the play text, else the roster or box score. |
#'    |qb_hurry_player_id2                     |integer   |ESPN athlete id of `qb_hurry_player_name2`, matched the same way, from 2025. |
#'    |pos_unit                                |character |Unit on the field for the team in possession, such as "Offense" or "Punt Offense". |
#'    |def_pos_unit                            |character |Unit on the field for the other team, for example "Defense" or "Punt Return". |
#'    |sp                                      |logical   |TRUE on a special teams play (kickoff, punt or field goal attempt). |
#'    |play                                    |logical   |TRUE when the row is a counted play; end markers, timeouts and penalties are not. |
#'    |cleaned_text                            |character |Play description with the text of an overturned call removed. |
#'    |kneel_down                              |logical   |Whether the play is a kneel by the offense. |
#'    |scrimmage_play                          |logical   |True when the play is a play from scrimmage rather than a special-teams or administrative row. |
#'    |pos_score_diff_end                      |integer   |Score differential from the possessing team's perspective at the end of the play. |
#'    |fumble_lost                             |logical   |TRUE when a fumble on the play was lost to the other team. |
#'    |fumble_recovered                        |logical   |True when a fumble on the play was recovered. |
#'    |field_goal_result                       |character |Outcome of the field goal attempt: "made", "missed" or "blocked"; NA on other plays. |
#'    |extra_point_result                      |character |Outcome of the extra point kick after a touchdown on the play, such as "good" or "failed"; NA when there was no kick. |
#'    |two_point_conv_result                   |character |Result of the two-point conversion attempt: "success", "failure" or "safety". |
#'    |defensive_two_point_attempt             |logical   |TRUE when the defense returned a conversion try for two points. Only successful returns are flagged, so it always equals `defensive_two_point_conv`. |
#'    |defensive_two_point_conv                |logical   |TRUE when the defense scored two points on a conversion try. |
#'    |yds_punted_source                       |character |Where `yds_punted` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
#'    |yds_kickoff_source                      |character |Where `yds_kickoff` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
#'    |yds_punt_return_source                  |character |Where `yds_punt_return` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
#'    |air_yardsToEndzone                      |integer   |Yards to the end zone from the catch or thrown-to spot, NA when the text gives none. Mostly from 2025: before then almost only on plays with a penalty. |
#'    |air_yards                               |integer   |Yards the pass traveled in the air relative to the line of scrimmage, negative when the target was behind it. In the same seasons as `air_yardsToEndzone`. |
#'    |yards_after_catch                       |integer   |Yards the receiver gained after the catch, negative when yardage was lost. |
#'    |kickoff_return_player_name              |character |Name of the player returning the kickoff, when it was returned. |
#'    |punt_return_player_name                 |character |Name of the player returning the punt, when it was returned. |
#'    |lateral_play                            |logical   |TRUE when the play text names a lateral; the 2017-2020 texts never do. |
#'    |lateral_player_name                     |character |First player to take a lateral on the play, as the text names them; NA when there is no lateral or no name was read. At most eight a season from 2014 to 2024. |
#'    |shotgun                                 |integer   |1 when the play text opens with a shotgun formation, else 0. Few texts state the formation before 2025, so a 0 there does not mean under center. |
#'    |no_huddle                               |integer   |1 when the play text opens with a no-huddle formation, else 0. Same limit before 2025 as `shotgun`. |
#'    |out_of_bounds                           |integer   |1 when the play text says the ball carrier or returner went out of bounds, else 0. A kick that went out is `punt_oob` or `kickoff_oob` instead. |
#'    |replay_or_challenge                     |integer   |1 when the play text carries a replay review, else 0. Mostly from 2023. |
#'    |replay_or_challenge_result              |character |Result of the review: "reversed", "upheld", "confirmed", or "denied" when the text states no ruling; NA on a play not reviewed. |
#'    |holder_player_name                      |character |Holder on a field goal or extra point, as the play text names them, without the jersey ("A.Ruggles"). In practice from 2025. |
#'    |long_snapper_player_name                |character |Long snapper on a field goal or extra point, as the play text names them, without the jersey ("M.Allen"). In practice from 2025. |
#'    |text_tackler_1_player_name              |character |First tackler the play text names, without the jersey ("L.Overton"). A few hundred plays a season from 2014, most plays from 2025. |
#'    |text_tackler_2_player_name              |character |Second tackler the play text names; NA when it names one. Same seasons as the first. |
#'    |text_penalty_player_name                |character |First penalized player the play text names, without the jersey ("H.Tabansi"); NA on a team foul. Read from 2014. |
#'    |qb_spike                                |integer   |1 when the play text says the ball was spiked, else 0. Texts mark spikes from 2025 in practice, so earlier zeros say nothing. |
#'    |xp_blocked                              |integer   |1 when a kicked extra point was blocked, else 0. |
#'    |xp_block_player_name                    |character |Player who blocked the extra point, as the play text names them, without the jersey; NA when none is named. In practice from 2026. |
#'    |penalty_from_yardline                   |integer   |Spot the penalty was enforced from, as yards (0-100) from the end zone the team with the ball at the snap is going toward. Read from texts that give both spots, mostly from 2025. |
#'    |int_spot_yardline                       |integer   |Spot of the interception, as yards (0-100) from the end zone the throwing offense is going toward; `start.yardsToEndzone` minus it is how far downfield the ball was picked off. Read from texts that give it: 2005-2013 and from 2025, rarely between. |
#'    |xp_attempt                              |logical   |Whether an extra-point kick was attempted on the play. |
#'    |xp_made                                 |logical   |Whether the extra-point kick was successful. |
#'    |xp_kicker_player_name                   |character |Name of the kicker attempting the extra point. |
#'    |kicking_team                            |integer   |ESPN team id of the kicking team on kickoffs, punts and field goal attempts. |
#'    |return_team                             |integer   |ESPN team id of the returning side; set on interception, fumble, kickoff, punt, and blocked-kick returns. |
#'    |fumble_or_muff                          |logical   |Whether the play includes a fumble or a muffed kick or punt. |
#'    |recovery_team                           |integer   |ESPN team id parsed from the play text as recovering the fumble or muff. |
#'    |recovery_team_2                         |integer   |ESPN team id of the second recovery in a multi-recovery scramble, parsed from the play text. |
#'    |penalty_spot_yardline                   |integer   |Yard line (0-50) at which the penalty was spotted, from 2014. |
#'    |penalty_spot_side                       |character |Side of the field the penalty was spotted on, from 2014: "home", "away" or "mid" (midfield). |
#'    |penalty_spot_yardsToEndzone             |integer   |Yards from the penalty spot to the end zone (0-100), from 2014. |
#'    |fumbling_team                           |integer   |ESPN team id of the side that fumbled or muffed the ball, parsed from the play text. |
#'    |int_turnover                            |logical   |Whether the play is an interception giveaway. |
#'    |pos_fumble_lost                         |logical   |Whether the possession team fumbled and lost the ball. |
#'    |def_fumble_lost                         |logical   |Whether the defending team (e.g. a returner after a takeaway) fumbled and lost the ball back. |
#'    |is_pos_team_turnover                    |logical   |Whether the possession team committed a giveaway (interception or fumble lost). |
#'    |is_def_pos_team_turnover                |logical   |Whether the defending team gave the ball back via a lost fumble. |
#'    |is_turnover                             |logical   |TRUE when the play is a giveaway: an interception thrown or a fumble lost. Blocked kicks are flagged separately. |
#'    |turnover_team                           |integer   |ESPN team id charged with the giveaway on the play. |
#'    |is_st_turnover                          |logical   |Whether the giveaway happened on a special-teams play (kick or punt snap, or a return). |
#'    |is_blocked_punt_turnover                |logical   |TRUE when a blocked punt cost the kicking team possession or a touchdown. Not counted in `is_turnover`. |
#'    |is_blocked_fg_turnover                  |logical   |TRUE when a blocked field goal cost the kicking team possession or a touchdown. Not counted in `is_turnover`. |
#'    |sack_team                               |integer   |ESPN team id of the defense, the side a sack is credited to. Filled on every play, not only sacks; filter on `sack`. |
#'    |interception_team                       |integer   |ESPN team id of the defense, the side an interception is credited to. Filled on every play; filter on `int`. |
#'    |pass_breakup_team                       |integer   |ESPN team id of the defense, the side a pass breakup is credited to. Filled on every play, not only breakups. |
#'    |forced_fumble_team                      |integer   |ESPN team id of the side that would be credited with forcing a fumble. Filled on every play; filter on `fumble_vec`. |
#'    |fumble_recovery_team                    |integer   |ESPN team id of the side that recovered the fumble or muff. |
#'    |punt_return_team                        |integer   |ESPN team id of the side receiving the kick. Filled on all kicking plays; filter on `punt`. |
#'    |kick_return_team                        |integer   |ESPN team id of the side receiving the kick. Filled on all kicking plays; filter on `kickoff_play`. |
#'    |fg_team                                 |integer   |ESPN team id of the kicking side. Filled on all kicking plays, not only field goal attempts. |
#'    |punt_team                               |integer   |ESPN team id of the kicking side. Filled on all kicking plays; filter on `punt`. |
#'    |penalized_team                          |integer   |ESPN team id of the penalized team. |
#'    |penalty_yards_signed                    |integer   |`yds_penalty` as an integer, with 0 instead of NA when there was no penalty. |
#'    |penalty_side                            |character |Which side committed the penalty, "off" (offense) or "def" (defense), from 2005. |
#'    |penalty_yards_net                       |integer   |Net yardage assessed for the penalty, signed relative to the possession team, from 2005. |
#'    |penalty_team_id                         |integer   |Team id of the side that committed the penalty. |
#'    |two_point_attempt                       |logical   |TRUE on the offense's two-point try, counted once. A kick returned for two, or a try a penalty wiped out, is not one. |
#'    |two_point_pass                          |logical   |TRUE on a two-point try by pass. A try that names neither a pass nor a run is FALSE here and in `two_point_rush`. |
#'    |two_point_rush                          |logical   |TRUE on a two-point try by run. |
#'    |new_down                                |integer   |Down after the play, including any penalty enforcement. |
#'    |new_distance                            |integer   |Distance to go after the play, including any penalty enforcement. |
#'    |under_2                                 |logical   |Whether the play began with two minutes or less remaining in the half. |
#'    |goal_to_go                              |logical   |TRUE when the play was a goal-to-go situation, with the goal line as the line to gain. |
#'    |stopped_run                             |logical   |True when the rush was stopped at or behind the line of scrimmage. |
#'    |opportunity_run                         |logical   |True when a rush reached 4 yards -- the carries on which the blocking did its job. Matches cfbfastR's espn_cfb_15 definition. Assets published before the 2026-08 fix carry the inverted (4 yards or fewer) flag. |
#'    |highlight_run                           |logical   |True when the rush gained 8 or more yards. |
#'    |adj_rush_yardage                        |integer   |Rushing yards capped at 8, the input to the line-yards decomposition. |
#'    |line_yards                              |double    |Yards credited to the offensive line on a rush, using the standard sliding scale: 1.2x the capped yardage on a loss, all of it through 3 yards, half of each yard from 4 to 8, and a 5.5-yard ceiling beyond that. |
#'    |second_level_yards                      |double    |Rushing yards earned from 4 to 8, split evenly between line and carrier under the line-yards decomposition. |
#'    |open_field_yards                        |integer   |Rushing yards gained beyond 8, credited to the ball carrier rather than the line. |
#'    |highlight_yards                         |double    |Second-level plus open-field yards -- the yardage credited to the carrier. |
#'    |opp_highlight_yards                     |double    |Highlight yards earned on opportunity runs, isolating carrier production on carries where the blocking succeeded. Assets published before the 2026-08 fix are identically 0 here, because the inverted opportunity_run gate could never co-occur with non-zero highlight yards. |
#'    |short_rush_success                      |logical   |True when a short-yardage rush gained the yardage needed. |
#'    |short_rush_attempt                      |logical   |True when the play is a rush in a short-yardage situation. |
#'    |early_down                              |logical   |True when the play is a scrimmage play on first or second down. |
#'    |late_down                               |logical   |True when the play is a scrimmage play on third or fourth down. |
#'    |power_rush_attempt                      |logical   |True when the play is a short-yardage power rushing attempt. |
#'    |power_rush_success                      |logical   |True when a power rushing attempt gained the yardage needed. |
#'    |early_down_pass                         |logical   |True when the play is a pass on an early down. |
#'    |early_down_rush                         |logical   |True when the play is a rush on an early down. |
#'    |late_down_pass                          |logical   |True when the play is a pass on a late down. |
#'    |late_down_rush                          |logical   |True when the play is a rush on a late down. |
#'    |standard_down                           |logical   |True when the offense is on schedule for the series -- first down, second down needing fewer than 8, or third/fourth down needing fewer than 5. |
#'    |passing_down                            |logical   |True when the offense is behind schedule for the series -- second down needing 8 or more, or third/fourth down needing 5 or more. |
#'    |TFL                                     |logical   |True when the play was a tackle for loss. |
#'    |TFL_pass                                |logical   |True when the play was a tackle for loss on a pass play (a sack). |
#'    |TFL_rush                                |logical   |True when the play was a tackle for loss on a rush play. |
#'    |havoc                                   |logical   |True when the defense disrupted the play: a pass breakup, tackle for loss, interception or forced fumble. |
#'    |first_down_yards                        |logical   |Whether the play gained enough yardage to earn a first down. |
#'    |first_down_penalty                      |logical   |TRUE when a penalty on the play resulted in a first down. |
#'    |first_down_earned                       |logical   |Whether the play earned a first down, by yards or by penalty. |
#'    |start.pos_team_spread                   |double    |Point spread from the side of the team with the ball at the start of the play: positive when it is favored. |
#'    |start.elapsed_share                     |double    |ESPN's `elapsed_share` value for the play state at the start of the play. |
#'    |start.spread_time                       |double    |ESPN's `spread_time` value for the play state at the start of the play. |
#'    |end.pos_team_spread                     |double    |Point spread from the side of the team with the ball at the end of the play: positive when it is favored. |
#'    |end.elapsed_share                       |double    |ESPN's `elapsed_share` value for the play state at the end of the play. |
#'    |end.spread_time                         |double    |ESPN's `spread_time` value for the play state at the end of the play. |
#'    |penalty_assessed_on_kickoff             |logical   |Whether a penalty was assessed on a kickoff. |
#'    |start.yardsToEndzone.touchback          |integer   |ESPN's `yardsToEndzone.touchback` value for the play state at the start of the play. |
#'    |EP_start_touchback                      |double    |Expected points the offense would have had from a touchback on this play. |
#'    |EP_start                                |double    |Expected points for the offense at the start of the play. |
#'    |EP_end                                  |double    |Expected points for the offense at the end of the play. |
#'    |EP_penalty_cf                           |double    |Expected points had the penalty decision gone the other way, from 2005; NA when there was no decision. |
#'    |penalty_cf_yardsToEndzone               |integer   |Yards to the end zone had the penalty decision gone the other way. |
#'    |lag_EP_end                              |double    |Value of EP_end on the previous play, used for sequence-aware derivations. |
#'    |EP_between                              |double    |Change in expected points across the play, before penalty adjustment. |
#'    |EPA_scrimmage                           |double    |EPA credited to the play on plays from scrimmage. |
#'    |EPA_rush                                |double    |EPA credited to the play on rush plays. |
#'    |EPA_pass                                |double    |EPA credited to the play on pass plays. |
#'    |EPA_explosive                           |logical   |True when the play was explosive. |
#'    |EPA_non_explosive                       |double    |EPA credited to the play on non-explosive plays. |
#'    |EPA_explosive_pass                      |logical   |True when the pass play was explosive. |
#'    |EPA_explosive_rush                      |logical   |True when the rush play was explosive. |
#'    |first_down_created                      |logical   |True when the play produced a first down for the offense. |
#'    |EPA_success                             |logical   |True when the play was successful by EPA. |
#'    |EPA_success_early_down                  |logical   |True when the play on an early down was successful by EPA. |
#'    |EPA_success_early_down_pass             |logical   |True when the pass play on an early down was successful by EPA. |
#'    |EPA_success_early_down_rush             |logical   |True when the rush play on an early down was successful by EPA. |
#'    |EPA_success_late_down                   |logical   |True when the play on a late down was successful by EPA. |
#'    |EPA_success_late_down_pass              |logical   |True when the pass play on a late down was successful by EPA. |
#'    |EPA_success_late_down_rush              |logical   |True when the rush play on a late down was successful by EPA. |
#'    |EPA_success_standard_down               |logical   |True when the play on a standard down was successful by EPA. |
#'    |EPA_success_passing_down                |logical   |True when the play on a passing down was successful by EPA. |
#'    |EPA_success_pass                        |logical   |True when the pass play was successful by EPA. |
#'    |EPA_success_rush                        |logical   |True when the rush play was successful by EPA. |
#'    |EPA_success_EPA                         |double    |EPA on successful plays. |
#'    |EPA_success_standard_down_EPA           |double    |EPA on successful plays on a standard down. |
#'    |EPA_success_passing_down_EPA            |double    |EPA on successful plays on a passing down. |
#'    |EPA_success_pass_EPA                    |double    |EPA on successful pass plays. |
#'    |EPA_success_rush_EPA                    |double    |EPA on successful rush plays. |
#'    |EPA_middle_8_success                    |logical   |True when the play in the middle eight was successful by EPA. |
#'    |EPA_middle_8_success_pass               |logical   |True when the pass play in the middle eight was successful by EPA. |
#'    |EPA_middle_8_success_rush               |logical   |True when the rush play in the middle eight was successful by EPA. |
#'    |EPA_penalty                             |double    |EPA credited to the play attributable to penalties. |
#'    |EPA_penalty_direct                      |double    |EPA from the penalty itself, separate from the EPA of the play; NA when no penalty applied. |
#'    |EPA_sp                                  |double    |EPA credited to the play on special-teams plays. |
#'    |EPA_fg                                  |double    |EPA credited to the play on field-goal attempts. |
#'    |EPA_punt                                |double    |EPA credited to the play on punt plays. |
#'    |EPA_kickoff                             |double    |EPA credited to the play on kickoff plays. |
#'    |qb_epa                                  |double    |EPA credited to the quarterback: `EPA`, except on a completion the receiver then fumbled away, where the play is scored as if the receiver were tackled at the catch's gain. |
#'    |start.ExpScoreDiff_touchback            |double    |ESPN's `ExpScoreDiff_touchback` value for the play state at the start of the play. |
#'    |start.ExpScoreDiff                      |double    |ESPN's `ExpScoreDiff` value for the play state at the start of the play. |
#'    |start.ExpScoreDiff_Time_Ratio_touchback |double    |ESPN's `ExpScoreDiff_Time_Ratio_touchback` value for the play state at the start of the play. |
#'    |start.ExpScoreDiff_Time_Ratio           |double    |ESPN's `ExpScoreDiff_Time_Ratio` value for the play state at the start of the play. |
#'    |end.ExpScoreDiff                        |double    |ESPN's `ExpScoreDiff` value for the play state at the end of the play. |
#'    |end.ExpScoreDiff_Time_Ratio             |double    |ESPN's `ExpScoreDiff_Time_Ratio` value for the play state at the end of the play. |
#'    |wp_touchback                            |double    |Win probability the offense would have had starting from a touchback. |
#'    |wp_before_naive                         |double    |Win probability of the possession team before the play, from the model that ignores the point spread (0-1). |
#'    |wp_touchback_naive                      |double    |Win probability after a touchback on the kickoff, from the model that ignores the point spread; the value before the play on kickoffs. |
#'    |wp_after_naive                          |double    |Win probability of the possession team after the play, from the model that ignores the point spread (0-1). |
#'    |def_wp_before_naive                     |double    |Win probability of the defense before the play, from the model that ignores the point spread (1 - `wp_before_naive`). |
#'    |home_wp_before_naive                    |double    |Win probability of the home team before the play, from the model that ignores the point spread (0-1). |
#'    |away_wp_before_naive                    |double    |Win probability of the away team before the play, from the model that ignores the point spread (0-1). |
#'    |lead_wp_before_naive                    |double    |`wp_before_naive` of the next play. |
#'    |lead_wp_before2_naive                   |double    |`wp_before_naive` two plays later. |
#'    |def_wp_after_naive                      |double    |Win probability of the defense after the play, from the model that ignores the point spread (0-1). |
#'    |home_wp_after_naive                     |double    |Win probability of the home team after the play, from the model that ignores the point spread (0-1). |
#'    |away_wp_after_naive                     |double    |Win probability of the away team after the play, from the model that ignores the point spread (0-1). |
#'    |wpa_naive                               |double    |Win probability added on the play, from the model that ignores the point spread. |
#'    |cp                                      |double    |Modeled probability that the pass is completed (0-1). |
#'    |cp_game_state                           |double    |Completion probability from the game-state model, scored on every pass play. On one scale across seasons, so use it rather than `cp` for sums and averages; NA on non-pass plays. |
#'    |cp_model                                |character |Model behind `cp` on the play: "air_yards" where the text gives a catch or target spot (mostly from 2025), otherwise "game_state". |
#'    |cpoe                                    |double    |Completion percentage over expected on the pass, in percentage points: 100 x (completion, 1 or 0, minus `cp`). |
#'    |era                                     |integer   |Rule era used by the models: 0 through 2006, 1 for 2007-2013, 2 for 2014-2020, 3 from 2021. |
#'    |xpass                                   |double    |Modeled probability that the play is a pass (0-1). |
#'    |pass_oe                                 |double    |Pass rate over expected on the play, in percentage points: 100 x (pass, 1 or 0, minus `xpass`). |
#'    |drive_start                             |double    |Yard line at which the drive began. |
#'    |drive_stopped                           |logical   |True when the play ended the drive. |
#'    |drive_play_index                        |integer   |Sequence number of the play within its drive. |
#'    |drive_offense_plays                     |integer   |Offensive plays run on the drive. |
#'    |prog_drive_EPA                          |double    |Cumulative EPA accrued by the drive up to and including this play. |
#'    |prog_drive_WPA                          |double    |Cumulative win-probability added by the drive up to and including this play. |
#'    |drive_offense_yards                     |integer   |Offensive yards gained on the drive. |
#'    |drive_total_yards                       |integer   |Total yards gained on the drive. |
#'    |drive_start_transition                  |character |How the possession began: "KICKOFF", "PUNT", "INTERCEPTION", "FUMBLE", "DOWNS", "MISSED_FG", "BLOCKED_FG", "BLOCKED_PUNT", "MUFFED_PUNT" or "ONSIDE_KICK". |
#'    |short_field                             |integer   |1 when the drive began in the opponent's territory after a takeaway: an interception, fumble, turnover on downs, blocked kick or muffed punt; else 0. Constant within a drive. |
#'    |two_minute_drill                        |integer   |1 when the drive began with 2:00 or less left in the 2nd or 4th quarter and, in the 4th, the offense was not ahead; else 0. Constant within a drive. |
#'    |hurry_up                                |integer   |1 when at least half of the drive's snaps were no-huddle, else 0; NA on a game whose texts mark no no-huddle snap. In practice from 2025. |
#'    |after_timeout                           |integer   |1 on the first snap after a team timeout, else 0. Official and two-minute timeouts do not count. |
#'    |secs_since_prev_snap                    |double    |Wall-clock seconds since the drive's previous snap, from ESPN's `wallclock`, from 2014. NA on a drive's first snap and where the gap is not positive or over 15 minutes. |
#'    |garbage_time                            |integer   |1 when the margin is above 43, 37, 27 or 21 points in the 1st, 2nd, 3rd or 4th quarter and later (Bill Connelly's rule), else 0. |
#'    |fixed_drive                             |integer   |Drive number in the game, shared by both teams, counted by nflfastR's `fixed_drive` rule: it increases on a real change of possession. |
#'    |fixed_drive_result                      |character |How the fixed drive ended: "Touchdown", "Opp touchdown", "Field goal", "Missed field goal", "Safety", "Punt", "Turnover", "Turnover on downs" or "End of half". |
#'    |series                                  |integer   |Series number in the game: a new series starts on a half's first play, a new drive, or the play after a first down. |
#'    |series_result                           |character |How the series ended: "First down", "QB kneel", or one of the values of `fixed_drive_result`. |
#'    |series_success                          |integer   |1 when the series ended in a first down or a touchdown, else 0. |
#'    |qbr_epa                                 |double    |EPA variant used as an input to the QBR calculation. |
#'    |weight                                  |double    |Weight the play gets in the QBR average: 0.6 when the team's win probability before the play is below 0.1 or above 0.9, 0.9 when it is 0.1 to 0.2 or 0.8 to 0.9, and 1 otherwise. |
#'    |non_fumble_sack                         |logical   |True when the play was a sack that did not produce a fumble. |
#'    |sack_epa                                |double    |EPA credited to the play when it is a sack. |
#'    |pass_epa                                |double    |EPA credited to the play when it is a pass. |
#'    |rush_epa                                |double    |EPA credited to the play when it is a rush. |
#'    |pen_epa                                 |double    |EPA attributable to a penalty on the play. |
#'    |sack_weight                             |double    |Weighting applied to the sack component of the play. |
#'    |pass_weight                             |double    |Weighting applied to the pass component of the play. |
#'    |rush_weight                             |double    |Weighting applied to the rush component of the play. |
#'    |pen_weight                              |double    |Weighting applied to the penalty component of the play. |
#'    |action_play                             |logical   |True when the play advanced the game state -- excludes timeouts, end-of-period markers and other non-action rows. |
#'    |athlete_name                            |character |The passer on a pass play or the rusher on a run, spelled as in the play text, so it can differ from passer_player_name and rusher_player_name. |
#'    |passer_player_id                        |integer   |ESPN athlete id of the passer. Negative or NA when the play is filed to the team rather than a player. |
#'    |rusher_player_id                        |integer   |ESPN athlete id of the ball carrier: ESPN's participant from 2014, else matched from the name in the play text. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |receiver_player_id                      |integer   |ESPN athlete id of the targeted receiver. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |punter_player_id                        |integer   |ESPN athlete id of the punter. Matched as rusher_player_id is, with the same two limits. |
#'    |fg_kicker_player_id                     |integer   |ESPN athlete id of the field-goal kicker. Matched as rusher_player_id is, with the same two limits. |
#'    |sack_player_id                          |integer   |ESPN athlete id of the player credited with the sack, the first of two on a split sack. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |fumble_recovered_player_id              |integer   |ESPN athlete id of the player who recovered the fumble. Matched as rusher_player_id is, with the same two limits. |
#'    |punt_return_player_id                   |integer   |ESPN athlete id of the punt returner, fair catches included. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |kickoff_return_player_id                |integer   |ESPN athlete id of the kickoff returner, fair catches included. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |interception_player_id                  |integer   |ESPN athlete id of the defender who made the interception. Matched as rusher_player_id is, with the same two limits. |
#'    |pass_breakup_player_id                  |integer   |ESPN athlete id of the defender credited with the pass breakup. Matched as rusher_player_id is, with the same two limits. |
#'    |fumble_player_id                        |integer   |ESPN athlete id of the player who fumbled. Matched as rusher_player_id is, with the same two limits. |
#'    |sack_player_id2                         |integer   |ESPN athlete id of the second player on a split sack. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |fumble_forced_player_id                 |integer   |ESPN athlete id of the defender who forced the fumble. Matched as rusher_player_id is, with the same two limits. |
#'    |kickoff_player_id                       |integer   |ESPN athlete id of the player kicking off. NA when the name in the play text could not be matched to the game roster or box score. |
#'    |fg_block_player_id                      |integer   |ESPN athlete id of the player who blocked the field goal. Matched as rusher_player_id is, with the same two limits. |
#'    |punt_block_player_id                    |integer   |ESPN athlete id of the player who blocked the punt. Matched as rusher_player_id is, with the same two limits. |
#'    |fg_return_player_id                     |integer   |ESPN athlete id of the player who returned the blocked or missed field goal. Matched as rusher_player_id is, with the same two limits. |
#'    |punt_block_return_player_id             |integer   |ESPN athlete id of the player who returned the blocked punt. Matched as rusher_player_id is, with the same two limits. |
#'    |lateral_player_id                       |integer   |ESPN athlete id of `lateral_player_name`, matched on the offense's roster by name; NA when unmatched. |
#'    |solo_tackle_1_player_id                 |integer   |ESPN athlete id of the player who made the tackle alone, or the lone sacker, from 2014. |
#'    |solo_tackle_1_player_name               |character |Name of the player who made the tackle alone, or the lone sacker, from 2014. |
#'    |tackle_with_assist_1_player_id          |integer   |ESPN athlete id of the tackler when ESPN also names an assisting one, in practice from 2025. NA on the usual shared tackle, which ESPN lists as two assists. |
#'    |tackle_with_assist_1_player_name        |character |Name of that tackler. Same seasons as the id. |
#'    |assist_tackle_1_player_id               |integer   |ESPN athlete id of the first assisting tackler, or the first sacker on a split sack, from 2014. |
#'    |assist_tackle_1_player_name             |character |Name of the first assisting tackler, or the first sacker on a split sack, from 2014. |
#'    |assist_tackle_2_player_id               |integer   |ESPN athlete id of the second assisting tackler, or the second sacker on a split sack, from 2014. |
#'    |assist_tackle_2_player_name             |character |Name of the second assisting tackler, or the second sacker on a split sack, from 2014. |
#'    |tackle_for_loss_1_player_id             |integer   |ESPN athlete id of the player credited with the tackle for loss, from 2014: the sacker, or the tackler on a run or reception that lost yards. |
#'    |tackle_for_loss_1_player_name           |character |Name of the player credited with the tackle for loss, from 2014. |
#'    |tackle_for_loss_2_player_id             |integer   |ESPN athlete id of the second player sharing a tackle for loss, from 2014. |
#'    |tackle_for_loss_2_player_name           |character |Name of the second player sharing a tackle for loss, from 2014. |
#'    |penalty_player_id                       |integer   |ESPN athlete id of the penalized player, from 2014. |
#'    |penalty_player_name                     |character |Name of the penalized player, from 2014: ESPN's participant, else the one the play text names, whose id is then NA. |
#'    |td_player_id                            |integer   |ESPN athlete id of the player who scored the touchdown, from 2014. |
#'    |td_player_name                          |character |Name of the player who scored the touchdown, from 2014. |
#'    |two_point_passer_player_id              |integer   |ESPN athlete id of the passer on the two-point try, from 2014 but mostly from 2021. |
#'    |two_point_passer_player_name            |character |Name of the passer on the two-point try, from 2014 but mostly from 2021. |
#'    |two_point_rusher_player_id              |integer   |ESPN athlete id of the ball carrier on a two-point run, from 2014 but mostly from 2021. |
#'    |two_point_rusher_player_name            |character |Name of the ball carrier on a two-point run, from 2014 but mostly from 2021. |
#'    |two_point_receiver_player_id            |integer   |ESPN athlete id of the receiver on a two-point pass, from 2014 but mostly from 2021. |
#'    |two_point_receiver_player_name          |character |Name of the receiver on a two-point pass, from 2014 but mostly from 2021. |
#'    |xp_kicker_player_id                     |integer   |ESPN athlete id of the extra-point kicker, from 2014 but mostly from 2021. |
#'    |passer_player_jersey                    |character |Jersey number of the passer, as text: from the play text, else the roster or box score. |
#'    |passer_player_position                  |character |ESPN position abbreviation of the passer ("QB", "WR", "CB"), from 2014. |
#'    |rusher_player_jersey                    |character |Jersey number of the rusher, as text: from the play text, else the roster or box score. |
#'    |rusher_player_position                  |character |ESPN position abbreviation of the rusher ("QB", "WR", "CB"), from 2014. |
#'    |receiver_player_jersey                  |character |Jersey number of the receiver, as text: from the play text, else the roster or box score. |
#'    |receiver_player_position                |character |ESPN position abbreviation of the receiver ("QB", "WR", "CB"), from 2014. |
#'    |fumble_player_jersey                    |character |Jersey number of the fumbler, as text: from the play text, else the roster or box score. |
#'    |fumble_player_position                  |character |ESPN position abbreviation of the fumbler ("QB", "WR", "CB"), from 2014. |
#'    |sack_player_jersey                      |character |Jersey number of the sacker, as text, from 2005: from the play text, else the roster or box score. |
#'    |sack_player_position                    |character |ESPN position abbreviation of the sacker ("QB", "WR", "CB"), from 2014. |
#'    |sack_player_jersey2                     |character |Jersey number of the second sacker on a split sack, as text, from 2005: from the play text, else the roster or box score. |
#'    |sack_player_position2                   |character |ESPN position abbreviation of the second sacker on a split sack ("QB", "WR", "CB"), from 2014. |
#'    |interception_player_jersey              |character |Jersey number of the interceptor, as text: from the play text, else the roster or box score. |
#'    |interception_player_position            |character |ESPN position abbreviation of the interceptor ("QB", "WR", "CB"), from 2014. |
#'    |pass_breakup_player_jersey              |character |Jersey number of the defender who broke up the pass, as text, from 2005: from the play text, else the roster or box score. |
#'    |pass_breakup_player_position            |character |ESPN position abbreviation of the defender who broke up the pass ("QB", "WR", "CB"), from 2014. |
#'    |fumble_forced_player_jersey             |character |Jersey number of the player who forced the fumble, as text, from 2005: from the play text, else the roster or box score. |
#'    |fumble_forced_player_position           |character |ESPN position abbreviation of the player who forced the fumble ("QB", "WR", "CB"), from 2014. |
#'    |fumble_recovered_player_jersey          |character |Jersey number of the fumble recoverer, as text: from the play text, else the roster or box score. |
#'    |fumble_recovered_player_position        |character |ESPN position abbreviation of the fumble recoverer ("QB", "WR", "CB"), from 2014. |
#'    |qb_hurry_player_position                |character |ESPN position abbreviation of the hurrier ("QB", "WR", "CB"), in 2007-2013 and from 2025. |
#'    |qb_hurry_player_position2               |character |ESPN position abbreviation of the second hurrier ("QB", "WR", "CB"), from 2025. |
#'    |fg_kicker_player_jersey                 |character |Jersey number of the field-goal kicker, as text: from the play text, else the roster or box score. |
#'    |fg_kicker_player_position               |character |ESPN position abbreviation of the field-goal kicker ("QB", "WR", "CB"), from 2014. |
#'    |punter_player_jersey                    |character |Jersey number of the punter, as text: from the play text, else the roster or box score. |
#'    |punter_player_position                  |character |ESPN position abbreviation of the punter ("QB", "WR", "CB"), from 2014. |
#'    |kickoff_player_jersey                   |character |Jersey number of the kickoff kicker, as text, from 2005: from the play text, else the roster or box score. |
#'    |kickoff_player_position                 |character |ESPN position abbreviation of the kickoff kicker ("QB", "WR", "CB"), from 2014. |
#'    |kickoff_return_player_jersey            |character |Jersey number of the kickoff returner, as text: from the play text, else the roster or box score. |
#'    |kickoff_return_player_position          |character |ESPN position abbreviation of the kickoff returner ("QB", "WR", "CB"), from 2014. |
#'    |punt_return_player_jersey               |character |Jersey number of the punt returner, as text: from the play text, else the roster or box score. |
#'    |punt_return_player_position             |character |ESPN position abbreviation of the punt returner ("QB", "WR", "CB"), from 2014. |
#'    |solo_tackle_1_player_jersey             |character |Jersey number of the solo tackler, as text, from 2014: from the play text, else the roster or box score. |
#'    |solo_tackle_1_player_position           |character |ESPN position abbreviation of the solo tackler ("QB", "WR", "CB"), from 2014. |
#'    |tackle_with_assist_1_player_jersey      |character |Jersey number of the tackler credited with an assisted tackle, as text, in practice from 2025: from the play text, else the roster or box score. |
#'    |tackle_with_assist_1_player_position    |character |ESPN position abbreviation of the tackler credited with an assisted tackle ("QB", "WR", "CB"), in practice from 2025. |
#'    |assist_tackle_1_player_jersey           |character |Jersey number of the first assisting tackler, as text, from 2014: from the play text, else the roster or box score. |
#'    |assist_tackle_1_player_position         |character |ESPN position abbreviation of the first assisting tackler ("QB", "WR", "CB"), from 2014. |
#'    |assist_tackle_2_player_jersey           |character |Jersey number of the second assisting tackler, as text, from 2014: from the play text, else the roster or box score. |
#'    |assist_tackle_2_player_position         |character |ESPN position abbreviation of the second assisting tackler ("QB", "WR", "CB"), from 2014. |
#'    |tackle_for_loss_1_player_jersey         |character |Jersey number of the first player credited with the tackle for loss, as text, from 2014: from the play text, else the roster or box score. |
#'    |tackle_for_loss_1_player_position       |character |ESPN position abbreviation of the first player credited with the tackle for loss ("QB", "WR", "CB"), from 2014. |
#'    |tackle_for_loss_2_player_jersey         |character |Jersey number of the second player credited with the tackle for loss, as text, from 2014: from the play text, else the roster or box score. |
#'    |tackle_for_loss_2_player_position       |character |ESPN position abbreviation of the second player credited with the tackle for loss ("QB", "WR", "CB"), from 2014. |
#'    |two_point_passer_player_jersey          |character |Jersey number of the two-point conversion passer, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
#'    |two_point_passer_player_position        |character |ESPN position abbreviation of the two-point conversion passer ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
#'    |two_point_rusher_player_jersey          |character |Jersey number of the two-point conversion rusher, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
#'    |two_point_rusher_player_position        |character |ESPN position abbreviation of the two-point conversion rusher ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
#'    |two_point_receiver_player_jersey        |character |Jersey number of the two-point conversion receiver, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
#'    |two_point_receiver_player_position      |character |ESPN position abbreviation of the two-point conversion receiver ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
#'    |xp_kicker_player_jersey                 |character |Jersey number of the extra-point kicker, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
#'    |xp_kicker_player_position               |character |ESPN position abbreviation of the extra-point kicker ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
#'    |penalty_player_jersey                   |character |Jersey number of the penalized player, as text, from 2014: from the play text, else the roster or box score. |
#'    |penalty_player_position                 |character |ESPN position abbreviation of the penalized player ("QB", "WR", "CB"), from 2014. |
#'    |td_player_jersey                        |character |Jersey number of the touchdown scorer, as text, from 2014: from the play text, else the roster or box score. |
#'    |td_player_position                      |character |ESPN position abbreviation of the touchdown scorer ("QB", "WR", "CB"), from 2014. |
#'    |holder_player_jersey                    |character |Jersey number of the holder, as text, from 2025: from the play text, else the roster or box score. |
#'    |holder_player_id                        |integer   |ESPN athlete id of `holder_player_name`, matched on the kicking team by jersey and surname, from 2025. |
#'    |holder_player_position                  |character |ESPN position abbreviation of the holder ("P", "LS"), from 2025. |
#'    |long_snapper_player_jersey              |character |Jersey number of the long snapper, as text, from 2025: from the play text, else the roster or box score. |
#'    |long_snapper_player_id                  |integer   |ESPN athlete id of `long_snapper_player_name`, matched on the kicking team by jersey and surname, from 2025. |
#'    |long_snapper_player_position            |character |ESPN position abbreviation of the long snapper ("P", "LS"), from 2025. |
#'    |success_yards                           |integer   |1 when a run or pass gained at least 50% of the distance on 1st down, 70% on 2nd or all of it on 3rd and 4th, or the offense scored; else 0. NA on other plays. |
#'    |explosive_yards                         |integer   |1 when a run gained 10 or more yards or a pass 15 or more, else 0. NA on other plays. |
#'    |fake_punt                               |integer   |1 when the punter ran or passed on 4th down instead of punting, else 0; NA on a play that is not a run or pass. From 2014. |
#'    |fake_fg                                 |integer   |1 when the place-kicker ran or passed on 4th down instead of kicking (a botched snap counts), else 0; NA on a play that is not a run or pass. From 2014. |
#'    |go_wp                                   |double    |Win probability if the team goes for it on fourth down. The fourth-down columns (`go_wp` through `fourth_down_recommendation`) are NA off fourth downs. They are read as published; the xgboost 3.1.0 floor applies only where cfbfastR scores them (`cfbd_pbp_data()`, `cfb_fourth_down_decisions()`). |
#'    |first_down_prob                         |double    |Modeled probability of converting the fourth down when going for it (0-1). |
#'    |wp_succeed                              |double    |Mean win probability across yardage outcomes given the fourth-down attempt converts. |
#'    |wp_fail                                 |double    |Mean win probability given the fourth-down attempt fails. |
#'    |make_fg_wp                              |double    |Win probability given the field-goal attempt is made. |
#'    |miss_fg_wp                              |double    |Win probability given the field-goal attempt misses. |
#'    |fg_wp                                   |double    |Make-probability-weighted win probability of attempting the field goal. |
#'    |punt_wp                                 |double    |Win probability of punting, averaged over the distribution of punt outcomes. |
#'    |go_boost                                |double    |Gain in win probability from going for it, in percentage points: 100 x (`go_wp` minus the larger of `fg_wp` and `punt_wp`). |
#'    |go_wp_diff                              |double    |go_wp minus the recommended option's WP (0 when going for it is the recommendation, otherwise 0 or less). |
#'    |fg_wp_diff                              |double    |fg_wp minus the recommended option's WP (0 when the field goal is the recommendation, otherwise 0 or less). |
#'    |punt_wp_diff                            |double    |punt_wp minus the recommended option's WP (0 when punting is the recommendation, otherwise 0 or less). |
#'    |fourth_down_recommendation              |character |Fourth-down choice with the highest win probability: "go", "punt" or "field_goal". |
#'    |two_pt_wp                               |double    |Win probability of going for two, weighted by the probability of converting. |
#'    |xp_wp                                   |double    |Win probability of kicking the extra point, weighted by how often extra points are made. |
#'    |prob_2pt                                |double    |Modeled probability of converting the two-point try (0-1). |
#'    |two_pt_recommendation                   |character |Point-after recommendation: "go_for_2" when two_pt_wp exceeds xp_wp, otherwise "kick_xp". |
#'    |two_pt_wp_diff                          |double    |two_pt_wp minus xp_wp; positive favors going for two. |
#'    |mediaId                                 |character |ESPN id of the video clip attached to the play; NA when there is none. Seen in 2013-2019 and 2021-2024. |
#'
#' @examplesIf interactive()
#' # Downloads a whole season of play-by-play (about 640 columns).
#' try(load_espn_cfb_pbp(2004))
#' @export
load_espn_cfb_pbp <- function(seasons = most_recent_cfb_season(), ...,
                              dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  # Parquet keeps the Int64 play id exact; character is the type `id` has in the
  # seasons that store it as text. The other three are integer in most files and
  # text in the rest, so one type is set for all.
  loader <- function(url) {
    parquet_from_url(url) |>
      ids_to_character(c("id", "play_id")) |>
      ids_to_integer(c("sequenceNumber", "start.team.id", "end.team.id"))
  }

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_pbp/play_by_play_", seasons, ".parquet", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football play-by-play from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football schedules from the SportsDataverse data repo**
#' @name load_espn_cfb_schedules
NULL
#' @title
#' **Load ESPN college football schedules from the SportsDataverse data repo**
#' @rdname load_espn_cfb_schedules
#' @author Saiem Gilani
#' @description
#'   Loads season-level college football schedules built from the ESPN events
#'   API by the cfbfastR-cfb-data pipeline. One row per game with
#'   date/venue/broadcast metadata, team ids and names, scores, and status
#'   fields. Published to the `espn_cfb_schedules` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name              |types    |description |
#'    |----------------------|:--------|:-----------|
#'    |game_id               |integer  |ESPN game id; one row per game. |
#'    |season                |integer  |Season year of the game. Bowl and playoff games played in January belong to the season that began the year before. |
#'    |week                  |integer  |Week number within the season type; it restarts at 1 in the postseason, so pair it with `season_type`. |
#'    |season_type           |integer  |Season type as a number: 2 = regular season, 3 = postseason. ESPN labels some early FCS playoff rounds as regular season. |
#'    |game_date             |character|Kickoff date and time (ISO 8601, UTC). |
#'    |neutral_site          |logical  |TRUE when the game was played at a neutral site. One team is still listed as home. |
#'    |conference_competition|logical  |ESPN's own flag for whether the game is a conference game; it can differ from `conference_game` on a few games a season. |
#'    |home_id               |integer  |ESPN team id of the home team; join on this rather than on the name. |
#'    |away_id               |integer  |ESPN team id of the away team; join on this rather than on the name. |
#'    |home_team             |character|Full name of the home team as ESPN spells it, such as "Indiana Hoosiers". |
#'    |away_team             |character|Full name of the away team as ESPN spells it. |
#'    |home_abbreviation     |character|ESPN abbreviation of the home team, such as "OSU". Not unique across college football. |
#'    |away_abbreviation     |character|ESPN abbreviation of the away team. Not unique across college football. |
#'    |home_score            |integer  |Final score of the home team. |
#'    |away_score            |integer  |Final score of the away team. |
#'    |home_winner           |logical  |TRUE when the home team won; NA when the game was not completed. |
#'    |away_winner           |logical  |TRUE when the away team won; NA when the game was not completed. |
#'    |venue                 |character|Name of the stadium as ESPN spelled it that season; join on `venue_id`, since names change. |
#'    |attendance            |integer  |Announced attendance; NA when none was reported. |
#'    |status                |character|ESPN game status, such as "STATUS_FINAL", "STATUS_SCHEDULED", "STATUS_POSTPONED" or "STATUS_CANCELED". |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_schedules(2004))
#' }
#' @export
load_espn_cfb_schedules <- function(seasons = most_recent_cfb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_schedules/cfb_schedule_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football schedules from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football team box scores from the SportsDataverse data repo**
#' @name load_espn_cfb_team_box
NULL
#' @title
#' **Load ESPN college football team box scores from the SportsDataverse data repo**
#' @rdname load_espn_cfb_team_box
#' @author Saiem Gilani
#' @description
#'   Loads season-level team box scores -- one row per team-game with
#'   scoring, team statistics, and opponent context. Published to the
#'   `espn_cfb_team_box` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |firstDowns          |character |Total first downs ESPN credits the team, carried verbatim from the box score as a string. |
#'    |thirdDownEff        |character |Third-down efficiency as ESPN's conversions-attempts string, for example 5-15. |
#'    |fourthDownEff       |character |Fourth-down efficiency as a conversions-attempts string, for example 3-4. |
#'    |totalYards          |character |Total offensive yards for the team, matching rushingYards plus netPassingYards in about 99.8 percent of games. |
#'    |netPassingYards     |character |Passing yards after yardage lost to sacks is deducted, the numerator behind yardsPerPass. |
#'    |completionAttempts  |character |Completions and pass attempts as a slash-separated string, for example 23/41. |
#'    |yardsPerPass        |character |Net passing yards per pass attempt, netPassingYards divided by the attempt count in completionAttempts and rounded to one decimal. |
#'    |rushingYards        |character |Net rushing yards gained. |
#'    |rushingAttempts     |character |Rushing attempts. |
#'    |yardsPerRushAttempt |character |Yards gained per rushing attempt. |
#'    |totalPenaltiesYards |character |Penalties and penalty yards as a hyphen-separated string, for example 7-64. |
#'    |turnovers           |character |Turnovers committed by the team. |
#'    |fumblesLost         |character |Number of fumbles the team lost to the opponent, carried as a string. |
#'    |interceptions       |character |Interceptions thrown by the team. |
#'    |possessionTime      |character |Time of possession as mm:ss; the two teams' values add up to 60 minutes in a regulation game. |
#'    |team_id             |integer   |ESPN team id. |
#'    |team_abbreviation   |character |Team abbreviation. |
#'    |team_name           |character |Full team name, such as "Indiana Hoosiers". |
#'    |home_away           |character |`home` or `away`. |
#'    |game_id             |integer   |ESPN game identifier. |
#'    |season              |integer   |Season (4-digit year). |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_team_box(2004))
#' }
#' @export
load_espn_cfb_team_box <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_team_box/team_box_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football team box scores from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football player box scores from the SportsDataverse data repo**
#' @name load_espn_cfb_player_box
NULL
#' @title
#' **Load ESPN college football player box scores from the SportsDataverse data repo**
#' @rdname load_espn_cfb_player_box
#' @author Saiem Gilani
#' @description
#'   Loads season-level player box scores -- one row per player-game-
#'   category with the stat lines ESPN publishes per game. Published to the
#'   `espn_cfb_player_box` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                          |types    |description |
#'    |----------------------------------|:--------|:-----------|
#'    |category                          |character|ESPN box-score category of the row, such as passing, rushing, receiving, defensive or fumbles. Columns of other categories are NA. |
#'    |athlete_id                        |integer  |ESPN athlete id. |
#'    |athlete_name                      |character|Full name of the player. |
#'    |jersey                            |character|Jersey number. |
#'    |team_id                           |integer  |ESPN team id. |
#'    |rushingAttempts                   |character|Rushing attempts. |
#'    |rushingYards                      |character|Net rushing yards gained. |
#'    |yardsPerRushAttempt               |character|Yards gained per rushing attempt. |
#'    |rushingTouchdowns                 |character|Rushing touchdowns. |
#'    |longRushing                       |character|Longest rush of the game, in yards. |
#'    |receptions                        |character|Passes caught by the player in the game; NA outside the `receiving` category. |
#'    |receivingYards                    |character|Receiving yards gained. |
#'    |yardsPerReception                 |character|Yards gained per reception. |
#'    |receivingTouchdowns               |character|Receiving touchdowns. |
#'    |longReception                     |character|Longest reception of the game, in yards. |
#'    |fumbles                           |character|Number of times the player fumbled in the game. |
#'    |fumblesLost                       |character|Number of the player's fumbles lost to the opponent. |
#'    |fumblesRecovered                  |character|Number of fumbles the player recovered. |
#'    |kickReturns                       |character|Number of kickoff returns by the player. |
#'    |kickReturnYards                   |character|Total kickoff-return yards by the player. |
#'    |yardsPerKickReturn                |character|Average yards per kickoff return for the player. |
#'    |longKickReturn                    |character|Player's longest kickoff return of the game, in yards. |
#'    |kickReturnTouchdowns              |character|Kickoff returns the player took for touchdowns. |
#'    |puntReturns                       |character|Punt returns attempted. |
#'    |puntReturnYards                   |character|Yards gained on punt returns. |
#'    |yardsPerPuntReturn                |character|Yards gained per punt return. |
#'    |longPuntReturn                    |character|Longest punt return of the game, in yards. |
#'    |puntReturnTouchdowns              |character|Touchdowns scored on punt returns. |
#'    |fieldGoalsMade/fieldGoalAttempts  |character|Field goals made and attempted, as ESPN's combined string. |
#'    |fieldGoalPct                      |character|Field-goal percentage. |
#'    |longFieldGoalMade                 |character|Longest field goal made, in yards. |
#'    |extraPointsMade/extraPointAttempts|character|Extra points made and attempted, as ESPN's combined string. |
#'    |totalKickingPoints                |character|Total points scored by kicking. |
#'    |punts                             |character|Punts attempted. |
#'    |puntYards                         |character|Total punt yards. |
#'    |grossAvgPuntYards                 |character|Gross average yards per punt, before return yardage. |
#'    |touchbacks                        |character|Punts or kickoffs that resulted in a touchback. |
#'    |puntsInside20                     |character|Punts downed inside the opponent 20-yard line. |
#'    |longPunt                          |character|Longest punt of the game, in yards. |
#'    |game_id                           |integer  |ESPN game identifier. |
#'    |season                            |integer  |Season (4-digit year). |
#'    |interceptions                     |character|Interceptions thrown on `passing` rows, and interceptions made on `interceptions` rows. |
#'    |interceptionYards                 |character|Yards returned on interceptions. |
#'    |interceptionTouchdowns            |character|Touchdowns scored on interception returns. |
#'    |totalTackles                      |character|Player's total tackles, solo plus assisted. |
#'    |soloTackles                       |character|Player's solo (unassisted) tackles. |
#'    |sacks                             |character|Sacks credited to the player. |
#'    |tacklesForLoss                    |character|Player's tackles made behind the line of scrimmage. |
#'    |passesDefended                    |character|Passes the player broke up or defended. |
#'    |hurries                           |character|Quarterback hurries credited to the player. |
#'    |defensiveTouchdowns               |character|Touchdowns the player scored on defense. |
#'    |completions/passingAttempts       |character|Completions and pass attempts, as ESPN's combined string. |
#'    |passingYards                      |character|Net passing yards gained. |
#'    |yardsPerPassAttempt               |character|Yards gained per pass attempt. |
#'    |passingTouchdowns                 |character|Passing touchdowns. |
#'    |adjQBR                            |character|Adjusted Total QBR for the quarterback. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_player_box(2004))
#' }
#' @export
load_espn_cfb_player_box <- function(seasons = most_recent_cfb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_player_box/player_box_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football player box scores from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football drives from the SportsDataverse data repo**
#' @name load_espn_cfb_drives
NULL
#' @title
#' **Load ESPN college football drives from the SportsDataverse data repo**
#' @rdname load_espn_cfb_drives
#' @author Saiem Gilani
#' @description
#'   Loads season-level drive summaries -- one row per drive with start/end
#'   field position, result, plays, yards, and clock. Published to the
#'   `espn_cfb_drives` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name             |types     |description |
#'    |---------------------|----------|:-----------|
#'    |drive_id             |character |ESPN drive id, unique within the season. |
#'    |team_id              |integer   |ESPN team id. |
#'    |result               |character |Drive result code (e.g. `PUNT`, `TD`). |
#'    |display_result       |character |Drive-result label (e.g. `Punt`, `Touchdown`). |
#'    |short_display_result |character |Short drive-result label. |
#'    |description          |character |Summary of the drive, for example "8 plays, 75 yards, 3:28". |
#'    |yards                |integer   |Total yards gained on the drive. |
#'    |offensive_plays      |integer   |Number of offensive plays on the drive. |
#'    |is_score             |logical   |TRUE if the drive resulted in a score. |
#'    |start_period         |integer   |Period (quarter) in which the drive starts. |
#'    |start_yard_line      |integer   |Yard line where the drive started, measured from the home team's goal line (0-100). |
#'    |start_clock          |character |Game clock display value at the start of the drive. |
#'    |start_text           |character |Field-position text at the start of the drive. |
#'    |end_period           |integer   |Period (quarter) in which the drive ends. |
#'    |end_yard_line        |integer   |Yard line where the drive ended, measured from the home team's goal line (0-100). |
#'    |end_clock            |character |Game clock display value at the end of the drive. |
#'    |time_elapsed         |character |Elapsed game time for the drive (`MM:SS`). |
#'    |n_plays              |integer   |Number of entries in ESPN's raw plays array for the drive, which is generally at least offensive_plays because it also counts penalties and other non-offensive snaps. |
#'    |game_id              |integer   |ESPN game identifier. |
#'    |season               |integer   |Season (4-digit year). |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_drives(2004))
#' }
#' @export
load_espn_cfb_drives <- function(seasons = most_recent_cfb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_drives/drives_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football drives from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football game rosters from the SportsDataverse data repo**
#' @name load_espn_cfb_game_rosters
NULL
#' @title
#' **Load ESPN college football game rosters from the SportsDataverse data repo**
#' @rdname load_espn_cfb_game_rosters
#' @author Saiem Gilani
#' @description
#'   Loads season-level game rosters -- one row per player-game with team,
#'   position, and status, keyed by ESPN athlete id. Published to
#'   the `espn_cfb_game_rosters` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                  |types    |description |
#'    |--------------------------|:--------|:-----------|
#'    |athlete_id                |integer  |ESPN athlete id. |
#'    |athlete_uid               |character|ESPN universal identifier for the athlete, a tilde-delimited string encoding sport, league and athlete id (e.g., "s:20~l:23~a:4427461"). |
#'    |athlete_guid              |character|ESPN globally unique identifier for the athlete, as a hyphenated UUID-style string. |
#'    |athlete_type              |character|Sport type ESPN assigns to the athlete record (e.g., "football"). |
#'    |first_name                |character|Athlete first name. |
#'    |last_name                 |character|Athlete last name. |
#'    |full_name                 |character|Athlete full name. |
#'    |athlete_display_name      |character|Player display name. |
#'    |short_name                |character|Athlete short name, such as "J. Williams". |
#'    |weight                    |double   |Listed weight (lbs). |
#'    |display_weight            |character|Human-readable weight (e.g. `205 lbs`). |
#'    |height                    |double   |Listed height (inches). |
#'    |display_height            |character|Human-readable height (e.g. `6' 1"`). |
#'    |slug                      |character|URL slug of the player. |
#'    |jersey                    |character|Jersey number. |
#'    |linked                    |logical  |ESPN's `linked` flag on the athlete record. |
#'    |active                    |logical  |TRUE if the player was active for the game. |
#'    |alternate_ids_sdr         |character|ESPN's alternate (SDR) identifier for the athlete, as text. |
#'    |birth_place_city          |character|City where the athlete was born (e.g., "Delray Beach"). |
#'    |birth_place_state         |character|State abbreviation of the athlete's birthplace, such as "FL"; NA when unknown. |
#'    |birth_place_country       |character|Country of the athlete's birthplace (e.g., "USA", "Canada"). |
#'    |birth_country_alternate_id|character|ESPN's internal alternate identifier for the athlete's birth country, paired with birth_place_country and the flag fields. |
#'    |birth_country_abbreviation|character|Abbreviation of the athlete's birth country (e.g., "USA", "CAN"). |
#'    |headshot_href             |character|URL of the athlete headshot image. |
#'    |headshot_alt              |character|Alt text attached to the athlete's headshot image, typically the player's name; NA when no headshot is available. |
#'    |hand_type                 |character|Uppercase handedness code for the athlete (e.g., "LEFT", "RIGHT", "BOTH"); NA for most players. |
#'    |hand_abbreviation         |character|One-letter handedness abbreviation (e.g., "L", "R", "B"); NA for most players. |
#'    |hand_display_value        |character|Display label for the athlete's handedness (e.g., "Left", "Both"); NA for most players. |
#'    |nickname                  |character|Short name of the team, usually the school. From 2005. |
#'    |flag_href                 |character|URL of the birth-country flag image hosted on ESPN's CDN under teamlogos/countries. |
#'    |flag_alt                  |character|Alt text ESPN attaches to the birth-country flag image, which is the country's name spelled out. |
#'    |flag_rel                  |character|Stringified relationship list ESPN ships with the flag image; the only non-missing value observed is a single country-flag entry. |
#'    |experience_years          |double   |Class year of the athlete as a number, starting at 1 for a freshman. |
#'    |experience_display_value  |character|Class-year label for the athlete's eligibility (e.g., "Senior", "Freshman"). |
#'    |experience_abbreviation   |character|Abbreviated class year of the athlete (e.g., "SR", "FR"). |
#'    |status_id                 |character|ESPN athlete status id: 1 = active, 2 = inactive. |
#'    |status_name               |character|Athlete status: "Active" or "Inactive". |
#'    |status_type               |character|Athlete status in lower case: "active" or "inactive". |
#'    |status_abbreviation       |character|Athlete status label; ESPN puts the full word here ("Active", "Inactive"). |
#'    |middle_name               |character|Athlete's middle name or initial (e.g., "J."); NA for nearly all rows. |
#'    |starter                   |logical  |TRUE if the athlete started the game. |
#'    |jersey_right              |character|Secondary or alternate jersey number display string from ESPN's roster record, distinct from the primary jersey number. |
#'    |valid                     |logical  |TRUE if the roster entry is flagged valid by ESPN. |
#'    |did_not_play              |logical  |TRUE if the athlete did not play. |
#'    |display_name              |character|Display name of the athlete. |
#'    |position_id               |integer  |ESPN position id. From 2026. |
#'    |position_name             |character|Position name (e.g. `Quarterback`). From 2026. |
#'    |position_display_name     |character|Human-readable position name. From 2026. |
#'    |position_abbreviation     |character|Position abbreviation (e.g. `QB`). From 2026. |
#'    |position_leaf             |logical  |`TRUE` for a most-specific (leaf) position. From 2026. |
#'    |position_parent_href      |character|ESPN API URL of the broader position group above a leaf position; NA for a grouping position. From 2026. |
#'    |athlete_href              |character|ESPN Core v2 API reference URL for the athlete's season record, ending in the athlete id. |
#'    |position_href             |character|ESPN Core v2 API reference URL for the position resource ESPN lists the athlete at. |
#'    |statistics_href           |character|ESPN Core v2 API reference URL for this athlete's stat line in this game, NA for the roughly 71 percent of listed players who recorded no stats. |
#'    |team_id                   |integer  |ESPN team id. |
#'    |order                     |integer  |ESPN's order of the two teams in the game, 0 or 1. |
#'    |home_away                 |character|`home` or `away`. |
#'    |winner                    |logical  |TRUE if this team won the game. |
#'    |team_guid                 |character|ESPN globally unique identifier for the athlete's team, as a hyphenated UUID-style string. |
#'    |team_uid                  |character|ESPN universal identifier for the team, a tilde-delimited string encoding sport, league and team id (e.g., "s:20~l:23~t:48"). |
#'    |team_slug                 |character|URL slug of the team, such as "army-black-knights". |
#'    |team_location             |character|Team location / school name. |
#'    |team_name                 |character|Team nickname. |
#'    |team_nickname             |character|Short name of the team, usually the school. |
#'    |team_abbreviation         |character|Team abbreviation. |
#'    |team_display_name         |character|Full team display name. |
#'    |team_short_display_name   |character|Short team display name. |
#'    |team_color                |character|Primary team color as a hex code without the leading #. |
#'    |team_alternate_color      |character|Alternate team color as a hex code without the leading #. |
#'    |is_active                 |logical  |ESPN's active flag for the team. |
#'    |is_all_star               |logical  |Whether the team is an all-star team. |
#'    |team_alternate_ids_sdr    |character|The team's Sportradar alternate identifier, which maps one-to-one with team_id. |
#'    |logo_href                 |character|URL of the default team logo. |
#'    |logo_dark_href            |character|URL of the dark-variant team logo. |
#'    |game_id                   |integer  |ESPN game identifier. |
#'    |season                    |integer  |Season (4-digit year). |
#'    |week                      |integer  |Game week of the season. |
#'    |age                       |double   |Athlete's age in years as listed by ESPN; NA for most rows. |
#'    |date_of_birth             |character|Player date of birth (if published). |
#'    |citizenship               |character|Country of the athlete's citizenship (e.g., "USA"); NA for nearly all rows. |
#'    |draft_display_text        |character|ESPN's summary of the player's NFL draft pick, for example "Year: 2021 Round: 6 Pick: 203"; NA when there is none. |
#'    |draft_round               |double   |NFL draft round; NA for nearly every row. |
#'    |draft_year                |double   |NFL draft year; NA for nearly every row. |
#'    |draft_selection           |double   |Overall NFL draft pick number; NA for nearly every row. |
#'    |draft_team_href           |character|API link to the team that drafted the player. Sparse: absent entirely from the 2023 and 2024 assets and populated on only a small share of 2025 rows. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_game_rosters(2004))
#' }
#' @export
load_espn_cfb_game_rosters <- function(seasons = most_recent_cfb_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_game_rosters/game_rosters_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football game rosters from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football linescores from the SportsDataverse data repo**
#' @name load_espn_cfb_linescores
NULL
#' @title
#' **Load ESPN college football linescores from the SportsDataverse data repo**
#' @rdname load_espn_cfb_linescores
#' @author Saiem Gilani
#' @description
#'   Loads season-level period linescores -- one row per team-period with
#'   points scored. Published to the
#'   `espn_cfb_linescores` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name |types     |description |
#'    |---------|----------|:-----------|
#'    |team_id  |integer   |ESPN team id. |
#'    |period   |integer   |Period (quarter) number; 5 and up are overtime. |
#'    |value    |character |Points the team scored in the period. |
#'    |game_id  |integer   |ESPN game identifier. |
#'    |season   |integer   |Season (4-digit year). |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_linescores(2004))
#' }
#' @export
load_espn_cfb_linescores <- function(seasons = most_recent_cfb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- parquet_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_linescores/linescores_", seasons, ".parquet", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football linescores from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football betting lines from the SportsDataverse data repo**
#' @name load_espn_cfb_betting
NULL
#' @title
#' **Load ESPN college football betting lines from the SportsDataverse data repo**
#' @rdname load_espn_cfb_betting
#' @author Saiem Gilani
#' @description
#'   Loads season-level betting lines -- long format, one row per book per
#'   selection per market type (spread, moneyline, total), with open/close
#'   prices. Published to the
#'   `espn_cfb_betting` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name             |types    |description |
#'    |---------------------|:--------|:-----------|
#'    |game_id              |integer  |ESPN game identifier. |
#'    |season               |integer  |Season (4-digit year). |
#'    |week                 |integer  |Game week of the season. |
#'    |game_spread          |double   |Point spread for the game in points, signed from the home team's side, so a positive value means the home team is the underdog. |
#'    |over_under           |double   |Pregame over/under total. |
#'    |home_favorite        |logical  |TRUE if the home team is the favorite. |
#'    |home_team_spread     |double   |Point spread for the game expressed from the home team's side, in points (e.g., -13.5). |
#'    |game_spread_available|logical  |TRUE when a point spread was available for the game from an odds source. |
#'    |over_under_available |logical  |TRUE when `over_under` is a market total, FALSE when it is missing or a default. |
#'    |odds_source          |character|Where the spread and total came from: `summary_pickcenter` (ESPN's game page), `core_odds_api` (ESPN's odds endpoint), `injected` (filled in later) or `default` (no odds found). |
#'    |odds_provider        |character|Sportsbook of the line, from ESPN's odds feed. NA in every season published so far. |
#'    |odds_line_type       |character|Which of the book's quotes the line is: "close", "current" or "open". NA in every season published so far. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_betting(2004))
#' }
#' @export
load_espn_cfb_betting <- function(seasons = most_recent_cfb_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_betting/betting_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football betting lines from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football play participants from the SportsDataverse data repo**
#' @name load_espn_cfb_play_participants
NULL
#' @title
#' **Load ESPN college football play participants from the SportsDataverse data repo**
#' @rdname load_espn_cfb_play_participants
#' @author Saiem Gilani
#' @description
#'   Loads season-level per-play participants -- one row per play-
#'   participant with role type and ESPN athlete id, the join partner for
#'   play-level attribution. Published
#'   to the `espn_cfb_play_participants` release tag on the sportsdataverse-
#'   data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2014 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2014)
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
#'    |col_name                  |types    |description |
#'    |--------------------------|:--------|:-----------|
#'    |game_id                   |integer  |ESPN game identifier. |
#'    |play_id                   |character|ESPN play id, kept exact as character (up to 18 digits, beyond double precision). |
#'    |kicker_player_name        |character|Display name of the kicker -- the FIRST participant in that role on the play. |
#'    |tackler_player_name       |character|Display name of a defender credited with the tackle -- the FIRST participant in that role on the play. |
#'    |returner_player_name      |character|Display name of the player returning the kick or punt -- the FIRST participant in that role on the play. |
#'    |rusher_player_name        |character|Display name of the ball carrier on a rush -- the FIRST participant in that role on the play. |
#'    |passer_player_name        |character|Display name of the passer -- the FIRST participant in that role on the play. |
#'    |receiver_player_name      |character|Display name of the targeted receiver -- the FIRST participant in that role on the play. |
#'    |punter_player_name        |character|Display name of the punter -- the FIRST participant in that role on the play. |
#'    |assisted_by_player_name   |character|Display name of a defender credited with an assisted tackle -- the FIRST participant in that role on the play. |
#'    |penalized_player_name     |character|Display name of the penalized player -- the FIRST participant in that role on the play. |
#'    |scorer_player_name        |character|Display name of the player credited with the score -- the FIRST participant in that role on the play. |
#'    |pat_scorer_player_name    |character|Display name of the player credited with the point-after score -- the FIRST participant in that role on the play. |
#'    |sacked_by_player_name     |character|Display name of a defender credited with the sack -- the FIRST participant in that role on the play. |
#'    |kicker_player_id          |integer  |ESPN athlete id of the kicker -- the FIRST participant in that role on the play. |
#'    |tackler_player_id         |integer  |ESPN athlete id of a defender credited with the tackle -- the FIRST participant in that role on the play. |
#'    |returner_player_id        |integer  |ESPN athlete id of the player returning the kick or punt -- the FIRST participant in that role on the play. |
#'    |rusher_player_id          |integer  |ESPN athlete id of the ball carrier on a rush -- the FIRST participant in that role on the play. |
#'    |passer_player_id          |integer  |ESPN athlete id of the passer -- the FIRST participant in that role on the play. |
#'    |receiver_player_id        |integer  |ESPN athlete id of the targeted receiver -- the FIRST participant in that role on the play. |
#'    |punter_player_id          |integer  |ESPN athlete id of the punter -- the FIRST participant in that role on the play. |
#'    |assisted_by_player_id     |integer  |ESPN athlete id of a defender credited with an assisted tackle -- the FIRST participant in that role on the play. |
#'    |penalized_player_id       |integer  |ESPN athlete id of the penalized player -- the FIRST participant in that role on the play. |
#'    |scorer_player_id          |integer  |ESPN athlete id of the player credited with the score -- the FIRST participant in that role on the play. |
#'    |pat_scorer_player_id      |integer  |ESPN athlete id of the player credited with the point-after score -- the FIRST participant in that role on the play. |
#'    |sacked_by_player_id       |integer  |ESPN athlete id of a defender credited with the sack -- the FIRST participant in that role on the play. |
#'    |kicker_player_names       |character|List of the display names of EVERY participant credited as the kicker on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |tackler_player_names      |character|List of the display names of EVERY participant credited as a defender credited with the tackle on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |returner_player_names     |character|List of the display names of EVERY participant credited as the player returning the kick or punt on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |rusher_player_names       |character|List of the display names of EVERY participant credited as the ball carrier on a rush on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |passer_player_names       |character|List of the display names of EVERY participant credited as the passer on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |receiver_player_names     |character|List of the display names of EVERY participant credited as the targeted receiver on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |punter_player_names       |character|List of the display names of EVERY participant credited as the punter on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |assisted_by_player_names  |character|List of the display names of EVERY participant credited as a defender credited with an assisted tackle on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |penalized_player_names    |character|List of the display names of EVERY participant credited as the penalized player on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |scorer_player_names       |character|List of the display names of EVERY participant credited as the player credited with the score on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |pat_scorer_player_names   |character|List of the display names of EVERY participant credited as the player credited with the point-after score on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |sacked_by_player_names    |character|List of the display names of EVERY participant credited as a defender credited with the sack on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |kicker_player_ids         |character|List of the athlete ids of EVERY participant credited as the kicker on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |tackler_player_ids        |character|List of the athlete ids of EVERY participant credited as a defender credited with the tackle on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |returner_player_ids       |character|List of the athlete ids of EVERY participant credited as the player returning the kick or punt on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |rusher_player_ids         |character|List of the athlete ids of EVERY participant credited as the ball carrier on a rush on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |passer_player_ids         |character|List of the athlete ids of EVERY participant credited as the passer on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |receiver_player_ids       |character|List of the athlete ids of EVERY participant credited as the targeted receiver on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |punter_player_ids         |character|List of the athlete ids of EVERY participant credited as the punter on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |assisted_by_player_ids    |character|List of the athlete ids of EVERY participant credited as a defender credited with an assisted tackle on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |penalized_player_ids      |character|List of the athlete ids of EVERY participant credited as the penalized player on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |scorer_player_ids         |character|List of the athlete ids of EVERY participant credited as the player credited with the score on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |pat_scorer_player_ids     |character|List of the athlete ids of EVERY participant credited as the player credited with the point-after score on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |sacked_by_player_ids      |character|List of the athlete ids of EVERY participant credited as a defender credited with the sack on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |season                    |integer  |Season (4-digit year). |
#'    |week                      |integer  |Game week of the season. |
#'    |pass_defender_player_name |character|Display name of the defender credited with defending the pass -- the FIRST participant in that role on the play. |
#'    |pass_defender_player_id   |integer  |ESPN athlete id of the defender credited with defending the pass -- the FIRST participant in that role on the play. |
#'    |pass_defender_player_names|character|List of the display names of EVERY participant credited as the defender credited with defending the pass on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |pass_defender_player_ids  |character|List of the athlete ids of EVERY participant credited as the defender credited with defending the pass on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |recoverer_player_name     |character|Display name of the player who recovered the fumble -- the FIRST participant in that role on the play. |
#'    |fumbler_player_name       |character|Display name of the first (primary) player who fumbled on the play, from ESPN's per-play participants. |
#'    |recoverer_player_id       |integer  |ESPN athlete id of the player who recovered the fumble -- the FIRST participant in that role on the play. |
#'    |fumbler_player_id         |integer  |ESPN athlete id of the first (primary) player who fumbled on the play. |
#'    |recoverer_player_names    |character|List of the display names of EVERY participant credited as the player who recovered the fumble on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |fumbler_player_names      |character|Display names of every player who fumbled on the play, as a list. |
#'    |recoverer_player_ids      |character|List of the athlete ids of EVERY participant credited as the player who recovered the fumble on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |fumbler_player_ids        |character|ESPN athlete ids of every player who fumbled on the play, as a list. |
#'    |kicker_position_id        |character|ESPN position id of the kicker (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |rusher_position_id        |character|ESPN position id of the ball carrier on a rush (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |tackler_position_id       |character|ESPN position id of a defender credited with the tackle (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |assisted_by_position_id   |character|ESPN position id of a defender credited with an assisted tackle (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |scorer_position_id        |character|ESPN position id of the player credited with the score (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |pat_scorer_position_id    |character|ESPN position id of the player credited with the point-after score (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |returner_position_id      |character|ESPN position id of the player returning the kick or punt (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |passer_position_id        |character|ESPN position id of the passer (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |receiver_position_id      |character|ESPN position id of the targeted receiver (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |sacked_by_position_id     |character|ESPN position id of a defender credited with the sack (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |pass_defender_position_id |character|ESPN position id of the defender credited with defending the pass (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |punter_position_id        |character|ESPN position id of the punter (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |recoverer_position_id     |character|ESPN position id of the player who recovered the fumble (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |fumbler_position_id       |character|ESPN position id of the fumbler (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |penalized_position_id     |character|ESPN position id of the penalized player (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |pat_passer_position_id    |character|ESPN position id of the passer on the point-after attempt (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |forced_by_position_id     |character|ESPN position id of the defender who forced the fumble (the first participant in that role), as listed in the game's participants. From 2026. |
#'    |blocker_player_name       |character|Display name of the player ESPN credits as the blocker (the first participant in that role). ESPN almost never credits one: 2 plays in the whole 2026 file. |
#'    |blocker_player_id         |integer  |ESPN athlete id of the player ESPN credits as the blocker (the first participant in that role). ESPN almost never credits one: 2 plays in the whole 2026 file. |
#'    |blocker_position_id       |character|ESPN position id of the player ESPN credits as the blocker (the first participant in that role), as listed in the game's participants. ESPN almost never credits one: 2 plays in the whole 2026 file. |
#'    |blocker_player_names      |character|List of the display names of every participant ESPN credits as the blocker on the play. ESPN almost never credits one: 2 plays in the whole 2026 file. |
#'    |blocker_player_ids        |character|List of the athlete ids of every participant ESPN credits as the blocker on the play. ESPN almost never credits one: 2 plays in the whole 2026 file. |
#'    |forced_by_player_name     |character|Display name of the defender who forced the fumble -- the FIRST participant in that role on the play. |
#'    |forced_by_player_id       |integer  |ESPN athlete id of the defender who forced the fumble -- the FIRST participant in that role on the play. |
#'    |forced_by_player_names    |character|List of the display names of EVERY participant credited as the defender who forced the fumble on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |forced_by_player_ids      |character|List of the athlete ids of EVERY participant credited as the defender who forced the fumble on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |pat_passer_player_name    |character|Display name of the passer on the point-after attempt -- the FIRST participant in that role on the play. |
#'    |pat_passer_player_id      |integer  |ESPN athlete id of the passer on the point-after attempt -- the FIRST participant in that role on the play. |
#'    |pat_passer_player_names   |character|List of the display names of EVERY participant credited as the passer on the point-after attempt on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'    |pat_passer_player_ids     |character|List of the athlete ids of EVERY participant credited as the passer on the point-after attempt on the play, so multi-entry roles such as split sacks or gang tackles are not collapsed to one. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_play_participants(2014))
#' }
#' @export
load_espn_cfb_play_participants <- function(seasons = most_recent_cfb_season(), ...,
                                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  # parquet keeps the Int64 play_id exact; the .rds stores it as a lossy double
  loader <- function(url) ids_to_character(parquet_from_url(url), "play_id")

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2014:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2014),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_play_participants/play_participants_", seasons, ".parquet", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football play participants from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load ESPN college football FPI power index from the SportsDataverse data repo**
#' @name load_espn_cfb_power_index
NULL
#' @title
#' **Load ESPN college football FPI power index from the SportsDataverse data repo**
#' @rdname load_espn_cfb_power_index
#' @author Saiem Gilani
#' @description
#'   Loads season-level ESPN FPI power-index snapshots -- one row per team
#'   with FPI rating, projected wins, and efficiency components. Published
#'   to the
#'   `espn_cfb_power_index` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2005 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2005)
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
#'    |col_name         |types   |description |
#'    |-----------------|--------|:-----------|
#'    |season           |integer |Season (4-digit year). |
#'    |game_id          |integer |ESPN game identifier. |
#'    |team_id          |integer |ESPN team id. |
#'    |teampredptdiff   |double  |Expected margin of victory for the FPI favorite. |
#'    |gameprojection   |double  |Team's predicted win percentage in this game at time of given BPI run. |
#'    |matchupquality   |double  |A measure of projected competitiveness and excitement in the game, using a 0 to 100 scale, with 100 as the most exciting. |
#'    |teamadjgamescore |double  |A measure of how well a team performed compared to their expected performance and the expected performance of a typical top 25 team. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_power_index(2015))
#' }
#' @export
load_espn_cfb_power_index <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2005:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2005),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_power_index/power_index_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("ESPN college football FPI power index from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football team percentile profiles from the SportsDataverse data repo**
#' @name load_espn_cfb_percentiles
NULL
#' @title
#' **Load college football team percentile profiles from the SportsDataverse data repo**
#' @rdname load_espn_cfb_percentiles
#' @author Saiem Gilani
#' @description
#'   Loads season-level team percentile profiles -- one row per team with
#'   league-percentile placements across the summary metrics. Published to
#'   the
#'   `espn_cfb_percentiles` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name              |types    |description |
#'    |----------------------|:--------|:-----------|
#'    |pctile                |double   |Percentile bucket the row reports, from 0 to 100. |
#'    |GEI                   |double   |Value of game excitement index at the percentile this row reports. |
#'    |EPAplay               |double   |Value of EPA generated per play at the percentile this row reports. |
#'    |pass_success          |double   |Value of success rate on pass plays at the percentile this row reports. |
#'    |rush_success          |double   |Value of success rate on rush plays at the percentile this row reports. |
#'    |early_down_success    |double   |Value of success rate on early downs at the percentile this row reports. |
#'    |early_down_EPA        |double   |Value of EPA per early-down play at the percentile this row reports. |
#'    |late_down_success     |double   |Value of success rate on late downs at the percentile this row reports. |
#'    |success               |double   |Value of success rate across the team plays at the percentile this row reports. |
#'    |yardsplay             |double   |Value of yards per play (an interception counts as 0 yards) at the percentile this row reports. |
#'    |dropbacks             |double   |Value of dropbacks taken by the passer at the percentile this row reports. |
#'    |rushes                |double   |Value of rushing attempts at the percentile this row reports. |
#'    |EPAdropback           |double   |Value of EPA generated per dropback at the percentile this row reports. |
#'    |EPArush               |double   |Value of EPA generated per rushing attempt at the percentile this row reports. |
#'    |yardsdropback         |double   |Value of yards per dropback at the percentile this row reports. |
#'    |pass_explosive        |double   |Value of explosive-play rate on pass plays at the percentile this row reports. |
#'    |rush_explosive        |double   |Value of explosive-play rate on rush plays at the percentile this row reports. |
#'    |explosive             |double   |Value of explosive-play rate at the percentile this row reports. |
#'    |third_down_success    |double   |Value of success rate on third down at the percentile this row reports. |
#'    |red_zone_success      |double   |Value of success rate in the red zone at the percentile this row reports. |
#'    |play_stuffed          |double   |Value of run-stuff rate (the share of rushes stopped for 0 or fewer yards) at the percentile this row reports. |
#'    |nonExplosiveEpaPerPlay|double   |Value of EPA per play excluding explosive plays at the percentile this row reports. |
#'    |havoc                 |double   |Value of havoc rate at the percentile this row reports. |
#'    |yardsrush             |double   |Value of yards per rush at the percentile this row reports. |
#'    |lineyards             |double   |Value of line yards per rush at the percentile this row reports. |
#'    |opportunity_run       |double   |Value of opportunity-run rate (the share of rushes gaining 4 or more yards) at the percentile this row reports. |
#'    |third_down_distance   |double   |Value of average yards to go on third down at the percentile this row reports. |
#'    |run_stopped           |double   |Run-stop rate at the percentile this row reports. A team-game's rate is its share of rushes stopped for 2 yards or fewer; a rushing touchdown, a fumbled run or a safety is not a stop. |
#'    |power_success         |double   |Power success rate at the percentile this row reports. A team-game's rate is its successful power-situation rushes over all of them; team-games with fewer than 2 are left out. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_percentiles(2004))
#' }
#' @export
load_espn_cfb_percentiles <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_percentiles/cfb_percentiles_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football team percentile profiles from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football passing EPA splits from the SportsDataverse data repo**
#' @name load_espn_cfb_passing
NULL
#' @title
#' **Load college football passing EPA splits from the SportsDataverse data repo**
#' @rdname load_espn_cfb_passing
#' @author Saiem Gilani
#' @description
#'   Loads season-level passing EPA splits -- one row per team (offense and
#'   defense views) with dropback EPA, success, and explosiveness
#'   aggregates. Published to the
#'   `espn_cfb_passing` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'   In the percentile columns (`_pct`, `_pos_pct`) higher is always better,
#'   also where a low value is good; the best of n players scores
#'   `100 * n / (n + 1)`, less in a tie. `_pos_pct` compares players of the same
#'   `position_group`, from 2014, and is NA where fewer than 10 of them
#'   qualify. An `_n` column is 0 where its value is NA.
#'
#'    |col_name              |types    |description |
#'    |----------------------|:--------|:-----------|
#'    |team_id               |integer  |ESPN team id. |
#'    |pos_team              |character|Name of the team the row describes. |
#'    |division              |character|Division of the team, such as "fbs". |
#'    |conference            |character|Conference of the team. |
#'    |season                |integer  |Season (4-digit year). |
#'    |player_id             |integer  |ESPN athlete id of the player; negative when the plays are filed to the team. |
#'    |passer_player_name    |character|Display name of the passer -- the FIRST participant in that role on the play. |
#'    |plays                 |integer  |Passing plays counted for the season. |
#'    |games                 |integer  |Number of games counted. |
#'    |team_games            |integer  |Games the team played, used as the per-game denominator. |
#'    |TEPA                  |double   |Total EPA summed over every play. |
#'    |EPAplay               |double   |EPA generated per play. |
#'    |yards                 |double   |Total passing yards for the season. |
#'    |success               |double   |Success rate over the passer's dropbacks (completions, incompletions, sacks and interceptions), like EPAplay. A sack keeps its own success value; an interception is never a success. |
#'    |comp                  |double   |Completed passes. |
#'    |att                   |double   |Pass attempts thrown. |
#'    |comppct               |double   |Completion percentage. |
#'    |passing_td            |double   |Passing touchdowns. |
#'    |playsgame             |double   |Plays per game. |
#'    |EPAgame               |double   |EPA generated per game. |
#'    |yardsplay             |double   |Yards per play. |
#'    |yardsgame             |double   |Yards per game. |
#'    |sacked                |integer  |Times the passer was sacked. |
#'    |sack_yds              |integer  |Yards lost to sacks. |
#'    |sack_epa              |double   |EPA lost on the sacks the team's passers took -- the expected-points cost of those plays. |
#'    |pass_int              |integer  |Interceptions thrown. |
#'    |int_epa               |double   |EPA lost on the team's interceptions thrown -- the expected-points cost of the turnovers, not a count. |
#'    |detmer                |double   |Detmer rating -- the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition. |
#'    |detmergame            |double   |Detmer rating expressed per game. |
#'    |dropbacks             |double   |Dropbacks taken by the passer. |
#'    |yards_per_att         |double   |Passing yards per throw: yards / (att + `pass_int`), since att leaves interceptions out. Sacks do not count as throws. NA for a passer with no throw (162 of 11,723 player-seasons, 2004-2026). |
#'    |sack_adj_yards        |double   |Passing yards adjusted for sack yardage lost. |
#'    |yardsdropback         |double   |Yards per dropback. |
#'    |dispersion_games      |integer  |Games with at least one dropback by the passer: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
#'    |EPAplay_sd            |double   |Population standard deviation (ddof=0) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`. NA below 3 games. |
#'    |EPAplay_p10           |double   |10th percentile (the floor) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
#'    |EPAplay_p90           |double   |90th percentile (the ceiling) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
#'    |boom_rate             |double   |Share of `dispersion_games` in which the passer's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
#'    |bust_rate             |double   |Share of `dispersion_games` in which the passer's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
#'    |TEPA_rank             |double   |National rank of the team's total EPA summed over every play, where 1 is best. |
#'    |EPAgame_rank          |double   |National rank of the team's EPA generated per game, where 1 is best. |
#'    |EPAplay_rank          |double   |National rank of the team's EPA generated per play, where 1 is best. |
#'    |success_rank          |double   |Rank of the passer's success rate over dropbacks among passers clearing the leaderboard minimum of 14 dropbacks per team game, where 1 is best. |
#'    |comppct_rank          |double   |National rank of the team's completion percentage, where 1 is best. |
#'    |yards_rank            |double   |National rank of the team's total yards, where 1 is best. |
#'    |yardsplay_rank        |double   |National rank of the team's yards per play, where 1 is best. |
#'    |yardsgame_rank        |double   |National rank of the team's yards per game, where 1 is best. |
#'    |sack_adj_yards_rank   |double   |National rank of the team's passing yards adjusted for sack yardage lost, where 1 is best. |
#'    |yardsdropback_rank    |double   |National rank of the team's yards per dropback, where 1 is best. |
#'    |detmer_rank           |double   |National rank of the team's detmer rating -- the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition, where 1 is best. |
#'    |detmergame_rank       |double   |National rank of the team's detmer rating expressed per game, where 1 is best. |
#'    |passing_td_rank       |double   |Ordinal rank of the player's passing touchdowns among qualifying players that season; ties share a fractional rank. |
#'    |pass_int_rank         |double   |Ordinal rank of the player's interceptions thrown among qualifying players that season; ties share a fractional rank. |
#'    |sacked_rank           |double   |Ordinal rank of the player's times sacked among qualifying players that season; ties share a fractional rank. |
#'    |boom_rate_rank        |double   |Rank of the passer's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game, 1 is best. |
#'    |TEPA_pct              |double   |Percentile position (0-100) of the player's total EPA among qualifying players that season. |
#'    |EPAgame_pct           |double   |Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
#'    |EPAplay_pct           |double   |Percentile position (0-100) of the player's EPA per play among qualifying players that season. |
#'    |success_pct           |double   |Percentile position (0-100) of the player's success rate among qualifying players that season. |
#'    |comppct_pct           |double   |Percentile position (0-100) of the player's completion percentage among qualifying players that season. |
#'    |yards_pct             |double   |Percentile position (0-100) of the player's yards among qualifying players that season. |
#'    |yardsplay_pct         |double   |Percentile position (0-100) of the player's yards per play among qualifying players that season. |
#'    |yardsgame_pct         |double   |Percentile position (0-100) of the player's yards per game among qualifying players that season. |
#'    |sack_adj_yards_pct    |double   |Percentile position (0-100) of the player's sack-adjusted yards among qualifying players that season. |
#'    |yardsdropback_pct     |double   |Percentile position (0-100) of the player's yards per dropback among qualifying players that season. |
#'    |detmer_pct            |double   |Percentile position (0-100) of the player's Detmer rating among qualifying players that season. |
#'    |detmergame_pct        |double   |Percentile position (0-100) of the player's Detmer rating per game among qualifying players that season. |
#'    |passing_td_pct        |double   |Percentile position (0-100) of the player's passing touchdowns among qualifying players that season. |
#'    |pass_int_pct          |double   |Percentile position (0-100) of the player's interceptions thrown among qualifying players that season. |
#'    |sacked_pct            |double   |Percentile position (0-100) of the player's times sacked among qualifying players that season. |
#'    |boom_rate_pct         |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game, higher is better. |
#'    |EPAplay_n             |integer  |Sample size behind `EPAplay`: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
#'    |yardsdropback_n       |integer  |Sample size behind `yardsdropback`: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
#'    |comppct_n             |integer  |Sample size behind `comppct`: the number of throws (including interceptions, excluding sacks) the passer's value is computed over. |
#'    |success_n             |integer  |Sample size behind success: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
#'    |yardsplay_n           |integer  |Sample size behind `yardsplay`: the number of completions and incompletions (interceptions and sacks excluded) the passer's value is computed over. |
#'    |detmer_n              |integer  |Sample size behind detmer: the number of games the passer's value is computed over. |
#'    |detmergame_n          |integer  |Sample size behind `detmergame`: the number of games the passer's value is computed over. |
#'    |EPAgame_n             |integer  |Sample size behind `EPAgame`: the number of games the passer's value is computed over. |
#'    |yardsgame_n           |integer  |Sample size behind `yardsgame`: the number of games the passer's value is computed over. |
#'    |playsgame_n           |integer  |Sample size behind `playsgame`: the number of games the passer's value is computed over. |
#'    |fbs_class             |character|Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
#'    |position_group        |character|Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the _pos_pct columns. From 2014. |
#'    |TEPA_pos_pct          |double   |Percentile (0-100) of total EPA summed over every play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAgame_pos_pct       |double   |Percentile (0-100) of EPA generated per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAplay_pos_pct       |double   |Percentile (0-100) of EPA generated per play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |success_pos_pct       |double   |Percentile (0-100) of success rate across their plays among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |comppct_pos_pct       |double   |Percentile (0-100) of completion percentage among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |yards_pos_pct         |double   |Percentile (0-100) of total yards among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsplay_pos_pct     |double   |Percentile (0-100) of yards per play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsgame_pos_pct     |double   |Percentile (0-100) of yards per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |sack_adj_yards_pos_pct|double   |Percentile (0-100) of passing yards adjusted for sack yardage lost among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsdropback_pos_pct |double   |Percentile (0-100) of yards per dropback among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |detmer_pos_pct        |double   |Percentile (0-100) of detmer rating: the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |detmergame_pos_pct    |double   |Percentile (0-100) of detmer rating expressed per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |passing_td_pos_pct    |double   |Percentile (0-100) of passing touchdowns among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |pass_int_pos_pct      |double   |Percentile (0-100) of interceptions thrown among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |sacked_pos_pct        |double   |Percentile (0-100) of times sacked among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'    |boom_rate_pos_pct     |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_passing(2004))
#' }
#' @export
load_espn_cfb_passing <- function(seasons = most_recent_cfb_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_passing/cfb_passing_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football passing EPA splits from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football rushing EPA splits from the SportsDataverse data repo**
#' @name load_espn_cfb_rushing
NULL
#' @title
#' **Load college football rushing EPA splits from the SportsDataverse data repo**
#' @rdname load_espn_cfb_rushing
#' @author Saiem Gilani
#' @description
#'   Loads season-level rushing EPA splits -- one row per team (offense and
#'   defense views) with rush EPA, success, line yards, and stuff-rate
#'   aggregates. Published to the
#'   `espn_cfb_rushing` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'   In the percentile columns (`_pct`, `_pos_pct`) higher is always better,
#'   also where a low value is good; the best of n players scores
#'   `100 * n / (n + 1)`, less in a tie. `_pos_pct` compares players of the same
#'   `position_group`, from 2014, and is NA where fewer than 10 of them
#'   qualify. An `_n` column is 0 where its value is NA.
#'
#'    |col_name               |types    |description |
#'    |-----------------------|:--------|:-----------|
#'    |team_id                |integer  |ESPN team id. |
#'    |pos_team               |character|Name of the team the row describes. |
#'    |division               |character|Division of the team, such as "fbs". |
#'    |conference             |character|Conference of the team. |
#'    |season                 |integer  |Season (4-digit year). |
#'    |player_id              |integer  |ESPN athlete id of the player; negative when the plays are filed to the team. |
#'    |rusher_player_name     |character|Display name of the ball carrier on a rush -- the FIRST participant in that role on the play. |
#'    |plays                  |integer  |Rushing plays counted for the season. |
#'    |games                  |integer  |Number of games counted. |
#'    |team_games             |integer  |Games the team played, used as the per-game denominator. |
#'    |TEPA                   |double   |Total EPA summed over every play. |
#'    |EPAplay                |double   |EPA generated per play. |
#'    |yards                  |integer  |Total rushing yards for the season. |
#'    |success                |double   |Success rate across the team plays. |
#'    |rushing_td             |double   |Rushing touchdowns. |
#'    |fumbles                |double   |Count of the ball carrier's rush attempts across the season whose play text mentions a fumble by either team. |
#'    |playsgame              |double   |Plays per game. |
#'    |EPAgame                |double   |EPA generated per game. |
#'    |yardsplay              |double   |Yards per play. |
#'    |yardsgame              |double   |Yards per game. |
#'    |dispersion_games       |integer  |Games with at least one carry by the rusher: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
#'    |EPAplay_sd             |double   |Population standard deviation (ddof=0) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`. NA below 3 games. |
#'    |EPAplay_p10            |double   |10th percentile (the floor) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
#'    |EPAplay_p90            |double   |90th percentile (the ceiling) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
#'    |boom_rate              |double   |Share of `dispersion_games` in which the rusher's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
#'    |bust_rate              |double   |Share of `dispersion_games` in which the rusher's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
#'    |line_yards_share       |double   |Share of the rusher's carries that gained 4 or fewer yards, losses included (the line-yards tier of Football Outsiders' cut-points), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
#'    |second_level_share     |double   |Share of the rusher's carries that gained 5 to 10 yards (the second-level tier), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
#'    |open_field_share       |double   |Share of the rusher's carries that gained 11 or more yards (the open-field tier), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
#'    |stuff_rate             |double   |Share of the rusher's carries for 0 or fewer yards, over carries with a recorded yds_rushed. A stuff is also a line-yards-tier carry. |
#'    |EPAplay_one_score      |double   |EPA per carry on the rusher's carries with the offense within 8 points either way at the snap (`pos_score_diff_start`, the margin before the play). NA when there were none. |
#'    |EPAplay_one_score_n    |integer  |Sample size behind `EPAplay_one_score`: the number of carries with the offense within 8 points either way at the snap the rusher's value is computed over. |
#'    |EPAplay_not_one_score  |double   |EPA per carry on the rusher's carries with the offense more than 8 points ahead or behind at the snap (`pos_score_diff_start`). NA when there were none. |
#'    |EPAplay_not_one_score_n|integer  |Sample size behind `EPAplay_not_one_score`: the number of carries with the offense more than 8 points ahead or behind at the snap the rusher's value is computed over. |
#'    |TEPA_rank              |double   |National rank of the team's total EPA summed over every play, where 1 is best. |
#'    |EPAgame_rank           |double   |National rank of the team's EPA generated per game, where 1 is best. |
#'    |EPAplay_rank           |double   |National rank of the team's EPA generated per play, where 1 is best. |
#'    |success_rank           |double   |National rank of the team's success rate across the team plays, where 1 is best. |
#'    |plays_rank             |double   |Ordinal rank of the player's plays among qualifying players that season; ties share a fractional rank. |
#'    |yards_rank             |double   |National rank of the team's total yards, where 1 is best. |
#'    |rushing_td_rank        |double   |Ordinal rank of the player's rushing touchdowns among qualifying players that season; ties share a fractional rank. |
#'    |fumbles_rank           |double   |Ordinal rank of the player's fumbles among qualifying players that season; ties share a fractional rank. From 2005. |
#'    |yardsplay_rank         |double   |National rank of the team's yards per play, where 1 is best. |
#'    |yardsgame_rank         |double   |National rank of the team's yards per game, where 1 is best. |
#'    |boom_rate_rank         |double   |Rank of the rusher's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game, 1 is best. |
#'    |stuff_rate_rank        |double   |Rank of the rusher's stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game, 1 is best. |
#'    |TEPA_pct               |double   |Percentile position (0-100) of the player's total EPA among qualifying players that season. |
#'    |EPAgame_pct            |double   |Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
#'    |EPAplay_pct            |double   |Percentile position (0-100) of the player's EPA per play among qualifying players that season. |
#'    |success_pct            |double   |Percentile position (0-100) of the player's success rate among qualifying players that season. |
#'    |plays_pct              |double   |Percentile position (0-100) of the player's plays among qualifying players that season. |
#'    |yards_pct              |double   |Percentile position (0-100) of the player's yards among qualifying players that season. |
#'    |rushing_td_pct         |double   |Percentile position (0-100) of the player's rushing touchdowns among qualifying players that season. |
#'    |fumbles_pct            |double   |Percentile position (0-100) of the player's fumbles among qualifying players that season. From 2005. |
#'    |yardsplay_pct          |double   |Percentile position (0-100) of the player's yards per play among qualifying players that season. |
#'    |yardsgame_pct          |double   |Percentile position (0-100) of the player's yards per game among qualifying players that season. |
#'    |boom_rate_pct          |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game, higher is better. |
#'    |stuff_rate_pct         |double   |Percentile (0-100) of stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game, higher is better. |
#'    |EPAplay_n              |integer  |Sample size behind `EPAplay`: the number of carries the rusher's value is computed over. |
#'    |success_n              |integer  |Sample size behind success: the number of carries the rusher's value is computed over. |
#'    |yardsplay_n            |integer  |Sample size behind `yardsplay`: the number of carries the rusher's value is computed over. |
#'    |EPAgame_n              |integer  |Sample size behind `EPAgame`: the number of games the rusher's value is computed over. |
#'    |yardsgame_n            |integer  |Sample size behind `yardsgame`: the number of games the rusher's value is computed over. |
#'    |playsgame_n            |integer  |Sample size behind `playsgame`: the number of games the rusher's value is computed over. |
#'    |fbs_class              |character|Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
#'    |position_group         |character|Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the _pos_pct columns. From 2014. |
#'    |TEPA_pos_pct           |double   |Percentile (0-100) of total EPA summed over every play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAgame_pos_pct        |double   |Percentile (0-100) of EPA generated per game among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAplay_pos_pct        |double   |Percentile (0-100) of EPA generated per play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |success_pos_pct        |double   |Percentile (0-100) of success rate across their plays among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |plays_pos_pct          |double   |Percentile (0-100) of plays among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |yards_pos_pct          |double   |Percentile (0-100) of total yards among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |rushing_td_pos_pct     |double   |Percentile (0-100) of rushing touchdowns among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |fumbles_pos_pct        |double   |Percentile (0-100) of fumbles among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsplay_pos_pct      |double   |Percentile (0-100) of yards per play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsgame_pos_pct      |double   |Percentile (0-100) of yards per game among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |boom_rate_pos_pct      |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'    |stuff_rate_pos_pct     |double   |Percentile (0-100) of stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_rushing(2004))
#' }
#' @export
load_espn_cfb_rushing <- function(seasons = most_recent_cfb_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_rushing/cfb_rushing_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football rushing EPA splits from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football receiving EPA splits from the SportsDataverse data repo**
#' @name load_espn_cfb_receiving
NULL
#' @title
#' **Load college football receiving EPA splits from the SportsDataverse data repo**
#' @rdname load_espn_cfb_receiving
#' @author Saiem Gilani
#' @description
#'   Loads season-level receiving EPA splits -- one row per team with
#'   target, catch, and yards-after-catch aggregates. Published to the
#'   `espn_cfb_receiving` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'   In the percentile columns (`_pct`, `_pos_pct`) higher is always better,
#'   also where a low value is good; the best of n players scores
#'   `100 * n / (n + 1)`, less in a tie. `_pos_pct` compares players of the same
#'   `position_group`, from 2014, and is NA where fewer than 10 of them
#'   qualify. An `_n` column is 0 where its value is NA. The per-target columns
#'   are NA before 2012 and in 2021-2024, when too many incompletions name no
#'   receiver.
#'
#'    |col_name            |types    |description |
#'    |--------------------|:--------|:-----------|
#'    |team_id             |integer  |ESPN team id. |
#'    |pos_team            |character|Name of the team the row describes. |
#'    |division            |character|Division of the team, such as "fbs". |
#'    |conference          |character|Conference of the team. |
#'    |season              |integer  |Season (4-digit year). |
#'    |player_id           |integer  |ESPN athlete id of the player; negative when the plays are filed to the team. |
#'    |receiver_player_name|character|Display name of the targeted receiver -- the FIRST participant in that role on the play. |
#'    |plays               |integer  |Attributed targets: pass plays naming the receiver as the target or the catcher. |
#'    |games               |integer  |Number of games counted. |
#'    |team_games          |integer  |Games the team played, used as the per-game denominator. |
#'    |TEPA                |double   |Total EPA summed over every play. |
#'    |EPAplay             |double   |EPA per target. NA, with any _rank, _pct and _pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
#'    |yards               |integer  |Total receiving yards for the season. |
#'    |success             |double   |Success rate over the receiver's targets. NA, with any _rank, _pct and _pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
#'    |comp                |integer  |Completed passes. |
#'    |targets             |integer  |Attributed targets: passes ESPN charts to this receiver. An incompletion that names no receiver counts for nobody, so this undercounts real targets: 22-24% of incompletions name no receiver in 2014-2020, 42-77% in 2021-2024 and under 10% from 2025. |
#'    |passing_td          |double   |Receiving touchdowns. |
#'    |fumbles             |double   |Count of the receiver's targeted pass plays across the season whose play text mentions a fumble by either team. |
#'    |playsgame           |double   |Plays per game. |
#'    |EPAgame             |double   |EPA generated per game. |
#'    |yardsplay           |double   |Yards per target. NA, with any _rank, _pct and _pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
#'    |yardsgame           |double   |Yards per game. |
#'    |catchpct            |double   |Catch rate on a 0-to-1 scale, receptions divided by targets for the season. NA, with any _rank, _pct and _pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
#'    |yards_per_catch     |double   |Receiving yards per catch: yards / comp. NA for a player with targets and no catch (2,621 of 45,547 player-seasons, 2004-2026). Unlike `yardsplay` it does not use targets, so 2021-2024 have it too. |
#'    |dispersion_games    |integer  |Games with at least one target by the receiver: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
#'    |EPAplay_sd          |double   |Population standard deviation (ddof=0) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`. NA below 3 games. From 2012 without 2021-2024. |
#'    |EPAplay_p10         |double   |10th percentile (the floor) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. From 2012 without 2021-2024. |
#'    |EPAplay_p90         |double   |90th percentile (the ceiling) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. From 2012 without 2021-2024. |
#'    |boom_rate           |double   |Share of `dispersion_games` in which the receiver's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. From 2012 without 2021-2024. |
#'    |bust_rate           |double   |Share of `dispersion_games` in which the receiver's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. From 2012 without 2021-2024. |
#'    |TEPA_rank           |double   |National rank of the team's total EPA summed over every play, where 1 is best. |
#'    |EPAgame_rank        |double   |National rank of the team's EPA generated per game, where 1 is best. |
#'    |EPAplay_rank        |double   |National rank of the team's EPA generated per play, where 1 is best. |
#'    |success_rank        |double   |National rank of the team's success rate across the team plays, where 1 is best. |
#'    |comp_rank           |double   |Ordinal rank of the player's completions among qualifying players that season; ties share a fractional rank. |
#'    |targets_rank        |double   |Ordinal rank of the player's targets among qualifying players that season; ties share a fractional rank. |
#'    |catchpct_rank       |double   |Season rank of catchpct with the best catch rate first, computed only for receivers clearing the leaderboard minimum of 1.875 targets per team game and using averaged ranks for ties. |
#'    |yards_rank          |double   |National rank of the team's total yards, where 1 is best. |
#'    |passing_td_rank     |double   |Ordinal rank of the player's receiving touchdowns among qualifying players that season; ties share a fractional rank. |
#'    |fumbles_rank        |double   |Ordinal rank of the player's fumbles among qualifying players that season; ties share a fractional rank. From 2005. |
#'    |yardsplay_rank      |double   |National rank of the team's yards per play, where 1 is best. |
#'    |yardsgame_rank      |double   |National rank of the team's yards per game, where 1 is best. |
#'    |boom_rate_rank      |double   |Rank of the receiver's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game, 1 is best. From 2012 without 2021-2024. |
#'    |TEPA_pct            |double   |Percentile position (0-100) of the player's total EPA among qualifying players that season. |
#'    |EPAgame_pct         |double   |Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
#'    |EPAplay_pct         |double   |Percentile position (0-100) of the player's EPA per play among qualifying players that season. From 2012 without 2021-2024. |
#'    |success_pct         |double   |Percentile position (0-100) of the player's success rate among qualifying players that season. From 2012 without 2021-2024. |
#'    |comp_pct            |double   |Percentile position (0-100) of the player's completions among qualifying players that season. |
#'    |targets_pct         |double   |Percentile position (0-100) of the player's targets among qualifying players that season. |
#'    |catchpct_pct        |double   |Percentile position (0-100) of the player's catch rate among qualifying players that season. From 2012 without 2021-2024. |
#'    |yards_pct           |double   |Percentile position (0-100) of the player's yards among qualifying players that season. |
#'    |passing_td_pct      |double   |Percentile position (0-100) of the player's receiving touchdowns among qualifying players that season. |
#'    |fumbles_pct         |double   |Percentile position (0-100) of the player's fumbles among qualifying players that season. From 2005. |
#'    |yardsplay_pct       |double   |Percentile position (0-100) of the player's yards per play among qualifying players that season. From 2012 without 2021-2024. |
#'    |yardsgame_pct       |double   |Percentile position (0-100) of the player's yards per game among qualifying players that season. |
#'    |boom_rate_pct       |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game, higher is better. From 2012 without 2021-2024. |
#'    |EPAplay_n           |integer  |Sample size behind `EPAplay`: the number of targets the receiver's value is computed over. |
#'    |success_n           |integer  |Sample size behind success: the number of targets the receiver's value is computed over. |
#'    |yardsplay_n         |integer  |Sample size behind `yardsplay`: the number of targets the receiver's value is computed over. |
#'    |catchpct_n          |integer  |Sample size behind `catchpct`: the number of targets the receiver's value is computed over. |
#'    |EPAgame_n           |integer  |Sample size behind `EPAgame`: the number of games the receiver's value is computed over. |
#'    |yardsgame_n         |integer  |Sample size behind `yardsgame`: the number of games the receiver's value is computed over. |
#'    |playsgame_n         |integer  |Sample size behind `playsgame`: the number of games the receiver's value is computed over. |
#'    |fbs_class           |character|Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
#'    |position_group      |character|Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the _pos_pct columns. From 2014. |
#'    |TEPA_pos_pct        |double   |Percentile (0-100) of total EPA summed over every play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAgame_pos_pct     |double   |Percentile (0-100) of EPA generated per game among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |EPAplay_pos_pct     |double   |Percentile (0-100) of EPA generated per play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
#'    |success_pos_pct     |double   |Percentile (0-100) of success rate across their plays among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
#'    |comp_pos_pct        |double   |Percentile (0-100) of completions among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |targets_pos_pct     |double   |Percentile (0-100) of targets among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |catchpct_pos_pct    |double   |Percentile (0-100) of catch rate among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
#'    |yards_pos_pct       |double   |Percentile (0-100) of total yards among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |passing_td_pos_pct  |double   |Percentile (0-100) of passing touchdowns among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |fumbles_pos_pct     |double   |Percentile (0-100) of fumbles among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |yardsplay_pos_pct   |double   |Percentile (0-100) of yards per play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
#'    |yardsgame_pos_pct   |double   |Percentile (0-100) of yards per game among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
#'    |boom_rate_pos_pct   |double   |Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_receiving(2004))
#' }
#' @export
load_espn_cfb_receiving <- function(seasons = most_recent_cfb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_receiving/cfb_receiving_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football receiving EPA splits from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football team season and weekly summaries from the SportsDataverse data repo**
#' @name load_espn_cfb_team_summaries
NULL
#' @title
#' **Load college football team season and weekly summaries from the SportsDataverse data repo**
#' @rdname load_espn_cfb_team_summaries
#' @author Saiem Gilani
#' @description
#'   `load_espn_cfb_team_summaries()` loads season-level team summaries --
#'   one row per team with the full offense/defense/special-teams EPA and
#'   success-rate profile. Published to the `espn_cfb_team_summaries`
#'   release tag on the sportsdataverse-data repo.
#'
#'   `load_cfb_team_summaries_weekly()` loads weekly team summaries -- one
#'   row per team-week with the same columns computed cumulative to date,
#'   plus `through_week`. Published to the `cfb_team_summaries_weekly`
#'   release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
#' @param ... Additional arguments passed to an underlying function that
#'   writes the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `cfbfastR_data` tibble. The weekly frame adds `through_week`,
#'   the last row below.
#'   When both `dbConnection` and `tablename` are supplied, the rows are appended
#'   to that table and `NULL` is returned instead. In that mode, if a requested
#'   season's file cannot be read, the load stops and nothing is written; a
#'   default load skips the current season until its file is published.
#'
#'   In the percentile columns (`_conf_pct`) higher is always better, also
#'   where a low value is good; the best of n teams scores `100 * n / (n + 1)`,
#'   less in a tie. They are NA for an independent and where fewer than 5 teams
#'   of the conference have the value. A `_rank` is NA (unranked, not last) when
#'   its value is, or when all teams have the same value. An `_n` column is NA
#'   when the team has no plays in that split.
#'
#'    |col_name                                |types    |description |
#'    |----------------------------------------|:--------|:-----------|
#'    |team_id                                 |integer  |ESPN team id. |
#'    |pos_team                                |character|Name of the team the row describes. |
#'    |division                                |character|Division of the team, such as "fbs". |
#'    |conference                              |character|Conference of the team. |
#'    |season                                  |integer  |Season (4-digit year). |
#'    |passrate_off_n                          |integer  |Sample size behind `passrate_off`: the number of plays it is computed over, with the team on offense. |
#'    |rushrate_off_n                          |integer  |Sample size behind `rushrate_off`: the number of plays it is computed over, with the team on offense. |
#'    |havoc_off_n                             |integer  |Sample size behind `havoc_off`: the number of plays it is computed over, with the team on offense. |
#'    |explosive_off_n                         |integer  |Sample size behind `explosive_off`: the number of plays it is computed over, with the team on offense. |
#'    |EPAplay_off_n                           |integer  |Sample size behind `EPAplay_off`: the number of plays it is computed over, with the team on offense. |
#'    |yardsplay_off_n                         |integer  |Sample size behind `yardsplay_off`: the number of plays it is computed over, with the team on offense. |
#'    |play_stuffed_off_n                      |integer  |Sample size behind `play_stuffed_off`: the number of rushes it is computed over, with the team on offense. |
#'    |success_off_n                           |integer  |Sample size behind `success_off`: the number of plays it is computed over, with the team on offense. |
#'    |red_zone_success_off_n                  |integer  |Sample size behind `red_zone_success_off`: the number of red-zone plays it is computed over, with the team on offense. |
#'    |third_down_success_off_n                |integer  |Sample size behind `third_down_success_off`: the number of third-down plays it is computed over, with the team on offense. |
#'    |third_down_distance_off_n               |integer  |Sample size behind `third_down_distance_off`: the number of third-down plays it is computed over, with the team on offense. |
#'    |late_down_success_off_n                 |integer  |Sample size behind `late_down_success_off`: the number of third- and fourth-down plays it is computed over, with the team on offense. |
#'    |early_down_EPA_off_n                    |integer  |Sample size behind `early_down_EPA_off`: the number of early-down plays it is computed over, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off_n            |integer  |Sample size behind `nonExplosiveEpaPerPlay_off`: the number of non-explosive plays it is computed over, with the team on offense. |
#'    |line_yards_off_n                        |integer  |Sample size behind `line_yards_off`: the number of rushes it is computed over, with the team on offense. |
#'    |opportunity_rate_off_n                  |integer  |Sample size behind `opportunity_rate_off`: the number of rushes it is computed over, with the team on offense. |
#'    |plays_off                               |integer  |Plays run, with the team on offense. |
#'    |passrate_off                            |double   |Share of plays that were pass plays, with the team on offense. |
#'    |rushrate_off                            |double   |Share of plays that were rush plays, with the team on offense. |
#'    |havoc_off                               |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag, with the team on offense. |
#'    |explosive_off                           |double   |Explosive-play rate -- the share of plays carrying the explosive flag, with the team on offense. |
#'    |TEPA_off                                |double   |Total EPA summed over every play, with the team on offense. |
#'    |EPAplay_off                             |double   |EPA per play, with the team on offense. |
#'    |yards_off                               |integer  |Total yards gained (an interception counts as 0 yards), with the team on offense. |
#'    |yardsplay_off                           |double   |Yards gained per play (an interception counts as 0 yards), with the team on offense. |
#'    |play_stuffed_off                        |double   |Run-stuff rate -- the share of rushes stopped for 0 or fewer yards, with the team on offense. |
#'    |success_off                             |double   |Success rate -- the share of plays flagged as successful by EPA, with the team on offense. |
#'    |red_zone_success_off                    |double   |Success rate on red-zone plays, with the team on offense. |
#'    |third_down_success_off                  |double   |Success rate on third-down plays, with the team on offense. |
#'    |third_down_distance_off                 |double   |Average yards to go on third down, with the team on offense. |
#'    |late_down_success_off                   |double   |Success rate on late-down plays, with the team on offense. |
#'    |early_down_EPA_off                      |double   |EPA per early-down play, with the team on offense. |
#'    |start_position_off                      |double   |Average drive start position, measured in yards from the opponent goal line, with the team on offense. |
#'    |start_position_off_n                    |integer  |Sample size behind `start_position_off`: the number of plays with a known drive start it is computed over, with the team on offense. |
#'    |drive_start_ep_off                      |double   |Average expected points (EP) at the first snap of a drive, over the drives the side owned, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off              |double   |EPA per play with explosive plays excluded, with the team on offense. |
#'    |line_yards_off                          |double   |Average line yards credited to the offensive line on rushes, with the team on offense. |
#'    |opportunity_rate_off                    |double   |Opportunity rate -- the share of rushes gaining 4 or more yards, with the team on offense. |
#'    |playsgame_off_n                         |integer  |Sample size behind `playsgame_off`: the number of games it is computed over, with the team on offense. |
#'    |EPAgame_off_n                           |integer  |Sample size behind `EPAgame_off`: the number of games it is computed over, with the team on offense. |
#'    |yardsgame_off_n                         |integer  |Sample size behind `yardsgame_off`: the number of games it is computed over, with the team on offense. |
#'    |drivesgame_off_n                        |integer  |Sample size behind `drivesgame_off`: the number of games it is computed over, with the team on offense. |
#'    |EPAdrive_off_n                          |integer  |Sample size behind `EPAdrive_off`: the number of drives it is computed over, with the team on offense. |
#'    |yardsdrive_off_n                        |integer  |Sample size behind `yardsdrive_off`: the number of drives it is computed over, with the team on offense. |
#'    |playsdrive_off_n                        |integer  |Sample size behind `playsdrive_off`: the number of drives it is computed over, with the team on offense. |
#'    |turnovers_off_n                         |integer  |Sample size behind `turnovers_off`: the number of games it is computed over. |
#'    |turnovers_off                           |double   |Giveaways per game: interceptions and lost fumbles on every play, special teams included (a muffed punt counts against the return team). Lower is better. |
#'    |playsgame_off                           |double   |Plays run per game, with the team on offense. |
#'    |EPAdrive_off                            |double   |EPA per drive (total EPA divided by drives), with the team on offense. |
#'    |EPAgame_off                             |double   |EPA per game (total EPA divided by games), with the team on offense. |
#'    |yardsgame_off                           |double   |Yards gained per game, with the team on offense. |
#'    |drives_off                              |integer  |Offensive drives, with the team on offense. |
#'    |drivesgame_off                          |double   |Drives per game, with the team on offense. |
#'    |yardsdrive_off                          |double   |Yards gained per drive, with the team on offense. |
#'    |playsdrive_off                          |double   |Plays run per drive, with the team on offense. |
#'    |playsgame_off_rank                      |double   |National rank of the team's plays run per game with the team on offense, where 1 is best. |
#'    |TEPA_off_rank                           |double   |National rank of the team's total EPA summed over every play with the team on offense, where 1 is best. |
#'    |EPAgame_off_rank                        |double   |National rank of the team's EPA per game (total EPA divided by games) with the team on offense, where 1 is best. |
#'    |EPAplay_off_rank                        |double   |National rank of the team's EPA per play with the team on offense, where 1 is best. |
#'    |EPAdrive_off_rank                       |double   |National rank of the team's EPA per drive (total EPA divided by drives) with the team on offense, where 1 is best. |
#'    |early_down_EPA_off_rank                 |double   |National rank of the team's EPA per early-down play with the team on offense, where 1 is best. |
#'    |success_off_rank                        |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA with the team on offense, where 1 is best. |
#'    |yards_off_rank                          |double   |National rank of the team's total yards gained (an interception counts as 0 yards) with the team on offense, where 1 is best. |
#'    |yardsplay_off_rank                      |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) with the team on offense, where 1 is best. |
#'    |yardsgame_off_rank                      |double   |National rank of the team's yards gained per game with the team on offense, where 1 is best. |
#'    |drivesgame_off_rank                     |double   |National rank of the team's drives per game with the team on offense, where 1 is best. |
#'    |yardsdrive_off_rank                     |double   |National rank of the team's yards gained per drive with the team on offense, where 1 is best. |
#'    |playsdrive_off_rank                     |double   |National rank of the team's plays run per drive with the team on offense, where 1 is best. |
#'    |play_stuffed_off_rank                   |double   |National rank of the team's run-stuff rate -- the share of rushes stopped for 0 or fewer yards with the team on offense, where 1 is best. |
#'    |red_zone_success_off_rank               |double   |National rank of the team's success rate on red-zone plays with the team on offense, where 1 is best. |
#'    |third_down_success_off_rank             |double   |National rank of the team's success rate on third-down plays with the team on offense, where 1 is best. |
#'    |late_down_success_off_rank              |double   |National rank of the team's success rate on late-down plays with the team on offense, where 1 is best. |
#'    |third_down_distance_off_rank            |double   |National rank of the team's average yards to go on third down with the team on offense, where 1 is best. |
#'    |start_position_off_rank                 |double   |National rank of the team's average drive start position, measured in yards from the opponent goal line with the team on offense, where 1 is best. |
#'    |drive_start_ep_off_rank                 |double   |National rank of the team's average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on offense, 1 is best. |
#'    |havoc_off_rank                          |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag with the team on offense, where 1 is best. |
#'    |turnovers_off_rank                      |double   |National rank of `turnovers_off`, where 1 is best (fewest giveaways per game). |
#'    |explosive_off_rank                      |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag with the team on offense, where 1 is best. |
#'    |passrate_off_rank                       |double   |National rank of the team's share of plays that were pass plays with the team on offense, where 1 is best. |
#'    |rushrate_off_rank                       |double   |National rank of the team's share of plays that were rush plays with the team on offense, where 1 is best. |
#'    |nonExplosiveEpaPerPlay_off_rank         |double   |National rank of the team's EPA per play with explosive plays excluded with the team on offense, where 1 is best. |
#'    |line_yards_off_rank                     |double   |National rank of the team's average line yards credited to the offensive line on rushes with the team on offense, where 1 is best. |
#'    |opportunity_rate_off_rank               |double   |National rank of the team's opportunity rate -- the share of rushes gaining 4 or more yards with the team on offense, where 1 is best. |
#'    |passrate_def_n                          |integer  |Sample size behind `passrate_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def_n                          |integer  |Sample size behind `rushrate_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def_n                             |integer  |Sample size behind `havoc_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def_n                         |integer  |Sample size behind `explosive_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def_n                           |integer  |Sample size behind `EPAplay_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def_n                         |integer  |Sample size behind `yardsplay_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def_n                      |integer  |Sample size behind `play_stuffed_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |success_def_n                           |integer  |Sample size behind `success_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def_n                  |integer  |Sample size behind `red_zone_success_def`: the number of red-zone plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def_n                |integer  |Sample size behind `third_down_success_def`: the number of third-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def_n               |integer  |Sample size behind `third_down_distance_def`: the number of third-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def_n                 |integer  |Sample size behind `late_down_success_def`: the number of third- and fourth-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def_n                    |integer  |Sample size behind `early_down_EPA_def`: the number of early-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def_n            |integer  |Sample size behind `nonExplosiveEpaPerPlay_def`: the number of non-explosive plays it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def_n                        |integer  |Sample size behind `line_yards_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |opportunity_rate_def_n                  |integer  |Sample size behind `opportunity_rate_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |plays_def                               |integer  |Plays run, with the team on defense (i.e. allowed to opponents). |
#'    |passrate_def                            |double   |Share of plays that were pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def                            |double   |Share of plays that were rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def                               |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def                           |double   |Explosive-play rate -- the share of plays carrying the explosive flag, with the team on defense (i.e. allowed to opponents). |
#'    |TEPA_def                                |double   |Total EPA summed over every play, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def                             |double   |EPA per play, with the team on defense (i.e. allowed to opponents). |
#'    |yards_def                               |integer  |Total yards gained (an interception counts as 0 yards), with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def                           |double   |Yards gained per play (an interception counts as 0 yards), with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def                        |double   |Run-stuff rate -- the share of rushes stopped for 0 or fewer yards, with the team on defense (i.e. allowed to opponents). |
#'    |success_def                             |double   |Success rate -- the share of plays flagged as successful by EPA, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def                    |double   |Success rate on red-zone plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def                  |double   |Success rate on third-down plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def                 |double   |Average yards to go on third down, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def                   |double   |Success rate on late-down plays, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def                      |double   |EPA per early-down play, with the team on defense (i.e. allowed to opponents). |
#'    |start_position_def                      |double   |Average drive start position, measured in yards from the opponent goal line, with the team on defense (i.e. allowed to opponents). |
#'    |start_position_def_n                    |integer  |Sample size behind `start_position_def`: the number of plays with a known drive start it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |drive_start_ep_def                      |double   |Average expected points (EP) at the first snap of a drive, over the drives the side owned, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def              |double   |EPA per play with explosive plays excluded, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def                          |double   |Average line yards credited to the offensive line on rushes, with the team on defense (i.e. allowed to opponents). |
#'    |opportunity_rate_def                    |double   |Opportunity rate -- the share of rushes gaining 4 or more yards, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_n                         |integer  |Sample size behind `playsgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def_n                           |integer  |Sample size behind `EPAgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def_n                         |integer  |Sample size behind `yardsgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def_n                        |integer  |Sample size behind `drivesgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def_n                          |integer  |Sample size behind `EPAdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def_n                        |integer  |Sample size behind `yardsdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def_n                        |integer  |Sample size behind `playsdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
#'    |turnovers_def_n                         |integer  |Sample size behind `turnovers_def`: the number of games it is computed over. |
#'    |turnovers_def                           |double   |Takeaways per game: the opponents' giveaways, counted the same way. Higher is better. |
#'    |playsgame_def                           |double   |Plays run per game, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def                            |double   |EPA per drive (total EPA divided by drives), with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def                             |double   |EPA per game (total EPA divided by games), with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def                           |double   |Yards gained per game, with the team on defense (i.e. allowed to opponents). |
#'    |drives_def                              |integer  |Offensive drives, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def                          |double   |Drives per game, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def                          |double   |Yards gained per drive, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def                          |double   |Plays run per drive, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_rank                      |double   |National rank of the team's plays run per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_def_rank                           |double   |National rank of the team's total EPA summed over every play with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAgame_def_rank                        |double   |National rank of the team's EPA per game (total EPA divided by games) with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAplay_def_rank                        |double   |National rank of the team's EPA per play with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAdrive_def_rank                       |double   |National rank of the team's EPA per drive (total EPA divided by drives) with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |early_down_EPA_def_rank                 |double   |National rank of the team's EPA per early-down play with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |success_def_rank                        |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yards_def_rank                          |double   |National rank of the team's total yards gained (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsplay_def_rank                      |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsgame_def_rank                      |double   |National rank of the team's yards gained per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |drivesgame_def_rank                     |double   |National rank of the team's drives per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsdrive_def_rank                     |double   |National rank of the team's yards gained per drive with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |playsdrive_def_rank                     |double   |National rank of the team's plays run per drive with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |play_stuffed_def_rank                   |double   |National rank of the team's run-stuff rate -- the share of rushes stopped for 0 or fewer yards with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |red_zone_success_def_rank               |double   |National rank of the team's success rate on red-zone plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_success_def_rank             |double   |National rank of the team's success rate on third-down plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |late_down_success_def_rank              |double   |National rank of the team's success rate on late-down plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_distance_def_rank            |double   |National rank of the team's average yards to go on third down with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |start_position_def_rank                 |double   |National rank of the team's average drive start position, measured in yards from the opponent goal line with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |drive_start_ep_def_rank                 |double   |National rank of the team's average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on defense (i.e. allowed to opponents), 1 is best. |
#'    |havoc_def_rank                          |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |turnovers_def_rank                      |double   |National rank of `turnovers_def`, where 1 is best (most takeaways per game). |
#'    |explosive_def_rank                      |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |passrate_def_rank                       |double   |National rank of the team's share of plays that were pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |rushrate_def_rank                       |double   |National rank of the team's share of plays that were rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |nonExplosiveEpaPerPlay_def_rank         |double   |National rank of the team's EPA per play with explosive plays excluded with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |line_yards_def_rank                     |double   |National rank of the team's average line yards credited to the offensive line on rushes with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |opportunity_rate_def_rank               |double   |National rank of the team's opportunity rate -- the share of rushes gaining 4 or more yards with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_margin                             |double   |Margin in total EPA summed over every play: the team's offensive value minus the value it allowed on defense. |
#'    |EPAplay_margin                          |double   |Margin in EPA per play: the team's offensive value minus the value it allowed on defense. |
#'    |EPAdrive_margin                         |double   |Margin in EPA per drive (total EPA divided by drives): the team's offensive value minus the value it allowed on defense. |
#'    |EPAgame_margin                          |double   |Margin in EPA per game (total EPA divided by games): the team's offensive value minus the value it allowed on defense. |
#'    |success_margin                          |double   |Margin in success rate -- the share of plays flagged as successful by EPA: the team's offensive value minus the value it allowed on defense. |
#'    |yardsplay_margin                        |double   |Margin in yards gained per play (an interception counts as 0 yards): the team's offensive value minus the value it allowed on defense. |
#'    |TEPA_margin_rank                        |double   |Margin in total EPA summed over every play: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAplay_margin_rank                     |double   |Margin in EPA per play: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAdrive_margin_rank                    |double   |Margin in EPA per drive (total EPA divided by drives): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAgame_margin_rank                     |double   |Margin in EPA per game (total EPA divided by games): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |success_margin_rank                     |double   |Margin in success rate -- the share of plays flagged as successful by EPA: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |yardsplay_margin_rank                   |double   |Margin in yards gained per play (an interception counts as 0 yards): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |explosive_margin                        |double   |Margin in explosive-play rate: the share of plays carrying the explosive flag: the team's offensive value minus the value it allowed on defense. |
#'    |turnover_margin                         |double   |Turnover margin per game: `turnovers_def` minus `turnovers_off` (takeaways minus giveaways). Higher is better. Spelled singular; there is no turnovers_margin column. |
#'    |havoc_margin                            |double   |Havoc-rate margin, as a share of plays: the havoc rate the defense created (`havoc_def`) minus the rate the offense allowed (`havoc_off`). Positive is good: the team disrupts more than it is disrupted. Runs created minus allowed, the opposite direction from the offense-minus-defense margins. |
#'    |explosive_margin_rank                   |double   |Margin in explosive-play rate: the share of plays carrying the explosive flag: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |turnover_margin_rank                    |double   |National rank of `turnover_margin`, 1 = largest margin. |
#'    |havoc_margin_rank                       |double   |National rank of `havoc_margin`, 1 = largest margin. |
#'    |start_position_margin                   |double   |Field-position margin: the team's own average starting field position minus the average starting field position it allowed, both measured as yards gained from their own goal line. Positive means the team started closer to scoring than its opponents. |
#'    |start_position_margin_rank              |double   |Field-position margin: the team's own average starting field position minus the average starting field position it allowed, both measured as yards gained from their own goal line. Positive means the team started closer to scoring than its opponents. National rank of that margin, 1 = largest. |
#'    |passrate_off_pass_n                     |integer  |Sample size behind `passrate_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |rushrate_off_pass_n                     |integer  |Sample size behind `rushrate_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |havoc_off_pass_n                        |integer  |Sample size behind `havoc_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |explosive_off_pass_n                    |integer  |Sample size behind `explosive_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |EPAplay_off_pass_n                      |integer  |Sample size behind `EPAplay_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |yardsplay_off_pass_n                    |integer  |Sample size behind `yardsplay_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |play_stuffed_off_pass_n                 |integer  |Sample size behind `play_stuffed_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: only rushes carry the stuffed flag. |
#'    |success_off_pass_n                      |integer  |Sample size behind `success_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
#'    |red_zone_success_off_pass_n             |integer  |Sample size behind `red_zone_success_off_pass`: the number of red-zone plays it is computed over on pass plays, with the team on offense. |
#'    |third_down_success_off_pass_n           |integer  |Sample size behind `third_down_success_off_pass`: the number of third-down plays it is computed over on pass plays, with the team on offense. |
#'    |third_down_distance_off_pass_n          |integer  |Sample size behind `third_down_distance_off_pass`: the number of third-down plays it is computed over on pass plays, with the team on offense. |
#'    |late_down_success_off_pass_n            |integer  |Sample size behind `late_down_success_off_pass`: the number of third- and fourth-down plays it is computed over on pass plays, with the team on offense. |
#'    |early_down_EPA_off_pass_n               |integer  |Sample size behind `early_down_EPA_off_pass`: the number of early-down plays it is computed over on pass plays, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off_pass_n       |integer  |Sample size behind `nonExplosiveEpaPerPlay_off_pass`: the number of non-explosive plays it is computed over on pass plays, with the team on offense. |
#'    |line_yards_off_pass_n                   |integer  |Sample size behind `line_yards_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: line yards are credited only on rushes. |
#'    |opportunity_rate_off_pass_n             |integer  |Sample size behind `opportunity_rate_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: only rushes carry the opportunity flag. |
#'    |total_available_yards_off               |double   |Available yards are the yards a drive could theoretically gain, summed from each drive's starting distance to the opponent goal line. Total available yards on the team's own drives (ESPN's drive team). A drive's start is its header oriented to agree with its first snap, or that snap when the header is a 0 or missing placeholder. |
#'    |total_gained_yards_off                  |double   |Total yards the team gained across its own drives, each drive's gain capped at its available yards. |
#'    |pts_per_opp_off_n                       |integer  |Sample size behind `pts_per_opp_off`: the number of scoring opportunities on the team's own drives. 0 when there were none, and `pts_per_opp_off` is then NA. |
#'    |pts_per_drive_off_n                     |integer  |Sample size behind `pts_per_drive_off`: the number of the team's own drives it is computed over. 0 when there were none, and `pts_per_drive_off` is then NA. Can sit slightly below `drives_off`, which also counts drive ids holding only a stray snap. |
#'    |available_yards_pct_off                 |double   |Share of available yards the team's offense actually gained (total_gained_yards_off divided by total_available_yards_off), from 0 to 1. NA when no available yards are on record. Higher is better. |
#'    |pts_per_opp_off                         |double   |Points per scoring opportunity. A scoring opportunity is a drive with a run or pass snap at or inside the opponent 40, charged only to the drive's owner (ESPN's drive team); it scores the drive as pts_per_drive does, 7 for the owner's touchdown, 3 for its field goal and 0 otherwise. Counted on the team's own drives. NA when the team had no scoring opportunity. |
#'    |pts_per_drive_off                       |double   |Points per drive: 7 for a touchdown (whatever the try), 3 for a field goal and 0 otherwise, read from the drive's plays and not from ESPN's drive result, so a defensive or return touchdown scores 0 for the offense that gave it up. A drive is one with at least one run or pass snap (kneel-downs excluded) in an FBS-vs-FBS game, charged only to its owner: ESPN's drive team, or the team with the most snaps in it when that label fits none of its snaps. Counted on the team's own drives. Higher is better. NA when the team owned no drive. |
#'    |available_yards_pct_off_rank            |double   |National rank of the team's offensive available-yards share, where 1 is best. |
#'    |pts_per_opp_off_rank                    |double   |National rank of `pts_per_opp_off`, where 1 is best (most points per opportunity). |
#'    |pts_per_drive_off_rank                  |double   |National rank of `pts_per_drive_off`, where 1 is best (most points per drive). Ties share the best place (1, 2, 2, 4). |
#'    |total_available_yards_def               |double   |Available yards are the yards a drive could theoretically gain, summed from each drive's starting distance to the opponent goal line. Total available yards on opponents' drives against the team's defense (ESPN's drive team). A drive's start is its header oriented to agree with its first snap, or that snap when the header is a 0 or missing placeholder. |
#'    |total_gained_yards_def                  |double   |Total yards the team allowed across opponents' drives against its defense, each drive's gain capped at its available yards. |
#'    |pts_per_opp_def_n                       |integer  |Sample size behind `pts_per_opp_def`: the number of scoring opportunities on opponents' drives against the team's defense. 0 when there were none, and `pts_per_opp_def` is then NA. |
#'    |pts_per_drive_def_n                     |integer  |Sample size behind `pts_per_drive_def`: the number of opponents' drives against the team's defense it is computed over. 0 when there were none, and `pts_per_drive_def` is then NA. Can sit slightly below `drives_def`, which also counts drive ids holding only a stray snap. |
#'    |available_yards_pct_def                 |double   |Share of available yards the team's defense allowed opponents to gain (total_gained_yards_def divided by total_available_yards_def), from 0 to 1. NA when no available yards are on record. Lower is better. |
#'    |pts_per_opp_def                         |double   |Points per scoring opportunity. A scoring opportunity is a drive with a run or pass snap at or inside the opponent 40, charged only to the drive's owner (ESPN's drive team); it scores the drive as pts_per_drive does, 7 for the owner's touchdown, 3 for its field goal and 0 otherwise. Counted on opponents' drives against the team's defense. NA when opponents had no scoring opportunity. |
#'    |pts_per_drive_def                       |double   |Points per drive: 7 for a touchdown (whatever the try), 3 for a field goal and 0 otherwise, read from the drive's plays and not from ESPN's drive result, so a defensive or return touchdown scores 0 for the offense that gave it up. A drive is one with at least one run or pass snap (kneel-downs excluded) in an FBS-vs-FBS game, charged only to its owner: ESPN's drive team, or the team with the most snaps in it when that label fits none of its snaps. Counted on opponents' drives against the team's defense. Lower is better. NA when opponents owned no drive. |
#'    |available_yards_pct_def_rank            |double   |National rank of the team's defensive available-yards share, where 1 is best. |
#'    |pts_per_opp_def_rank                    |double   |National rank of `pts_per_opp_def`, where 1 is best (fewest points allowed per opportunity). |
#'    |pts_per_drive_def_rank                  |double   |National rank of `pts_per_drive_def`, where 1 is best (fewest points allowed per drive). Ties share the best place (1, 2, 2, 4). |
#'    |total_available_yards_margin            |double   |Available yards on the team's own drives minus available yards on drives it defended. |
#'    |total_gained_yards_margin               |double   |Yards the team gained minus yards it allowed. |
#'    |available_yards_pct_margin              |double   |Available-yards share gained by the offense minus the share allowed by the defense. Higher is better. |
#'    |pts_per_opp_margin                      |double   |`pts_per_opp_off` minus `pts_per_opp_def`. NA when either side is NA. Higher is better. |
#'    |pts_per_drive_margin                    |double   |`pts_per_drive_off` minus `pts_per_drive_def`: the team's points per drive minus its opponents'. NA when either side is NA. Higher is better. |
#'    |drive_start_ep_margin                   |double   |Margin in average expected points (EP) at the first snap of a drive, over the drives the side owned: the team's offensive value minus the value it allowed on defense. |
#'    |total_available_yards_margin_rank       |double   |National rank of total_available_yards_margin, 1 = largest margin. |
#'    |total_gained_yards_margin_rank          |double   |National rank of total_gained_yards_margin, 1 = largest margin. |
#'    |available_yards_pct_margin_rank         |double   |National rank of available_yards_pct_margin, 1 = largest margin. |
#'    |pts_per_opp_margin_rank                 |double   |National rank of `pts_per_opp_margin`, 1 = largest margin. |
#'    |pts_per_drive_margin_rank               |double   |National rank of `pts_per_drive_margin`, 1 = largest margin. Ties share the best place (1, 2, 2, 4). |
#'    |drive_start_ep_margin_rank              |double   |Margin in average expected points (EP) at the first snap of a drive, over the drives the side owned: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |plays_off_pass                          |integer  |Plays run on pass plays, with the team on offense. |
#'    |passrate_off_pass                       |double   |Share of plays that were pass plays on pass plays, with the team on offense. |
#'    |rushrate_off_pass                       |double   |Share of plays that were rush plays on pass plays, with the team on offense. |
#'    |havoc_off_pass                          |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag on pass plays, with the team on offense. |
#'    |explosive_off_pass                      |double   |Explosive-play rate -- the share of plays carrying the explosive flag on pass plays, with the team on offense. |
#'    |TEPA_off_pass                           |double   |Total EPA summed over every play on pass plays, with the team on offense. |
#'    |EPAplay_off_pass                        |double   |EPA per play on pass plays, with the team on offense. |
#'    |yards_off_pass                          |integer  |Total yards gained (an interception counts as 0 yards) on pass plays, with the team on offense. |
#'    |yardsplay_off_pass                      |double   |Yards gained per play (an interception counts as 0 yards) on pass plays, with the team on offense. |
#'    |play_stuffed_off_pass                   |double   |Run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays, with the team on offense. |
#'    |success_off_pass                        |double   |Success rate -- the share of plays flagged as successful by EPA on pass plays, with the team on offense. |
#'    |red_zone_success_off_pass               |double   |Success rate on red-zone plays on pass plays, with the team on offense. |
#'    |third_down_success_off_pass             |double   |Success rate on third-down plays on pass plays, with the team on offense. |
#'    |third_down_distance_off_pass            |double   |Average yards to go on third down on pass plays, with the team on offense. |
#'    |late_down_success_off_pass              |double   |Success rate on late-down plays on pass plays, with the team on offense. |
#'    |early_down_EPA_off_pass                 |double   |EPA per early-down play on pass plays, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off_pass         |double   |EPA per play with explosive plays excluded on pass plays, with the team on offense. |
#'    |line_yards_off_pass                     |double   |Average line yards credited to the offensive line on rushes on pass plays, with the team on offense. |
#'    |opportunity_rate_off_pass               |double   |Opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays, with the team on offense. |
#'    |playsgame_off_pass_n                    |integer  |Sample size behind `playsgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
#'    |EPAgame_off_pass_n                      |integer  |Sample size behind `EPAgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
#'    |yardsgame_off_pass_n                    |integer  |Sample size behind `yardsgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
#'    |drivesgame_off_pass_n                   |integer  |Sample size behind `drivesgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
#'    |EPAdrive_off_pass_n                     |integer  |Sample size behind `EPAdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
#'    |yardsdrive_off_pass_n                   |integer  |Sample size behind `yardsdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
#'    |playsdrive_off_pass_n                   |integer  |Sample size behind `playsdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
#'    |playsgame_off_pass                      |double   |Plays run per game on pass plays, with the team on offense. |
#'    |EPAdrive_off_pass                       |double   |EPA per drive (total EPA divided by drives) on pass plays, with the team on offense. |
#'    |EPAgame_off_pass                        |double   |EPA per game (total EPA divided by games) on pass plays, with the team on offense. |
#'    |yardsgame_off_pass                      |double   |Yards gained per game on pass plays, with the team on offense. |
#'    |drives_off_pass                         |integer  |Offensive drives on pass plays, with the team on offense. |
#'    |drivesgame_off_pass                     |double   |Drives per game on pass plays, with the team on offense. |
#'    |yardsdrive_off_pass                     |double   |Yards gained per drive on pass plays, with the team on offense. |
#'    |playsdrive_off_pass                     |double   |Plays run per drive on pass plays, with the team on offense. |
#'    |playsgame_off_pass_rank                 |double   |National rank of the team's plays run per game on pass plays with the team on offense, where 1 is best. |
#'    |TEPA_off_pass_rank                      |double   |National rank of the team's total EPA summed over every play on pass plays with the team on offense, where 1 is best. |
#'    |EPAgame_off_pass_rank                   |double   |National rank of the team's EPA per game (total EPA divided by games) on pass plays with the team on offense, where 1 is best. |
#'    |EPAplay_off_pass_rank                   |double   |National rank of the team's EPA per play on pass plays with the team on offense, where 1 is best. |
#'    |EPAdrive_off_pass_rank                  |double   |National rank of the team's EPA per drive (total EPA divided by drives) on pass plays with the team on offense, where 1 is best. |
#'    |early_down_EPA_off_pass_rank            |double   |National rank of the team's EPA per early-down play on pass plays with the team on offense, where 1 is best. |
#'    |success_off_pass_rank                   |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA on pass plays with the team on offense, where 1 is best. |
#'    |yards_off_pass_rank                     |double   |National rank of the team's total yards gained (an interception counts as 0 yards) on pass plays with the team on offense, where 1 is best. |
#'    |yardsplay_off_pass_rank                 |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) on pass plays with the team on offense, where 1 is best. |
#'    |yardsgame_off_pass_rank                 |double   |National rank of the team's yards gained per game on pass plays with the team on offense, where 1 is best. |
#'    |drivesgame_off_pass_rank                |double   |National rank of the team's drives per game on pass plays with the team on offense, where 1 is best. |
#'    |yardsdrive_off_pass_rank                |double   |National rank of the team's yards gained per drive on pass plays with the team on offense, where 1 is best. |
#'    |playsdrive_off_pass_rank                |double   |National rank of the team's plays run per drive on pass plays with the team on offense, where 1 is best. |
#'    |play_stuffed_off_pass_rank              |double   |National rank of the team's run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on offense, where 1 is best. |
#'    |red_zone_success_off_pass_rank          |double   |National rank of the team's success rate on red-zone plays on pass plays with the team on offense, where 1 is best. |
#'    |third_down_success_off_pass_rank        |double   |National rank of the team's success rate on third-down plays on pass plays with the team on offense, where 1 is best. |
#'    |late_down_success_off_pass_rank         |double   |National rank of the team's success rate on late-down plays on pass plays with the team on offense, where 1 is best. |
#'    |third_down_distance_off_pass_rank       |double   |National rank of the team's average yards to go on third down on pass plays with the team on offense, where 1 is best. |
#'    |havoc_off_pass_rank                     |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag on pass plays with the team on offense, where 1 is best. |
#'    |explosive_off_pass_rank                 |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag on pass plays with the team on offense, where 1 is best. |
#'    |passrate_off_pass_rank                  |double   |National rank of the team's share of plays that were pass plays on pass plays with the team on offense, where 1 is best. |
#'    |rushrate_off_pass_rank                  |double   |National rank of the team's share of plays that were rush plays on pass plays with the team on offense, where 1 is best. |
#'    |nonExplosiveEpaPerPlay_off_pass_rank    |double   |National rank of the team's EPA per play with explosive plays excluded on pass plays with the team on offense, where 1 is best. |
#'    |line_yards_off_pass_rank                |double   |National rank of the team's average line yards credited to the offensive line on rushes on pass plays with the team on offense, where 1 is best. |
#'    |opportunity_rate_off_pass_rank          |double   |National rank of the team's opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on offense, where 1 is best. |
#'    |passrate_def_pass_n                     |integer  |Sample size behind `passrate_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def_pass_n                     |integer  |Sample size behind `rushrate_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def_pass_n                        |integer  |Sample size behind `havoc_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def_pass_n                    |integer  |Sample size behind `explosive_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def_pass_n                      |integer  |Sample size behind `EPAplay_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def_pass_n                    |integer  |Sample size behind `yardsplay_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def_pass_n                 |integer  |Sample size behind `play_stuffed_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: only rushes carry the stuffed flag. |
#'    |success_def_pass_n                      |integer  |Sample size behind `success_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def_pass_n             |integer  |Sample size behind `red_zone_success_def_pass`: the number of red-zone plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def_pass_n           |integer  |Sample size behind `third_down_success_def_pass`: the number of third-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def_pass_n          |integer  |Sample size behind `third_down_distance_def_pass`: the number of third-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def_pass_n            |integer  |Sample size behind `late_down_success_def_pass`: the number of third- and fourth-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def_pass_n               |integer  |Sample size behind `early_down_EPA_def_pass`: the number of early-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def_pass_n       |integer  |Sample size behind `nonExplosiveEpaPerPlay_def_pass`: the number of non-explosive plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def_pass_n                   |integer  |Sample size behind `line_yards_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: line yards are credited only on rushes. |
#'    |opportunity_rate_def_pass_n             |integer  |Sample size behind `opportunity_rate_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: only rushes carry the opportunity flag. |
#'    |plays_def_pass                          |integer  |Plays run on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |passrate_def_pass                       |double   |Share of plays that were pass plays on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def_pass                       |double   |Share of plays that were rush plays on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def_pass                          |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def_pass                      |double   |Explosive-play rate -- the share of plays carrying the explosive flag on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |TEPA_def_pass                           |double   |Total EPA summed over every play on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def_pass                        |double   |EPA per play on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yards_def_pass                          |integer  |Total yards gained (an interception counts as 0 yards) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def_pass                      |double   |Yards gained per play (an interception counts as 0 yards) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def_pass                   |double   |Run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |success_def_pass                        |double   |Success rate -- the share of plays flagged as successful by EPA on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def_pass               |double   |Success rate on red-zone plays on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def_pass             |double   |Success rate on third-down plays on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def_pass            |double   |Average yards to go on third down on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def_pass              |double   |Success rate on late-down plays on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def_pass                 |double   |EPA per early-down play on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def_pass         |double   |EPA per play with explosive plays excluded on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def_pass                     |double   |Average line yards credited to the offensive line on rushes on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |opportunity_rate_def_pass               |double   |Opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_pass_n                    |integer  |Sample size behind `playsgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def_pass_n                      |integer  |Sample size behind `EPAgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def_pass_n                    |integer  |Sample size behind `yardsgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def_pass_n                   |integer  |Sample size behind `drivesgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def_pass_n                     |integer  |Sample size behind `EPAdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def_pass_n                   |integer  |Sample size behind `yardsdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def_pass_n                   |integer  |Sample size behind `playsdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_pass                      |double   |Plays run per game on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def_pass                       |double   |EPA per drive (total EPA divided by drives) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def_pass                        |double   |EPA per game (total EPA divided by games) on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def_pass                      |double   |Yards gained per game on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |drives_def_pass                         |integer  |Offensive drives on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def_pass                     |double   |Drives per game on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def_pass                     |double   |Yards gained per drive on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def_pass                     |double   |Plays run per drive on pass plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_pass_rank                 |double   |National rank of the team's plays run per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_def_pass_rank                      |double   |National rank of the team's total EPA summed over every play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAgame_def_pass_rank                   |double   |National rank of the team's EPA per game (total EPA divided by games) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAplay_def_pass_rank                   |double   |National rank of the team's EPA per play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAdrive_def_pass_rank                  |double   |National rank of the team's EPA per drive (total EPA divided by drives) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |early_down_EPA_def_pass_rank            |double   |National rank of the team's EPA per early-down play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |success_def_pass_rank                   |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yards_def_pass_rank                     |double   |National rank of the team's total yards gained (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsplay_def_pass_rank                 |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsgame_def_pass_rank                 |double   |National rank of the team's yards gained per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |drivesgame_def_pass_rank                |double   |National rank of the team's drives per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsdrive_def_pass_rank                |double   |National rank of the team's yards gained per drive on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |playsdrive_def_pass_rank                |double   |National rank of the team's plays run per drive on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |play_stuffed_def_pass_rank              |double   |National rank of the team's run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |red_zone_success_def_pass_rank          |double   |National rank of the team's success rate on red-zone plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_success_def_pass_rank        |double   |National rank of the team's success rate on third-down plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |late_down_success_def_pass_rank         |double   |National rank of the team's success rate on late-down plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_distance_def_pass_rank       |double   |National rank of the team's average yards to go on third down on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |havoc_def_pass_rank                     |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |explosive_def_pass_rank                 |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |passrate_def_pass_rank                  |double   |National rank of the team's share of plays that were pass plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |rushrate_def_pass_rank                  |double   |National rank of the team's share of plays that were rush plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |nonExplosiveEpaPerPlay_def_pass_rank    |double   |National rank of the team's EPA per play with explosive plays excluded on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |line_yards_def_pass_rank                |double   |National rank of the team's average line yards credited to the offensive line on rushes on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |opportunity_rate_def_pass_rank          |double   |National rank of the team's opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_margin_pass                        |double   |Margin in total EPA summed over every play on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAplay_margin_pass                     |double   |Margin in EPA per play on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAdrive_margin_pass                    |double   |Margin in EPA per drive (total EPA divided by drives) on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAgame_margin_pass                     |double   |Margin in EPA per game (total EPA divided by games) on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |success_margin_pass                     |double   |Margin in success rate -- the share of plays flagged as successful by EPA on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |yardsplay_margin_pass                   |double   |Margin in yards gained per play (an interception counts as 0 yards) on pass plays: the team's offensive value minus the value it allowed on defense. |
#'    |TEPA_margin_pass_rank                   |double   |Margin in total EPA summed over every play on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAplay_margin_pass_rank                |double   |Margin in EPA per play on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAdrive_margin_pass_rank               |double   |Margin in EPA per drive (total EPA divided by drives) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAgame_margin_pass_rank                |double   |Margin in EPA per game (total EPA divided by games) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |success_margin_pass_rank                |double   |Margin in success rate -- the share of plays flagged as successful by EPA on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |yardsplay_margin_pass_rank              |double   |Margin in yards gained per play (an interception counts as 0 yards) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |passrate_off_rush_n                     |integer  |Sample size behind `passrate_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |rushrate_off_rush_n                     |integer  |Sample size behind `rushrate_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |havoc_off_rush_n                        |integer  |Sample size behind `havoc_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |explosive_off_rush_n                    |integer  |Sample size behind `explosive_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |EPAplay_off_rush_n                      |integer  |Sample size behind `EPAplay_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |yardsplay_off_rush_n                    |integer  |Sample size behind `yardsplay_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |play_stuffed_off_rush_n                 |integer  |Sample size behind `play_stuffed_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
#'    |success_off_rush_n                      |integer  |Sample size behind `success_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
#'    |red_zone_success_off_rush_n             |integer  |Sample size behind `red_zone_success_off_rush`: the number of red-zone plays it is computed over on rush plays, with the team on offense. |
#'    |third_down_success_off_rush_n           |integer  |Sample size behind `third_down_success_off_rush`: the number of third-down plays it is computed over on rush plays, with the team on offense. |
#'    |third_down_distance_off_rush_n          |integer  |Sample size behind `third_down_distance_off_rush`: the number of third-down plays it is computed over on rush plays, with the team on offense. |
#'    |late_down_success_off_rush_n            |integer  |Sample size behind `late_down_success_off_rush`: the number of third- and fourth-down plays it is computed over on rush plays, with the team on offense. |
#'    |early_down_EPA_off_rush_n               |integer  |Sample size behind `early_down_EPA_off_rush`: the number of early-down plays it is computed over on rush plays, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off_rush_n       |integer  |Sample size behind `nonExplosiveEpaPerPlay_off_rush`: the number of non-explosive plays it is computed over on rush plays, with the team on offense. |
#'    |line_yards_off_rush_n                   |integer  |Sample size behind `line_yards_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
#'    |opportunity_rate_off_rush_n             |integer  |Sample size behind `opportunity_rate_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
#'    |plays_off_rush                          |integer  |Plays run on rush plays, with the team on offense. |
#'    |passrate_off_rush                       |double   |Share of plays that were pass plays on rush plays, with the team on offense. |
#'    |rushrate_off_rush                       |double   |Share of plays that were rush plays on rush plays, with the team on offense. |
#'    |havoc_off_rush                          |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag on rush plays, with the team on offense. |
#'    |explosive_off_rush                      |double   |Explosive-play rate -- the share of plays carrying the explosive flag on rush plays, with the team on offense. |
#'    |TEPA_off_rush                           |double   |Total EPA summed over every play on rush plays, with the team on offense. |
#'    |EPAplay_off_rush                        |double   |EPA per play on rush plays, with the team on offense. |
#'    |yards_off_rush                          |integer  |Total yards gained (an interception counts as 0 yards) on rush plays, with the team on offense. |
#'    |yardsplay_off_rush                      |double   |Yards gained per play (an interception counts as 0 yards) on rush plays, with the team on offense. |
#'    |play_stuffed_off_rush                   |double   |Run-stuff rate -- the share of rushes stopped for 0 or fewer yards on rush plays, with the team on offense. |
#'    |success_off_rush                        |double   |Success rate -- the share of plays flagged as successful by EPA on rush plays, with the team on offense. |
#'    |red_zone_success_off_rush               |double   |Success rate on red-zone plays on rush plays, with the team on offense. |
#'    |third_down_success_off_rush             |double   |Success rate on third-down plays on rush plays, with the team on offense. |
#'    |third_down_distance_off_rush            |double   |Average yards to go on third down on rush plays, with the team on offense. |
#'    |late_down_success_off_rush              |double   |Success rate on late-down plays on rush plays, with the team on offense. |
#'    |early_down_EPA_off_rush                 |double   |EPA per early-down play on rush plays, with the team on offense. |
#'    |nonExplosiveEpaPerPlay_off_rush         |double   |EPA per play with explosive plays excluded on rush plays, with the team on offense. |
#'    |line_yards_off_rush                     |double   |Average line yards credited to the offensive line on rushes on rush plays, with the team on offense. |
#'    |opportunity_rate_off_rush               |double   |Opportunity rate -- the share of rushes gaining 4 or more yards on rush plays, with the team on offense. |
#'    |playsgame_off_rush_n                    |integer  |Sample size behind `playsgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
#'    |EPAgame_off_rush_n                      |integer  |Sample size behind `EPAgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
#'    |yardsgame_off_rush_n                    |integer  |Sample size behind `yardsgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
#'    |drivesgame_off_rush_n                   |integer  |Sample size behind `drivesgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
#'    |EPAdrive_off_rush_n                     |integer  |Sample size behind `EPAdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
#'    |yardsdrive_off_rush_n                   |integer  |Sample size behind `yardsdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
#'    |playsdrive_off_rush_n                   |integer  |Sample size behind `playsdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
#'    |playsgame_off_rush                      |double   |Plays run per game on rush plays, with the team on offense. |
#'    |EPAdrive_off_rush                       |double   |EPA per drive (total EPA divided by drives) on rush plays, with the team on offense. |
#'    |EPAgame_off_rush                        |double   |EPA per game (total EPA divided by games) on rush plays, with the team on offense. |
#'    |yardsgame_off_rush                      |double   |Yards gained per game on rush plays, with the team on offense. |
#'    |drives_off_rush                         |integer  |Offensive drives on rush plays, with the team on offense. |
#'    |drivesgame_off_rush                     |double   |Drives per game on rush plays, with the team on offense. |
#'    |yardsdrive_off_rush                     |double   |Yards gained per drive on rush plays, with the team on offense. |
#'    |playsdrive_off_rush                     |double   |Plays run per drive on rush plays, with the team on offense. |
#'    |playsgame_off_rush_rank                 |double   |National rank of the team's plays run per game on rush plays with the team on offense, where 1 is best. |
#'    |TEPA_off_rush_rank                      |double   |National rank of the team's total EPA summed over every play on rush plays with the team on offense, where 1 is best. |
#'    |EPAgame_off_rush_rank                   |double   |National rank of the team's EPA per game (total EPA divided by games) on rush plays with the team on offense, where 1 is best. |
#'    |EPAplay_off_rush_rank                   |double   |National rank of the team's EPA per play on rush plays with the team on offense, where 1 is best. |
#'    |EPAdrive_off_rush_rank                  |double   |National rank of the team's EPA per drive (total EPA divided by drives) on rush plays with the team on offense, where 1 is best. |
#'    |early_down_EPA_off_rush_rank            |double   |National rank of the team's EPA per early-down play on rush plays with the team on offense, where 1 is best. |
#'    |success_off_rush_rank                   |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA on rush plays with the team on offense, where 1 is best. |
#'    |yards_off_rush_rank                     |double   |National rank of the team's total yards gained (an interception counts as 0 yards) on rush plays with the team on offense, where 1 is best. |
#'    |yardsplay_off_rush_rank                 |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) on rush plays with the team on offense, where 1 is best. |
#'    |yardsgame_off_rush_rank                 |double   |National rank of the team's yards gained per game on rush plays with the team on offense, where 1 is best. |
#'    |drivesgame_off_rush_rank                |double   |National rank of the team's drives per game on rush plays with the team on offense, where 1 is best. |
#'    |yardsdrive_off_rush_rank                |double   |National rank of the team's yards gained per drive on rush plays with the team on offense, where 1 is best. |
#'    |playsdrive_off_rush_rank                |double   |National rank of the team's plays run per drive on rush plays with the team on offense, where 1 is best. |
#'    |play_stuffed_off_rush_rank              |double   |National rank of the team's run-stuff rate -- the share of rushes stopped for 0 or fewer yards on rush plays with the team on offense, where 1 is best. |
#'    |red_zone_success_off_rush_rank          |double   |National rank of the team's success rate on red-zone plays on rush plays with the team on offense, where 1 is best. |
#'    |third_down_success_off_rush_rank        |double   |National rank of the team's success rate on third-down plays on rush plays with the team on offense, where 1 is best. |
#'    |late_down_success_off_rush_rank         |double   |National rank of the team's success rate on late-down plays on rush plays with the team on offense, where 1 is best. |
#'    |third_down_distance_off_rush_rank       |double   |National rank of the team's average yards to go on third down on rush plays with the team on offense, where 1 is best. |
#'    |havoc_off_rush_rank                     |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag on rush plays with the team on offense, where 1 is best. |
#'    |explosive_off_rush_rank                 |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag on rush plays with the team on offense, where 1 is best. |
#'    |passrate_off_rush_rank                  |double   |National rank of the team's share of plays that were pass plays on rush plays with the team on offense, where 1 is best. |
#'    |rushrate_off_rush_rank                  |double   |National rank of the team's share of plays that were rush plays on rush plays with the team on offense, where 1 is best. |
#'    |nonExplosiveEpaPerPlay_off_rush_rank    |double   |National rank of the team's EPA per play with explosive plays excluded on rush plays with the team on offense, where 1 is best. |
#'    |line_yards_off_rush_rank                |double   |National rank of the team's average line yards credited to the offensive line on rushes on rush plays with the team on offense, where 1 is best. |
#'    |opportunity_rate_off_rush_rank          |double   |National rank of the team's opportunity rate -- the share of rushes gaining 4 or more yards on rush plays with the team on offense, where 1 is best. |
#'    |passrate_def_rush_n                     |integer  |Sample size behind `passrate_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def_rush_n                     |integer  |Sample size behind `rushrate_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def_rush_n                        |integer  |Sample size behind `havoc_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def_rush_n                    |integer  |Sample size behind `explosive_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def_rush_n                      |integer  |Sample size behind `EPAplay_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def_rush_n                    |integer  |Sample size behind `yardsplay_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def_rush_n                 |integer  |Sample size behind `play_stuffed_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |success_def_rush_n                      |integer  |Sample size behind `success_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def_rush_n             |integer  |Sample size behind `red_zone_success_def_rush`: the number of red-zone plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def_rush_n           |integer  |Sample size behind `third_down_success_def_rush`: the number of third-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def_rush_n          |integer  |Sample size behind `third_down_distance_def_rush`: the number of third-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def_rush_n            |integer  |Sample size behind `late_down_success_def_rush`: the number of third- and fourth-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def_rush_n               |integer  |Sample size behind `early_down_EPA_def_rush`: the number of early-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def_rush_n       |integer  |Sample size behind `nonExplosiveEpaPerPlay_def_rush`: the number of non-explosive plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def_rush_n                   |integer  |Sample size behind `line_yards_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |opportunity_rate_def_rush_n             |integer  |Sample size behind `opportunity_rate_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |plays_def_rush                          |integer  |Plays run on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |passrate_def_rush                       |double   |Share of plays that were pass plays on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |rushrate_def_rush                       |double   |Share of plays that were rush plays on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_def_rush                          |double   |Havoc rate -- the share of plays carrying the defensive-disruption flag on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |explosive_def_rush                      |double   |Explosive-play rate -- the share of plays carrying the explosive flag on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |TEPA_def_rush                           |double   |Total EPA summed over every play on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAplay_def_rush                        |double   |EPA per play on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yards_def_rush                          |integer  |Total yards gained (an interception counts as 0 yards) on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsplay_def_rush                      |double   |Yards gained per play (an interception counts as 0 yards) on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |play_stuffed_def_rush                   |double   |Run-stuff rate -- the share of rushes stopped for 0 or fewer yards on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |success_def_rush                        |double   |Success rate -- the share of plays flagged as successful by EPA on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |red_zone_success_def_rush               |double   |Success rate on red-zone plays on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_success_def_rush             |double   |Success rate on third-down plays on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |third_down_distance_def_rush            |double   |Average yards to go on third down on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |late_down_success_def_rush              |double   |Success rate on late-down plays on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |early_down_EPA_def_rush                 |double   |EPA per early-down play on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |nonExplosiveEpaPerPlay_def_rush         |double   |EPA per play with explosive plays excluded on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |line_yards_def_rush                     |double   |Average line yards credited to the offensive line on rushes on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |opportunity_rate_def_rush               |double   |Opportunity rate -- the share of rushes gaining 4 or more yards on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_rush_n                    |integer  |Sample size behind `playsgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def_rush_n                      |integer  |Sample size behind `EPAgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def_rush_n                    |integer  |Sample size behind `yardsgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def_rush_n                   |integer  |Sample size behind `drivesgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def_rush_n                     |integer  |Sample size behind `EPAdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def_rush_n                   |integer  |Sample size behind `yardsdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def_rush_n                   |integer  |Sample size behind `playsdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_rush                      |double   |Plays run per game on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAdrive_def_rush                       |double   |EPA per drive (total EPA divided by drives) on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |EPAgame_def_rush                        |double   |EPA per game (total EPA divided by games) on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsgame_def_rush                      |double   |Yards gained per game on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |drives_def_rush                         |integer  |Offensive drives on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |drivesgame_def_rush                     |double   |Drives per game on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |yardsdrive_def_rush                     |double   |Yards gained per drive on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsdrive_def_rush                     |double   |Plays run per drive on rush plays, with the team on defense (i.e. allowed to opponents). |
#'    |playsgame_def_rush_rank                 |double   |National rank of the team's plays run per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_def_rush_rank                      |double   |National rank of the team's total EPA summed over every play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAgame_def_rush_rank                   |double   |National rank of the team's EPA per game (total EPA divided by games) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAplay_def_rush_rank                   |double   |National rank of the team's EPA per play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |EPAdrive_def_rush_rank                  |double   |National rank of the team's EPA per drive (total EPA divided by drives) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |early_down_EPA_def_rush_rank            |double   |National rank of the team's EPA per early-down play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |success_def_rush_rank                   |double   |National rank of the team's success rate -- the share of plays flagged as successful by EPA on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yards_def_rush_rank                     |double   |National rank of the team's total yards gained (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsplay_def_rush_rank                 |double   |National rank of the team's yards gained per play (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsgame_def_rush_rank                 |double   |National rank of the team's yards gained per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |drivesgame_def_rush_rank                |double   |National rank of the team's drives per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |yardsdrive_def_rush_rank                |double   |National rank of the team's yards gained per drive on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |playsdrive_def_rush_rank                |double   |National rank of the team's plays run per drive on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |play_stuffed_def_rush_rank              |double   |National rank of the team's run-stuff rate -- the share of rushes stopped for 0 or fewer yards on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |red_zone_success_def_rush_rank          |double   |National rank of the team's success rate on red-zone plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_success_def_rush_rank        |double   |National rank of the team's success rate on third-down plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |late_down_success_def_rush_rank         |double   |National rank of the team's success rate on late-down plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |third_down_distance_def_rush_rank       |double   |National rank of the team's average yards to go on third down on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |havoc_def_rush_rank                     |double   |National rank of the team's havoc rate -- the share of plays carrying the defensive-disruption flag on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |explosive_def_rush_rank                 |double   |National rank of the team's explosive-play rate -- the share of plays carrying the explosive flag on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |passrate_def_rush_rank                  |double   |National rank of the team's share of plays that were pass plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |rushrate_def_rush_rank                  |double   |National rank of the team's share of plays that were rush plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |nonExplosiveEpaPerPlay_def_rush_rank    |double   |National rank of the team's EPA per play with explosive plays excluded on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |line_yards_def_rush_rank                |double   |National rank of the team's average line yards credited to the offensive line on rushes on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |opportunity_rate_def_rush_rank          |double   |National rank of the team's opportunity rate -- the share of rushes gaining 4 or more yards on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
#'    |TEPA_margin_rush                        |double   |Margin in total EPA summed over every play on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAplay_margin_rush                     |double   |Margin in EPA per play on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAdrive_margin_rush                    |double   |Margin in EPA per drive (total EPA divided by drives) on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |EPAgame_margin_rush                     |double   |Margin in EPA per game (total EPA divided by games) on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |success_margin_rush                     |double   |Margin in success rate -- the share of plays flagged as successful by EPA on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |yardsplay_margin_rush                   |double   |Margin in yards gained per play (an interception counts as 0 yards) on rush plays: the team's offensive value minus the value it allowed on defense. |
#'    |TEPA_margin_rush_rank                   |double   |Margin in total EPA summed over every play on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAplay_margin_rush_rank                |double   |Margin in EPA per play on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAdrive_margin_rush_rank               |double   |Margin in EPA per drive (total EPA divided by drives) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |EPAgame_margin_rush_rank                |double   |Margin in EPA per game (total EPA divided by games) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |success_margin_rush_rank                |double   |Margin in success rate -- the share of plays flagged as successful by EPA on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |yardsplay_margin_rush_rank              |double   |Margin in yards gained per play (an interception counts as 0 yards) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |havoc_EPAgame_off                       |double   |EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps, with the team on offense. |
#'    |havoc_EPAgame_def                       |double   |EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps, with the team on defense (i.e. allowed to opponents). |
#'    |havoc_EPAgame_margin                    |double   |Margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps: the team's offensive value minus the value it allowed on defense. |
#'    |expected_turnovers_off                  |double   |Expected giveaways per game: half of every scrimmage fumble, plus interceptions at the season's national share of passes defensed (INT + PBU) that were intercepted, counted on the team's own plays. Breakups come from ESPN's game box passesDefended (breakups only, so passes defensed = INT + PD) in seasons where it covers at least 95% of team-games (2024 on), and from the play text otherwise. Lower is better. |
#'    |expected_turnovers_def                  |double   |Expected takeaways per game: half of every scrimmage fumble, plus interceptions at the season's national share of passes defensed (INT + PBU) that were intercepted, counted on opponents' plays against the team's defense. Breakups come from ESPN's game box passesDefended (breakups only, so passes defensed = INT + PD) in seasons where it covers at least 95% of team-games (2024 on), and from the play text otherwise. Higher is better. |
#'    |expected_turnover_margin                |double   |Expected turnover margin per game: `expected_turnovers_def` minus `expected_turnovers_off` (expected takeaways minus expected giveaways). Higher is better. Spelled singular, like `turnover_margin`. |
#'    |havoc_EPAgame_off_rank                  |double   |National rank of the team's EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on offense, 1 is best. |
#'    |havoc_EPAgame_def_rank                  |double   |National rank of the team's EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on defense (i.e. allowed to opponents), 1 is best. |
#'    |havoc_EPAgame_margin_rank               |double   |Margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
#'    |expected_turnovers_off_rank             |double   |National rank of `expected_turnovers_off`, where 1 is best (fewest expected giveaways per game). |
#'    |expected_turnovers_def_rank             |double   |National rank of `expected_turnovers_def`, where 1 is best (most expected takeaways per game). |
#'    |expected_turnover_margin_rank           |double   |National rank of `expected_turnover_margin`, 1 = largest margin. |
#'    |turnover_luck_off                       |double   |Offensive turnover luck in points per game: 5 points for every giveaway fewer than expected: 5 x (`expected_turnovers_off` minus `turnovers_off`). Positive = lucky. |
#'    |turnover_luck_def                       |double   |Defensive turnover luck in points per game: 5 points for every takeaway more than expected: 5 x (`turnovers_def` minus `expected_turnovers_def`). Positive = lucky. |
#'    |turnover_luck                           |double   |Turnover luck in points per game: 5 x (`turnover_margin` minus `expected_turnover_margin`), the part of the turnover margin the team's fumble and pass-defensed volume did not earn; `turnover_luck_off` plus `turnover_luck_def`. Positive = lucky. |
#'    |turnover_luck_off_rank                  |double   |National rank of `turnover_luck_off`, 1 = luckiest (largest). |
#'    |turnover_luck_def_rank                  |double   |National rank of `turnover_luck_def`, 1 = luckiest (largest). |
#'    |turnover_luck_rank                      |double   |National rank of `turnover_luck`, 1 = luckiest (largest). |
#'    |fumbles_off                             |integer  |The team's own fumbles and muffs over every play of the team's games, special teams included, less plays a penalty wiped out. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
#'    |luck_fumble_rec_pct_off                 |double   |Share (0 to 1) of the team's own fumbles it kept: 1 minus fumbles lost / `fumbles_off`. NA with no fumbles. Higher is luckier. |
#'    |luck_fumble_rec_pct_off_n               |integer  |Sample size behind `luck_fumble_rec_pct_off`: the team's own fumbles, equal to `fumbles_off`. |
#'    |fumbles_forced_def                      |integer  |The opponents' fumbles and muffs over every play of the team's games, special teams included, less plays a penalty wiped out. Counts every opponent fumble, forced or not. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
#'    |luck_fumble_rec_pct_def                 |double   |Share (0 to 1) of the opponents' fumbles they lost to the team: opponents' fumbles lost / `fumbles_forced_def`. NA with no opponent fumbles. Higher is luckier. |
#'    |luck_fumble_rec_pct_def_n               |integer  |Sample size behind `luck_fumble_rec_pct_def`: the opponents' fumbles, equal to `fumbles_forced_def`. |
#'    |opp_fg_att_def                          |integer  |Opponents' field-goal attempts against the team, less attempts a penalty nullified. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
#'    |luck_opp_fg_pct_def                     |double   |Opponents' field-goal percentage against the team, as a share (0 to 1): makes / `opp_fg_att_def`. NA with no attempts. Lower is luckier. |
#'    |luck_opp_fg_pct_def_n                   |integer  |Sample size behind `luck_opp_fg_pct_def`: the opponents' field-goal attempts, equal to `opp_fg_att_def`. |
#'    |luck_fumble_rec_pct_off_rank            |double   |National rank of `luck_fumble_rec_pct_off`, 1 = luckiest (kept the largest share of its own fumbles). |
#'    |luck_fumble_rec_pct_def_rank            |double   |National rank of `luck_fumble_rec_pct_def`, 1 = luckiest (took the largest share of the opponents' fumbles). |
#'    |luck_opp_fg_pct_def_rank                |double   |National rank of `luck_opp_fg_pct_def`, 1 = luckiest (opponents made the smallest share of their field goals). |
#'    |fbs_class                               |character|Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership (Notre Dame is classified with the power group). NA for teams outside FBS. |
#'    |valid_games                             |integer  |Number of the team's games that produced both an offensive and a defensive adjusted-EPA value; teams below two valid games are dropped from the adjusted ratings. |
#'    |adj_off_epa                             |double   |Offensive opponent-adjusted EPA per play from the ridge (RAPM-style) regression on offense/defense team indicators plus home field -- cfbfastR's adjust_epa adjustment, fit in-sample across the season, so the value is descriptive of that window rather than predictive. |
#'    |adj_def_epa                             |double   |Defensive opponent-adjusted EPA per play from the ridge (RAPM-style) regression on offense/defense team indicators plus home field -- cfbfastR's adjust_epa adjustment, fit in-sample across the season, so the value is descriptive of that window rather than predictive. Lower is better -- it is EPA allowed. |
#'    |off_strength_faced                      |double   |Average strength of the opposing offenses the team's defense faced: the mean over its games of each opponent's ridge-fitted offensive EPA per play. Higher means a tougher slate. NA when the team has fewer than two valid games. |
#'    |def_strength_faced                      |double   |Average strength of the opposing defenses the team's offense faced: the mean over its games of the EPA per play each opponent's defense is fitted to allow. Lower means a tougher slate. NA when the team has fewer than two valid games. |
#'    |net_adj_epa                             |double   |Net opponent-adjusted EPA per play: adj_off_epa minus adj_def_epa. Higher is better. |
#'    |adj_off_epa_rank                        |double   |National rank of the team's adj_off_epa, where 1 is best. |
#'    |adj_def_epa_rank                        |double   |National rank of the team's adj_def_epa, where 1 is best (fewest EPA allowed). |
#'    |net_adj_epa_rank                        |double   |National rank of the team's net_adj_epa, 1 = largest net adjusted EPA. |
#'    |off_strength_faced_rank                 |double   |National rank of `off_strength_faced`, where 1 = toughest slate (the strongest opposing offenses). Ties share the best place (1, 2, 2, 4). |
#'    |def_strength_faced_rank                 |double   |National rank of `def_strength_faced`, where 1 = toughest slate (the strongest opposing defenses, i.e. the lowest `def_strength_faced`). Ties share the best place (1, 2, 2, 4). |
#'    |playsgame_off_conf_pct                  |double   |Percentile (0-100) of plays run per game with the team on offense among teams in the same conference, higher is better. |
#'    |TEPA_off_conf_pct                       |double   |Percentile (0-100) of total EPA summed over every play with the team on offense among teams in the same conference, higher is better. |
#'    |EPAgame_off_conf_pct                    |double   |Percentile (0-100) of EPA per game (total EPA divided by games) with the team on offense among teams in the same conference, higher is better. |
#'    |EPAplay_off_conf_pct                    |double   |Percentile (0-100) of EPA per play with the team on offense among teams in the same conference, higher is better. |
#'    |EPAdrive_off_conf_pct                   |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) with the team on offense among teams in the same conference, higher is better. |
#'    |early_down_EPA_off_conf_pct             |double   |Percentile (0-100) of EPA per early-down play with the team on offense among teams in the same conference, higher is better. |
#'    |success_off_conf_pct                    |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA with the team on offense among teams in the same conference, higher is better. |
#'    |yards_off_conf_pct                      |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) with the team on offense among teams in the same conference, higher is better. |
#'    |yardsplay_off_conf_pct                  |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) with the team on offense among teams in the same conference, higher is better. |
#'    |yardsgame_off_conf_pct                  |double   |Percentile (0-100) of yards gained per game with the team on offense among teams in the same conference, higher is better. |
#'    |drivesgame_off_conf_pct                 |double   |Percentile (0-100) of drives per game with the team on offense among teams in the same conference, higher is better. |
#'    |yardsdrive_off_conf_pct                 |double   |Percentile (0-100) of yards gained per drive with the team on offense among teams in the same conference, higher is better. |
#'    |playsdrive_off_conf_pct                 |double   |Percentile (0-100) of plays run per drive with the team on offense among teams in the same conference, higher is better. |
#'    |play_stuffed_off_conf_pct               |double   |Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards with the team on offense among teams in the same conference, higher is better. |
#'    |red_zone_success_off_conf_pct           |double   |Percentile (0-100) of success rate on red-zone plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_success_off_conf_pct         |double   |Percentile (0-100) of success rate on third-down plays with the team on offense among teams in the same conference, higher is better. |
#'    |late_down_success_off_conf_pct          |double   |Percentile (0-100) of success rate on late-down plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_distance_off_conf_pct        |double   |Percentile (0-100) of average yards to go on third down with the team on offense among teams in the same conference, higher is better. |
#'    |havoc_off_conf_pct                      |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag with the team on offense among teams in the same conference, higher is better. |
#'    |turnovers_off_conf_pct                  |double   |Percentile (0-100) of `turnovers_off` among teams in the same conference, higher is better. |
#'    |explosive_off_conf_pct                  |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag with the team on offense among teams in the same conference, higher is better. |
#'    |passrate_off_conf_pct                   |double   |Percentile (0-100) of share of plays that were pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |rushrate_off_conf_pct                   |double   |Percentile (0-100) of share of plays that were rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |nonExplosiveEpaPerPlay_off_conf_pct     |double   |Percentile (0-100) of EPA per play with explosive plays excluded with the team on offense among teams in the same conference, higher is better. |
#'    |line_yards_off_conf_pct                 |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes with the team on offense among teams in the same conference, higher is better. |
#'    |opportunity_rate_off_conf_pct           |double   |Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards with the team on offense among teams in the same conference, higher is better. |
#'    |playsgame_def_conf_pct                  |double   |Percentile (0-100) of plays run per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_def_conf_pct                       |double   |Percentile (0-100) of total EPA summed over every play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAgame_def_conf_pct                    |double   |Percentile (0-100) of EPA per game (total EPA divided by games) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAplay_def_conf_pct                    |double   |Percentile (0-100) of EPA per play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAdrive_def_conf_pct                   |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |early_down_EPA_def_conf_pct             |double   |Percentile (0-100) of EPA per early-down play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |success_def_conf_pct                    |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yards_def_conf_pct                      |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsplay_def_conf_pct                  |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsgame_def_conf_pct                  |double   |Percentile (0-100) of yards gained per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |drivesgame_def_conf_pct                 |double   |Percentile (0-100) of drives per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsdrive_def_conf_pct                 |double   |Percentile (0-100) of yards gained per drive with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |playsdrive_def_conf_pct                 |double   |Percentile (0-100) of plays run per drive with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |play_stuffed_def_conf_pct               |double   |Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |red_zone_success_def_conf_pct           |double   |Percentile (0-100) of success rate on red-zone plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_success_def_conf_pct         |double   |Percentile (0-100) of success rate on third-down plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |late_down_success_def_conf_pct          |double   |Percentile (0-100) of success rate on late-down plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_distance_def_conf_pct        |double   |Percentile (0-100) of average yards to go on third down with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |havoc_def_conf_pct                      |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |turnovers_def_conf_pct                  |double   |Percentile (0-100) of `turnovers_def` among teams in the same conference, higher is better. |
#'    |explosive_def_conf_pct                  |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |passrate_def_conf_pct                   |double   |Percentile (0-100) of share of plays that were pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |rushrate_def_conf_pct                   |double   |Percentile (0-100) of share of plays that were rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |nonExplosiveEpaPerPlay_def_conf_pct     |double   |Percentile (0-100) of EPA per play with explosive plays excluded with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |line_yards_def_conf_pct                 |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |opportunity_rate_def_conf_pct           |double   |Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_margin_conf_pct                    |double   |Percentile (0-100) of the margin in total EPA summed over every play (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAplay_margin_conf_pct                 |double   |Percentile (0-100) of the margin in EPA per play (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAdrive_margin_conf_pct                |double   |Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAgame_margin_conf_pct                 |double   |Percentile (0-100) of the margin in EPA per game (total EPA divided by games) (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |success_margin_conf_pct                 |double   |Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |yardsplay_margin_conf_pct               |double   |Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |explosive_margin_conf_pct               |double   |Percentile (0-100) of the margin in explosive-play rate: the share of plays carrying the explosive flag (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |turnover_margin_conf_pct                |double   |Percentile (0-100) of `turnover_margin` among teams in the same conference, higher is better. |
#'    |havoc_margin_conf_pct                   |double   |Percentile (0-100) of `havoc_margin` (the rate the defense created minus the rate the offense allowed) among teams in the same conference, higher is better. |
#'    |available_yards_pct_off_conf_pct        |double   |Percentile (0-100) of `available_yards_pct_off` among teams in the same conference, higher is better. |
#'    |pts_per_opp_off_conf_pct                |double   |Percentile (0-100) of `pts_per_opp_off` among teams in the same conference, higher is better. |
#'    |pts_per_drive_off_conf_pct              |double   |Percentile (0-100) of `pts_per_drive_off` among teams in the same conference, higher is better. |
#'    |start_position_off_conf_pct             |double   |Percentile (0-100) of average drive start position, measured in yards from the opponent goal line with the team on offense among teams in the same conference, higher is better. |
#'    |drive_start_ep_off_conf_pct             |double   |Percentile (0-100) of average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on offense among teams in the same conference, higher is better. |
#'    |available_yards_pct_def_conf_pct        |double   |Percentile (0-100) of `available_yards_pct_def` among teams in the same conference, higher is better. |
#'    |pts_per_opp_def_conf_pct                |double   |Percentile (0-100) of `pts_per_opp_def` among teams in the same conference, higher is better. |
#'    |pts_per_drive_def_conf_pct              |double   |Percentile (0-100) of `pts_per_drive_def` among teams in the same conference, higher is better. |
#'    |start_position_def_conf_pct             |double   |Percentile (0-100) of average drive start position, measured in yards from the opponent goal line with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |drive_start_ep_def_conf_pct             |double   |Percentile (0-100) of average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |total_available_yards_margin_conf_pct   |double   |Percentile (0-100) of `total_available_yards_margin` among teams in the same conference, higher is better. |
#'    |total_gained_yards_margin_conf_pct      |double   |Percentile (0-100) of `total_gained_yards_margin` among teams in the same conference, higher is better. |
#'    |available_yards_pct_margin_conf_pct     |double   |Percentile (0-100) of `available_yards_pct_margin` among teams in the same conference, higher is better. |
#'    |pts_per_opp_margin_conf_pct             |double   |Percentile (0-100) of `pts_per_opp_margin` among teams in the same conference, higher is better. |
#'    |pts_per_drive_margin_conf_pct           |double   |Percentile (0-100) of `pts_per_drive_margin` among teams in the same conference, higher is better. |
#'    |drive_start_ep_margin_conf_pct          |double   |Percentile (0-100) of the margin in average expected points (EP) at the first snap of a drive, over the drives the side owned (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |start_position_margin_conf_pct          |double   |Percentile (0-100) of `start_position_margin` (own average start minus the opponents', in yards from each team's own goal line) among teams in the same conference, higher is better. |
#'    |playsgame_off_pass_conf_pct             |double   |Percentile (0-100) of plays run per game on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |TEPA_off_pass_conf_pct                  |double   |Percentile (0-100) of total EPA summed over every play on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAgame_off_pass_conf_pct               |double   |Percentile (0-100) of EPA per game (total EPA divided by games) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAplay_off_pass_conf_pct               |double   |Percentile (0-100) of EPA per play on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAdrive_off_pass_conf_pct              |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |early_down_EPA_off_pass_conf_pct        |double   |Percentile (0-100) of EPA per early-down play on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |success_off_pass_conf_pct               |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |yards_off_pass_conf_pct                 |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsplay_off_pass_conf_pct             |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsgame_off_pass_conf_pct             |double   |Percentile (0-100) of yards gained per game on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |drivesgame_off_pass_conf_pct            |double   |Percentile (0-100) of drives per game on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsdrive_off_pass_conf_pct            |double   |Percentile (0-100) of yards gained per drive on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |playsdrive_off_pass_conf_pct            |double   |Percentile (0-100) of plays run per drive on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |play_stuffed_off_pass_conf_pct          |double   |Percentile (0-100) of run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |red_zone_success_off_pass_conf_pct      |double   |Percentile (0-100) of success rate on red-zone plays on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_success_off_pass_conf_pct    |double   |Percentile (0-100) of success rate on third-down plays on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |late_down_success_off_pass_conf_pct     |double   |Percentile (0-100) of success rate on late-down plays on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_distance_off_pass_conf_pct   |double   |Percentile (0-100) of average yards to go on third down on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |havoc_off_pass_conf_pct                 |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |explosive_off_pass_conf_pct             |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |passrate_off_pass_conf_pct              |double   |Percentile (0-100) of share of plays that were pass plays on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
#'    |rushrate_off_pass_conf_pct              |double   |Percentile (0-100) of share of plays that were rush plays on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
#'    |nonExplosiveEpaPerPlay_off_pass_conf_pct|double   |Percentile (0-100) of EPA per play with explosive plays excluded on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |line_yards_off_pass_conf_pct            |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
#'    |opportunity_rate_off_pass_conf_pct      |double   |Percentile (0-100) of opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on offense among teams in the same conference, higher is better. |
#'    |playsgame_def_pass_conf_pct             |double   |Percentile (0-100) of plays run per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_def_pass_conf_pct                  |double   |Percentile (0-100) of total EPA summed over every play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAgame_def_pass_conf_pct               |double   |Percentile (0-100) of EPA per game (total EPA divided by games) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAplay_def_pass_conf_pct               |double   |Percentile (0-100) of EPA per play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAdrive_def_pass_conf_pct              |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |early_down_EPA_def_pass_conf_pct        |double   |Percentile (0-100) of EPA per early-down play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |success_def_pass_conf_pct               |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yards_def_pass_conf_pct                 |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsplay_def_pass_conf_pct             |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsgame_def_pass_conf_pct             |double   |Percentile (0-100) of yards gained per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |drivesgame_def_pass_conf_pct            |double   |Percentile (0-100) of drives per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsdrive_def_pass_conf_pct            |double   |Percentile (0-100) of yards gained per drive on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |playsdrive_def_pass_conf_pct            |double   |Percentile (0-100) of plays run per drive on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |play_stuffed_def_pass_conf_pct          |double   |Percentile (0-100) of run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |red_zone_success_def_pass_conf_pct      |double   |Percentile (0-100) of success rate on red-zone plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_success_def_pass_conf_pct    |double   |Percentile (0-100) of success rate on third-down plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |late_down_success_def_pass_conf_pct     |double   |Percentile (0-100) of success rate on late-down plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_distance_def_pass_conf_pct   |double   |Percentile (0-100) of average yards to go on third down on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |havoc_def_pass_conf_pct                 |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |explosive_def_pass_conf_pct             |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |passrate_def_pass_conf_pct              |double   |Percentile (0-100) of share of plays that were pass plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
#'    |rushrate_def_pass_conf_pct              |double   |Percentile (0-100) of share of plays that were rush plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
#'    |nonExplosiveEpaPerPlay_def_pass_conf_pct|double   |Percentile (0-100) of EPA per play with explosive plays excluded on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |line_yards_def_pass_conf_pct            |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
#'    |opportunity_rate_def_pass_conf_pct      |double   |Percentile (0-100) of opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_margin_pass_conf_pct               |double   |Percentile (0-100) of the margin in total EPA summed over every play on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAplay_margin_pass_conf_pct            |double   |Percentile (0-100) of the margin in EPA per play on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAdrive_margin_pass_conf_pct           |double   |Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAgame_margin_pass_conf_pct            |double   |Percentile (0-100) of the margin in EPA per game (total EPA divided by games) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |success_margin_pass_conf_pct            |double   |Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |yardsplay_margin_pass_conf_pct          |double   |Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |playsgame_off_rush_conf_pct             |double   |Percentile (0-100) of plays run per game on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |TEPA_off_rush_conf_pct                  |double   |Percentile (0-100) of total EPA summed over every play on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAgame_off_rush_conf_pct               |double   |Percentile (0-100) of EPA per game (total EPA divided by games) on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAplay_off_rush_conf_pct               |double   |Percentile (0-100) of EPA per play on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |EPAdrive_off_rush_conf_pct              |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |early_down_EPA_off_rush_conf_pct        |double   |Percentile (0-100) of EPA per early-down play on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |success_off_rush_conf_pct               |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |yards_off_rush_conf_pct                 |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsplay_off_rush_conf_pct             |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsgame_off_rush_conf_pct             |double   |Percentile (0-100) of yards gained per game on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |drivesgame_off_rush_conf_pct            |double   |Percentile (0-100) of drives per game on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |yardsdrive_off_rush_conf_pct            |double   |Percentile (0-100) of yards gained per drive on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |playsdrive_off_rush_conf_pct            |double   |Percentile (0-100) of plays run per drive on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |play_stuffed_off_rush_conf_pct          |double   |Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |red_zone_success_off_rush_conf_pct      |double   |Percentile (0-100) of success rate on red-zone plays on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_success_off_rush_conf_pct    |double   |Percentile (0-100) of success rate on third-down plays on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |late_down_success_off_rush_conf_pct     |double   |Percentile (0-100) of success rate on late-down plays on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |third_down_distance_off_rush_conf_pct   |double   |Percentile (0-100) of average yards to go on third down on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |havoc_off_rush_conf_pct                 |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |explosive_off_rush_conf_pct             |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |passrate_off_rush_conf_pct              |double   |Percentile (0-100) of share of plays that were pass plays on rush plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
#'    |rushrate_off_rush_conf_pct              |double   |Percentile (0-100) of share of plays that were rush plays on rush plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
#'    |nonExplosiveEpaPerPlay_off_rush_conf_pct|double   |Percentile (0-100) of EPA per play with explosive plays excluded on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |line_yards_off_rush_conf_pct            |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |opportunity_rate_off_rush_conf_pct      |double   |Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards on rush plays with the team on offense among teams in the same conference, higher is better. |
#'    |playsgame_def_rush_conf_pct             |double   |Percentile (0-100) of plays run per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_def_rush_conf_pct                  |double   |Percentile (0-100) of total EPA summed over every play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAgame_def_rush_conf_pct               |double   |Percentile (0-100) of EPA per game (total EPA divided by games) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAplay_def_rush_conf_pct               |double   |Percentile (0-100) of EPA per play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |EPAdrive_def_rush_conf_pct              |double   |Percentile (0-100) of EPA per drive (total EPA divided by drives) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |early_down_EPA_def_rush_conf_pct        |double   |Percentile (0-100) of EPA per early-down play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |success_def_rush_conf_pct               |double   |Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yards_def_rush_conf_pct                 |double   |Percentile (0-100) of total yards gained (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsplay_def_rush_conf_pct             |double   |Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsgame_def_rush_conf_pct             |double   |Percentile (0-100) of yards gained per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |drivesgame_def_rush_conf_pct            |double   |Percentile (0-100) of drives per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |yardsdrive_def_rush_conf_pct            |double   |Percentile (0-100) of yards gained per drive on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |playsdrive_def_rush_conf_pct            |double   |Percentile (0-100) of plays run per drive on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |play_stuffed_def_rush_conf_pct          |double   |Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |red_zone_success_def_rush_conf_pct      |double   |Percentile (0-100) of success rate on red-zone plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_success_def_rush_conf_pct    |double   |Percentile (0-100) of success rate on third-down plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |late_down_success_def_rush_conf_pct     |double   |Percentile (0-100) of success rate on late-down plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |third_down_distance_def_rush_conf_pct   |double   |Percentile (0-100) of average yards to go on third down on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |havoc_def_rush_conf_pct                 |double   |Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |explosive_def_rush_conf_pct             |double   |Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |passrate_def_rush_conf_pct              |double   |Percentile (0-100) of share of plays that were pass plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
#'    |rushrate_def_rush_conf_pct              |double   |Percentile (0-100) of share of plays that were rush plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
#'    |nonExplosiveEpaPerPlay_def_rush_conf_pct|double   |Percentile (0-100) of EPA per play with explosive plays excluded on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |line_yards_def_rush_conf_pct            |double   |Percentile (0-100) of average line yards credited to the offensive line on rushes on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |opportunity_rate_def_rush_conf_pct      |double   |Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |TEPA_margin_rush_conf_pct               |double   |Percentile (0-100) of the margin in total EPA summed over every play on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAplay_margin_rush_conf_pct            |double   |Percentile (0-100) of the margin in EPA per play on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAdrive_margin_rush_conf_pct           |double   |Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |EPAgame_margin_rush_conf_pct            |double   |Percentile (0-100) of the margin in EPA per game (total EPA divided by games) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |success_margin_rush_conf_pct            |double   |Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |yardsplay_margin_rush_conf_pct          |double   |Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |havoc_EPAgame_off_conf_pct              |double   |Percentile (0-100) of EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on offense among teams in the same conference, higher is better. |
#'    |havoc_EPAgame_def_conf_pct              |double   |Percentile (0-100) of EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
#'    |havoc_EPAgame_margin_conf_pct           |double   |Percentile (0-100) of the margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps (offense minus defense allowed) among teams in the same conference, higher is better. |
#'    |expected_turnovers_off_conf_pct         |double   |Percentile (0-100) of `expected_turnovers_off` among teams in the same conference, higher is better. |
#'    |expected_turnovers_def_conf_pct         |double   |Percentile (0-100) of `expected_turnovers_def` among teams in the same conference, higher is better. |
#'    |expected_turnover_margin_conf_pct       |double   |Percentile (0-100) of `expected_turnover_margin` among teams in the same conference, higher is better. |
#'    |turnover_luck_off_conf_pct              |double   |Percentile (0-100) of `turnover_luck_off` among teams in the same conference, higher is better. |
#'    |turnover_luck_def_conf_pct              |double   |Percentile (0-100) of `turnover_luck_def` among teams in the same conference, higher is better. |
#'    |turnover_luck_conf_pct                  |double   |Percentile (0-100) of `turnover_luck` among teams in the same conference, higher is better. |
#'    |luck_fumble_rec_pct_off_conf_pct        |double   |Percentile (0-100) of `luck_fumble_rec_pct_off` among teams in the same conference, higher is better. |
#'    |luck_fumble_rec_pct_def_conf_pct        |double   |Percentile (0-100) of `luck_fumble_rec_pct_def` among teams in the same conference, higher is better. |
#'    |luck_opp_fg_pct_def_conf_pct            |double   |Percentile (0-100) of `luck_opp_fg_pct_def` among teams in the same conference, higher is better. |
#'    |adj_off_epa_conf_pct                    |double   |Percentile (0-100) of `adj_off_epa` among teams in the same conference, higher is better. |
#'    |adj_def_epa_conf_pct                    |double   |Percentile (0-100) of `adj_def_epa` among teams in the same conference, higher is better. |
#'    |net_adj_epa_conf_pct                    |double   |Percentile (0-100) of `net_adj_epa` among teams in the same conference, higher is better. |
#'    |off_strength_faced_conf_pct             |double   |Percentile (0-100) of `off_strength_faced` among teams in the same conference, higher is better. |
#'    |def_strength_faced_conf_pct             |double   |Percentile (0-100) of `def_strength_faced` among teams in the same conference, higher is better. |
#'    |deserved_wins                           |double   |Sum of the team's paper_share over the games in the row's span: the wins the Paper Index says its play earned (sportsdataverse.analytics.paper_index.deserved_wins). |
#'    |luck_wins                               |double   |wins minus `deserved_wins`; positive means the team won more games than its play deserved. |
#'    |luck_z                                  |double   |`luck_wins` / sqrt(sum(p * (1 - p))) over the team's game shares p: luck in standard deviations of a sum of independent Bernoulli(p) wins; NA when that variance is 0. |
#'    |luck_wins_rank                          |double   |National rank of `luck_wins`, 1 = the most wins above what its play deserved. |
#'    |luck_z_rank                             |double   |National rank of `luck_z`, 1 = the luckiest in standard deviations. |
#'    |paper_index_games_n                     |integer  |Games in the row's span that the Paper Index scored for the team (completed, not tied, both sides at least 20 scrimmage snaps); `deserved_wins` and luck are sums over these games. |
#'    |paper_index_span                        |character|Where the season sits relative to the Paper Index fit (sportsdataverse.analytics.paper_index TRAIN_SEASONS / HOLDOUT_SEASONS): train (in-sample, its games were part of the fit), holdout (scored out of sample) or out_of_span (scored, never seen by the fit). |
#'    |paper_index_wins                        |integer  |Games the team actually won among the `paper_index_games_n` the Paper Index scored, the result `deserved_wins` is set against (0 when the team has no scored game). |
#'    |through_week                            |integer  |Weekly frame only. Regular-season week this cumulative snapshot covers -- the row reflects the team's state through the end of that week. One asset holds every week, so filter on this column. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_team_summaries(2004))
#' }
#' @order 1
#' @export
load_espn_cfb_team_summaries <- function(seasons = most_recent_cfb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_team_summaries/cfb_team_summaries_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football team season summaries from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football model-enriched play-by-play from the SportsDataverse data repo**
#' @name load_espn_cfb_model_pbp
NULL
#' @title
#' **Load college football model-enriched play-by-play from the SportsDataverse data repo**
#' @rdname load_espn_cfb_model_pbp
#' @author Saiem Gilani
#' @description
#'   Loads season-level model-enriched play-by-play -- the modeling-grade
#'   pbp frame with the engineered features the cfbfastR EP/WP model suite
#'   trains on. Published to the
#'   `espn_cfb_model_pbp` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Early in a new season, until its first file is published, a default load warns and returns no rows for it. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name            |types    |description |
#'    |--------------------|:--------|:-----------|
#'    |game_id             |integer  |ESPN game identifier. |
#'    |id                  |character|ESPN play id. |
#'    |sequenceNumber      |integer  |ESPN's sequence number for the play, a large integer used to order plays within a game. |
#'    |game_play_number    |integer  |Sequential play number within the game (excludes timeouts/end markers). |
#'    |drive.id            |character|ESPN's drive identifier, formed as the game id followed by the drive's sequence number within that game. |
#'    |season              |integer  |Season (4-digit year). |
#'    |week                |integer  |Game week of the season. |
#'    |period              |integer  |Period (quarter) number. |
#'    |pos_team            |integer  |ESPN team id of the team in possession at the start of the play. |
#'    |def_pos_team        |integer  |ESPN team id of the team on defense at the start of the play. |
#'    |start.pos_team.name |character|School name of the team with possession at the snap, taken from ESPN's team location field so it carries no mascot. |
#'    |homeTeamId          |integer  |ESPN team id of the home team, read off the game header and stamped on every play. |
#'    |awayTeamId          |integer  |ESPN team id of the away team, read off the game header and stamped on every play. |
#'    |homeTeamName        |character|Home team's school name from ESPN's team location field, without the mascot. |
#'    |awayTeamName        |character|Away team's school name from ESPN's team location field, without the mascot. |
#'    |type.text           |character|ESPN's play-type label, for example Rush, Pass Reception, Sack, Punt, Penalty, or Timeout. |
#'    |text                |character|Full play description. |
#'    |start.down          |integer  |Down at the snap as ESPN reports it; 0 marks the small share of rows ESPN leaves without a down, overwhelmingly timeouts and penalty administrations. |
#'    |start.distance      |integer  |Yards the offense needs for a first down at the snap, carried through from ESPN without correction. |
#'    |start.yardsToEndzone|integer  |Distance in yards from the offense's spot at the snap to the opponent's end zone, ranging 0 to 100. |
#'    |pos_score_diff_start|integer  |Score differential for the possession team at the start of the play. |
#'    |start.TimeSecsRem   |integer  |Seconds remaining in the half from ESPN's clock stamp for this play -- the end-of-play time in 2005 and 2007+, the snap time in 2004 and most of 2006; tops out at 1800. |
#'    |start.is_home       |logical  |True when the team holding possession at the snap is the home team. |
#'    |passing_down        |logical  |True on second and eight or longer, third and five or longer, or fourth and five or longer, the standard obvious-passing-situation flag. |
#'    |pass                |logical  |TRUE for a passing play (includes sacks). |
#'    |rush                |logical  |TRUE for a rushing play. |
#'    |completion          |logical  |TRUE for a completed pass. |
#'    |scoring_play        |logical  |TRUE if the play resulted in a score. |
#'    |statYardage         |integer  |Yards gained on the play as ESPN reports it, negative on plays that lost yardage. |
#'    |passer_player_name  |character|Display name of the passer -- the FIRST participant in that role on the play. |
#'    |passer_player_id    |integer  |ESPN athlete id of the passer (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
#'    |rusher_player_name  |character|Display name of the ball carrier on a rush (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
#'    |rusher_player_id    |integer  |ESPN athlete id of the ball carrier on a rush (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
#'    |receiver_player_name|character|Display name of the targeted receiver (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
#'    |receiver_player_id  |integer  |ESPN athlete id of the targeted receiver (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
#'    |ep_before           |double   |Expected points before the play. |
#'    |ep_after            |double   |Expected points after the play. |
#'    |epa                 |double   |Expected points added on the play (`ep_after` minus `ep_before`). |
#'    |wp_before           |double   |Win probability for the possession team before the play (0-1). |
#'    |wp_after            |double   |Win probability for the possession team after the play (0-1). |
#'    |wpa                 |double   |Win probability added on the play. |
#'    |completion_prob     |double   |Modeled probability the pass is completed. |
#'    |cpoe                |double   |Completion percentage over expected on the pass, the completion result (1 or 0) minus the modeled completion probability, as a fraction where higher is better. |
#'    |model_pbp_version   |character|Version of the model-scored play-by-play build. |
#'    |cp_model_version    |character|Version of the completion-probability model that scored the play. |
#'    |ep_model_version    |character|Version of the expected-points model that scored the play. |
#'    |wp_model_version    |character|Version of the win-probability model that scored the play. |
#'    |scored_date         |character|Date on which the play was scored by the models. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_model_pbp(2004))
#' }
#' @export
load_espn_cfb_model_pbp <- function(seasons = most_recent_cfb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  # the release publishes .parquet for every season (.rds only for 2024)
  loader <- function(url) ids_to_character(parquet_from_url(url), "id")

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_model_pbp/model_pbp_", seasons, ".parquet", recycle0 = TRUE)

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
      make_cfbfastR_data("college football model-enriched play-by-play from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced defensive from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_defensive
NULL
#' @title
#' **Load college football advanced defensive from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_defensive
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced defensive team stats -- one row per defense
#'   with havoc, TFL, drive-stop, and pass-rush aggregates. Published to
#'   the `espn_cfb_adv_defensive` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name              |types     |description |
#'    |----------------------|----------|:-----------|
#'    |def_pos_team_id       |integer   |ESPN team id of the team on defense. Present for every season 2004+. |
#'    |def_pos_team          |character |Name of the team the row describes (the defense). |
#'    |scrimmage_plays       |integer   |Number of plays from scrimmage (rushes plus passes), excluding special teams. |
#'    |TFL                   |integer   |Count of scrimmage plays the defense held to negative yardage (non-penalty, non-special-teams, ESPN statYardage below zero) plus every sack. |
#'    |TFL_pass              |integer   |The TFL count restricted to plays classified as passes, so it covers sacks together with completions and laterals stopped behind the line. |
#'    |TFL_rush              |integer   |The TFL count restricted to plays classified as rushes, that is rushing attempts the defense stopped for negative yardage. |
#'    |havoc_total           |integer   |Havoc plays by the defense. |
#'    |havoc_total_rate      |double    |Share of the defense's scrimmage plays producing a havoc event, a 0-to-1 fraction equal to havoc_total divided by scrimmage_plays. |
#'    |fumbles               |integer   |Fumbles the defense forced, counted from plays whose narrative contains the phrase forced by, not the total number of fumbles on the play. |
#'    |def_int               |integer   |Interceptions the defense recorded, counted from plays ESPN types as Interception Return or Interception Return Touchdown. |
#'    |drive_stopped_rate    |double    |Percentage from 0 to 100 of opponents' drives against this defense, one row per drive, that ended in a punt, fumble, interception (ESPN's INT or INT TD) or turnover on downs. |
#'    |num_pass_plays        |integer   |Number of pass scrimmage plays the defense faced, the denominator behind havoc_total_pass_rate and sacks_rate. |
#'    |havoc_total_pass      |integer   |Havoc events (tackle for loss, sack, interception, forced fumble, or pass breakup) recorded on the pass plays the defense faced. |
#'    |havoc_total_pass_rate |double    |havoc_total_pass divided by num_pass_plays, the defense's havoc rate against the pass as a 0-to-1 fraction. |
#'    |sacks                 |integer   |Sacks by the defense. |
#'    |sacks_rate            |double    |Sacks divided by pass plays faced, the defense's per-pass-play sack rate as a 0-to-1 fraction. |
#'    |pass_breakups         |integer   |Passes the defense broke up, counted from plays whose narrative contains the phrase broken up by. |
#'    |havoc_total_rush      |integer   |Havoc events recorded on the rush plays the defense faced, in practice tackles for loss and forced fumbles. |
#'    |havoc_total_rush_rate |double    |Havoc events per rush play faced, the mean of the havoc flag over the defense's rush scrimmage plays. |
#'    |game_id               |integer   |ESPN game identifier. |
#'    |season                |integer   |Season (4-digit year). |
#'    |week                  |integer   |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_defensive(2004))
#' }
#' @export
load_espn_cfb_adv_defensive <- function(seasons = most_recent_cfb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_defensive/adv_defensive_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced defensive from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced defensive players from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_defensive_players
NULL
#' @title
#' **Load college football advanced defensive players from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_defensive_players
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced defensive player stats -- one row per
#'   player with tackles, TFL, sacks, pressures, and coverage counting
#'   stats.
#'   Published to the `espn_cfb_adv_defensive_players` release tag on the
#'   sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name               |types    |description |
#'    |-----------------------|:--------|:-----------|
#'    |def_pos_team_id        |integer  |ESPN team id of the team on defense. Present for every season 2004+. |
#'    |def_pos_team           |character|Display name of the team on defense (e.g. 'Ohio State Buckeyes'). Held an ESPN team id until the 2026-08 republish; the id now lives in def_pos_team_id. |
#'    |player_name            |character|Display name of the defender. |
#'    |sacks                  |double   |Sacks recorded by the defender. From 2005: the 2004 file has no such column. |
#'    |sacks_yards            |double   |Yards lost by the offense on the defender's sacks. From 2005: the 2004 file has no such column. |
#'    |fumble_recoveries      |integer  |Fumbles recovered by the defender. Available for every season 2004+. |
#'    |fumble_recoveries_yards|integer  |Yards returned on the defender's fumble recoveries. Available for every season 2004+. |
#'    |game_id                |integer  |ESPN game identifier. |
#'    |season                 |integer  |Season (4-digit year). |
#'    |week                   |integer  |Game week of the season. |
#'    |pass_breakups          |integer  |Passes broken up by the defender. From 2005: the 2004 file has no such column. |
#'    |interceptions          |integer  |Passes intercepted by the defender. Available from 2014 on; NA for 2004-2013, which ESPN ships without interception statistics in this block. |
#'    |interceptions_yards    |integer  |Yards returned on the defender's interceptions. Available from 2014 on; NA for 2004-2013. |
#'    |forced_fumbles         |integer  |Fumbles forced by the defender. From 2005: the 2004 file has no such column. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_defensive_players(2004))
#' }
#' @export
load_espn_cfb_adv_defensive_players <- function(seasons = most_recent_cfb_season(), ...,
                                                dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_defensive_players/adv_defensive_players_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced defensive players from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced drives from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_drives
NULL
#' @title
#' **Load college football advanced drives from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_drives
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced drive aggregates -- one row per team with
#'   drive-level scoring, efficiency, and field-position splits. Published
#'   to the
#'   `espn_cfb_adv_drives` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                     |types    |description |
#'    |-----------------------------|:--------|:-----------|
#'    |pos_team_id                  |integer  |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team                     |character|Name of the team the row describes. |
#'    |drive_total_available_yards  |double   |Sum over the team's drives of each drive's starting distance to the opponent end zone, one row per drive. A drive counts under ESPN's drive team (all its snaps when none are that team's), and a start of 0 counts as missing. |
#'    |drive_total_gained_yards     |integer  |Sum of ESPN's per-drive yardage over the team's drives, one row per drive. |
#'    |avg_field_position           |double   |Mean distance to the opponent end zone at drive start over the team's drives with a known start, one row per drive. |
#'    |plays_per_drive              |double   |Mean of ESPN's per-drive offensivePlays over the team's drives, one row per drive. |
#'    |yards_per_drive              |double   |Mean of ESPN's per-drive yardage over the team's drives, one row per drive. |
#'    |drives                       |integer  |Number of distinct ESPN drive ids credited to the team: drives ESPN labels with the team on which it ran at least one scrimmage play. |
#'    |drive_total_gained_yards_rate|double   |Available-yards conversion as a percentage from 0 to 100: each drive's yardage capped at its available yards, summed over the team's drives and divided by drive_total_available_yards. NA when no drive start is known. |
#'    |avg_start_ep                 |double   |Mean expected points of the offense's drive starts, from sportsdataverse-py's college field-position curve at each drive's first scrimmage snap; a drive with no scrimmage snap is left out. |
#'    |game_id                      |integer  |ESPN game identifier. |
#'    |season                       |integer  |Season (4-digit year). |
#'    |week                         |integer  |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_drives(2004))
#' }
#' @export
load_espn_cfb_adv_drives <- function(seasons = most_recent_cfb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_drives/adv_drives_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced drives from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced passing from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_passing
NULL
#' @title
#' **Load college football advanced passing from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_passing
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced passing stats -- one row per qualifying
#'   passer with EPA, CPOE, air-yards, and pressure splits. Published to the
#'   `espn_cfb_adv_passing` release tag on the sportsdataverse-data repo.
#'   The air-yards columns are empty in most seasons before 2025; loaded without a
#'   season that has values, they come back as logical `NA`.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name          |types    |description |
#'    |------------------|:--------|:-----------|
#'    |pos_team_id       |integer  |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team          |character|Name of the team the row describes. |
#'    |passer_player_name|character|Display name of the passer -- the FIRST participant in that role on the play. |
#'    |Comp              |integer  |Completed passes recorded in the advanced box score. |
#'    |Att               |integer  |Pass attempts recorded in the advanced box score. |
#'    |xComp             |double   |Expected completions: the per-play completion probability (cp_game_state) summed over the passer's pass attempts, sacks excluded. |
#'    |Yds               |double   |Passing yards from the advanced box score. |
#'    |Pass_TD           |integer  |Passing touchdowns. |
#'    |Int               |integer  |Interceptions thrown. |
#'    |YPA               |double   |Yards per pass attempt. |
#'    |EPA               |double   |Total expected points added on the passer's plays in the game. |
#'    |EPA_per_Play      |double   |EPA per play on the passer's plays. |
#'    |WPA               |double   |Total win probability added on the passer's plays in the game, where 1 is a full win. |
#'    |SR                |double   |Success rate on the passer's plays. |
#'    |Sck               |integer  |Times the passer was sacked. |
#'    |CompPct           |double   |Completion percentage from the advanced box score. |
#'    |xCompPct          |double   |Expected completion rate on a 0-to-1 scale: xComp divided by Att (sacks excluded). 0 when Att is 0. |
#'    |CPOE              |double   |Completion rate over expected: CompPct minus xCompPct, both over the passer's attempts (sacks excluded), as a 0-to-1 difference. |
#'    |AirYds            |integer  |Air yards: distance past the line of scrimmage the ball traveled in the air, summed over the passer's attempts. In practice from 2025. |
#'    |aDOT              |double   |Average depth of target: mean air yards of the attempts whose text gives a spot, which can be fewer than `Att`. In practice from 2025. |
#'    |CompAirYds        |integer  |Air yards on completed passes only. In practice from 2025. |
#'    |YAC               |integer  |Yards after the catch. In practice from 2025. |
#'    |AirYdsPct         |double   |Rate published alongside `AirYds`. Despite the name it is not a 0-100 percentage and not `AirYds` over `Yds`. In practice from 2025. |
#'    |qbr_epa           |double   |EPA variant used as an input to the QBR calculation. |
#'    |sack_epa          |double   |EPA credited to the player's sacks taken. |
#'    |pass_epa          |double   |EPA credited to the player's pass plays. |
#'    |rush_epa          |double   |EPA credited to the player's rush plays. |
#'    |pen_epa           |double   |EPA attributable to penalties on the player's plays. |
#'    |spread            |double   |Pregame point spread for the passer's team, an input to the QBR model. |
#'    |era0              |integer  |Rule-era indicator for the earliest modeled era. |
#'    |era1              |integer  |Rule-era indicator for the second modeled era. |
#'    |era2              |integer  |Rule-era indicator for the third modeled era. |
#'    |era3              |integer  |Rule-era indicator for the most recent modeled era. |
#'    |exp_qbr           |double   |Expected QBR for the passer. |
#'    |game_id           |integer  |ESPN game identifier. |
#'    |season            |integer  |Season (4-digit year). |
#'    |week              |integer  |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_passing(2004))
#' }
#' @export
load_espn_cfb_adv_passing <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_passing/adv_passing_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced passing from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced receiving from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_receiving
NULL
#' @title
#' **Load college football advanced receiving from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_receiving
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced receiving stats -- one row per qualifying
#'   receiver with target share, EPA per target, and YAC splits. Published
#'   to
#'   the `espn_cfb_adv_receiving` release tag on the sportsdataverse-data repo.
#'   The air-yards columns are empty in most seasons before 2025; loaded without a
#'   season that has values, they come back as logical `NA`.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name            |types    |description |
#'    |--------------------|:--------|:-----------|
#'    |pos_team_id         |integer  |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team            |character|Name of the team the row describes. |
#'    |receiver_player_name|character|Display name of the targeted receiver -- the FIRST participant in that role on the play. |
#'    |Rec                 |integer  |Receptions credited to the receiver, the number of completions on plays where this player was the targeted receiver. |
#'    |Tar                 |integer  |Times the player was targeted on a pass attempt, the denominator behind YPT. |
#'    |Yds                 |double   |Passing yards from the advanced box score. |
#'    |Rec_TD              |integer  |Receiving touchdowns, the count of the player's targeted plays that ended in a passing touchdown. |
#'    |YPT                 |double   |Receiving yards per target, the mean of receiving yardage over every target rather than over receptions only. |
#'    |EPA                 |double   |Total expected points added on the plays where the player was the targeted receiver. |
#'    |EPA_per_Play        |double   |EPA per play on the passer's plays. |
#'    |WPA                 |double   |Total win probability added on the plays where the player was the targeted receiver, where 1 is a full win. |
#'    |SR                  |double   |Success rate on the passer's plays. |
#'    |Fum                 |integer  |Count of the receiver's targeted pass plays whose text mentions a fumble; it is a play-level flag, not a fumble charged to this player. |
#'    |Fum_Lost            |integer  |Count of the receiver's targeted plays on which a fumble was lost to the opponent. |
#'    |AirYds              |integer  |Air yards: distance past the line of scrimmage the ball traveled in the air, summed over the receiver's targets. In practice from 2025. |
#'    |aDOT                |double   |Average depth of target: mean air yards of the targets whose text gives a spot, which can be fewer than `Tar`. In practice from 2025. |
#'    |CompAirYds          |integer  |Air yards on completed passes only. In practice from 2025. |
#'    |YAC                 |integer  |Yards after the catch. In practice from 2025. |
#'    |AirYdsPct           |double   |Rate published alongside `AirYds`. Despite the name it is not a 0-100 percentage and not `AirYds` over `Yds`. In practice from 2025. |
#'    |game_id             |integer  |ESPN game identifier. |
#'    |season              |integer  |Season (4-digit year). |
#'    |week                |integer  |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_receiving(2004))
#' }
#' @export
load_espn_cfb_adv_receiving <- function(seasons = most_recent_cfb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_receiving/adv_receiving_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced receiving from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced rushing from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_rushing
NULL
#' @title
#' **Load college football advanced rushing from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_rushing
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced rushing stats -- one row per qualifying
#'   rusher with EPA per rush, success rate, and yardage-band splits.
#'   Published to the
#'   `espn_cfb_adv_rushing` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name           |types     |description |
#'    |-------------------|----------|:-----------|
#'    |pos_team_id        |integer   |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team           |character |Name of the team the row describes. |
#'    |rusher_player_name |character |Display name of the ball carrier on a rush -- the FIRST participant in that role on the play. |
#'    |Car                |integer   |Rushing attempts credited to this ball carrier in the game. |
#'    |Yds                |double    |Passing yards from the advanced box score. |
#'    |Rush_TD            |integer   |Rushing touchdowns scored by this ball carrier in the game. |
#'    |YPC                |double    |Yards per carry, the mean rushing yardage across the player's attempts in the game. |
#'    |EPA                |double    |Total expected points added on the player's rushes in the game. |
#'    |EPA_per_Play       |double    |EPA per play on the passer's plays. |
#'    |WPA                |double    |Total win probability added on the player's rushes in the game, where 1 is a full win. |
#'    |SR                 |double    |Success rate on the passer's plays. |
#'    |Fum                |integer   |Count of the carrier's rush attempts whose play text mentions a fumble; it is a play-level flag, not a fumble charged to this player. |
#'    |Fum_Lost           |integer   |Count of the carrier's rush attempts on which a fumble was lost to the opponent. |
#'    |game_id            |integer   |ESPN game identifier. |
#'    |season             |integer   |Season (4-digit year). |
#'    |week               |integer   |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_rushing(2004))
#' }
#' @export
load_espn_cfb_adv_rushing <- function(seasons = most_recent_cfb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_rushing/adv_rushing_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced rushing from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced situational from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_situational
NULL
#' @title
#' **Load college football advanced situational from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_situational
#' @author Saiem Gilani
#' @description
#'   Loads season-level situational splits -- one row per team-situation
#'   (down, distance band, field zone, game state) with EPA and success
#'   aggregates. Published to
#'   the `espn_cfb_adv_situational` release tag on the sportsdataverse-data
#'   repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                         |types     |description |
#'    |---------------------------------|----------|:-----------|
#'    |pos_team_id                      |integer   |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team                         |character |Display name of the team on offense (e.g. 'Ohio State Buckeyes'). |
#'    |EPA_success                      |integer   |Count of successful plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_rate                 |double    |Success rate -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_pass                 |integer   |Count of successful plays on pass plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_pass_rate            |double    |Success rate on pass plays -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_rush                 |integer   |Count of successful plays on rush plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_rush_rate            |double    |Success rate on rush plays -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_rz                   |integer   |Count of successful plays on the red zone. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_rate_rz              |double    |Success rate on the red zone -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_third                |integer   |Count of successful plays on third down. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_rate_third           |double    |Success rate on third down -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_early_down           |integer   |Count of successful plays on early downs. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_early_down_rate      |double    |Success rate on early downs -- the share of those plays ESPN scored as successful. |
#'    |early_downs                      |integer   |Number of plays the team ran on early downs. |
#'    |early_down_pass_rate             |double    |Share of the team's plays on early downs that were pass plays. |
#'    |early_down_rush_rate             |double    |Share of the team's plays on early downs that were rush plays. |
#'    |EPA_early_down                   |double    |Total EPA the team generated on early downs. |
#'    |EPA_early_down_per_play          |double    |EPA per play on early downs. |
#'    |early_down_first_down            |integer   |Number of early-down plays that produced a first down. |
#'    |early_down_first_down_rate       |double    |Share of early-down plays that produced a first down. |
#'    |early_down_pass                  |integer   |Number of pass plays the team ran on early downs. |
#'    |EPA_early_down_pass              |double    |Total EPA the team generated on early downs on pass plays. |
#'    |EPA_early_down_pass_per_play     |double    |EPA per play on early downs on pass plays. |
#'    |EPA_success_early_down_pass      |integer   |Count of successful plays on early downs on pass plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_early_down_pass_rate |double    |Success rate on early downs on pass plays -- the share of those plays ESPN scored as successful. |
#'    |early_down_rush                  |integer   |Number of rush plays the team ran on early downs. |
#'    |EPA_early_down_rush              |double    |Total EPA the team generated on early downs on rush plays. |
#'    |EPA_early_down_rush_per_play     |double    |EPA per play on early downs on rush plays. |
#'    |EPA_success_early_down_rush      |integer   |Count of successful plays on early downs on rush plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_early_down_rush_rate |double    |Success rate on early downs on rush plays -- the share of those plays ESPN scored as successful. |
#'    |middle_8                         |integer   |Number of plays the team ran in the middle eight -- the closing minutes of the first half and opening minutes of the second. |
#'    |middle_8_pass_rate               |double    |Share of the team's plays on the middle eight -- the closing minutes of the first half and opening minutes of the second that were pass plays. |
#'    |middle_8_rush_rate               |double    |Share of the team's plays on the middle eight -- the closing minutes of the first half and opening minutes of the second that were rush plays. |
#'    |EPA_middle_8                     |double    |Total EPA the team generated on the middle eight -- the closing minutes of the first half and opening minutes of the second. |
#'    |EPA_middle_8_per_play            |double    |EPA per play on the middle eight -- the closing minutes of the first half and opening minutes of the second. |
#'    |EPA_middle_8_success             |integer   |Count of successful plays on the middle eight -- the closing minutes of the first half and opening minutes of the second. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_middle_8_success_rate        |double    |Success rate on the middle eight -- the closing minutes of the first half and opening minutes of the second -- the share of those plays ESPN scored as successful. |
#'    |middle_8_pass                    |integer   |Number of pass plays the team ran on the middle eight -- the closing minutes of the first half and opening minutes of the second. |
#'    |EPA_middle_8_pass                |double    |Total EPA the team generated on the middle eight -- the closing minutes of the first half and opening minutes of the second on pass plays. |
#'    |EPA_middle_8_pass_per_play       |double    |EPA per play on the middle eight -- the closing minutes of the first half and opening minutes of the second on pass plays. |
#'    |EPA_middle_8_success_pass        |integer   |Count of successful plays on the middle eight -- the closing minutes of the first half and opening minutes of the second on pass plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_middle_8_success_pass_rate   |double    |Success rate on the middle eight -- the closing minutes of the first half and opening minutes of the second on pass plays -- the share of those plays ESPN scored as successful. |
#'    |middle_8_rush                    |integer   |Number of rush plays the team ran on the middle eight -- the closing minutes of the first half and opening minutes of the second. |
#'    |EPA_middle_8_rush                |double    |Total EPA the team generated on the middle eight -- the closing minutes of the first half and opening minutes of the second on rush plays. |
#'    |EPA_middle_8_rush_per_play       |double    |EPA per play on the middle eight -- the closing minutes of the first half and opening minutes of the second on rush plays. |
#'    |EPA_middle_8_success_rush        |integer   |Count of successful plays on the middle eight -- the closing minutes of the first half and opening minutes of the second on rush plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_middle_8_success_rush_rate   |double    |Success rate on the middle eight -- the closing minutes of the first half and opening minutes of the second on rush plays -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_late_down            |integer   |Count of successful plays on late downs. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_late_down_pass       |integer   |Count of successful plays on late downs on pass plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_late_down_rush       |integer   |Count of successful plays on late downs on rush plays. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |late_downs                       |integer   |Number of plays the team ran on late downs. |
#'    |late_down_pass                   |integer   |Number of pass plays the team ran on late downs. |
#'    |late_down_rush                   |integer   |Number of rush plays the team ran on late downs. |
#'    |EPA_late_down                    |double    |Total EPA the team generated on late downs. |
#'    |EPA_late_down_per_play           |double    |EPA per play on late downs. |
#'    |EPA_success_late_down_rate       |double    |Success rate on late downs -- the share of those plays ESPN scored as successful. |
#'    |EPA_success_late_down_pass_rate  |double    |Success rate on late-down pass plays: EPA_success_late_down_pass divided by late_down_pass. NA when the team ran no late-down pass play. |
#'    |EPA_success_late_down_rush_rate  |double    |Success rate on late-down rush plays: EPA_success_late_down_rush divided by late_down_rush. NA when the team ran no late-down rush play. |
#'    |late_down_pass_rate              |double    |Share of the team's plays on late downs that were pass plays. |
#'    |late_down_rush_rate              |double    |Share of the team's plays on late downs that were rush plays. |
#'    |EPA_success_standard_down        |integer   |Count of successful plays on standard downs (the team ahead of schedule for the series). Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_standard_down_rate   |double    |Success rate on standard downs (the team ahead of schedule for the series) -- the share of those plays ESPN scored as successful. |
#'    |EPA_standard_down                |double    |Total EPA the team generated on standard downs (the team ahead of schedule for the series). |
#'    |EPA_standard_down_per_play       |double    |EPA per play on standard downs (the team ahead of schedule for the series). |
#'    |standard_downs                   |integer   |Number of plays the team ran on standard downs (the team ahead of schedule for the series). |
#'    |EPA_success_passing_down         |integer   |Count of successful plays on passing downs (the team behind schedule for the series). Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_success_passing_down_rate    |double    |Success rate on passing downs (the team behind schedule for the series) -- the share of those plays ESPN scored as successful. |
#'    |EPA_passing_down                 |double    |Total EPA the team generated on passing downs (the team behind schedule for the series). |
#'    |EPA_passing_down_per_play        |double    |EPA per play on passing downs (the team behind schedule for the series). |
#'    |passing_downs                    |integer   |Number of plays the team ran on passing downs (the team behind schedule for the series). |
#'    |game_id                          |integer   |ESPN game identifier. |
#'    |season                           |integer   |Season (4-digit year). |
#'    |week                             |integer   |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_situational(2004))
#' }
#' @export
load_espn_cfb_adv_situational <- function(seasons = most_recent_cfb_season(), ...,
                                          dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_situational/adv_situational_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced situational from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced specialists from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_specialists
NULL
#' @title
#' **Load college football advanced specialists from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_specialists
#' @author Saiem Gilani
#' @description
#'   Loads season-level specialist stats -- one row per
#'   kicker/punter/returner with kicking EPA, field-goal profile, and return
#'   aggregates. Published to
#'   the `espn_cfb_adv_specialists` release tag on the sportsdataverse-data
#'   repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name           |types     |description |
#'    |-------------------|----------|:-----------|
#'    |pos_team_id        |integer   |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team           |character |Name of the team the row describes. |
#'    |player_name        |character |Name of the kicker, punter or returner the row describes. |
#'    |field_goals        |integer   |Field-goal attempts credited to this kicker, counted on field-goal attempts only (never kickoffs or PATs), under the kicking team. |
#'    |field_goals_yards  |integer   |Sum of the kicker's field-goal attempt distances parsed out of the play text; it stays at zero when no distance could be parsed from the narrative. |
#'    |punts              |integer   |Punts attempted. |
#'    |punts_yards        |integer   |Total gross punt yardage parsed from the play text for this punter, working out to roughly 42 yards per punt league-wide. |
#'    |kick_returns       |integer   |Number of kick returns. |
#'    |kick_returns_yards |integer   |Total yards the team gained returning kickoffs. |
#'    |punt_returns       |integer   |Number of punt returns. |
#'    |punt_returns_yards |integer   |Total punt-return yardage credited to this returner, with fair catches, downed punts, and out-of-bounds punts scored as zero. |
#'    |game_id            |integer   |ESPN game identifier. |
#'    |season             |integer   |Season (4-digit year). |
#'    |week               |integer   |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_specialists(2004))
#' }
#' @export
load_espn_cfb_adv_specialists <- function(seasons = most_recent_cfb_season(), ...,
                                          dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_specialists/adv_specialists_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced specialists from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced team from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_team
NULL
#' @title
#' **Load college football advanced team from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_team
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced team stats -- one row per team with the
#'   offense/defense EPA, success, explosiveness, and havoc profile.
#'   Published to the
#'   `espn_cfb_adv_team` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                          |types    |description |
#'    |----------------------------------|:--------|:-----------|
#'    |pos_team_id                       |integer  |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team                          |character|Name of the team the row describes. |
#'    |rushing_highlight_yards_per_opp   |double   |Highlight yards per rushing opportunity. |
#'    |total_pen_yards                   |integer  |Total penalty yards assessed. |
#'    |EPA_penalty                       |double   |Total EPA attributed to penalties. |
#'    |penalty_first_downs_created       |integer  |Number of first downs the team gained via opponent penalty. |
#'    |penalty_first_downs_created_rate  |double   |Share of the team's first downs that came via opponent penalty. |
#'    |penalties                         |integer  |Number of penalties assessed against the team. |
#'    |penalty_yards                     |integer  |Net penalty yardage assessed against the team; can be negative when enforcement moved the team forward on balance. |
#'    |special_teams_plays               |integer  |Number of special-teams plays. |
#'    |EPA_sp                            |double   |Total special-teams EPA, ESPN's abbreviated field for the same phase. |
#'    |EPA_special_teams                 |double   |Total EPA generated on special-teams plays. |
#'    |field_goals                       |integer  |Number of field-goal attempts. |
#'    |EPA_fg                            |double   |Total EPA on field-goal attempts. |
#'    |punt_plays                        |integer  |Number of punt plays. |
#'    |EPA_punt                          |double   |Total EPA on punt plays. |
#'    |kickoff_plays                     |integer  |Number of kickoff plays. |
#'    |EPA_kickoff                       |double   |Total EPA on kickoff plays. |
#'    |rushes                            |integer  |Number of rushing attempts. |
#'    |rush_yards                        |double   |Total yards the team gained on rush plays. |
#'    |yards_per_rush                    |double   |Yards gained per rushing attempt. |
#'    |rushing_power_rate                |double   |Share of carries that were power rushing attempts. |
#'    |rushing_first_downs_created       |integer  |Number of first downs created on rush plays. |
#'    |rushing_first_downs_created_rate  |double   |Share of rush plays that created a first down. |
#'    |EPA_rushing_overall               |double   |Total EPA on rush plays. |
#'    |EPA_rushing_per_play              |double   |EPA per rush play. |
#'    |EPA_explosive_rushing             |integer  |Count of explosive rush plays. A play count, not an EPA total. |
#'    |EPA_explosive_rushing_rate        |double   |Explosive-play rate on rush plays, over ESPN's qualifying-play denominator. |
#'    |EPA_non_explosive_rushing         |double   |Total EPA on rush plays with explosive plays excluded. |
#'    |EPA_non_explosive_rushing_per_play|double   |EPA per rush play with explosive plays excluded. |
#'    |rushing_attempts                  |integer  |Team rushing attempts. |
#'    |rushing_yards                     |double   |Team rushing yards. |
#'    |passes                            |integer  |Number of pass plays the team ran. |
#'    |pass_yards                        |double   |Total yards the team gained on pass plays. |
#'    |yards_per_pass                    |double   |Receiving yards per dropback, with a sack counted as a play of 0 yards. |
#'    |sack_yards                        |double   |Sack yardage on the team's pass plays: the sum of yds_sacked, 0 or negative. passes and yards_per_pass already include sacks, each as 0 yards. |
#'    |yards_per_dropback                |double   |Net yards per pass play: (pass_yards + sack_yards) / passes, where sack_yards is negative. |
#'    |passing_first_downs_created       |integer  |Number of first downs created on pass plays. |
#'    |passing_first_downs_created_rate  |double   |Share of pass plays that created a first down. |
#'    |EPA_passing_overall               |double   |Total EPA on pass plays. |
#'    |EPA_passing_per_play              |double   |EPA per pass play. |
#'    |EPA_explosive_passing             |integer  |Count of explosive pass plays. A play count, not an EPA total. |
#'    |EPA_explosive_passing_rate        |double   |Explosive-play rate on pass plays, over ESPN's qualifying-play denominator. |
#'    |EPA_non_explosive_passing         |double   |Total EPA on pass plays with explosive plays excluded. |
#'    |EPA_non_explosive_passing_per_play|double   |EPA per pass play with explosive plays excluded. |
#'    |scrimmage_plays                   |integer  |Number of plays from scrimmage (rushes plus passes), excluding special teams. |
#'    |EPA_overall_off                   |double   |Total offensive EPA for the team. Duplicated exactly by EPA_overall_offense in every published season checked -- prefer one and ignore the other. |
#'    |EPA_overall_offense               |double   |Total offensive EPA. An exact duplicate of EPA_overall_off. |
#'    |EPA_per_play                      |double   |Offensive EPA per play. |
#'    |EPA_non_explosive                 |double   |Total EPA with explosive plays excluded, isolating the team's routine-down production. |
#'    |EPA_non_explosive_per_play        |double   |EPA per play with explosive plays excluded. |
#'    |EPA_explosive                     |integer  |Count of explosive plays, per ESPN's advanced box score. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_explosive_rate                |double   |Explosive-play rate. Note this is NOT EPA_explosive divided by EPA_plays -- ESPN divides by its own smaller qualifying-play count, so deriving it yourself will not reproduce this value. |
#'    |passes_rate                       |double   |Share of the team's plays from scrimmage that were pass plays. |
#'    |off_yards                         |integer  |Offensive yards gained from scrimmage. |
#'    |total_off_yards                   |integer  |Total offensive yards across all plays. |
#'    |yards_per_play                    |double   |Yards gained per play. |
#'    |EPA_plays                         |integer  |Number of plays ESPN's advanced box score scored for the team. |
#'    |total_yards                       |integer  |Total yards the team gained across all plays. |
#'    |EPA_overall_total                 |double   |Total EPA across all phases, which is why it differs from the offense-only EPA_overall_off. |
#'    |rushes_rate                       |double   |Share of the team's plays from scrimmage that were rush plays. |
#'    |first_downs_created               |integer  |Number of first downs the team created. |
#'    |first_downs_created_rate          |double   |Share of the team's plays that created a first down. |
#'    |EPA_rushing_power                 |double   |Total EPA on power rushing situations, as classified by ESPN's advanced box score. |
#'    |EPA_rushing_power_per_play        |double   |EPA per play on power rushing situations. |
#'    |rushing_power_success             |integer  |Count of power rushing attempts that gained the yardage needed. An integer count, not a rate -- the rate is published separately as rushing_power_success_rate. |
#'    |rushing_power_success_rate        |double   |Share of power rushing attempts that succeeded. |
#'    |rushing_power                     |integer  |Count of power rushing attempts, in short-yardage situations as classified by ESPN's advanced box score. |
#'    |rushing_stuff                     |integer  |Count of stuffed rushing attempts. |
#'    |rushing_stuff_rate                |double   |Share of the team's carries that were stuffed at or behind the line of scrimmage. |
#'    |rushing_stopped                   |integer  |Count of rushing attempts stopped at or behind the line of scrimmage. |
#'    |rushing_stopped_rate              |double   |Share of carries stopped at or behind the line of scrimmage. |
#'    |rushing_opportunity               |integer  |Count of rushing opportunities -- carries that reached ESPN's opportunity threshold. |
#'    |rushing_opportunity_rate          |double   |Share of carries that qualified as rushing opportunities. |
#'    |rushing_highlight                 |integer  |Highlight yards -- rushing yardage credited to the back rather than the offensive line. |
#'    |rushing_highlight_rate            |double   |Share of rushing yardage that was highlight (back-credited) yardage. |
#'    |rushing_highlight_yards           |double   |Total highlight yards the team accumulated -- the yardage credited to ball carriers rather than the line. The per-carry figure is rushing_highlight_yards_per_opp. |
#'    |line_yards                        |double   |Line yards -- the portion of rushing yardage credited to the offensive line under the standard rushing decomposition. ESPN applies its own qualifying threshold for the yardage split. |
#'    |line_yards_per_carry              |double   |Line yards per rushing attempt. |
#'    |second_level_yards                |double   |Second-level yards -- rushing yardage earned just beyond the line of scrimmage. |
#'    |open_field_yards                  |double   |Open-field yards -- rushing yardage earned well downfield, past the second level. |
#'    |first_downs                       |integer  |First downs the team gained, the sum of its passing, rushing and penalty parts. Each play counts once. A touchdown that reached the line to gain counts; a goal-to-go touchdown does not. The usage tables' `first_downs` counts only scrimmage plays that stood. |
#'    |passing_first_downs               |integer  |Part of `first_downs` gained by yards on pass plays, touchdowns included unless goal-to-go. |
#'    |rushing_first_downs               |integer  |Part of `first_downs` gained by yards on every play that is not a pass, touchdowns included unless goal-to-go. |
#'    |penalty_first_downs               |integer  |Part of `first_downs` awarded by a penalty on a play that did not gain the line itself. |
#'    |game_id                           |integer  |ESPN game identifier. |
#'    |season                            |integer  |Season (4-digit year). |
#'    |week                              |integer  |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_team(2004))
#' }
#' @export
load_espn_cfb_adv_team <- function(seasons = most_recent_cfb_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_team/adv_team_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced team from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced team gamelog from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_team_gamelog
NULL
#' @title
#' **Load college football advanced team gamelog from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_team_gamelog
#' @author Saiem Gilani
#' @description
#'   Loads season-level advanced team game logs -- one row per team-game
#'   with the same advanced-stat profile at game grain. Published
#'   to the `espn_cfb_adv_team_gamelog` release tag on the sportsdataverse-data
#'   repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                          |types    |description |
#'    |----------------------------------|:--------|:-----------|
#'    |season                            |integer  |Season (4-digit year). |
#'    |week                              |integer  |Game week of the season. |
#'    |season_type                       |integer  |ESPN season type (2 = regular, 3 = postseason). |
#'    |game_id                           |integer  |ESPN game identifier. |
#'    |start_date                        |character|Kickoff date and time (ISO 8601, UTC). |
#'    |team_id                           |integer  |ESPN team id. |
#'    |team                              |character|Team name. |
#'    |opponent_id                       |integer  |ESPN team id of the opponent. |
#'    |opponent                          |character|Opponent team name. |
#'    |is_home                           |logical  |Whether the team was the home team. |
#'    |neutral_site                      |logical  |Whether the game was played at a neutral site. |
#'    |points_for                        |integer  |Final points scored by this team in the game. |
#'    |points_against                    |integer  |Final points scored by this team's opponent in the game. |
#'    |margin                            |integer  |Final scoring margin from this team's perspective, exactly points_for minus points_against. |
#'    |win                               |logical  |Whether the team won the game. |
#'    |rushing_highlight_yards_per_opp   |double   |Highlight yards per rushing opportunity. |
#'    |total_pen_yards                   |integer  |Total penalty yards assessed. |
#'    |EPA_penalty                       |double   |Total EPA attributed to penalties. |
#'    |penalty_first_downs_created       |integer  |Number of first downs the team gained via opponent penalty. |
#'    |penalty_first_downs_created_rate  |double   |Share of the team's first downs that came via opponent penalty. |
#'    |penalties                         |integer  |Number of penalties assessed against the team. |
#'    |penalty_yards                     |integer  |Net penalty yardage assessed against the team; can be negative when enforcement moved the team forward on balance. |
#'    |special_teams_plays               |integer  |Number of special-teams plays. |
#'    |EPA_sp                            |double   |Total special-teams EPA, ESPN's abbreviated field for the same phase. |
#'    |EPA_special_teams                 |double   |Total EPA generated on special-teams plays. |
#'    |field_goals                       |integer  |Number of field-goal attempts. |
#'    |EPA_fg                            |double   |Total EPA on field-goal attempts. |
#'    |punt_plays                        |integer  |Number of punt plays. |
#'    |EPA_punt                          |double   |Total EPA on punt plays. |
#'    |kickoff_plays                     |integer  |Number of kickoff plays. |
#'    |EPA_kickoff                       |double   |Total EPA on kickoff plays. |
#'    |rushes                            |integer  |Number of rushing attempts. |
#'    |rush_yards                        |double   |Total yards the team gained on rush plays. |
#'    |yards_per_rush                    |double   |Yards gained per rushing attempt. |
#'    |rushing_power_rate                |double   |Share of carries that were power rushing attempts. |
#'    |rushing_first_downs_created       |integer  |Number of first downs created on rush plays. |
#'    |rushing_first_downs_created_rate  |double   |Share of rush plays that created a first down. |
#'    |EPA_rushing_overall               |double   |Total EPA on rush plays. |
#'    |EPA_rushing_per_play              |double   |EPA per rush play. |
#'    |EPA_explosive_rushing             |integer  |Count of explosive rush plays. A play count, not an EPA total. |
#'    |EPA_explosive_rushing_rate        |double   |Explosive-play rate on rush plays, over ESPN's qualifying-play denominator. |
#'    |EPA_non_explosive_rushing         |double   |Total EPA on rush plays with explosive plays excluded. |
#'    |EPA_non_explosive_rushing_per_play|double   |EPA per rush play with explosive plays excluded. |
#'    |rushing_attempts                  |integer  |Team rushing attempts. |
#'    |rushing_yards                     |double   |Team rushing yards. |
#'    |passes                            |integer  |Number of pass plays the team ran. |
#'    |pass_yards                        |double   |Total yards the team gained on pass plays. |
#'    |yards_per_pass                    |double   |Receiving yards per dropback, with a sack counted as a play of 0 yards. |
#'    |sack_yards                        |double   |Sack yardage on the team's pass plays: the sum of yds_sacked, 0 or negative. passes and yards_per_pass already include sacks, each as 0 yards. |
#'    |yards_per_dropback                |double   |Net yards per pass play: (pass_yards + sack_yards) / passes, where sack_yards is negative. |
#'    |passing_first_downs_created       |integer  |Number of first downs created on pass plays. |
#'    |passing_first_downs_created_rate  |double   |Share of pass plays that created a first down. |
#'    |EPA_passing_overall               |double   |Total EPA on pass plays. |
#'    |EPA_passing_per_play              |double   |EPA per pass play. |
#'    |EPA_explosive_passing             |integer  |Count of explosive pass plays. A play count, not an EPA total. |
#'    |EPA_explosive_passing_rate        |double   |Explosive-play rate on pass plays, over ESPN's qualifying-play denominator. |
#'    |EPA_non_explosive_passing         |double   |Total EPA on pass plays with explosive plays excluded. |
#'    |EPA_non_explosive_passing_per_play|double   |EPA per pass play with explosive plays excluded. |
#'    |scrimmage_plays                   |integer  |Number of plays from scrimmage (rushes plus passes), excluding special teams. |
#'    |EPA_overall_off                   |double   |Total offensive EPA for the team. Duplicated exactly by EPA_overall_offense in every published season checked -- prefer one and ignore the other. |
#'    |EPA_overall_offense               |double   |Total offensive EPA. An exact duplicate of EPA_overall_off. |
#'    |EPA_per_play                      |double   |Offensive EPA per play. |
#'    |EPA_non_explosive                 |double   |Total EPA with explosive plays excluded, isolating the team's routine-down production. |
#'    |EPA_non_explosive_per_play        |double   |EPA per play with explosive plays excluded. |
#'    |EPA_explosive                     |integer  |Count of explosive plays, per ESPN's advanced box score. Despite the EPA_ prefix this is a play COUNT, not an EPA total. |
#'    |EPA_explosive_rate                |double   |Explosive-play rate. Note this is NOT EPA_explosive divided by EPA_plays -- ESPN divides by its own smaller qualifying-play count, so deriving it yourself will not reproduce this value. |
#'    |passes_rate                       |double   |Share of the team's plays from scrimmage that were pass plays. |
#'    |off_yards                         |integer  |Offensive yards gained from scrimmage. |
#'    |total_off_yards                   |integer  |Total offensive yards across all plays. |
#'    |yards_per_play                    |double   |Yards gained per play. |
#'    |EPA_plays                         |integer  |Number of plays ESPN's advanced box score scored for the team. |
#'    |total_yards                       |integer  |Total yards the team gained across all plays. |
#'    |EPA_overall_total                 |double   |Total EPA across all phases, which is why it differs from the offense-only EPA_overall_off. |
#'    |rushes_rate                       |double   |Share of the team's plays from scrimmage that were rush plays. |
#'    |first_downs_created               |integer  |Number of first downs the team created. |
#'    |first_downs_created_rate          |double   |Share of the team's plays that created a first down. |
#'    |EPA_rushing_power                 |double   |Total EPA on power rushing situations, as classified by ESPN's advanced box score. |
#'    |EPA_rushing_power_per_play        |double   |EPA per play on power rushing situations. |
#'    |rushing_power_success             |integer  |Count of power rushing attempts that gained the yardage needed. An integer count, not a rate -- the rate is published separately as rushing_power_success_rate. |
#'    |rushing_power_success_rate        |double   |Share of power rushing attempts that succeeded. |
#'    |rushing_power                     |integer  |Count of power rushing attempts, in short-yardage situations as classified by ESPN's advanced box score. |
#'    |rushing_stuff                     |integer  |Count of stuffed rushing attempts. |
#'    |rushing_stuff_rate                |double   |Share of the team's carries that were stuffed at or behind the line of scrimmage. |
#'    |rushing_stopped                   |integer  |Count of rushing attempts stopped at or behind the line of scrimmage. |
#'    |rushing_stopped_rate              |double   |Share of carries stopped at or behind the line of scrimmage. |
#'    |rushing_opportunity               |integer  |Count of rushing opportunities -- carries that reached ESPN's opportunity threshold. |
#'    |rushing_opportunity_rate          |double   |Share of carries that qualified as rushing opportunities. |
#'    |rushing_highlight                 |integer  |Highlight yards -- rushing yardage credited to the back rather than the offensive line. |
#'    |rushing_highlight_rate            |double   |Share of rushing yardage that was highlight (back-credited) yardage. |
#'    |rushing_highlight_yards           |double   |Total highlight yards the team accumulated -- the yardage credited to ball carriers rather than the line. The per-carry figure is rushing_highlight_yards_per_opp. |
#'    |line_yards                        |double   |Line yards -- the portion of rushing yardage credited to the offensive line under the standard rushing decomposition. ESPN applies its own qualifying threshold for the yardage split. |
#'    |line_yards_per_carry              |double   |Line yards per rushing attempt. |
#'    |second_level_yards                |double   |Second-level yards -- rushing yardage earned just beyond the line of scrimmage. |
#'    |open_field_yards                  |double   |Open-field yards -- rushing yardage earned well downfield, past the second level. |
#'    |first_downs                       |integer  |First downs the team gained, the sum of its passing, rushing and penalty parts. Each play counts once. A touchdown that reached the line to gain counts; a goal-to-go touchdown does not. The usage tables' `first_downs` counts only scrimmage plays that stood. |
#'    |passing_first_downs               |integer  |Part of `first_downs` gained by yards on pass plays, touchdowns included unless goal-to-go. |
#'    |rushing_first_downs               |integer  |Part of `first_downs` gained by yards on every play that is not a pass, touchdowns included unless goal-to-go. |
#'    |penalty_first_downs               |integer  |Part of `first_downs` awarded by a penalty on a play that did not gain the line itself. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_team_gamelog(2004))
#' }
#' @export
load_espn_cfb_adv_team_gamelog <- function(seasons = most_recent_cfb_season(), ...,
                                           dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_team_gamelog/adv_team_gamelog_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced team gamelog from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}


#' **Load college football advanced turnover from the SportsDataverse data repo**
#' @name load_espn_cfb_adv_turnover
NULL
#' @title
#' **Load college football advanced turnover from the SportsDataverse data repo**
#' @rdname load_espn_cfb_adv_turnover
#' @author Saiem Gilani
#' @description
#'   Loads season-level turnover aggregates -- one row per team with
#'   turnovers won/lost, expected turnovers, and turnover luck. Published to
#'   the `espn_cfb_adv_turnover` release tag on the sportsdataverse-data repo.
#' @param seasons A vector of 4-digit years associated with given college football seasons. Published coverage runs 2004 through the most recent season. Pass `seasons = TRUE` for every published season. (Min: 2004)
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
#'    |col_name                 |types     |description |
#'    |-------------------------|----------|:-----------|
#'    |pos_team_id              |integer   |ESPN team id of the team on offense. Present for every season 2004+. |
#'    |pos_team                 |character |Name of the team the row describes. |
#'    |turnovers                |integer   |Turnovers committed by the team. |
#'    |st_turnovers_lost        |integer   |Turnovers the team lost on special-teams plays. |
#'    |Int                      |integer   |Interceptions thrown. |
#'    |fumbles_lost             |integer   |Fumbles this team lost to the opponent on every play, special teams included: ESPN's team box fumblesLost where the game has one, else the play-by-play count (fumbles_lost_pbp). |
#'    |pass_breakups            |integer   |Passes thrown by this offense that the opposing defense broke up; it equals the opponent's row in the advanced defensive table exactly. |
#'    |total_fumbles            |integer   |Fumbles by this team on every play, special teams included, charged to the team that fumbled (a returner's muffed punt counts against the return team): the same plays fumbles_lost counts. |
#'    |fumbles_recovered        |integer   |Of total_fumbles, the ones this team recovered itself. |
#'    |team_id                  |integer   |ESPN team id. |
#'    |turnovers_pbp            |integer   |Turnover count derived from the play-by-play, retained unchanged so it can be reconciled against the ESPN-sourced turnovers total. |
#'    |Int_pbp                  |integer   |Interception count derived from the play-by-play, kept alongside the ESPN-sourced Int for reconciliation. |
#'    |fumbles_lost_pbp         |integer   |Fumbles-lost count derived from the play-by-play, kept alongside the ESPN-sourced fumbles_lost for reconciliation. |
#'    |espn_sourced             |logical   |CONSTANT: true on every published row. It records that the row was built from the ESPN feed rather than an alternate provider, and no other provider is currently used. |
#'    |passes_defended          |integer   |Passes thrown by this offense that the opposing defense defended, from ESPN's box score (the defense's passesDefended, which excludes interceptions, plus Int). NA where ESPN's box has no passesDefended, mostly before 2023. |
#'    |expected_turnovers       |double    |Turnover expectation for this team, computed as `0.5 * total_fumbles + 0.22 * passes_defended` where passes_defended is present, otherwise `0.5 * total_fumbles + 0.22 * (pass_breakups + Int)`. |
#'    |expected_turnover_margin |double    |The opponent's expected_turnovers minus this team's, so positive means the team was expected to win the turnover battle. |
#'    |turnover_margin          |integer   |The opponent's turnovers minus this team's turnovers, positive when the team gained more possessions than it gave away. |
#'    |turnover_luck            |double    |Points of scoring luck attributed to turnovers, five points per turnover times the gap between turnover_margin and expected_turnover_margin. |
#'    |takeaways                |integer   |Turnovers the team gained from the opponent. |
#'    |st_turnovers_gained      |integer   |Special-teams turnovers this team recovered, taken as the opponent's st_turnovers_lost. |
#'    |fumble_recoveries_gained |integer   |Opponent fumbles this team recovered, taken as the opponent's fumbles_lost. |
#'    |game_id                  |integer   |ESPN game identifier. |
#'    |season                   |integer   |Season (4-digit year). |
#'    |week                     |integer   |Game week of the season. |
#'
#' @examples
#' \donttest{
#'   try(load_espn_cfb_adv_turnover(2004))
#' }
#' @export
load_espn_cfb_adv_turnover <- function(seasons = most_recent_cfb_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)
  dots <- rlang::dots_list(...)

  loader <- rds_from_url

  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  default <- missing(seasons) || isTRUE(seasons)
  if (isTRUE(seasons)) seasons <- 2004:most_recent_cfb_season()

  stopifnot(is.numeric(seasons),
            all(seasons >= 2004),
            all(seasons <= most_recent_cfb_season()))

  urls <- paste0("https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
                 "espn_cfb_adv_turnover/adv_turnover_", seasons, ".rds", recycle0 = TRUE)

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
      make_cfbfastR_data("college football advanced turnover from the SportsDataverse data repo", Sys.time())
  }
  return(out)
}

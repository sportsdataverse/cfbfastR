# **Load ESPN college football play-by-play from the SportsDataverse data repo**

Loads season-level ESPN-derived college football play-by-play – one row
per play with the full EPA/WPA model columns and participant ids,
covering 2004 to present. Published to the `espn_cfb_pbp` release tag on
the sportsdataverse-data repo.

Delineation from the sibling pbp loaders:
[`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
is the classic cfbfastR EPA/WPA pbp (2014+; FBS games, plus FCS games
from 2022); `load_espn_cfb_pbp()` is this ESPN-derived build with deeper
history;
[`load_ncaa_mfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp.md)
is the stats.ncaa.org parse covering FCS and lower divisions (2013+).

## Usage

``` r
load_espn_cfb_pbp(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2004 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2004)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `cfbfastR_data` tibble. When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead. In that mode, if a requested season's file cannot
be read, the load stops and nothing is written; a default load skips the
current season until its file is published.

ESPN names the players on a play from 2014. Player columns of earlier
seasons come from the play text and the rosters, so the ones described
as "from 2014" are empty before then. `wallclock`, the
`pointAfterAttempt.*` columns, `extra_point_result` and
`two_point_conv_result` are not in the 2004-2013 files at all. A column
with no value in any season you load can come back as logical `NA`,
whatever type is listed here. The 2011 file also has one unused helper
column, `_own_fumble_td`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season (4-digit year). |
| game_id | integer | ESPN game identifier. |
| game_play_number | integer | Sequential play number within the game (excludes timeouts/end markers). |
| pos_team_id | integer | Team id of the offense (possession team) on the play. |
| pos_team | character | Team name in possession at the start of the play (offense, kickoff-aware). |
| def_pos_team_id | integer | Team id of the defense on the play. |
| def_pos_team | character | Name of the team on defense at the start of the play. |
| pos_team_score | integer | Score for the team in possession at the start of the play. |
| def_pos_team_score | integer | Score for the defensive team at the start of the play. |
| half | integer | Half of the game: 1 or 2. Overtime counts as 2. |
| period | integer | Period (quarter) number. |
| down | integer | Down of the play, 1 to 4; 0 on plays without a down, such as kickoffs. |
| distance | integer | Yards to gain for a first down (or to the goal line in goal-to-go situations). |
| EPA | double | Expected points added on the play for the team in possession. |
| wpa | double | Win probability added on the play for the team in possession. |
| wp_before | double | Win probability for the possession team before the play (0-1). |
| wp_after | double | Win probability for the possession team after the play (0-1). |
| def_wp_before | double | Win probability for the defensive team before the play (0-1). |
| def_wp_after | double | Win probability for the defensive team after the play (0-1). |
| penalty_detail | character | Parsed penalty description extracted from play text. |
| yds_penalty | integer | Enforced penalty yards, from the offense's side: positive when the defense was penalized, negative when the offense was; 0 when every foul was declined or offset, NA without a penalty. |
| penalty_1st_conv | logical | TRUE when the penalty resulted in a first down conversion. |
| new_series | logical | TRUE on the first play of a new series of downs: a half's first play, a new drive, or the play after a first down. |
| firstD_by_kickoff | logical | TRUE on a kickoff play. |
| firstD_by_poss | logical | TRUE on a drive's first play from scrimmage: after a kickoff, a score, a punt, a turnover or a turnover on downs. |
| firstD_by_penalty | logical | TRUE on the first play of a series the previous play's penalty opened with a first down. |
| firstD_by_yards | logical | TRUE on the first play of a series the previous play's yardage opened with a first down. |
| def_EPA | double | Expected points added on the play for the defense (`EPA` with the sign flipped). |
| rz_play | logical | TRUE when the play started 20 yards or fewer from the opponent's end zone. |
| scoring_opp | logical | TRUE when the play started 40 yards or fewer from the opponent's end zone. |
| middle_8 | logical | TRUE for plays in the last four minutes of the first half or the first four minutes of the second. |
| stuffed_run | logical | TRUE on a rush, kneels aside, that gained zero or fewer yards. |
| change_of_pos_team | logical | TRUE when possession changes on the play. |
| downs_turnover | logical | TRUE for a turnover on downs. |
| pos_score_diff_start | integer | Score differential for the possession team at the start of the play. |
| pos_score_pts | integer | Points scored on the play attributed to the possession team. |
| home_wp_before | double | Home team win probability before the play (0-1). |
| away_wp_before | double | Away team win probability before the play (0-1). |
| home_wp_after | double | Home team win probability after the play (0-1). |
| away_wp_after | double | Away team win probability after the play (0-1). |
| end_of_half | logical | TRUE for the last play of a half. |
| orig_play_type | character | ESPN's play type before it was corrected. |
| offense_score_play | logical | TRUE for an offensive scoring play. |
| defense_score_play | logical | TRUE for a defensive scoring play. |
| pos_score_diff | integer | Score differential from the possession team's perspective. |
| change_of_poss | logical | TRUE when the team in possession after the play differs from the one before it. |
| rusher_player_name | character | Name of the rusher on a rushing play. |
| yds_rushed | integer | Rushing yards gained on the play. |
| passer_player_name | character | Name of the passer on a passing play: ESPN's participant from 2014, else taken from the play text. "TEAM" when no passer could be identified. |
| receiver_player_name | character | Name of the receiver on a passing play. |
| yds_receiving | integer | Receiving yards gained on the play. |
| yds_sacked | integer | Yards lost on the sack. |
| sack_players | character | Combined names of all sack participants. |
| sack_player_name | character | Primary sack player name. |
| sack_player_name2 | character | Secondary sack player name (when split between two defenders). |
| pass_breakup_player_name | character | Name of the defender credited with the pass breakup. |
| interception_player_name | character | Name of the defender credited with the interception. |
| yds_int_return | integer | Yards gained on an interception return. |
| fumble_player_name | character | Name of the player who fumbled. |
| fumble_forced_player_name | character | Name of the player who forced the fumble. |
| fumble_recovered_player_name | character | Name of the player who recovered the fumble. |
| yds_fumble_return | integer | Yards gained on a fumble return; almost none from 2005 to 2013. |
| punter_player_name | character | Name of the player who punted. |
| yds_punted | integer | Yards the ball traveled on the punt. |
| yds_punt_return | integer | Yards gained on the punt return. |
| yds_punt_gained | integer | ESPN's yardage for the punt play (its `statYardage`). When the punt is returned this is the return yardage, so it is not the net punting distance. |
| punt_block_player_name | character | Name of the player credited with blocking the punt. |
| punt_block_return_player_name | character | Name of the player returning a blocked punt. |
| fg_kicker_player_name | character | Name of the field goal kicker. |
| yds_fg | integer | Distance of the field goal attempt in yards. |
| fg_block_player_name | character | Name of the player credited with blocking the field goal, from 2014. |
| fg_return_player_name | character | Name of the player returning the blocked/missed field goal. |
| kickoff_player_name | character | Name of the kickoff specialist. |
| yds_kickoff | integer | Yards the ball traveled on the kickoff. |
| yds_kickoff_return | integer | Yards gained on the kickoff return. |
| rush | logical | TRUE for a rushing play. |
| rush_td | logical | TRUE for a rushing touchdown. |
| pass | logical | TRUE for a passing play (includes sacks). |
| pass_td | logical | TRUE for a passing touchdown. |
| completion | logical | TRUE for a completed pass. |
| pass_attempt | logical | TRUE for a pass attempt. |
| target | logical | TRUE for a targeted receiver on the play. |
| sack | logical | TRUE for a sack. |
| int | logical | TRUE for an interception. |
| int_td | logical | TRUE when the play had both an interception and a touchdown. |
| turnover_vec | logical | TRUE for any play classified as a turnover. |
| kickoff_play | logical | TRUE for a kickoff play. |
| scoring_play | logical | TRUE if the play resulted in a score. |
| td_play | logical | TRUE for a touchdown play. |
| touchdown | logical | TRUE for a touchdown; same values as `td_play`. |
| safety | logical | TRUE for a safety. |
| fumble_vec | logical | TRUE for a play involving a fumble. |
| kickoff_tb | logical | TRUE for a kickoff touchback. |
| kickoff_onside | logical | TRUE for an onside kickoff attempt. |
| kickoff_oob | logical | TRUE for a kickoff out of bounds. |
| kickoff_fair_catch | logical | TRUE for a kickoff fair catch. |
| kickoff_downed | logical | TRUE for a kickoff downed in the field of play. |
| kickoff_safety | logical | TRUE for a kickoff safety. |
| punt | logical | TRUE for a punt play. |
| punt_play | logical | TRUE for any punt-related play (includes blocks/returns). |
| punt_tb | logical | TRUE for a punt touchback. |
| punt_oob | logical | TRUE for a punt out of bounds. |
| punt_fair_catch | logical | TRUE for a punt fair catch. |
| punt_downed | logical | TRUE for a punt downed in the field of play. |
| punt_safety | logical | TRUE for a punt safety. |
| punt_blocked | logical | TRUE for a blocked punt. |
| penalty_safety | logical | TRUE for a safety scored on a penalty. |
| fg_made | logical | TRUE when the field goal attempt was successful. |
| fg_make_prob | double | Modeled probability of making the field goal (0-1). |
| penalty_flag | logical | TRUE when a penalty was flagged on the play. |
| penalty_declined | logical | TRUE when the penalty was declined. |
| penalty_no_play | logical | TRUE when the penalty nullified the play (no play counted). |
| penalty_offset | logical | TRUE when offsetting penalties were called. |
| penalty_text | character | The part of the play text that describes the penalty; NA without one. |
| lead_wp_before2 | double | Value of wp_before 2 plays ahead, used for sequence-aware derivations. |
| lead_wp_before | double | Value of wp_before on the next play, used for sequence-aware derivations. |
| lead_pos_team2 | integer | Value of pos_team 2 plays ahead, used for sequence-aware derivations. |
| id | character | ESPN play id, kept exact as character (up to 18 digits, beyond double precision). |
| play_id | character | ESPN play id, the same value as `id`. NA in 17 games of 2006-2009, 2011, 2012, 2014 and 2016 stored only as ESPN's raw plays, which also have no EPA or other processed columns. |
| sequenceNumber | integer | ESPN sequence number of the play within the game, which can differ from `game_play_number`. |
| text | character | Full play description. |
| awayScore | integer | Away team's running score after the play, with errors in ESPN's feed repaired. |
| homeScore | integer | Home team's running score after the play, with errors in ESPN's feed repaired. |
| scoringPlay | logical | ESPN flag marking the play as a scoring play. |
| priority | logical | TRUE when ESPN marks the play as a priority play. |
| modified | character | ISO timestamp the play record was last modified. |
| wallclock | character | Real-world ISO timestamp of the play. |
| teamParticipants | character | ESPN's team-level participants for the play, stored as text. |
| isPenalty | logical | ESPN's per-play flag that a penalty occurred on the play. |
| statYardage | integer | Yardage ESPN credits to the play for statistical purposes. |
| isTurnover | logical | ESPN's own turnover flag for the play, broader than `is_turnover`. |
| type.id | character | ESPN's numeric identifier for the play type. |
| type.text | character | ESPN's text label for the play type. |
| type.abbreviation | character | ESPN's abbreviation for the play type. |
| period.number | integer | Period (quarter) number in which the play occurred. |
| clock.displayValue | character | Game clock at the play, as the displayed mm:ss string. |
| start.down | integer | ESPN's `down` value for the play state at the start of the play. |
| start.distance | integer | ESPN's `distance` value for the play state at the start of the play. |
| start.yardLine | integer | ESPN's `yardLine` value for the play state at the start of the play. |
| start.yardsToEndzone | integer | ESPN's `yardsToEndzone` value for the play state at the start of the play. |
| start.team.id | integer | ESPN's `team.id` value for the play state at the start of the play. |
| end.down | integer | ESPN's `down` value for the play state at the end of the play. |
| end.distance | integer | ESPN's `distance` value for the play state at the end of the play. |
| end.yardLine | integer | ESPN's `yardLine` value for the play state at the end of the play. |
| end.yardsToEndzone | integer | ESPN's `yardsToEndzone` value for the play state at the end of the play. |
| end.downDistanceText | character | ESPN's `downDistanceText` value for the play state at the end of the play. |
| end.shortDownDistanceText | character | ESPN's `shortDownDistanceText` value for the play state at the end of the play. |
| end.possessionText | character | ESPN's `possessionText` value for the play state at the end of the play. |
| end.team.id | integer | ESPN's `team.id` value for the play state at the end of the play. |
| start.downDistanceText | character | ESPN's `downDistanceText` value for the play state at the start of the play. |
| start.shortDownDistanceText | character | ESPN's `shortDownDistanceText` value for the play state at the start of the play. |
| start.possessionText | character | ESPN's `possessionText` value for the play state at the start of the play. |
| scoringType.name | character | ESPN's name for the scoring type (e.g. touchdown, field goal). |
| scoringType.displayName | character | ESPN's display label for the scoring type. |
| scoringType.abbreviation | character | ESPN's abbreviation for the scoring type. |
| pointAfterAttempt.id | integer | ESPN identifier for the point-after attempt type on the scoring play. |
| pointAfterAttempt.text | character | ESPN description of the point-after attempt and its result. |
| pointAfterAttempt.abbreviation | character | ESPN abbreviation of the point-after attempt type. |
| pointAfterAttempt.value | integer | Points ESPN credits for the point-after attempt (1.0 made extra point, 2.0 made two-point try). |
| drive.id | character | ESPN's `id` field for the drive containing this play. |
| drive.displayResult | character | ESPN's `displayResult` field for the drive containing this play. |
| drive.isScore | logical | ESPN's `isScore` field for the drive containing this play. |
| drive.team.shortDisplayName | character | ESPN's `team.shortDisplayName` field for the drive containing this play. |
| drive.team.displayName | character | ESPN's `team.displayName` field for the drive containing this play. |
| drive.team.name | character | ESPN's `team.name` field for the drive containing this play. |
| drive.team.abbreviation | character | ESPN's `team.abbreviation` field for the drive containing this play. |
| drive.yards | integer | ESPN's `yards` field for the drive containing this play. |
| drive.offensivePlays | integer | ESPN's `offensivePlays` field for the drive containing this play. |
| drive.result | character | ESPN's `result` field for the drive containing this play. |
| drive.description | character | ESPN's `description` field for the drive containing this play. |
| drive.shortDisplayResult | character | ESPN's `shortDisplayResult` field for the drive containing this play. |
| drive.timeElapsed.displayValue | character | ESPN's `timeElapsed.displayValue` field for the drive containing this play. |
| drive.start.period.number | integer | ESPN's `start.period.number` field for the drive containing this play. |
| drive.start.period.type | character | ESPN's `start.period.type` field for the drive containing this play. |
| drive.start.yardLine | integer | ESPN's `start.yardLine` field for the drive containing this play. |
| drive.start.clock.displayValue | character | ESPN's `start.clock.displayValue` field for the drive containing this play. |
| drive.start.text | character | ESPN's `start.text` field for the drive containing this play. |
| drive.end.period.number | integer | ESPN's `end.period.number` field for the drive containing this play. |
| drive.end.period.type | character | ESPN's `end.period.type` field for the drive containing this play. |
| drive.end.yardLine | integer | ESPN's `end.yardLine` field for the drive containing this play. |
| drive.end.clock.displayValue | character | ESPN's `end.clock.displayValue` field for the drive containing this play. |
| seasonType | integer | ESPN season type for the game (2 = regular season, 3 = postseason). |
| season_type | character | Season type of the game: "regular", "postseason", "offseason" (all-star games) and 2020's "spring_regular". ESPN restarts `week` at 1 for the postseason, so sort and group by both. |
| season_type_id | integer | Integer code of `season_type`: 2 regular, 3 postseason, 4 offseason, 5 spring regular season (2020). |
| week | integer | Game week of the season. |
| status_type_completed | logical | TRUE when the game's status is completed. |
| homeTeamId | integer | ESPN's home-team Id for the game, stamped on every play. |
| awayTeamId | integer | ESPN's away-team Id for the game, stamped on every play. |
| homeFinalScore | integer | Final score of the home team, repeated on every play of the game. |
| awayFinalScore | integer | Final score of the away team, repeated on every play of the game. |
| homeTeamName | character | ESPN's home-team Name for the game, stamped on every play. |
| awayTeamName | character | ESPN's away-team Name for the game, stamped on every play. |
| homeTeamMascot | character | ESPN's home-team Mascot for the game, stamped on every play. |
| awayTeamMascot | character | ESPN's away-team Mascot for the game, stamped on every play. |
| homeTeamAbbrev | character | ESPN's home-team Abbrev for the game, stamped on every play. |
| awayTeamAbbrev | character | ESPN's away-team Abbrev for the game, stamped on every play. |
| homeTeamNameAlt | character | ESPN's home-team NameAlt for the game, stamped on every play. |
| awayTeamNameAlt | character | ESPN's away-team NameAlt for the game, stamped on every play. |
| gameSpread | double | Size of the point spread, never negative; `homeFavorite` says which team it favors. Used as an input to the win-probability model. |
| homeFavorite | logical | True when the home team was favored by the spread. |
| gameSpreadAvailable | logical | True when a spread was available for the game. |
| overUnder | double | Over/under total used as a model input. |
| overUnderAvailable | logical | TRUE when `overUnder` is a market total, FALSE when it is the 55.5 default the models use without one. |
| homeTeamSpread | double | Point spread from the home team's side: positive when the home team is favored, the opposite sign to `home_team_spread` in [`load_espn_cfb_betting()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_betting.md). The same on every play. |
| clock.minutes | integer | Minutes remaining on the game clock at the play. |
| clock.seconds | integer | Seconds component of the game clock at the play. |
| lag_half | integer | Value of half on the previous play, used for sequence-aware derivations. |
| lead_half | integer | Value of half on the next play, used for sequence-aware derivations. |
| start.TimeSecsRem | integer | Seconds remaining in the half from ESPN's clock stamp for this play – the end-of-play time in 2005 and 2007+, the snap time in 2004 and most of 2006; tops out at 1800. |
| start.adj_TimeSecsRem | integer | `start.TimeSecsRem` adjusted to seconds remaining in the game (EPA/WP model input); same clock stamp, so the same per-era meaning. |
| lead_text | character | Value of text on the next play, used for sequence-aware derivations. |
| lead_start_team | character | Value of start_team on the next play, used for sequence-aware derivations. |
| lead_start_yardsToEndzone | integer | Value of start_yardsToEndzone on the next play, used for sequence-aware derivations. |
| lead_start_down | integer | Value of start_down on the next play, used for sequence-aware derivations. |
| lead_start_distance | integer | Value of start_distance on the next play, used for sequence-aware derivations. |
| lead_scoringPlay | logical | Value of scoringPlay on the next play, used for sequence-aware derivations. |
| text_dupe | logical | True when the play description duplicates the previous row's text. |
| end_state_missing | logical | TRUE when ESPN gave no end-of-play state and it was filled in. |
| start.pos_team.id | integer | ESPN's `pos_team.id` value for the play state at the start of the play. |
| start.def_pos_team.id | integer | ESPN's `def_pos_team.id` value for the play state at the start of the play. |
| end.def_pos_team.id | integer | ESPN's `def_pos_team.id` value for the play state at the end of the play. |
| end.pos_team.id | integer | ESPN's `pos_team.id` value for the play state at the end of the play. |
| start.pos_team.name | character | ESPN's `pos_team.name` value for the play state at the start of the play. |
| start.def_pos_team.name | character | ESPN's `def_pos_team.name` value for the play state at the start of the play. |
| end.pos_team.name | character | ESPN's `pos_team.name` value for the play state at the end of the play. |
| end.def_pos_team.name | character | ESPN's `def_pos_team.name` value for the play state at the end of the play. |
| start.is_home | logical | ESPN's `is_home` value for the play state at the start of the play. |
| end.is_home | logical | ESPN's `is_home` value for the play state at the end of the play. |
| homeTimeoutCalled | logical | True when the home team called a timeout on the play. |
| awayTimeoutCalled | logical | True when the away team called a timeout on the play. |
| end.homeTeamTimeouts | integer | ESPN's `homeTeamTimeouts` value for the play state at the end of the play. |
| end.awayTeamTimeouts | integer | ESPN's `awayTeamTimeouts` value for the play state at the end of the play. |
| start.homeTeamTimeouts | integer | ESPN's `homeTeamTimeouts` value for the play state at the start of the play. |
| start.awayTeamTimeouts | integer | ESPN's `awayTeamTimeouts` value for the play state at the start of the play. |
| end.TimeSecsRem | integer | Seconds remaining in the half carried as this play's end state; currently the preceding row's clock stamp. |
| end.adj_TimeSecsRem | integer | `end.TimeSecsRem` adjusted to seconds remaining in the game; same caveat – currently the preceding row's clock stamp. |
| start.posTeamTimeouts | integer | ESPN's `posTeamTimeouts` value for the play state at the start of the play. |
| start.defPosTeamTimeouts | integer | ESPN's `defPosTeamTimeouts` value for the play state at the start of the play. |
| end.posTeamTimeouts | integer | ESPN's `posTeamTimeouts` value for the play state at the end of the play. |
| end.defPosTeamTimeouts | integer | ESPN's `defPosTeamTimeouts` value for the play state at the end of the play. |
| firstHalfKickoffTeamId | integer | ESPN id of the team that received the opening kickoff. |
| start.yard | integer | ESPN's `yard` value for the play state at the start of the play. |
| end.yard | integer | ESPN's `yard` value for the play state at the end of the play. |
| lag_scoringPlay | logical | Value of scoringPlay on the previous play, used for sequence-aware derivations. |
| down_1 | logical | True when it is 1st down at the start of the play. |
| down_2 | logical | True when it is 2nd down at the start of the play. |
| down_3 | logical | True when it is 3rd down at the start of the play. |
| down_4 | logical | True when it is 4th down at the start of the play. |
| down_1_end | logical | True when it is 1st down at the end of the play. |
| down_2_end | logical | True when it is 2nd down at the end of the play. |
| down_3_end | logical | True when it is 3rd down at the end of the play. |
| down_4_end | logical | True when it is 4th down at the end of the play. |
| td_check | logical | Internal flag used while reconciling whether the play produced a touchdown. |
| forced_fumble | logical | True when the defense forced a fumble on the play. |
| is_home | logical | TRUE when the team in possession is the home team. |
| lag_HA_score_diff | integer | Value of HA_score_diff on the previous play, used for sequence-aware derivations. |
| HA_score_diff | integer | Home score minus away score for the play. |
| net_HA_score_pts | integer | Net points the play added to the home-minus-away score margin. |
| H_score_diff | integer | Home team's score minus the away team's, from the home perspective. |
| A_score_diff | integer | Away team's score minus the home team's, from the away perspective. |
| lag_homeScore | integer | Value of homeScore on the previous play, used for sequence-aware derivations. |
| lag_awayScore | integer | Value of awayScore on the previous play, used for sequence-aware derivations. |
| start.homeScore | integer | ESPN's `homeScore` value for the play state at the start of the play. |
| start.awayScore | integer | ESPN's `awayScore` value for the play state at the start of the play. |
| end.homeScore | integer | ESPN's `homeScore` value for the play state at the end of the play. |
| end.awayScore | integer | ESPN's `awayScore` value for the play state at the end of the play. |
| start.pos_team_score | integer | ESPN's `pos_team_score` value for the play state at the start of the play. |
| start.def_pos_team_score | integer | ESPN's `def_pos_team_score` value for the play state at the start of the play. |
| start.pos_score_diff | integer | ESPN's `pos_score_diff` value for the play state at the start of the play. |
| end.pos_team_score | integer | ESPN's `pos_team_score` value for the play state at the end of the play. |
| end.def_pos_team_score | integer | ESPN's `def_pos_team_score` value for the play state at the end of the play. |
| end.pos_score_diff | integer | ESPN's `pos_score_diff` value for the play state at the end of the play. |
| start.pos_team_receives_2H_kickoff | logical | ESPN's `pos_team_receives_2H_kickoff` value for the play state at the start of the play. |
| end.pos_team_receives_2H_kickoff | logical | ESPN's `pos_team_receives_2H_kickoff` value for the play state at the end of the play. |
| penalty_in_text | logical | True when the play description mentions a penalty. |
| penalty_count | integer | Number of penalties flagged on the play. |
| penalty_declined_count | integer | Number of the flagged penalties that were declined. |
| penalty_all_declined | logical | Whether every penalty flagged on the play was declined. |
| penalty_enforcement | character | How the penalty was resolved: "no_play", "declined", "offsetting", "negating_foul", "play_stands" or "unknown"; NA on a play without one. |
| penalty_negated_play | logical | Whether the penalty negated the play's result. |
| pass_breakup | logical | True when a defender broke up the pass. |
| pass_depth | character | Thrown-pass depth parsed from ESPN play text ("short" or "deep"); NA when the text omits it (sacks, screens, pre-2025 text). |
| pass_direction | character | Pass direction parsed from ESPN play text ("left", "middle", or "right"); NA when the text omits it, as nearly all do from 2005 to 2024. |
| rush_direction | character | Rush direction parsed from ESPN play text ("left", "middle", or "right"); NA when the text omits it, as nearly all do in 2005, 2006 and 2014 to 2024. |
| qb_hurry | logical | Whether the play text says the quarterback was hurried into the throw. Mostly recorded on incompletions, so a count of it is a floor, not a pressure rate. |
| fg_attempt | logical | True when the play was a field-goal attempt. |
| qb_hurry_player_name | character | Player the play text says hurried the throw, as written ("B.Mohr"). Texts name hurriers in 2007-2013 and from 2025. |
| qb_hurry_player_jersey | character | Jersey number of the hurrier, as text, in 2007-2013 and from 2025: from the play text, else the roster or box score. |
| qb_hurry_player_id | integer | ESPN athlete id of `qb_hurry_player_name`, matched on the defense's roster by jersey and surname, else by name; NA when unmatched. Same seasons as the name. |
| qb_hurry_player_name2 | character | Second hurrier on a play that names two, from 2025. |
| qb_hurry_player_jersey2 | character | Jersey number of the second hurrier, as text, from 2025: from the play text, else the roster or box score. |
| qb_hurry_player_id2 | integer | ESPN athlete id of `qb_hurry_player_name2`, matched the same way, from 2025. |
| pos_unit | character | Unit on the field for the team in possession, such as "Offense" or "Punt Offense". |
| def_pos_unit | character | Unit on the field for the other team, for example "Defense" or "Punt Return". |
| sp | logical | TRUE on a special teams play (kickoff, punt or field goal attempt). |
| play | logical | TRUE when the row is a counted play; end markers, timeouts and penalties are not. |
| cleaned_text | character | Play description with the text of an overturned call removed. |
| kneel_down | logical | Whether the play is a kneel by the offense. |
| scrimmage_play | logical | True when the play is a play from scrimmage rather than a special-teams or administrative row. |
| pos_score_diff_end | integer | Score differential from the possessing team's perspective at the end of the play. |
| fumble_lost | logical | TRUE when a fumble on the play was lost to the other team. |
| fumble_recovered | logical | True when a fumble on the play was recovered. |
| field_goal_result | character | Outcome of the field goal attempt: "made", "missed" or "blocked"; NA on other plays. |
| extra_point_result | character | Outcome of the extra point kick after a touchdown on the play, such as "good" or "failed"; NA when there was no kick. |
| two_point_conv_result | character | Result of the two-point conversion attempt: "success", "failure" or "safety". |
| defensive_two_point_attempt | logical | TRUE when the defense returned a conversion try for two points. Only successful returns are flagged, so it always equals `defensive_two_point_conv`. |
| defensive_two_point_conv | logical | TRUE when the defense scored two points on a conversion try. |
| yds_punted_source | character | Where `yds_punted` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
| yds_kickoff_source | character | Where `yds_kickoff` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
| yds_punt_return_source | character | Where `yds_punt_return` comes from: "text" when read from the play text, "derived" when worked out from field position; NA when there is no value. |
| air_yardsToEndzone | integer | Yards to the end zone from the catch or thrown-to spot, NA when the text gives none. Mostly from 2025: before then almost only on plays with a penalty. |
| air_yards | integer | Yards the pass traveled in the air relative to the line of scrimmage, negative when the target was behind it. In the same seasons as `air_yardsToEndzone`. |
| yards_after_catch | integer | Yards the receiver gained after the catch, negative when yardage was lost. |
| kickoff_return_player_name | character | Name of the player returning the kickoff, when it was returned. |
| punt_return_player_name | character | Name of the player returning the punt, when it was returned. |
| lateral_play | logical | TRUE when the play text names a lateral; the 2017-2020 texts never do. |
| lateral_player_name | character | First player to take a lateral on the play, as the text names them; NA when there is no lateral or no name was read. At most eight a season from 2014 to 2024. |
| shotgun | integer | 1 when the play text opens with a shotgun formation, else 0. Few texts state the formation before 2025, so a 0 there does not mean under center. |
| no_huddle | integer | 1 when the play text opens with a no-huddle formation, else 0. Same limit before 2025 as `shotgun`. |
| out_of_bounds | integer | 1 when the play text says the ball carrier or returner went out of bounds, else 0. A kick that went out is `punt_oob` or `kickoff_oob` instead. |
| replay_or_challenge | integer | 1 when the play text carries a replay review, else 0. Mostly from 2023. |
| replay_or_challenge_result | character | Result of the review: "reversed", "upheld", "confirmed", or "denied" when the text states no ruling; NA on a play not reviewed. |
| holder_player_name | character | Holder on a field goal or extra point, as the play text names them, without the jersey ("A.Ruggles"). In practice from 2025. |
| long_snapper_player_name | character | Long snapper on a field goal or extra point, as the play text names them, without the jersey ("M.Allen"). In practice from 2025. |
| text_tackler_1_player_name | character | First tackler the play text names, without the jersey ("L.Overton"). A few hundred plays a season from 2014, most plays from 2025. |
| text_tackler_2_player_name | character | Second tackler the play text names; NA when it names one. Same seasons as the first. |
| text_penalty_player_name | character | First penalized player the play text names, without the jersey ("H.Tabansi"); NA on a team foul. Read from 2014. |
| qb_spike | integer | 1 when the play text says the ball was spiked, else 0. Texts mark spikes from 2025 in practice, so earlier zeros say nothing. |
| xp_blocked | integer | 1 when a kicked extra point was blocked, else 0. |
| xp_block_player_name | character | Player who blocked the extra point, as the play text names them, without the jersey; NA when none is named. In practice from 2026. |
| penalty_from_yardline | integer | Spot the penalty was enforced from, as yards (0-100) from the end zone the team with the ball at the snap is going toward. Read from texts that give both spots, mostly from 2025. |
| int_spot_yardline | integer | Spot of the interception, as yards (0-100) from the end zone the throwing offense is going toward; `start.yardsToEndzone` minus it is how far downfield the ball was picked off. Read from texts that give it: 2005-2013 and from 2025, rarely between. |
| xp_attempt | logical | Whether an extra-point kick was attempted on the play. |
| xp_made | logical | Whether the extra-point kick was successful. |
| xp_kicker_player_name | character | Name of the kicker attempting the extra point. |
| kicking_team | integer | ESPN team id of the kicking team on kickoffs, punts and field goal attempts. |
| return_team | integer | ESPN team id of the returning side; set on interception, fumble, kickoff, punt, and blocked-kick returns. |
| fumble_or_muff | logical | Whether the play includes a fumble or a muffed kick or punt. |
| recovery_team | integer | ESPN team id parsed from the play text as recovering the fumble or muff. |
| recovery_team_2 | integer | ESPN team id of the second recovery in a multi-recovery scramble, parsed from the play text. |
| penalty_spot_yardline | integer | Yard line (0-50) at which the penalty was spotted, from 2014. |
| penalty_spot_side | character | Side of the field the penalty was spotted on, from 2014: "home", "away" or "mid" (midfield). |
| penalty_spot_yardsToEndzone | integer | Yards from the penalty spot to the end zone (0-100), from 2014. |
| fumbling_team | integer | ESPN team id of the side that fumbled or muffed the ball, parsed from the play text. |
| int_turnover | logical | Whether the play is an interception giveaway. |
| pos_fumble_lost | logical | Whether the possession team fumbled and lost the ball. |
| def_fumble_lost | logical | Whether the defending team (e.g. a returner after a takeaway) fumbled and lost the ball back. |
| is_pos_team_turnover | logical | Whether the possession team committed a giveaway (interception or fumble lost). |
| is_def_pos_team_turnover | logical | Whether the defending team gave the ball back via a lost fumble. |
| is_turnover | logical | TRUE when the play is a giveaway: an interception thrown or a fumble lost. Blocked kicks are flagged separately. |
| turnover_team | integer | ESPN team id charged with the giveaway on the play. |
| is_st_turnover | logical | Whether the giveaway happened on a special-teams play (kick or punt snap, or a return). |
| is_blocked_punt_turnover | logical | TRUE when a blocked punt cost the kicking team possession or a touchdown. Not counted in `is_turnover`. |
| is_blocked_fg_turnover | logical | TRUE when a blocked field goal cost the kicking team possession or a touchdown. Not counted in `is_turnover`. |
| sack_team | integer | ESPN team id of the defense, the side a sack is credited to. Filled on every play, not only sacks; filter on `sack`. |
| interception_team | integer | ESPN team id of the defense, the side an interception is credited to. Filled on every play; filter on `int`. |
| pass_breakup_team | integer | ESPN team id of the defense, the side a pass breakup is credited to. Filled on every play, not only breakups. |
| forced_fumble_team | integer | ESPN team id of the side that would be credited with forcing a fumble. Filled on every play; filter on `fumble_vec`. |
| fumble_recovery_team | integer | ESPN team id of the side that recovered the fumble or muff. |
| punt_return_team | integer | ESPN team id of the side receiving the kick. Filled on all kicking plays; filter on `punt`. |
| kick_return_team | integer | ESPN team id of the side receiving the kick. Filled on all kicking plays; filter on `kickoff_play`. |
| fg_team | integer | ESPN team id of the kicking side. Filled on all kicking plays, not only field goal attempts. |
| punt_team | integer | ESPN team id of the kicking side. Filled on all kicking plays; filter on `punt`. |
| penalized_team | integer | ESPN team id of the penalized team. |
| penalty_yards_signed | integer | `yds_penalty` as an integer, with 0 instead of NA when there was no penalty. |
| penalty_side | character | Which side committed the penalty, "off" (offense) or "def" (defense), from 2005. |
| penalty_yards_net | integer | Net yardage assessed for the penalty, signed relative to the possession team, from 2005. |
| penalty_team_id | integer | Team id of the side that committed the penalty. |
| two_point_attempt | logical | TRUE on the offense's two-point try, counted once. A kick returned for two, or a try a penalty wiped out, is not one. |
| two_point_pass | logical | TRUE on a two-point try by pass. A try that names neither a pass nor a run is FALSE here and in `two_point_rush`. |
| two_point_rush | logical | TRUE on a two-point try by run. |
| new_down | integer | Down after the play, including any penalty enforcement. |
| new_distance | integer | Distance to go after the play, including any penalty enforcement. |
| under_2 | logical | Whether the play began with two minutes or less remaining in the half. |
| goal_to_go | logical | TRUE when the play was a goal-to-go situation, with the goal line as the line to gain. |
| stopped_run | logical | True when the rush was stopped at or behind the line of scrimmage. |
| opportunity_run | logical | True when a rush reached 4 yards – the carries on which the blocking did its job. Matches cfbfastR's espn_cfb_15 definition. Assets published before the 2026-08 fix carry the inverted (4 yards or fewer) flag. |
| highlight_run | logical | True when the rush gained 8 or more yards. |
| adj_rush_yardage | integer | Rushing yards capped at 8, the input to the line-yards decomposition. |
| line_yards | double | Yards credited to the offensive line on a rush, using the standard sliding scale: 1.2x the capped yardage on a loss, all of it through 3 yards, half of each yard from 4 to 8, and a 5.5-yard ceiling beyond that. |
| second_level_yards | double | Rushing yards earned from 4 to 8, split evenly between line and carrier under the line-yards decomposition. |
| open_field_yards | integer | Rushing yards gained beyond 8, credited to the ball carrier rather than the line. |
| highlight_yards | double | Second-level plus open-field yards – the yardage credited to the carrier. |
| opp_highlight_yards | double | Highlight yards earned on opportunity runs, isolating carrier production on carries where the blocking succeeded. Assets published before the 2026-08 fix are identically 0 here, because the inverted opportunity_run gate could never co-occur with non-zero highlight yards. |
| short_rush_success | logical | True when a short-yardage rush gained the yardage needed. |
| short_rush_attempt | logical | True when the play is a rush in a short-yardage situation. |
| early_down | logical | True when the play is a scrimmage play on first or second down. |
| late_down | logical | True when the play is a scrimmage play on third or fourth down. |
| power_rush_attempt | logical | True when the play is a short-yardage power rushing attempt. |
| power_rush_success | logical | True when a power rushing attempt gained the yardage needed. |
| early_down_pass | logical | True when the play is a pass on an early down. |
| early_down_rush | logical | True when the play is a rush on an early down. |
| late_down_pass | logical | True when the play is a pass on a late down. |
| late_down_rush | logical | True when the play is a rush on a late down. |
| standard_down | logical | True when the offense is on schedule for the series – first down, second down needing fewer than 8, or third/fourth down needing fewer than 5. |
| passing_down | logical | True when the offense is behind schedule for the series – second down needing 8 or more, or third/fourth down needing 5 or more. |
| TFL | logical | True when the play was a tackle for loss. |
| TFL_pass | logical | True when the play was a tackle for loss on a pass play (a sack). |
| TFL_rush | logical | True when the play was a tackle for loss on a rush play. |
| havoc | logical | True when the defense disrupted the play: a pass breakup, tackle for loss, interception or forced fumble. |
| first_down_yards | logical | Whether the play gained enough yardage to earn a first down. |
| first_down_penalty | logical | TRUE when a penalty on the play resulted in a first down. |
| first_down_earned | logical | Whether the play earned a first down, by yards or by penalty. |
| start.pos_team_spread | double | Point spread from the side of the team with the ball at the start of the play: positive when it is favored. |
| start.elapsed_share | double | ESPN's `elapsed_share` value for the play state at the start of the play. |
| start.spread_time | double | ESPN's `spread_time` value for the play state at the start of the play. |
| end.pos_team_spread | double | Point spread from the side of the team with the ball at the end of the play: positive when it is favored. |
| end.elapsed_share | double | ESPN's `elapsed_share` value for the play state at the end of the play. |
| end.spread_time | double | ESPN's `spread_time` value for the play state at the end of the play. |
| penalty_assessed_on_kickoff | logical | Whether a penalty was assessed on a kickoff. |
| start.yardsToEndzone.touchback | integer | ESPN's `yardsToEndzone.touchback` value for the play state at the start of the play. |
| EP_start_touchback | double | Expected points the offense would have had from a touchback on this play. |
| EP_start | double | Expected points for the offense at the start of the play. |
| EP_end | double | Expected points for the offense at the end of the play. |
| EP_penalty_cf | double | Expected points had the penalty decision gone the other way, from 2005; NA when there was no decision. |
| penalty_cf_yardsToEndzone | integer | Yards to the end zone had the penalty decision gone the other way. |
| lag_EP_end | double | Value of EP_end on the previous play, used for sequence-aware derivations. |
| EP_between | double | Change in expected points across the play, before penalty adjustment. |
| EPA_scrimmage | double | EPA credited to the play on plays from scrimmage. |
| EPA_rush | double | EPA credited to the play on rush plays. |
| EPA_pass | double | EPA credited to the play on pass plays. |
| EPA_explosive | logical | True when the play was explosive. |
| EPA_non_explosive | double | EPA credited to the play on non-explosive plays. |
| EPA_explosive_pass | logical | True when the pass play was explosive. |
| EPA_explosive_rush | logical | True when the rush play was explosive. |
| first_down_created | logical | True when the play produced a first down for the offense. |
| EPA_success | logical | True when the play was successful by EPA. |
| EPA_success_early_down | logical | True when the play on an early down was successful by EPA. |
| EPA_success_early_down_pass | logical | True when the pass play on an early down was successful by EPA. |
| EPA_success_early_down_rush | logical | True when the rush play on an early down was successful by EPA. |
| EPA_success_late_down | logical | True when the play on a late down was successful by EPA. |
| EPA_success_late_down_pass | logical | True when the pass play on a late down was successful by EPA. |
| EPA_success_late_down_rush | logical | True when the rush play on a late down was successful by EPA. |
| EPA_success_standard_down | logical | True when the play on a standard down was successful by EPA. |
| EPA_success_passing_down | logical | True when the play on a passing down was successful by EPA. |
| EPA_success_pass | logical | True when the pass play was successful by EPA. |
| EPA_success_rush | logical | True when the rush play was successful by EPA. |
| EPA_success_EPA | double | EPA on successful plays. |
| EPA_success_standard_down_EPA | double | EPA on successful plays on a standard down. |
| EPA_success_passing_down_EPA | double | EPA on successful plays on a passing down. |
| EPA_success_pass_EPA | double | EPA on successful pass plays. |
| EPA_success_rush_EPA | double | EPA on successful rush plays. |
| EPA_middle_8_success | logical | True when the play in the middle eight was successful by EPA. |
| EPA_middle_8_success_pass | logical | True when the pass play in the middle eight was successful by EPA. |
| EPA_middle_8_success_rush | logical | True when the rush play in the middle eight was successful by EPA. |
| EPA_penalty | double | EPA credited to the play attributable to penalties. |
| EPA_penalty_direct | double | EPA from the penalty itself, separate from the EPA of the play; NA when no penalty applied. |
| EPA_sp | double | EPA credited to the play on special-teams plays. |
| EPA_fg | double | EPA credited to the play on field-goal attempts. |
| EPA_punt | double | EPA credited to the play on punt plays. |
| EPA_kickoff | double | EPA credited to the play on kickoff plays. |
| qb_epa | double | EPA credited to the quarterback: `EPA`, except on a completion the receiver then fumbled away, where the play is scored as if the receiver were tackled at the catch's gain. |
| start.ExpScoreDiff_touchback | double | ESPN's `ExpScoreDiff_touchback` value for the play state at the start of the play. |
| start.ExpScoreDiff | double | ESPN's `ExpScoreDiff` value for the play state at the start of the play. |
| start.ExpScoreDiff_Time_Ratio_touchback | double | ESPN's `ExpScoreDiff_Time_Ratio_touchback` value for the play state at the start of the play. |
| start.ExpScoreDiff_Time_Ratio | double | ESPN's `ExpScoreDiff_Time_Ratio` value for the play state at the start of the play. |
| end.ExpScoreDiff | double | ESPN's `ExpScoreDiff` value for the play state at the end of the play. |
| end.ExpScoreDiff_Time_Ratio | double | ESPN's `ExpScoreDiff_Time_Ratio` value for the play state at the end of the play. |
| wp_touchback | double | Win probability the offense would have had starting from a touchback. |
| wp_before_naive | double | Win probability of the possession team before the play, from the model that ignores the point spread (0-1). |
| wp_touchback_naive | double | Win probability after a touchback on the kickoff, from the model that ignores the point spread; the value before the play on kickoffs. |
| wp_after_naive | double | Win probability of the possession team after the play, from the model that ignores the point spread (0-1). |
| def_wp_before_naive | double | Win probability of the defense before the play, from the model that ignores the point spread (1 - `wp_before_naive`). |
| home_wp_before_naive | double | Win probability of the home team before the play, from the model that ignores the point spread (0-1). |
| away_wp_before_naive | double | Win probability of the away team before the play, from the model that ignores the point spread (0-1). |
| lead_wp_before_naive | double | `wp_before_naive` of the next play. |
| lead_wp_before2_naive | double | `wp_before_naive` two plays later. |
| def_wp_after_naive | double | Win probability of the defense after the play, from the model that ignores the point spread (0-1). |
| home_wp_after_naive | double | Win probability of the home team after the play, from the model that ignores the point spread (0-1). |
| away_wp_after_naive | double | Win probability of the away team after the play, from the model that ignores the point spread (0-1). |
| wpa_naive | double | Win probability added on the play, from the model that ignores the point spread. |
| cp | double | Modeled probability that the pass is completed (0-1). |
| cp_game_state | double | Completion probability from the game-state model, scored on every pass play. On one scale across seasons, so use it rather than `cp` for sums and averages; NA on non-pass plays. |
| cp_model | character | Model behind `cp` on the play: "air_yards" where the text gives a catch or target spot (mostly from 2025), otherwise "game_state". |
| cpoe | double | Completion percentage over expected on the pass, in percentage points: 100 x (completion, 1 or 0, minus `cp`). |
| era | integer | Rule era used by the models: 0 through 2006, 1 for 2007-2013, 2 for 2014-2020, 3 from 2021. |
| xpass | double | Modeled probability that the play is a pass (0-1). |
| pass_oe | double | Pass rate over expected on the play, in percentage points: 100 x (pass, 1 or 0, minus `xpass`). |
| drive_start | double | Yard line at which the drive began. |
| drive_stopped | logical | True when the play ended the drive. |
| drive_play_index | integer | Sequence number of the play within its drive. |
| drive_offense_plays | integer | Offensive plays run on the drive. |
| prog_drive_EPA | double | Cumulative EPA accrued by the drive up to and including this play. |
| prog_drive_WPA | double | Cumulative win-probability added by the drive up to and including this play. |
| drive_offense_yards | integer | Offensive yards gained on the drive. |
| drive_total_yards | integer | Total yards gained on the drive. |
| drive_start_transition | character | How the possession began: "KICKOFF", "PUNT", "INTERCEPTION", "FUMBLE", "DOWNS", "MISSED_FG", "BLOCKED_FG", "BLOCKED_PUNT", "MUFFED_PUNT" or "ONSIDE_KICK". |
| short_field | integer | 1 when the drive began in the opponent's territory after a takeaway: an interception, fumble, turnover on downs, blocked kick or muffed punt; else 0. Constant within a drive. |
| two_minute_drill | integer | 1 when the drive began with 2:00 or less left in the 2nd or 4th quarter and, in the 4th, the offense was not ahead; else 0. Constant within a drive. |
| hurry_up | integer | 1 when at least half of the drive's snaps were no-huddle, else 0; NA on a game whose texts mark no no-huddle snap. In practice from 2025. |
| after_timeout | integer | 1 on the first snap after a team timeout, else 0. Official and two-minute timeouts do not count. |
| secs_since_prev_snap | double | Wall-clock seconds since the drive's previous snap, from ESPN's `wallclock`, from 2014. NA on a drive's first snap and where the gap is not positive or over 15 minutes. |
| garbage_time | integer | 1 when the margin is above 43, 37, 27 or 21 points in the 1st, 2nd, 3rd or 4th quarter and later (Bill Connelly's rule), else 0. |
| fixed_drive | integer | Drive number in the game, shared by both teams, counted by nflfastR's `fixed_drive` rule: it increases on a real change of possession. |
| fixed_drive_result | character | How the fixed drive ended: "Touchdown", "Opp touchdown", "Field goal", "Missed field goal", "Safety", "Punt", "Turnover", "Turnover on downs" or "End of half". |
| series | integer | Series number in the game: a new series starts on a half's first play, a new drive, or the play after a first down. |
| series_result | character | How the series ended: "First down", "QB kneel", or one of the values of `fixed_drive_result`. |
| series_success | integer | 1 when the series ended in a first down or a touchdown, else 0. |
| qbr_epa | double | EPA variant used as an input to the QBR calculation. |
| weight | double | Weight the play gets in the QBR average: 0.6 when the team's win probability before the play is below 0.1 or above 0.9, 0.9 when it is 0.1 to 0.2 or 0.8 to 0.9, and 1 otherwise. |
| non_fumble_sack | logical | True when the play was a sack that did not produce a fumble. |
| sack_epa | double | EPA credited to the play when it is a sack. |
| pass_epa | double | EPA credited to the play when it is a pass. |
| rush_epa | double | EPA credited to the play when it is a rush. |
| pen_epa | double | EPA attributable to a penalty on the play. |
| sack_weight | double | Weighting applied to the sack component of the play. |
| pass_weight | double | Weighting applied to the pass component of the play. |
| rush_weight | double | Weighting applied to the rush component of the play. |
| pen_weight | double | Weighting applied to the penalty component of the play. |
| action_play | logical | True when the play advanced the game state – excludes timeouts, end-of-period markers and other non-action rows. |
| athlete_name | character | The passer on a pass play or the rusher on a run, spelled as in the play text, so it can differ from passer_player_name and rusher_player_name. |
| passer_player_id | integer | ESPN athlete id of the passer. Negative or NA when the play is filed to the team rather than a player. |
| rusher_player_id | integer | ESPN athlete id of the ball carrier: ESPN's participant from 2014, else matched from the name in the play text. NA when the name in the play text could not be matched to the game roster or box score. |
| receiver_player_id | integer | ESPN athlete id of the targeted receiver. NA when the name in the play text could not be matched to the game roster or box score. |
| punter_player_id | integer | ESPN athlete id of the punter. Matched as rusher_player_id is, with the same two limits. |
| fg_kicker_player_id | integer | ESPN athlete id of the field-goal kicker. Matched as rusher_player_id is, with the same two limits. |
| sack_player_id | integer | ESPN athlete id of the player credited with the sack, the first of two on a split sack. NA when the name in the play text could not be matched to the game roster or box score. |
| fumble_recovered_player_id | integer | ESPN athlete id of the player who recovered the fumble. Matched as rusher_player_id is, with the same two limits. |
| punt_return_player_id | integer | ESPN athlete id of the punt returner, fair catches included. NA when the name in the play text could not be matched to the game roster or box score. |
| kickoff_return_player_id | integer | ESPN athlete id of the kickoff returner, fair catches included. NA when the name in the play text could not be matched to the game roster or box score. |
| interception_player_id | integer | ESPN athlete id of the defender who made the interception. Matched as rusher_player_id is, with the same two limits. |
| pass_breakup_player_id | integer | ESPN athlete id of the defender credited with the pass breakup. Matched as rusher_player_id is, with the same two limits. |
| fumble_player_id | integer | ESPN athlete id of the player who fumbled. Matched as rusher_player_id is, with the same two limits. |
| sack_player_id2 | integer | ESPN athlete id of the second player on a split sack. NA when the name in the play text could not be matched to the game roster or box score. |
| fumble_forced_player_id | integer | ESPN athlete id of the defender who forced the fumble. Matched as rusher_player_id is, with the same two limits. |
| kickoff_player_id | integer | ESPN athlete id of the player kicking off. NA when the name in the play text could not be matched to the game roster or box score. |
| fg_block_player_id | integer | ESPN athlete id of the player who blocked the field goal. Matched as rusher_player_id is, with the same two limits. |
| punt_block_player_id | integer | ESPN athlete id of the player who blocked the punt. Matched as rusher_player_id is, with the same two limits. |
| fg_return_player_id | integer | ESPN athlete id of the player who returned the blocked or missed field goal. Matched as rusher_player_id is, with the same two limits. |
| punt_block_return_player_id | integer | ESPN athlete id of the player who returned the blocked punt. Matched as rusher_player_id is, with the same two limits. |
| lateral_player_id | integer | ESPN athlete id of `lateral_player_name`, matched on the offense's roster by name; NA when unmatched. |
| solo_tackle_1_player_id | integer | ESPN athlete id of the player who made the tackle alone, or the lone sacker, from 2014. |
| solo_tackle_1_player_name | character | Name of the player who made the tackle alone, or the lone sacker, from 2014. |
| tackle_with_assist_1_player_id | integer | ESPN athlete id of the tackler when ESPN also names an assisting one, in practice from 2025. NA on the usual shared tackle, which ESPN lists as two assists. |
| tackle_with_assist_1_player_name | character | Name of that tackler. Same seasons as the id. |
| assist_tackle_1_player_id | integer | ESPN athlete id of the first assisting tackler, or the first sacker on a split sack, from 2014. |
| assist_tackle_1_player_name | character | Name of the first assisting tackler, or the first sacker on a split sack, from 2014. |
| assist_tackle_2_player_id | integer | ESPN athlete id of the second assisting tackler, or the second sacker on a split sack, from 2014. |
| assist_tackle_2_player_name | character | Name of the second assisting tackler, or the second sacker on a split sack, from 2014. |
| tackle_for_loss_1_player_id | integer | ESPN athlete id of the player credited with the tackle for loss, from 2014: the sacker, or the tackler on a run or reception that lost yards. |
| tackle_for_loss_1_player_name | character | Name of the player credited with the tackle for loss, from 2014. |
| tackle_for_loss_2_player_id | integer | ESPN athlete id of the second player sharing a tackle for loss, from 2014. |
| tackle_for_loss_2_player_name | character | Name of the second player sharing a tackle for loss, from 2014. |
| penalty_player_id | integer | ESPN athlete id of the penalized player, from 2014. |
| penalty_player_name | character | Name of the penalized player, from 2014: ESPN's participant, else the one the play text names, whose id is then NA. |
| td_player_id | integer | ESPN athlete id of the player who scored the touchdown, from 2014. |
| td_player_name | character | Name of the player who scored the touchdown, from 2014. |
| two_point_passer_player_id | integer | ESPN athlete id of the passer on the two-point try, from 2014 but mostly from 2021. |
| two_point_passer_player_name | character | Name of the passer on the two-point try, from 2014 but mostly from 2021. |
| two_point_rusher_player_id | integer | ESPN athlete id of the ball carrier on a two-point run, from 2014 but mostly from 2021. |
| two_point_rusher_player_name | character | Name of the ball carrier on a two-point run, from 2014 but mostly from 2021. |
| two_point_receiver_player_id | integer | ESPN athlete id of the receiver on a two-point pass, from 2014 but mostly from 2021. |
| two_point_receiver_player_name | character | Name of the receiver on a two-point pass, from 2014 but mostly from 2021. |
| xp_kicker_player_id | integer | ESPN athlete id of the extra-point kicker, from 2014 but mostly from 2021. |
| passer_player_jersey | character | Jersey number of the passer, as text: from the play text, else the roster or box score. |
| passer_player_position | character | ESPN position abbreviation of the passer ("QB", "WR", "CB"), from 2014. |
| rusher_player_jersey | character | Jersey number of the rusher, as text: from the play text, else the roster or box score. |
| rusher_player_position | character | ESPN position abbreviation of the rusher ("QB", "WR", "CB"), from 2014. |
| receiver_player_jersey | character | Jersey number of the receiver, as text: from the play text, else the roster or box score. |
| receiver_player_position | character | ESPN position abbreviation of the receiver ("QB", "WR", "CB"), from 2014. |
| fumble_player_jersey | character | Jersey number of the fumbler, as text: from the play text, else the roster or box score. |
| fumble_player_position | character | ESPN position abbreviation of the fumbler ("QB", "WR", "CB"), from 2014. |
| sack_player_jersey | character | Jersey number of the sacker, as text, from 2005: from the play text, else the roster or box score. |
| sack_player_position | character | ESPN position abbreviation of the sacker ("QB", "WR", "CB"), from 2014. |
| sack_player_jersey2 | character | Jersey number of the second sacker on a split sack, as text, from 2005: from the play text, else the roster or box score. |
| sack_player_position2 | character | ESPN position abbreviation of the second sacker on a split sack ("QB", "WR", "CB"), from 2014. |
| interception_player_jersey | character | Jersey number of the interceptor, as text: from the play text, else the roster or box score. |
| interception_player_position | character | ESPN position abbreviation of the interceptor ("QB", "WR", "CB"), from 2014. |
| pass_breakup_player_jersey | character | Jersey number of the defender who broke up the pass, as text, from 2005: from the play text, else the roster or box score. |
| pass_breakup_player_position | character | ESPN position abbreviation of the defender who broke up the pass ("QB", "WR", "CB"), from 2014. |
| fumble_forced_player_jersey | character | Jersey number of the player who forced the fumble, as text, from 2005: from the play text, else the roster or box score. |
| fumble_forced_player_position | character | ESPN position abbreviation of the player who forced the fumble ("QB", "WR", "CB"), from 2014. |
| fumble_recovered_player_jersey | character | Jersey number of the fumble recoverer, as text: from the play text, else the roster or box score. |
| fumble_recovered_player_position | character | ESPN position abbreviation of the fumble recoverer ("QB", "WR", "CB"), from 2014. |
| qb_hurry_player_position | character | ESPN position abbreviation of the hurrier ("QB", "WR", "CB"), in 2007-2013 and from 2025. |
| qb_hurry_player_position2 | character | ESPN position abbreviation of the second hurrier ("QB", "WR", "CB"), from 2025. |
| fg_kicker_player_jersey | character | Jersey number of the field-goal kicker, as text: from the play text, else the roster or box score. |
| fg_kicker_player_position | character | ESPN position abbreviation of the field-goal kicker ("QB", "WR", "CB"), from 2014. |
| punter_player_jersey | character | Jersey number of the punter, as text: from the play text, else the roster or box score. |
| punter_player_position | character | ESPN position abbreviation of the punter ("QB", "WR", "CB"), from 2014. |
| kickoff_player_jersey | character | Jersey number of the kickoff kicker, as text, from 2005: from the play text, else the roster or box score. |
| kickoff_player_position | character | ESPN position abbreviation of the kickoff kicker ("QB", "WR", "CB"), from 2014. |
| kickoff_return_player_jersey | character | Jersey number of the kickoff returner, as text: from the play text, else the roster or box score. |
| kickoff_return_player_position | character | ESPN position abbreviation of the kickoff returner ("QB", "WR", "CB"), from 2014. |
| punt_return_player_jersey | character | Jersey number of the punt returner, as text: from the play text, else the roster or box score. |
| punt_return_player_position | character | ESPN position abbreviation of the punt returner ("QB", "WR", "CB"), from 2014. |
| solo_tackle_1_player_jersey | character | Jersey number of the solo tackler, as text, from 2014: from the play text, else the roster or box score. |
| solo_tackle_1_player_position | character | ESPN position abbreviation of the solo tackler ("QB", "WR", "CB"), from 2014. |
| tackle_with_assist_1_player_jersey | character | Jersey number of the tackler credited with an assisted tackle, as text, in practice from 2025: from the play text, else the roster or box score. |
| tackle_with_assist_1_player_position | character | ESPN position abbreviation of the tackler credited with an assisted tackle ("QB", "WR", "CB"), in practice from 2025. |
| assist_tackle_1_player_jersey | character | Jersey number of the first assisting tackler, as text, from 2014: from the play text, else the roster or box score. |
| assist_tackle_1_player_position | character | ESPN position abbreviation of the first assisting tackler ("QB", "WR", "CB"), from 2014. |
| assist_tackle_2_player_jersey | character | Jersey number of the second assisting tackler, as text, from 2014: from the play text, else the roster or box score. |
| assist_tackle_2_player_position | character | ESPN position abbreviation of the second assisting tackler ("QB", "WR", "CB"), from 2014. |
| tackle_for_loss_1_player_jersey | character | Jersey number of the first player credited with the tackle for loss, as text, from 2014: from the play text, else the roster or box score. |
| tackle_for_loss_1_player_position | character | ESPN position abbreviation of the first player credited with the tackle for loss ("QB", "WR", "CB"), from 2014. |
| tackle_for_loss_2_player_jersey | character | Jersey number of the second player credited with the tackle for loss, as text, from 2014: from the play text, else the roster or box score. |
| tackle_for_loss_2_player_position | character | ESPN position abbreviation of the second player credited with the tackle for loss ("QB", "WR", "CB"), from 2014. |
| two_point_passer_player_jersey | character | Jersey number of the two-point conversion passer, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
| two_point_passer_player_position | character | ESPN position abbreviation of the two-point conversion passer ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
| two_point_rusher_player_jersey | character | Jersey number of the two-point conversion rusher, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
| two_point_rusher_player_position | character | ESPN position abbreviation of the two-point conversion rusher ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
| two_point_receiver_player_jersey | character | Jersey number of the two-point conversion receiver, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
| two_point_receiver_player_position | character | ESPN position abbreviation of the two-point conversion receiver ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
| xp_kicker_player_jersey | character | Jersey number of the extra-point kicker, as text, from 2014 but mostly from 2021: from the play text, else the roster or box score. |
| xp_kicker_player_position | character | ESPN position abbreviation of the extra-point kicker ("QB", "WR", "CB"), from 2014 but mostly from 2021. |
| penalty_player_jersey | character | Jersey number of the penalized player, as text, from 2014: from the play text, else the roster or box score. |
| penalty_player_position | character | ESPN position abbreviation of the penalized player ("QB", "WR", "CB"), from 2014. |
| td_player_jersey | character | Jersey number of the touchdown scorer, as text, from 2014: from the play text, else the roster or box score. |
| td_player_position | character | ESPN position abbreviation of the touchdown scorer ("QB", "WR", "CB"), from 2014. |
| holder_player_jersey | character | Jersey number of the holder, as text, from 2025: from the play text, else the roster or box score. |
| holder_player_id | integer | ESPN athlete id of `holder_player_name`, matched on the kicking team by jersey and surname, from 2025. |
| holder_player_position | character | ESPN position abbreviation of the holder ("P", "LS"), from 2025. |
| long_snapper_player_jersey | character | Jersey number of the long snapper, as text, from 2025: from the play text, else the roster or box score. |
| long_snapper_player_id | integer | ESPN athlete id of `long_snapper_player_name`, matched on the kicking team by jersey and surname, from 2025. |
| long_snapper_player_position | character | ESPN position abbreviation of the long snapper ("P", "LS"), from 2025. |
| success_yards | integer | 1 when a run or pass gained at least 50% of the distance on 1st down, 70% on 2nd or all of it on 3rd and 4th, or the offense scored; else 0. NA on other plays. |
| explosive_yards | integer | 1 when a run gained 10 or more yards or a pass 15 or more, else 0. NA on other plays. |
| fake_punt | integer | 1 when the punter ran or passed on 4th down instead of punting, else 0; NA on a play that is not a run or pass. From 2014. |
| fake_fg | integer | 1 when the place-kicker ran or passed on 4th down instead of kicking (a botched snap counts), else 0; NA on a play that is not a run or pass. From 2014. |
| go_wp | double | Win probability if the team goes for it on fourth down. The fourth-down columns (`go_wp` through `fourth_down_recommendation`) are NA off fourth downs. They are read as published; the xgboost 3.1.0 floor applies only where cfbfastR scores them ([`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md), [`cfb_fourth_down_decisions()`](https://cfbfastR.sportsdataverse.org/reference/cfb_fourth_down_decisions.md)). |
| first_down_prob | double | Modeled probability of converting the fourth down when going for it (0-1). |
| wp_succeed | double | Mean win probability across yardage outcomes given the fourth-down attempt converts. |
| wp_fail | double | Mean win probability given the fourth-down attempt fails. |
| make_fg_wp | double | Win probability given the field-goal attempt is made. |
| miss_fg_wp | double | Win probability given the field-goal attempt misses. |
| fg_wp | double | Make-probability-weighted win probability of attempting the field goal. |
| punt_wp | double | Win probability of punting, averaged over the distribution of punt outcomes. |
| go_boost | double | Gain in win probability from going for it, in percentage points: 100 x (`go_wp` minus the larger of `fg_wp` and `punt_wp`). |
| go_wp_diff | double | go_wp minus the recommended option's WP (0 when going for it is the recommendation, otherwise 0 or less). |
| fg_wp_diff | double | fg_wp minus the recommended option's WP (0 when the field goal is the recommendation, otherwise 0 or less). |
| punt_wp_diff | double | punt_wp minus the recommended option's WP (0 when punting is the recommendation, otherwise 0 or less). |
| fourth_down_recommendation | character | Fourth-down choice with the highest win probability: "go", "punt" or "field_goal". |
| two_pt_wp | double | Win probability of going for two, weighted by the probability of converting. |
| xp_wp | double | Win probability of kicking the extra point, weighted by how often extra points are made. |
| prob_2pt | double | Modeled probability of converting the two-point try (0-1). |
| two_pt_recommendation | character | Point-after recommendation: "go_for_2" when two_pt_wp exceeds xp_wp, otherwise "kick_xp". |
| two_pt_wp_diff | double | two_pt_wp minus xp_wp; positive favors going for two. |
| mediaId | character | ESPN id of the video clip attached to the play; NA when there is none. Seen in 2013-2019 and 2021-2024. |

## Author

Saiem Gilani

## Examples

``` r
# Downloads a whole season of play-by-play (about 640 columns).
try(load_espn_cfb_pbp(2004))
#> ── ESPN college football play-by-play from the SportsDataverse data repo ───────
#> ℹ Data updated: 2026-12-30 06:39:49 UTC
#> # A tibble: 87,214 × 632
#>    season   game_id game_play_number pos_team_id pos_team        def_pos_team_id
#>     <int>     <int>            <int>       <int> <chr>                     <int>
#>  1   2004 242410259                1         259 Virginia Tech …              30
#>  2   2004 242410259                2         259 Virginia Tech …              30
#>  3   2004 242410259                3         259 Virginia Tech …              30
#>  4   2004 242410259                4         259 Virginia Tech …              30
#>  5   2004 242410259                5         259 Virginia Tech …              30
#>  6   2004 242410259                6         259 Virginia Tech …              30
#>  7   2004 242410259                7         259 Virginia Tech …              30
#>  8   2004 242410259                8         259 Virginia Tech …              30
#>  9   2004 242410259                9         259 Virginia Tech …              30
#> 10   2004 242410259               10          30 USC Trojans                 259
#> # ℹ 87,204 more rows
#> # ℹ 626 more variables: def_pos_team <chr>, pos_team_score <int>,
#> #   def_pos_team_score <int>, half <int>, period <int>, down <int>,
#> #   distance <int>, EPA <dbl>, wpa <dbl>, wp_before <dbl>, wp_after <dbl>,
#> #   def_wp_before <dbl>, def_wp_after <dbl>, penalty_detail <chr>,
#> #   yds_penalty <int>, penalty_1st_conv <lgl>, new_series <lgl>,
#> #   firstD_by_kickoff <lgl>, firstD_by_poss <lgl>, firstD_by_penalty <lgl>, …
```

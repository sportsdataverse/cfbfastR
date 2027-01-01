# **Load NCAA men's football play-by-play, cfbfastR-shaped from the SportsDataverse data repo**

Loads the cfbfastR-schema-shaped variant of the stats.ncaa.org men's
football play-by-play – the same plays as
[`load_ncaa_mfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp.md)
reshaped onto cfbfastR pbp column conventions for cross-source binds.
Published to the `ncaa_mfb_pbp_cfbfastr` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_ncaa_mfb_pbp_cfbfastr(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2013 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2013)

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

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | stats.ncaa.org contest id of the game, as an integer. The ESPN id is in `espn_game_id`. |
| id_play | character | Play id, returned as character (the release stores it as Int64) to match the other pbp loaders. |
| drive_id | integer | Drive id: the `game_id` followed by the `drive_number` padded to two digits. |
| game_play_number | integer | Sequential play number within the game (excludes timeouts/end markers). |
| half_play_number | integer | Sequential play number within the half. |
| drive_play_number | integer | Sequential play number within the drive. |
| drive_number | integer | Sequential drive number within the game, counting both teams' drives. |
| season | integer | Season, as the year it starts in. |
| year | integer | Season, as the year it starts in. |
| week | integer | Game week of the season. |
| period | integer | Period (quarter) number. |
| half | integer | Half of the game: 1 or 2, and 3 for overtime. |
| clock.minutes | integer | Minutes left on the game clock at the start of the play. |
| clock.seconds | integer | Seconds left on the game clock within the minute at the start of the play. |
| TimeSecsRem | integer | Seconds remaining in regulation at the start of the play, counting down from 3600 across all four quarters. |
| Under_two | logical | TRUE when under two minutes remain in the half. |
| pos_team | character | Name of the team with possession on the play. |
| def_pos_team | character | Name of the team defending against the team with possession (`pos_team`). |
| offense_play | character | Name of the team on offense for the play. |
| defense_play | character | Name of the team on defense for the play. |
| home | character | Home team name. |
| away | character | Away team name. |
| pos_team_score | integer | Game score of the team with possession (`pos_team`). |
| def_pos_team_score | integer | Game score of the team defending against the team with possession (`def_pos_team`). |
| offense_score | integer | Game score of the team on offense (`offense_play`). |
| defense_score | integer | Game score of the team on defense (`defense_play`). |
| pos_score_diff | integer | Score margin for the team with possession, `pos_team_score` minus `def_pos_team_score`, negative when it trails. |
| score_pts | integer | Net points on the play for the team in `offense_play` (the kicking team on a kickoff), its points minus the opponent's, such as 6, 3 or 1. Negative when the opponent scores, as on a defensive touchdown or a safety, and 0 when neither team scores. |
| scoring_play | logical | TRUE if the play resulted in a score. |
| scoring | logical | TRUE when the play results in a score (TD, FG, safety, two-point conversion). |
| down | integer | Down of the play, from 1 to 4. |
| distance | integer | Yards to gain for a first down (or to the goal line in goal-to-go situations). |
| yard_line | character | Field position at the start of the play, as the abbreviation of the team whose side of the field it is on plus the yard line, such as ISU35. |
| yards_to_goal | integer | Yards from the line of scrimmage to the opponent's goal line at the start of the play. |
| yards_to_goal_end | integer | Yards remaining to the goal line at the end of the play. |
| Goal_To_Go | logical | TRUE when the play is a goal-to-go situation. |
| log_ydstogo | double | Natural logarithm of the yards to go, so 0.0 means 1 yard to go. |
| yards_gained | integer | Yards gained on the play, negative for a loss. |
| play_type | character | Play type label, such as "Rush" or "Pass Reception". |
| orig_play_type | character | Play type as a lowercase category label, such as `rush`, `extra_point` or `period_marker`. |
| play_text | character | Play description as written on stats.ncaa.org. |
| rush | logical | TRUE when the play is a rush. |
| rush_td | logical | TRUE when the play is a rushing touchdown. |
| pass | logical | TRUE when the play is a pass play. |
| pass_td | logical | TRUE when the play is a passing touchdown. |
| pass_attempt | logical | TRUE when the play counts as a pass attempt. |
| completion | logical | TRUE when the play is a completed pass. |
| target | logical | TRUE when the play has a pass target, meaning a pass thrown to a receiver. |
| sack | logical | TRUE when the quarterback was sacked on the play. |
| sack_vec | logical | TRUE when the quarterback was sacked on the play. |
| int | logical | TRUE when a pass was intercepted on the play. |
| int_td | logical | TRUE when the play had both an interception and a touchdown. Which team scored is not checked. |
| turnover_vec | logical | TRUE when the play is flagged as a turnover. |
| downs_turnover | logical | TRUE when the play ended in a turnover on downs. |
| touchdown | logical | TRUE when a touchdown was scored on the play. |
| td_play | logical | TRUE when a touchdown was scored on the play. |
| safety | logical | TRUE when the play resulted in a safety. |
| fumble_vec | logical | TRUE when there was a fumble on the play. |
| punt | logical | TRUE when the play was a punt. |
| punt_play | logical | TRUE when the play was a punting play. |
| kickoff_play | logical | TRUE when the play was a kickoff. |
| kick_play | logical | TRUE for a kicking play. |
| fg_inds | logical | TRUE when the play was a field goal attempt. |
| fg_made | logical | TRUE when the field goal attempt was good, and FALSE when it was not. |
| punt_blocked | logical | TRUE when the punt was blocked. |
| punt_fair_catch | logical | TRUE when the punt was fielded with a fair catch. |
| firstD_by_yards | logical | TRUE when the play was a first down and no penalty was flagged on it. |
| firstD_by_penalty | logical | TRUE when the play was a first down and a penalty was flagged on it. Whether the penalty caused the first down is not checked. |
| penalty_flag | logical | TRUE when a penalty was called on the play. |
| penalty_no_play | logical | TRUE when a penalty caused the down to be ruled no play. |
| penalty_declined | logical | TRUE when a penalty on the play was declined. |
| penalty_offset | logical | TRUE when penalties on the play offset each other. |
| penalty_text | character | Name of the penalty called on the play, such as Pass Interference. |
| yds_penalty | integer | Length of the penalty on the play, in yards. |
| rusher_player_name | character | Player who ran the ball on the play, as First Last. |
| passer_player_name | character | Player who threw the pass on the play, as First Last. |
| receiver_player_name | character | Receiver the play text names on a pass play, as First Last. |
| interception_player_name | character | Defender who intercepted the pass, as First Last. |
| punter_player_name | character | Player who punted the ball, as First Last. |
| punt_returner_player_name | character | Player named as the returner on a punt, as First Last; can be filled when `yds_punt_return` is null. |
| fg_kicker_player_name | character | Kicker on a field goal attempt, as First Last; can also be filled on rows where `yds_fg` is null. |
| kickoff_player_name | character | Player who kicked off, as First Last. |
| kickoff_returner_player_name | character | Player named as the returner on a kickoff, as First Last. |
| yds_rushed | integer | Yards gained on the rush, negative when the play lost yardage. |
| yds_receiving | integer | Receiving yards gained on the play, negative when the catch lost yardage. |
| yds_sacked | integer | Yards lost on the sack, given as a positive number. |
| yds_punted | integer | Distance of the punt in yards, separate from any return yardage in `yds_punt_return`. |
| yds_punt_return | integer | Yards gained on the punt return. |
| yds_kickoff | integer | Distance of the kickoff in yards, separate from any return yardage in `yds_kickoff_return`. |
| yds_kickoff_return | integer | Yards gained on the kickoff return. |
| yds_int_return | integer | Yards gained on the interception return. |
| yds_fg | integer | Distance of the field goal attempt in yards. |
| drive_result | character | Short code for how the drive ended, such as PUNT, TD or DOWNS. |
| drive_scoring | logical | TRUE when the drive ended in a score. |
| ot_synthesized | logical | Whether the clock and period on an overtime row were filled in, since stats.ncaa.org gives no clock in overtime. |
| lag_pos_team | character | Team in possession on the previous play, the prior row's `pos_team`. |
| lead_pos_team | character | Name of the team in `pos_team` on the next play. |
| lag_play_type | character | Play type description of the previous play, such as Pass Reception. |
| lead_play_type | character | Play type description of the next play, such as Pass Incompletion. |
| lag_play_text | character | Play description text of the previous play. |
| lead_play_text | character | Play description text of the next play. |
| change_of_pos_team | logical | TRUE when possession changes on the play. |
| play_after_turnover | logical | TRUE when the play comes right after a turnover. |
| n_plays_in_game | integer | Number of plays in the game, repeated on every row. |
| espn_game_id | character | ESPN game id matched to the NCAA contest; null when no match was found. |

## Author

Saiem Gilani

## Examples

``` r
# Downloads and parses a whole season of play-by-play.
try(load_ncaa_mfb_pbp_cfbfastr(2013))
#> ── NCAA men's football play-by-play, cfbfastR-shaped from the SportsDataverse da
#> ℹ Data updated: 2027-01-01 03:27:58 UTC
#> # A tibble: 303,880 × 158
#>    game_id id_play  drive_id game_play_number half_play_number drive_play_number
#>      <int> <chr>       <int>            <int>            <int>             <int>
#>  1  688871 6888710… 68887101                1                1                 1
#>  2  688871 6888710… 68887101                2                2                 2
#>  3  688871 6888710… 68887101                3                3                 3
#>  4  688871 6888710… 68887101                4                4                 4
#>  5  688871 6888710… 68887102                5                5                 1
#>  6  688871 6888710… 68887102                6                6                 2
#>  7  688871 6888710… 68887102                7                7                 3
#>  8  688871 6888710… 68887102                8                8                 4
#>  9  688871 6888710… 68887102                9                9                 5
#> 10  688871 6888710… 68887102               10               10                 6
#> # ℹ 303,870 more rows
#> # ℹ 152 more variables: drive_number <int>, season <int>, year <int>,
#> #   week <int>, period <int>, half <int>, clock.minutes <int>,
#> #   clock.seconds <int>, TimeSecsRem <int>, Under_two <lgl>, pos_team <chr>,
#> #   def_pos_team <chr>, offense_play <chr>, defense_play <chr>, home <chr>,
#> #   away <chr>, pos_team_score <int>, def_pos_team_score <int>,
#> #   offense_score <int>, defense_score <int>, pos_score_diff <int>, …
```

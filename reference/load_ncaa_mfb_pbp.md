# **Load NCAA men's football play-by-play (stats.ncaa.org) from the SportsDataverse data repo**

Loads season-level NCAA men's football play-by-play parsed from
stats.ncaa.org by the sdv-py cfb_ncaa_pbp parser. Covers FCS and lower
divisions that ESPN's feed misses; one row per play with drive and
participant context. Published to the `ncaa_mfb_pbp` release tag on the
sportsdataverse-data repo.

For the same plays reshaped onto cfbfastR pbp column conventions (for
binding with
[`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
/
[`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
output), use
[`load_ncaa_mfb_pbp_cfbfastr()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp_cfbfastr.md).

## Usage

``` r
load_ncaa_mfb_pbp(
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
| contest_id | character | stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
| drive_number | integer | Sequence number of the drive within the game, starting at 1 and counting both teams' possessions. |
| play_number | integer | Sequence number of the play within its drive, starting at 1. |
| offense | character | Name of the team in possession on the drive, such as Boise St. |
| drive_result | character | Short code for how the drive containing the play ended, such as TD, PUNT or DOWNS. |
| drive_scored | logical | Whether the possession containing this play ended in points for the offense. |
| down | integer | Down on which the play was run, from 1 to 4. |
| distance | integer | Yards to gain for a first down (or to the goal line in goal-to-go situations). |
| yard_line | character | Ball position at the snap, written as the abbreviation of the team whose side it is on plus the yard line, such as BSU42. |
| yard_line_side | character | Abbreviation of the team whose side of the field the ball is on at the snap, such as MSU. |
| yard_line_number | integer | Yard line at the snap (0-50), on the side given by `yard_line_side`. |
| play_type | character | Play type as a lower-case label, such as `rush`, `pass`, `kickoff`, `punt`, `extra_point` or `drive_start`. |
| clock | character | Game clock display value at the play (`MM:SS`). |
| yards_gained | integer | Yards gained by the offense on the play, negative for a loss. |
| formation | character | Formation named in the play text: "Shotgun", "No Huddle" or "No Huddle-Shotgun". |
| passer | character | Name of the player who threw the pass on the play, usually in "Last,First" form (e.g., "Rourke,Kurtis"). |
| rusher | character | Name of the ball carrier on a rushing play, usually in "Last,First" form (e.g., "Joseph,Lexington"). |
| receiver | character | Name of the targeted or receiving player on a pass play, usually in "Last,First" form (e.g., "Sarratt,Elijah"). |
| kicker | character | Name of the player who kicked off, punted, or attempted the field goal/PAT on this play. |
| punter | character | Name of the player who punted on this play. |
| returner | character | Name of the player who fielded or returned the kickoff or punt on this play. |
| run_direction | character | Direction of the run: "left", "middle" or "right"; null when the play text omits it. |
| qb_scramble | logical | Whether the play was a quarterback scramble; null on plays where it does not apply. |
| pass_complete | logical | Whether a pass attempt on this play was completed. |
| pass_depth | character | Depth of the pass, such as "short" or "deep"; null when the play text omits it. |
| pass_direction | character | Direction of the pass: "left", "middle" or "right"; null when the play text omits it. |
| tackler_1 | character | Name of the primary (first-listed) tackler on the play. |
| tackler_2 | character | Name of the second tackler, when the play text names one. |
| kick_yards | integer | Yards traveled on a kickoff. |
| return_yards | integer | Return yards on a kickoff or punt; null on all other plays and on kicks with no return. |
| punt_yards | integer | Gross yards traveled on a punt, before any return. |
| fg_distance | integer | Distance in yards of a field goal attempt. |
| fg_made | logical | TRUE when the play was a successful field goal. |
| is_first_down | logical | Whether the play resulted in a first down for the offense. |
| is_touchdown | logical | Whether the play resulted in a touchdown. |
| is_safety | logical | Whether the play resulted in a safety. |
| is_fumble | logical | Whether a fumble occurred on the play, regardless of which team recovered it. |
| is_turnover | logical | TRUE when the play is a turnover; null on most other plays. |
| turnover_type | character | Kind of turnover: `interception`, `fumble` or `downs`; null when there was none. |
| out_of_bounds | logical | TRUE when the play text mentions "out of bounds"; null on rows that are not plays. |
| no_play | logical | Whether the play was wiped out by a penalty. |
| fair_catch | logical | Whether the returner called a fair catch on a kickoff or punt. |
| penalty_flag | logical | TRUE when a penalty was called on the play. |
| penalty_team | character | Abbreviation of the penalized team (e.g., "IND"); null when no penalty was recorded. |
| penalty_type | character | Name of the penalty called on the play (e.g., "False Start", "Personal Foul"); null when no penalty occurred. |
| penalty_player | character | Name of the penalized player. |
| penalty_yards | integer | Yards assessed for the penalty on the play; null when no penalty occurred. |
| end_yard_line | character | Ball position at the end of the play, written as the abbreviation of the team whose side it is on plus the yard line, such as BSU34. |
| play_text | character | Play description as written on stats.ncaa.org. |
| espn_game_id | character | ESPN game id matched to the NCAA contest; null when no match was found. |
| season | integer | Season, as the year it starts in. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_ncaa_mfb_pbp(2013))
#> ── NCAA men's football play-by-play (stats.ncaa.org) from the SportsDataverse da
#> ℹ Data updated: 2026-12-26 00:42:42 UTC
#> # A tibble: 344,180 × 51
#>    contest_id drive_number play_number offense drive_result drive_scored  down
#>    <chr>             <int>       <int> <chr>   <chr>        <lgl>        <int>
#>  1 688871                1           1 UCF     TD           TRUE             1
#>  2 688871                1           2 UCF     TD           TRUE             1
#>  3 688871                1           3 UCF     TD           TRUE             2
#>  4 688871                1           4 UCF     TD           TRUE             1
#>  5 688871                2           1 Akron   PUNT         FALSE            1
#>  6 688871                2           2 Akron   PUNT         FALSE            1
#>  7 688871                2           3 Akron   PUNT         FALSE            1
#>  8 688871                2           4 Akron   PUNT         FALSE            2
#>  9 688871                2           5 Akron   PUNT         FALSE            3
#> 10 688871                2           6 Akron   PUNT         FALSE            1
#> # ℹ 344,170 more rows
#> # ℹ 44 more variables: distance <int>, yard_line <chr>, yard_line_side <chr>,
#> #   yard_line_number <int>, play_type <chr>, clock <chr>, yards_gained <int>,
#> #   formation <chr>, passer <chr>, rusher <chr>, receiver <chr>, kicker <chr>,
#> #   punter <chr>, returner <chr>, run_direction <chr>, qb_scramble <lgl>,
#> #   pass_complete <lgl>, pass_depth <chr>, pass_direction <chr>,
#> #   tackler_1 <chr>, tackler_2 <chr>, kick_yards <int>, return_yards <int>, …
# }
```

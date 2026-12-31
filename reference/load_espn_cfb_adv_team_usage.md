# **Load ESPN college football team usage by game from the SportsDataverse data repo**

Loads offensive usage from ESPN play-by-play, one row per game and
offense: plays, rushes, targets, EPA, success, third downs against an
expected rate, and red-zone and scoring-opportunity trips and points.
[`load_cfb_usage_teams()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_teams.md)
has the same plays summed by season, and
[`load_espn_cfb_adv_player_usage()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_adv_player_usage.md)
the players' part of each game. Published to the
`espn_cfb_adv_team_usage` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_adv_team_usage(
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

|  |  |  |
|----|----|----|
| col_name | types | description |
| pos_team_id | integer | ESPN team id of the offense (possession team) on the plays counted. |
| pos_team | character | Display name of the offense, from the season's schedule, such as "Georgia Bulldogs". |
| plays | integer | The offense's standing scrimmage plays (scrimmage_play true, not NAified by a penalty) in this game. |
| rushes | integer | Of those plays, the rushes (rush flag). |
| targets | integer | Of those plays, the pass targets (target flag), whether or not a receiver was named. |
| completions | integer | Of those plays, the completed passes (completion flag). |
| touches | integer | The offense's rushes plus completions in this game on standing scrimmage plays, a play flagged as both counting once – team_touches on the game's player rows. |
| first_downs | integer | Of those plays, the ones that created a first down (first_down_created); a touchdown is one only past the line to gain. |
| touchdowns | integer | Offensive touchdowns scored on those plays (a defensive return score is excluded). |
| explosive_plays | integer | Of those plays, the ones flagged EPA_explosive on the play-by-play. |
| successful_plays | integer | Of those plays, the ones flagged EPA_success on the play-by-play. |
| epa | double | Play EPA summed over those plays. |
| third_down_opportunities | integer | Third-down standing scrimmage plays with a known yards to go in this game. |
| third_down_conversions | integer | Of those third downs, the ones converted (a first down or an offensive touchdown). |
| third_down_expected | double | Expected conversions on those third downs: a third-down curve (conversion rate by yards to go, clipped to 1-25) summed over them; NA when the team had no third down or no curve was loaded. The curve is fitted on 2022-2025: on third and 1-3 it is 3.6 points too high in 2004-2013 and 1.4 in 2014-2021, and on third and 8 or more 1.2 too high in 2026 so far. |
| rz_plays | integer | Standing scrimmage plays the offense snapped in the red zone (20 or fewer yards to the end zone) in this game; every rz\_\* column except rz_touches is NA when it ran none. |
| rz_successes | integer | Red-zone plays flagged EPA_success. |
| rz_epa | double | Play EPA summed over the red-zone plays. |
| rz_touchdowns | integer | Red-zone plays that scored an offensive touchdown. |
| rz_targets | integer | Red-zone plays that were pass targets. |
| rz_rushes | integer | Red-zone plays that were rushes. |
| rz_touches | integer | The offense's rushes plus completions snapped in the red zone in this game – team_rz_touches on the game's player rows; 0 when it ran no red-zone play. |
| rz_trips | integer | Drives with at least one standing scrimmage play in the red zone. |
| rz_points | double | Drive points summed over the red-zone trips: 7 for a drive whose drive.result is TD, 3 for FG, else 0. |
| rz_touchdown_rate | double | rz_touchdowns / rz_trips: red-zone touchdowns per trip. |
| rz_points_per_trip | double | rz_points / rz_trips. |
| rz_success_rate | double | rz_successes / rz_plays. |
| rz_epa_per_play | double | Red-zone EPA per play in this game, rz_epa / rz_plays; NA when the offense ran no red-zone play. |
| so_plays | integer | Standing scrimmage plays the offense snapped in scoring-opportunity territory (40 or fewer yards to the end zone) in this game; every so\_\* column except so_touches is NA when it ran none. |
| so_successes | integer | Scoring-opportunity plays flagged EPA_success. |
| so_epa | double | Play EPA summed over the scoring-opportunity plays. |
| so_touchdowns | integer | Scoring-opportunity plays that scored an offensive touchdown. |
| so_targets | integer | Scoring-opportunity plays that were pass targets. |
| so_rushes | integer | Scoring-opportunity plays that were rushes. |
| so_touches | integer | The offense's rushes plus completions snapped in scoring-opportunity territory in this game (scoring_opp: 40 or fewer yards to the end zone); 0 when it ran no play there. |
| so_trips | integer | Drives with at least one standing scrimmage play in scoring-opportunity territory. |
| so_points | double | Drive points summed over the scoring-opportunity trips: 7 for a drive whose drive.result is TD, 3 for FG, else 0. |
| so_touchdown_rate | double | so_touchdowns / so_trips: scoring-opportunity touchdowns per trip. |
| so_points_per_trip | double | so_points / so_trips. |
| so_success_rate | double | so_successes / so_plays. |
| so_epa_per_play | double | Scoring-opportunity EPA per play in this game, so_epa / so_plays; NA when the offense ran no play at or inside the opponent's 40. |
| success_rate | double | successful_plays / plays for this game. |
| explosive_rate | double | explosive_plays / plays for this game. |
| epa_per_play | double | epa / plays for this game. |
| third_down_rate | double | third_down_conversions / third_down_opportunities for this game; NA with no third down. |
| third_down_over_expected | double | third_down_conversions minus third_down_expected for this game: conversions above the distance-adjusted expectation. |
| game_id | integer | ESPN game id. |
| season | integer | Season of the game (the calendar year it started in). |
| week | integer | ESPN week number of the game; the table has no season_type column. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_adv_team_usage(2024))
#> ── ESPN college football team usage by game from the SportsDataverse data repo ─
#> ℹ Data updated: 2026-12-31 06:54:50 UTC
#> # A tibble: 1,892 × 49
#>    pos_team_id pos_team     plays rushes targets completions touches first_downs
#>          <int> <chr>        <int>  <int>   <int>       <int>   <int>       <int>
#>  1          48 Delaware Bl…    68     27      41          29      56          22
#>  2        2803 Bryant Bull…    62     23      36          19      42          15
#>  3         149 Montana Gri…    58     31      26          14      45          21
#>  4        2623 Missouri St…    73     30      39          23      53          20
#>  5        2449 North Dakot…    63     40      23          17      57          19
#>  6        2634 Tennessee S…    53     26      24          16      42          10
#>  7          48 Delaware Bl…    77     35      41          22      57          26
#>  8        2448 North Carol…    65     26      34          18      44          17
#>  9        2193 East Tennes…    53     36      16           6      42          17
#> 10        2449 North Dakot…    76     40      33          20      60          24
#> # ℹ 1,882 more rows
#> # ℹ 41 more variables: touchdowns <int>, explosive_plays <int>,
#> #   successful_plays <int>, epa <dbl>, third_down_opportunities <int>,
#> #   third_down_conversions <int>, third_down_expected <dbl>, rz_plays <int>,
#> #   rz_successes <int>, rz_epa <dbl>, rz_touchdowns <int>, rz_targets <int>,
#> #   rz_rushes <int>, rz_touches <int>, rz_trips <int>, rz_points <dbl>,
#> #   rz_touchdown_rate <dbl>, rz_points_per_trip <dbl>, rz_success_rate <dbl>, …
# }
```

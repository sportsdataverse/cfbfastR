# **Load ESPN college football team usage from the SportsDataverse data repo**

Loads season-level offensive usage, one row per team: plays, rushes and
passes, red-zone and scoring-opportunity plays, third downs, EPA and
rates per play. Published to the `espn_cfb_usage_teams` release tag on
the sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_teams(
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
| season | integer | Season the rows were summed over, keyed by the season's starting calendar year – the same season stamp the released play-by-play carries. |
| pos_team_id | integer | ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| plays | integer | Standing scrimmage plays the offense ran (plays nullified by penalty are excluded). |
| rushes | integer | Rushing plays among the standing scrimmage plays. |
| targets | integer | Pass plays with a targeted receiver (the target flag). |
| completions | integer | Completed passes among the standing scrimmage plays. |
| first_downs | integer | Scrimmage plays that created a first down (first_down_created). |
| touchdowns | integer | Scrimmage plays that scored an offensive touchdown. |
| explosive_plays | integer | Scrimmage plays flagged EPA_explosive on the play-by-play. |
| successful_plays | integer | Scrimmage plays flagged EPA_success (positive EPA) on the play-by-play. |
| epa | double | Play EPA summed over the standing scrimmage plays. |
| third_down_opportunities | integer | Third-down scrimmage plays with a known distance. |
| third_down_conversions | integer | Third-down plays that produced a first down or an offensive touchdown. |
| third_down_expected | double | Expected third-down conversions: the league's bundled third-down yards-to-go conversion curve summed over the third-down plays; null when no curve was available. |
| rz_plays | integer | Scrimmage plays snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
| rz_successes | integer | Red-zone plays flagged EPA_success. |
| rz_epa | double | Play EPA summed over the red-zone plays. |
| rz_touchdowns | integer | Red-zone plays that scored an offensive touchdown. |
| rz_targets | integer | Red-zone pass plays with a targeted receiver. |
| rz_rushes | integer | Red-zone rushing plays. |
| rz_trips | integer | Drives with at least one red-zone play. |
| rz_points | double | Drive points (touchdown 7, field goal 3, from drive.result) summed over the drives that reached the red zone. |
| so_plays | integer | Scrimmage plays snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
| so_successes | integer | Scoring-opportunity plays flagged EPA_success. |
| so_epa | double | Play EPA summed over the scoring-opportunity plays. |
| so_touchdowns | integer | Scoring-opportunity plays that scored an offensive touchdown. |
| so_targets | integer | Scoring-opportunity pass plays with a targeted receiver. |
| so_rushes | integer | Scoring-opportunity rushing plays. |
| so_trips | integer | Drives with at least one play snapped in scoring-opportunity territory (the opponent's 40). |
| so_points | double | Drive points (touchdown 7, field goal 3, from drive.result) summed over the drives that reached the opponent's 40. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| success_rate | double | successful_plays / plays; null with no plays. |
| explosive_rate | double | explosive_plays / plays; null with no plays. |
| epa_per_play | double | epa / plays; null with no plays. |
| third_down_rate | double | third_down_conversions / third_down_opportunities; null with no third downs. |
| third_down_over_expected | double | third_down_conversions minus third_down_expected: conversions above the distance-adjusted expectation; null when no curve was available. |
| rz_touchdown_rate | double | rz_touchdowns / rz_trips: touchdowns per red-zone trip; null with no trips. |
| rz_points_per_trip | double | rz_points / rz_trips; null with no trips. |
| rz_success_rate | double | rz_successes / rz_plays; null with no red-zone plays. |
| rz_epa_per_play | double | rz_epa / rz_plays; null with no red-zone plays. |
| so_touchdown_rate | double | so_touchdowns / so_trips: touchdowns per scoring-opportunity trip; null with no trips. |
| so_points_per_trip | double | so_points / so_trips; null with no trips. |
| so_success_rate | double | so_successes / so_plays; null with no scoring-opportunity plays. |
| so_epa_per_play | double | so_epa / so_plays; null with no scoring-opportunity plays. |
| touches | integer | Rushes plus completions among the standing scrimmage plays – the team's total over the season's games; a player's team_touches is the same total over the player's games with an attributed rush or target. |
| rz_touches | integer | Red-zone rushes plus completions (rz_play: 20 or fewer yards to the end zone at the snap) – the team's total over the season's games; a player's team_rz_touches is the same total over the player's games with an attributed rush or target. |
| so_touches | integer | Scoring-opportunity rushes plus completions (scoring_opp: 40 or fewer yards to the end zone at the snap). |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_teams(2024))
#> ── ESPN college football team usage from the SportsDataverse data repo ─────────
#> ℹ Data updated: 2026-12-30 06:39:23 UTC
#> # A tibble: 235 × 48
#>    season pos_team_id pos_team      plays rushes targets completions first_downs
#>     <int>       <int> <chr>         <int>  <int>   <int>       <int>       <int>
#>  1   2024          48 Delaware Blu…   768    361     391         236         236
#>  2   2024        2803 Bryant Bulld…    62     23      36          19          15
#>  3   2024         149 Montana Griz…    58     31      26          14          21
#>  4   2024        2623 Missouri Sta…   745    321     385         264         239
#>  5   2024        2449 North Dakota…  1026    618     388         278         323
#>  6   2024        2634 Tennessee St…    53     26      24          16          10
#>  7   2024        2448 North Caroli…   134     67      59          33          40
#>  8   2024        2193 East Tenness…   113     73      36          17          32
#>  9   2024        2815 Lindenwood L…   107     48      55          32          28
#> 10   2024          16 Sacramento S…   754    332     412         252         217
#> # ℹ 225 more rows
#> # ℹ 40 more variables: touchdowns <int>, explosive_plays <int>,
#> #   successful_plays <int>, epa <dbl>, third_down_opportunities <int>,
#> #   third_down_conversions <int>, third_down_expected <dbl>, rz_plays <int>,
#> #   rz_successes <int>, rz_epa <dbl>, rz_touchdowns <int>, rz_targets <int>,
#> #   rz_rushes <int>, rz_trips <int>, rz_points <dbl>, so_plays <int>,
#> #   so_successes <int>, so_epa <dbl>, so_touchdowns <int>, so_targets <int>, …
# }
```

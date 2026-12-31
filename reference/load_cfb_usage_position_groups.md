# **Load ESPN college football position group usage from the SportsDataverse data repo**

Loads season-level offensive usage, one row per position group and team:
the same counts, rates and shares as
[`load_cfb_usage_players()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_players.md)
summed over each group. Needs ESPN play participants, so rows exist only
for seasons whose play-by-play carried player positions (2014 on). The
rush / target EPA split, depth of target and red-zone shares are added
as `NA` when a season's file predates them, and the documented columns
come first in the documented order. Published to the
`espn_cfb_usage_position_groups` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_usage_position_groups(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2014 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2014)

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
| position_group | character | Position group the row sums (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...), resolved from the play participants' ESPN position ids; null collects the players whose participant rows carried no position. |
| rushes | integer | Rushing attempts on which the position group was the rusher, on standing scrimmage plays (plays nullified by penalty are excluded). |
| targets | integer | Pass targets on which the position group was the receiver, complete or not, on standing scrimmage plays. |
| receptions | integer | Targets the position group caught (completed passes). |
| touches | integer | Rushes plus receptions. |
| opportunities | integer | Rushes plus targets – the denominator of the per-opportunity rates. |
| rush_yards | double | Yards gained on the position group's rushes (yds_rushed, falling back to the play's statYardage). |
| receiving_yards | double | Yards gained on the position group's receptions (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
| first_downs | integer | Rushes and targets of the position group that created a first down (first_down_created). |
| touchdowns | integer | Rushes and targets of the position group that scored an offensive touchdown. |
| fd_or_td | integer | Rushes and targets of the position group that produced a first down or an offensive touchdown (a play counts once even when both flags are set). |
| explosive_plays | integer | Rushes and targets of the position group flagged EPA_explosive on the play-by-play. |
| successful_plays | integer | Rushes and targets of the position group flagged EPA_success (positive EPA) on the play-by-play. |
| epa | double | Play EPA summed over the position group's rushes and targets. |
| rush_epa | double | Play EPA summed over the position group's rushes, the rush part of epa (a rush with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
| target_epa | double | Play EPA summed over the position group's targets, the target part of epa (a target with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
| rz_rushes | integer | Rushes by the position group snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
| rz_targets | integer | Targets of the position group snapped in the red zone. |
| rz_touches | integer | Touches (rushes plus receptions) by the position group snapped in the red zone. |
| rz_touchdowns | integer | Red-zone rushes and targets of the position group that scored an offensive touchdown. |
| so_rushes | integer | Rushes by the position group snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
| so_targets | integer | Targets of the position group snapped in scoring-opportunity territory. |
| so_touches | integer | Touches (rushes plus receptions) by the position group snapped in scoring-opportunity territory. |
| so_touchdowns | integer | Scoring-opportunity rushes and targets of the position group that scored an offensive touchdown. |
| third_down_opportunities | integer | Rushes and targets of the position group that came on third down. |
| third_down_conversions | integer | Third-down rushes and targets of the position group that converted (a first down or an offensive touchdown). |
| third_down_expected | double | Expected third-down conversions for the position group: the league's bundled third-down yards-to-go conversion curve summed over the third-down opportunities; null when no curve was available. |
| team_targets | integer | The team's targets over the same games, counting every standing scrimmage target whether or not a receiver was attributed – the denominator of target_share. |
| team_first_downs | integer | The team's first downs created on standing scrimmage plays over the same games – the denominator of first_down_share. |
| team_touches | integer | The team's rushes plus completions over the same games – the denominator of touch_share. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| fd_td_rate | double | fd_or_td / opportunities: the share of opportunities that produced a first down or an offensive touchdown; null with no opportunities. |
| explosive_rate | double | explosive_plays / opportunities; null with no opportunities. |
| success_rate | double | successful_plays / opportunities; null with no opportunities. |
| epa_per_opportunity | double | epa / opportunities; null with no opportunities. |
| rz_touchdown_rate | double | rz_touchdowns / rz_touches; null with no red-zone touches. |
| so_touchdown_rate | double | so_touchdowns / so_touches; null with no scoring-opportunity touches. |
| third_down_rate | double | third_down_conversions / third_down_opportunities; null with no third downs. |
| third_down_over_expected | double | third_down_conversions minus third_down_expected: conversions above the distance-adjusted expectation; null when no curve was available. |
| epa_per_rush | double | rush_epa / rushes; null with no rushes or when rush_epa is null. |
| epa_per_target | double | target_epa / targets; null with no targets or when target_epa is null. It counts only targets whose named receiver has a position group. The play-by-play names the receiver on nearly every completion but not on every incompletion, so it runs above a rate over all of the team's targets in every season; the named targets are 65-68% caught in 2014-2020 and 2025 (the team completion rate is 56-62%) and 74-89% in 2021-2024. |
| target_share | double | targets / team_targets: the position group's share of the team's targets over the same games. |
| first_down_share | double | first_downs / team_first_downs: the position group's share of the team's first downs. |
| touch_share | double | touches / team_touches: the position group's share of the team's touches. |
| air_yards | double | Air yards summed over the position group's targets that carry them (the play's air_yards: yards from the line of scrimmage to the catch or thrown-to spot the play text names); a target with no spot, such as most interceptions, adds nothing – the numerator of adot. |
| air_yards_targets | integer | The position group's targets that carry air yards – the denominator of adot; at most targets, fewer where the play text names no catch or thrown-to spot. |
| team_rz_touches | integer | The team's red-zone touches (rushes plus completions on standing scrimmage plays snapped 20 or fewer yards from the end zone, the rz_touches definition) over the same games, whether or not a player was attributed – the denominator of rz_touch_share. |
| team_rz_targets | integer | The team's red-zone targets (standing scrimmage targets snapped 20 or fewer yards from the end zone) over the same games, whether or not a receiver was attributed – the denominator of rz_target_share. |
| adot | double | Average depth of target: air_yards / air_yards_targets, the summed air yards over the targets that carry them (a season value is never a mean of game averages); null with no such target. |
| rz_touch_share | double | rz_touches / team_rz_touches: the position group's share of the team's red-zone touches; null with no team red-zone touches. |
| rz_target_share | double | rz_targets / team_rz_targets: the position group's share of the team's red-zone targets; null with no team red-zone targets. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_position_groups(2024))
#> ── ESPN college football position group usage from the SportsDataverse data repo
#> ℹ Data updated: 2026-12-31 06:54:28 UTC
#> # A tibble: 1,050 × 54
#>    season pos_team_id pos_team  position_group rushes targets receptions touches
#>     <int>       <int> <chr>     <chr>           <int>   <int>      <int>   <int>
#>  1   2024          48 Delaware… QB                 66       1          1      67
#>  2   2024          48 Delaware… RB                282      33         33     315
#>  3   2024          48 Delaware… TE                  0      20         20      20
#>  4   2024          48 Delaware… WR                 12     182        182     194
#>  5   2024        2803 Bryant B… QB                  2       0          0       2
#>  6   2024        2803 Bryant B… RB                 21       5          5      26
#>  7   2024        2803 Bryant B… TE                  0       5          5       5
#>  8   2024        2803 Bryant B… WR                  0       9          9       9
#>  9   2024         149 Montana … QB                  7       0          0       7
#> 10   2024         149 Montana … RB                 24       6          6      30
#> # ℹ 1,040 more rows
#> # ℹ 46 more variables: opportunities <int>, rush_yards <dbl>,
#> #   receiving_yards <dbl>, first_downs <int>, touchdowns <int>, fd_or_td <int>,
#> #   explosive_plays <int>, successful_plays <int>, epa <dbl>, rush_epa <dbl>,
#> #   target_epa <dbl>, rz_rushes <int>, rz_targets <int>, rz_touches <int>,
#> #   rz_touchdowns <int>, so_rushes <int>, so_targets <int>, so_touches <int>,
#> #   so_touchdowns <int>, third_down_opportunities <int>, …
# }
```

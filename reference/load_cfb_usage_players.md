# **Load ESPN college football player usage from the SportsDataverse data repo**

Loads season-level offensive usage, one row per player and team: rushes,
targets, touches, red-zone and scoring-opportunity usage, third downs,
EPA (split into rush and target EPA), depth of target and the player's
share of the team's targets, first downs, touches and red-zone work.
`position_group` is null for seasons whose play-by-play carried no
participant positions (2004-2013). ESPN's text names the spot a throw
went to from 2025, so `air_yards` is 0 and `adot` is `NA` for nearly
every player before then. The rush / target EPA split, depth of target
and red-zone shares are added as `NA` when a season's file predates
them, and the documented columns come first in the documented order.
Published to the `espn_cfb_usage_players` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_players(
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
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| position_group | character | Position group of the player (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...) resolved from the play participants' ESPN position ids; null when no participant row carried a position for the player; the season row carries his most frequent non-null group, so a game with no group does not split his season. |
| rushes | integer | Rushing attempts on which the player was the rusher, on standing scrimmage plays (plays nullified by penalty are excluded). |
| targets | integer | Pass targets on which the player was the receiver, complete or not, on standing scrimmage plays. |
| receptions | integer | Targets the player caught (completed passes). |
| touches | integer | Rushes plus receptions. |
| opportunities | integer | Rushes plus targets – the denominator of the per-opportunity rates. |
| rush_yards | double | Yards gained on the player's rushes (yds_rushed, falling back to the play's statYardage). |
| receiving_yards | double | Yards gained on the player's receptions (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
| first_downs | integer | Rushes and targets of the player that created a first down (first_down_created). |
| touchdowns | integer | Rushes and targets of the player that scored an offensive touchdown. |
| fd_or_td | integer | Rushes and targets of the player that produced a first down or an offensive touchdown (a play counts once even when both flags are set). |
| explosive_plays | integer | Rushes and targets of the player flagged EPA_explosive on the play-by-play. |
| successful_plays | integer | Rushes and targets of the player flagged EPA_success (positive EPA) on the play-by-play. |
| epa | double | Play EPA summed over the player's rushes and targets. |
| rush_epa | double | Play EPA summed over the player's rushes, the rush part of epa (a rush with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
| target_epa | double | Play EPA summed over the player's targets, the target part of epa (a target with no EPA adds 0). Null for a season whose release was built before the rush / target split. |
| rz_rushes | integer | Rushes by the player snapped in the red zone (rz_play: 20 or fewer yards to the end zone at the snap). |
| rz_targets | integer | Targets of the player snapped in the red zone. |
| rz_touches | integer | Touches (rushes plus receptions) by the player snapped in the red zone. |
| rz_touchdowns | integer | Red-zone rushes and targets of the player that scored an offensive touchdown. |
| so_rushes | integer | Rushes by the player snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone at the snap). |
| so_targets | integer | Targets of the player snapped in scoring-opportunity territory. |
| so_touches | integer | Touches (rushes plus receptions) by the player snapped in scoring-opportunity territory. |
| so_touchdowns | integer | Scoring-opportunity rushes and targets of the player that scored an offensive touchdown. |
| third_down_opportunities | integer | Rushes and targets of the player that came on third down. |
| third_down_conversions | integer | Third-down rushes and targets of the player that converted (a first down or an offensive touchdown). |
| third_down_expected | double | Expected third-down conversions for the player: the league's bundled third-down yards-to-go conversion curve summed over the third-down opportunities; null when no curve was available. |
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
| epa_per_target | double | target_epa / targets; null with no targets or when target_epa is null. It counts only targets with a named receiver. The play-by-play names the receiver on nearly every completion but not on every incompletion, so it runs above a rate over all of the team's targets in every season; the named targets are 65-71% caught in most seasons (the team completion rate is 56-62%), 74-89% in 2008 and 2021-2024, and 99.7% in 2004. |
| target_share | double | targets / team_targets: the player's share of the team's targets over the same games. |
| first_down_share | double | first_downs / team_first_downs: the player's share of the team's first downs. |
| touch_share | double | touches / team_touches: the player's share of the team's touches. |
| air_yards | double | Air yards summed over the player's targets that carry them (the play's air_yards: yards from the line of scrimmage to the catch or thrown-to spot the play text names); a target with no spot, such as most interceptions, adds nothing – the numerator of adot. |
| air_yards_targets | integer | The player's targets that carry air yards – the denominator of adot; at most targets, fewer where the play text names no catch or thrown-to spot. |
| team_rz_touches | integer | The team's red-zone touches (rushes plus completions on standing scrimmage plays snapped 20 or fewer yards from the end zone, the rz_touches definition) over the same games, whether or not a player was attributed – the denominator of rz_touch_share. |
| team_rz_targets | integer | The team's red-zone targets (standing scrimmage targets snapped 20 or fewer yards from the end zone) over the same games, whether or not a receiver was attributed – the denominator of rz_target_share. |
| adot | double | Average depth of target: air_yards / air_yards_targets, the summed air yards over the targets that carry them (a season value is never a mean of game averages); null with no such target. |
| rz_touch_share | double | rz_touches / team_rz_touches: the player's share of the team's red-zone touches; null with no team red-zone touches. |
| rz_target_share | double | rz_targets / team_rz_targets: the player's share of the team's red-zone targets; null with no team red-zone targets. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_players(2024))
#> ── ESPN college football player usage from the SportsDataverse data repo ───────
#> ℹ Data updated: 2026-12-31 06:54:26 UTC
#> # A tibble: 4,150 × 56
#>    season pos_team_id pos_team       player_id player_name position_group rushes
#>     <int>       <int> <chr>              <int> <chr>       <chr>           <int>
#>  1   2024          48 Delaware Blue…   4428806 Quincy Wat… RB                 37
#>  2   2024          48 Delaware Blue…   4682748 Max Patter… WR                  1
#>  3   2024          48 Delaware Blue…   4686771 Caleb Faur… TE                  0
#>  4   2024          48 Delaware Blue…   4690298 Jake Thaw   WR                  2
#>  5   2024          48 Delaware Blue…   4694302 Marcus Yar… RB                133
#>  6   2024          48 Delaware Blue…   4694404 Nick Laboy  WR                  0
#>  7   2024          48 Delaware Blue…   4726152 JoJo Bermu… WR                  4
#>  8   2024          48 Delaware Blue…   4876989 Jalyn Witc… WR                  0
#>  9   2024          48 Delaware Blue…   5086952 Jo Silver   RB                 69
#> 10   2024          48 Delaware Blue…   5086972 Kaelin Cos… RB                 10
#> # ℹ 4,140 more rows
#> # ℹ 49 more variables: targets <int>, receptions <int>, touches <int>,
#> #   opportunities <int>, rush_yards <dbl>, receiving_yards <dbl>,
#> #   first_downs <int>, touchdowns <int>, fd_or_td <int>, explosive_plays <int>,
#> #   successful_plays <int>, epa <dbl>, rush_epa <dbl>, target_epa <dbl>,
#> #   rz_rushes <int>, rz_targets <int>, rz_touches <int>, rz_touchdowns <int>,
#> #   so_rushes <int>, so_targets <int>, so_touches <int>, so_touchdowns <int>, …
# }
```

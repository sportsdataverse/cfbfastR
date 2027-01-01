# **Load ESPN college football player usage by game from the SportsDataverse data repo**

Loads rushing and receiving usage from ESPN play-by-play, one row per
game, offense and rusher or receiver: rushes, targets, yards, first
downs, touchdowns, EPA, red-zone and scoring-opportunity work, third
downs, and shares of the team's totals.
[`load_cfb_usage_players()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_players.md)
has the same plays summed by season.

Shares and rates use that game's counts; for a season rate, sum the
counts and divide. A player the plays name without an id is kept by name
with an `NA` `player_id`. `adot` needs air yards, which the play text
gives in nearly every game from 2026, some of 2025 and almost none
before; it is `NA` elsewhere. `position_group` is `NA` in 2004-2013.
Both keep their type in every season. Published to the
`espn_cfb_adv_player_usage` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_espn_cfb_adv_player_usage(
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
| rushes | integer | Rushes by the player in this game, on standing scrimmage plays (scrimmage_play true, not NAified by a penalty). |
| targets | integer | Pass targets on which the player was the named receiver in this game, complete or not, on standing scrimmage plays. |
| receptions | integer | Targets the player caught (completions) in this game. |
| touches | integer | Rushes plus receptions in this game. |
| opportunities | integer | Rushes plus targets in this game – the denominator of the per-opportunity rates (at least 1 on every row). |
| rush_yards | double | Yards on the player's rushes in this game (yds_rushed, falling back to the play's statYardage); can be negative. |
| receiving_yards | double | Yards on the player's receptions in this game (yds_receiving, falling back to statYardage); an incomplete target adds 0. |
| first_downs | integer | The player's rushes and targets in this game that created a first down (first_down_created); a touchdown is one only past the line to gain. |
| touchdowns | integer | The player's rushes and targets in this game that scored an offensive touchdown (a defensive return score is excluded). |
| fd_or_td | integer | The player's rushes and targets in this game that produced a first down or an offensive touchdown, each play counted once. |
| explosive_plays | integer | The player's rushes and targets in this game flagged EPA_explosive on the play-by-play. |
| successful_plays | integer | The player's rushes and targets in this game flagged EPA_success on the play-by-play. |
| epa | double | Play EPA summed over the player's rushes and targets in this game (a play with no EPA adds 0). |
| rush_epa | double | Play EPA summed over the player's rushes in this game – the rush part of epa. |
| target_epa | double | Play EPA summed over the player's targets in this game, incompletions included – the target part of epa. |
| rz_rushes | integer | The player's rushes in this game snapped in the red zone (rz_play: 20 or fewer yards to the end zone). |
| rz_targets | integer | The player's targets in this game snapped in the red zone. |
| rz_touches | integer | The player's touches (rushes plus receptions) in this game snapped in the red zone. |
| rz_touchdowns | integer | The player's red-zone rushes and targets in this game that scored an offensive touchdown. |
| air_yards | double | Air yards summed over the player's targets in this game that carry them (yards from the line of scrimmage to the catch or thrown-to spot the play text names) – the numerator of adot. 0 when no target carries one: the play text names the spot in nearly every game of 2026, in under half the games of 2025, and in almost none before. |
| air_yards_targets | integer | The player's targets in this game that carry air yards – the denominator of adot. 0 in nearly every game before 2025, where the play text names no spot. |
| so_rushes | integer | The player's rushes in this game snapped in scoring-opportunity territory (scoring_opp: 40 or fewer yards to the end zone). |
| so_targets | integer | The player's targets in this game snapped in scoring-opportunity territory. |
| so_touches | integer | The player's touches (rushes plus receptions) in this game snapped in scoring-opportunity territory. |
| so_touchdowns | integer | The player's scoring-opportunity rushes and targets in this game that scored an offensive touchdown. |
| third_down_opportunities | integer | The player's rushes and targets in this game that came on third down. |
| third_down_conversions | integer | Of those third-down plays, the ones that converted (a first down or an offensive touchdown). |
| third_down_expected | double | Expected conversions on those third-down plays: a third-down curve (conversion rate by yards to go, clipped to 1-25) summed over them; NA when there was no third-down play in this game. The curve is fitted on 2022-2025: on third and 1-3 it is 3.6 points too high in 2004-2013 and 1.4 in 2014-2021, and on third and 8 or more 1.2 too high in 2026 so far. |
| fd_td_rate | double | fd_or_td / opportunities for this game: the share of opportunities that produced a first down or an offensive touchdown. |
| explosive_rate | double | explosive_plays / opportunities for this game. |
| success_rate | double | successful_plays / opportunities for this game. |
| epa_per_opportunity | double | epa / opportunities for this game. |
| epa_per_rush | double | rush_epa / rushes for this game; NA when there was no rush. |
| epa_per_target | double | target_epa / targets for this game; NA when there was no target. |
| adot | double | Average depth of target: air_yards / air_yards_targets for this game; NA when no target carries air yards, which is nearly every row before 2025. |
| rz_touchdown_rate | double | rz_touchdowns / rz_touches for this game; NA when there was no red-zone touch. |
| so_touchdown_rate | double | so_touchdowns / so_touches for this game; NA when there was no scoring-opportunity touch. |
| third_down_rate | double | third_down_conversions / third_down_opportunities for this game; NA when there was no third-down play. |
| third_down_over_expected | double | third_down_conversions minus third_down_expected for this game; NA when there was no third-down play. |
| team_targets | integer | The offense's targets in this game on every standing scrimmage play, whether or not a receiver was named – the denominator of target_share. |
| team_first_downs | integer | The offense's first downs created on standing scrimmage plays in this game – the denominator of first_down_share. |
| team_touches | integer | The offense's rushes plus completions in this game – the denominator of touch_share. |
| team_rz_touches | integer | The offense's rushes plus completions snapped in the red zone in this game (20 or fewer yards to the end zone), whether or not a player was named – the denominator of rz_touch_share. |
| team_rz_targets | integer | The offense's targets snapped in the red zone in this game, whether or not a receiver was named – the denominator of rz_target_share. |
| target_share | double | targets / team_targets: the player's share of the offense's targets in this game. |
| first_down_share | double | first_downs / team_first_downs: the player's share of the offense's first downs in this game. |
| touch_share | double | touches / team_touches: the player's share of the offense's touches in this game. |
| rz_touch_share | double | rz_touches / team_rz_touches: the player's share of the offense's red-zone touches in this game; NA when the offense had none. |
| rz_target_share | double | rz_targets / team_rz_targets: the player's share of the offense's red-zone targets in this game; NA when the offense had none. |
| player_id | integer | ESPN athlete id of the rusher or receiver; NA when the play-by-play named him without an id. |
| player_name | character | Rusher or receiver name as carried on the plays; can be abbreviated ("C.Kouemi") or a team name. |
| position_group | character | Position group: QB, RB, WR, TE, OL, DL, LB, DB or ST, from the play participants or the game roster; NA when neither lists the player, which is every row of 2004-2013. |
| game_id | integer | ESPN game id. |
| season | integer | Season of the game (the calendar year it started in). |
| week | integer | ESPN week number of the game; the table has no season_type column. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_adv_player_usage(2024))
#> ── ESPN college football player usage by game from the SportsDataverse data repo
#> ℹ Data updated: 2027-01-01 02:51:33 UTC
#> # A tibble: 19,827 × 57
#>    pos_team_id pos_team          rushes targets receptions touches opportunities
#>          <int> <chr>              <int>   <int>      <int>   <int>         <int>
#>  1          48 Delaware Blue He…      1       0          0       1             1
#>  2          48 Delaware Blue He…      0       5          5       5             5
#>  3          48 Delaware Blue He…      0       3          3       3             3
#>  4          48 Delaware Blue He…      0       1          1       1             1
#>  5          48 Delaware Blue He…     12       4          4      16            16
#>  6          48 Delaware Blue He…      0       2          2       2             2
#>  7          48 Delaware Blue He…      0       7          7       7             7
#>  8          48 Delaware Blue He…      0       5          5       5             5
#>  9          48 Delaware Blue He…      7       0          0       7             7
#> 10          48 Delaware Blue He…      2       0          0       2             2
#> # ℹ 19,817 more rows
#> # ℹ 50 more variables: rush_yards <dbl>, receiving_yards <dbl>,
#> #   first_downs <int>, touchdowns <int>, fd_or_td <int>, explosive_plays <int>,
#> #   successful_plays <int>, epa <dbl>, rush_epa <dbl>, target_epa <dbl>,
#> #   rz_rushes <int>, rz_targets <int>, rz_touches <int>, rz_touchdowns <int>,
#> #   air_yards <dbl>, air_yards_targets <int>, so_rushes <int>,
#> #   so_targets <int>, so_touches <int>, so_touchdowns <int>, …
# }
```

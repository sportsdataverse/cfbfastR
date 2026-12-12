# **Get player game averages for predicted points added (PPA)**

**Get player game averages for predicted points added (PPA)**

## Usage

``` r
cfbd_metrics_ppa_players_games(
  year = NULL,
  week = NULL,
  season_type = "both",
  team = NULL,
  position = NULL,
  athlete_id = NULL,
  threshold = NULL,
  excl_garbage_time = FALSE
)
```

## Arguments

- year:

  (*Integer* required): Year, 4 digit format (*YYYY*).  
  Minimum value accepted: 2013

- week:

  (*Integer* optional): Week - values range from 1-15, 1-14 for seasons
  pre-playoff, i.e. 2013 or earlier. Required if team not provided.

- season_type:

  (*String* default both): Season type - regular, postseason, both,
  allstar, spring_regular, spring_postseason

- team:

  (*String* optional): D-I Team. Required if week not provided.

- position:

  (*string* optional): Position abbreviation of the player you are
  searching for. Position Group - options include:

  - Offense: QB, RB, FB, TE, OL, G, OT, C, WR

  - Defense: DB, CB, S, LB, DE, DT, NT, DL

  - Special Teams: K, P, LS, PK

- athlete_id:

  (*Integer* optional): Athlete ID filter for querying a single athlete
  Can be found using the
  [`cfbd_player_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_info.md)
  function.

- threshold:

  (*Integer* optional): Minimum threshold of plays.

- excl_garbage_time:

  (*Logical* default FALSE): Select whether to exclude Garbage Time
  (TRUE or FALSE)

## Value

`cfbd_metrics_ppa_players_games()` - A data frame with 12 variables:

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | Referencing game id (returned by the API since December 2026). |
| season | integer | Season of the game. |
| week | integer | Game week of the season. |
| season_type | character | Season type of the game. |
| athlete_id | character | Athlete referencing id. |
| name | character | Athlete name. |
| position | character | Athlete position. |
| team | character | Team name. |
| opponent | character | Team opponent name. |
| avg_PPA_all | numeric | Average overall predicted points added (PPA). |
| avg_PPA_pass | numeric | Average passing predicted points added (PPA). |
| avg_PPA_rush | numeric | Average rushing predicted points added (PPA). |

## See also

Other CFBD Metrics:
[`cfbd_metrics_fg_ep()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_fg_ep.md),
[`cfbd_metrics_ppa_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_games.md),
[`cfbd_metrics_ppa_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_players_season.md),
[`cfbd_metrics_ppa_predicted()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_predicted.md),
[`cfbd_metrics_ppa_teams()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_teams.md),
[`cfbd_metrics_wepa_players_kicking()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_kicking.md),
[`cfbd_metrics_wepa_players_passing()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_passing.md),
[`cfbd_metrics_wepa_players_rushing()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_rushing.md),
[`cfbd_metrics_wepa_team_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_team_season.md),
[`cfbd_metrics_wp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wp.md),
[`cfbd_metrics_wp_pregame()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wp_pregame.md)

## Examples

``` r
# \donttest{
  try(cfbd_metrics_ppa_players_games(year = 2019, week = 3, team = "TCU"))
#> ── Player PPA data from CollegeFootballData.com ────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-12 12:55:13 UTC
#> # A tibble: 8 × 12
#>     game_id season  week season_type athlete_id name     position team  opponent
#>       <int>  <int> <int> <chr>       <chr>      <chr>    <chr>    <chr> <chr>   
#> 1 401112130   2019     3 regular     3886634    Alex De… QB       TCU   Purdue  
#> 2 401112130   2019     3 regular     4038533    Darius … RB       TCU   Purdue  
#> 3 401112130   2019     3 regular     4038539    Sewo Ol… RB       TCU   Purdue  
#> 4 401112130   2019     3 regular     4241795    Al'Dont… WR       TCU   Purdue  
#> 5 401112130   2019     3 regular     4241802    Jalen R… WR       TCU   Purdue  
#> 6 401112130   2019     3 regular     4362442    Pro Wel… TE       TCU   Purdue  
#> 7 401112130   2019     3 regular     4362478    Emari D… RB       TCU   Purdue  
#> 8 401112130   2019     3 regular     4427105    Max Dug… QB       TCU   Purdue  
#> # ℹ 3 more variables: avg_PPA_all <dbl>, avg_PPA_pass <dbl>, avg_PPA_rush <dbl>
# }
```

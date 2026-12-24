# **Get Yahoo Sports college football player season stats (modern)**

Flattens the shangrila `leagueStatsIndividual` response (all stat groups
in one call) into one wide tibble with one row per player. NCAAF data is
available 2013-present.

## Usage

``` r
yahoo_cfb_player_season_stats(
  season = most_recent_cfb_season(),
  league_structure = "ncaaf.struct.div.1",
  count = 200,
  qualified = FALSE
)
```

## Arguments

- season:

  (integer): Season year (e.g. `2024`). Defaults to
  `most_recent_cfb_season()`.

- league_structure:

  (character): Division filter. Defaults to `"ncaaf.struct.div.1"`
  (FBS).

- count:

  (integer): Max players. Defaults to `200`.

- qualified:

  (logical): Must be `FALSE` (the default). Any other value stops with
  an error before any request: Yahoo answers 400 to `qualified = TRUE`
  for every season, because its query wants a sort stat that no URL
  parameter supplies.

## Value

A `cfbfastR`-tagged tibble with one row per player. Core columns:

- `player_id`: character.: Yahoo player id (`ncaaf.p.*`).

- `display_name`: character.: Player name.

- `team`: character.: Team display name.

- `team_abbreviation`: character.: Team abbreviation.

- `season`: integer.: Season echoed back.

Remaining columns are one per `statId` (e.g. `passing_yards`,
`rushing_yards`, `receptions`, ...), value as displayed (character).
Column set grows over time.

## See also

Other Yahoo CFB Functions:
[`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md),
[`yahoo_cfb_player_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats_legacy.md),
[`yahoo_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_scoreboard.md),
[`yahoo_cfb_team_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats.md),
[`yahoo_cfb_team_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats_legacy.md)

## Examples

``` r
# \donttest{
  try(yahoo_cfb_player_season_stats(season = 2024, count = 10))
#> ── Player season stats from Yahoo Sports (shangrila) ───────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-24 13:17:10 UTC
#> # A tibble: 10 × 89
#>    player_id      display_name     team          team_abbreviation games_returns
#>    <chr>          <chr>            <chr>         <chr>             <chr>        
#>  1 ncaaf.p.64742  Trey Sanders     TCU           TCU               NA           
#>  2 ncaaf.p.176026 Alexander Diggs  Kennesaw St.  KENN              NA           
#>  3 ncaaf.p.177536 Carson Kent      Pittsburgh    PITT              NA           
#>  4 ncaaf.p.218709 Eric Goins       Notre Dame    ND                NA           
#>  5 ncaaf.p.220824 Rico Watson III  South Florida S FLA             NA           
#>  6 ncaaf.p.263248 Cam McCormick    Miami (FL)    MIA               NA           
#>  7 ncaaf.p.264043 Danarius Johnson Kennesaw St.  KENN              NA           
#>  8 ncaaf.p.270875 Keenan Pili      Tennessee     TENN              NA           
#>  9 ncaaf.p.276361 Spencer Curtis   Hawaii        HAW               1            
#> 10 ncaaf.p.276368 Logan Lutui      BYU           BYU               NA           
#> # ℹ 84 more variables: rushing_touchdowns <chr>, receiving_yards <chr>,
#> #   field_goal_attempts <chr>, field_goals_made_0_19 <chr>, sacks_taken <chr>,
#> #   longest_punt_return <chr>, field_goals_made <chr>, rushing_yards <chr>,
#> #   forced_fumbles <chr>, receiving_yards_per_game <chr>,
#> #   kickoff_return_touchdowns <chr>, return_yards_per_kickoff <chr>,
#> #   field_goal_attempts_20_29 <chr>, targets <chr>, tackles_for_loss <chr>,
#> #   games_passing <chr>, passing_interceptions <chr>, …
# }
```

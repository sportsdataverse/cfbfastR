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
#> ℹ Data updated: 2026-12-27 20:27:22 UTC
#> # A tibble: 10 × 89
#>    player_id      display_name     team    team_abbreviation field_goals_0_to_19
#>    <chr>          <chr>            <chr>   <chr>             <chr>              
#>  1 ncaaf.p.64742  Trey Sanders     TCU     TCU               NA                 
#>  2 ncaaf.p.176026 Alexander Diggs  Kennes… KENN              NA                 
#>  3 ncaaf.p.177536 Carson Kent      Pittsb… PITT              NA                 
#>  4 ncaaf.p.218709 Eric Goins       Notre … ND                0-0                
#>  5 ncaaf.p.220824 Rico Watson III  South … S FLA             NA                 
#>  6 ncaaf.p.263248 Cam McCormick    Miami … MIA               NA                 
#>  7 ncaaf.p.264043 Danarius Johnson Kennes… KENN              NA                 
#>  8 ncaaf.p.270875 Keenan Pili      Tennes… TENN              NA                 
#>  9 ncaaf.p.276361 Spencer Curtis   Hawaii  HAW               NA                 
#> 10 ncaaf.p.276368 Logan Lutui      BYU     BYU               NA                 
#> # ℹ 84 more variables: games_offense <chr>, qb_rating <chr>,
#> #   passing_yards_per_game <chr>, field_goals_20_to_29 <chr>,
#> #   games_punting <chr>, kickoff_return_yards <chr>, passing_touchdowns <chr>,
#> #   rushing_yards_per_attempt <chr>, rushing_attempts_per_game <chr>,
#> #   interception_return_yards <chr>, passing_yards_per_attempt <chr>,
#> #   longest_kickoff_return <chr>, return_yards_per_punt <chr>,
#> #   field_goal_attempts <chr>, total_tackles <chr>, receiving_yards <chr>, …
# }
```

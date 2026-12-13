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
#> ℹ Data updated: 2026-12-13 03:53:41 UTC
#> # A tibble: 10 × 89
#>    player_id  display_name team  team_abbreviation receiving_yards games_kicking
#>    <chr>      <chr>        <chr> <chr>             <chr>           <chr>        
#>  1 ncaaf.p.6… Trey Sanders TCU   TCU               NA              NA           
#>  2 ncaaf.p.1… Alexander D… Kenn… KENN              NA              NA           
#>  3 ncaaf.p.1… Carson Kent  Pitt… PITT              217             NA           
#>  4 ncaaf.p.2… Eric Goins   Notr… ND                NA              1            
#>  5 ncaaf.p.2… Rico Watson… Sout… S FLA             NA              NA           
#>  6 ncaaf.p.2… Cam McCormi… Miam… MIA               42              NA           
#>  7 ncaaf.p.2… Danarius Jo… Kenn… KENN              NA              NA           
#>  8 ncaaf.p.2… Keenan Pili  Tenn… TENN              NA              NA           
#>  9 ncaaf.p.2… Spencer Cur… Hawa… HAW               244             NA           
#> 10 ncaaf.p.2… Logan Lutui  BYU   BYU               NA              NA           
#> # ℹ 83 more variables: completion_percentage <chr>, field_goals_0_to_19 <chr>,
#> #   longest_field_goal <chr>, targets <chr>, games_offense <chr>,
#> #   rushing_yards <chr>, longest_punt <chr>, kickoff_return_yards <chr>,
#> #   punts <chr>, return_yards_per_punt <chr>, field_goals_made_40_49 <chr>,
#> #   games_punting <chr>, rushing_yards_per_game <chr>, games_receiving <chr>,
#> #   solo_tackles <chr>, passing_touchdowns <chr>, extra_point_attempts <chr>,
#> #   receiving_yards_per_game <chr>, passing_interceptions <chr>, …
# }
```

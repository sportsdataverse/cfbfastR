# **Get Yahoo Sports college football team season stats (modern)**

Flattens the shangrila `leagueStatsByTeam` response into one wide tibble
with one row per team (all stat groups in one call).

## Usage

``` r
yahoo_cfb_team_season_stats(
  season = most_recent_cfb_season(),
  league_structure = "ncaaf.struct.div.1",
  count = 200
)
```

## Arguments

- season:

  (integer): Season year. Defaults to `most_recent_cfb_season()`.

- league_structure:

  (character): Division filter. Defaults to `"ncaaf.struct.div.1"`.

- count:

  (integer): Max teams. Defaults to `200`.

## Value

A `cfbfastR`-tagged tibble with one row per team: `team`,
`team_abbreviation`, `season`, plus one column per `statId`.

## See also

Other Yahoo CFB Functions:
[`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md),
[`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md),
[`yahoo_cfb_player_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats_legacy.md),
[`yahoo_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_scoreboard.md),
[`yahoo_cfb_team_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats_legacy.md)

## Examples

``` r
# \donttest{
  try(yahoo_cfb_team_season_stats(season = 2024, count = 10))
#> ── Team season stats from Yahoo Sports (shangrila) ─────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-30 18:41:32 UTC
#> # A tibble: 10 × 101
#>    team      team_abbreviation total_offensive_yards games_rushing games_defense
#>    <chr>     <chr>             <chr>                 <chr>         <chr>        
#>  1 Clemson   CLEM              6326                  14            14           
#>  2 Duke      DUKE              4378                  13            13           
#>  3 Florida … FSU               3243                  12            12           
#>  4 Georgia … GT                5519                  13            13           
#>  5 Maryland  UMD               4633                  12            12           
#>  6 N. Carol… UNC               5287                  13            13           
#>  7 NC State  NCST              4911                  13            13           
#>  8 Virginia  UVA               4331                  12            12           
#>  9 Wake For… WAKE              4448                  12            12           
#> 10 Boston C… BC                4750                  13            13           
#> # ℹ 96 more variables: fourth_down_conversion_percentage <chr>,
#> #   sacks_rank <chr>, passing_touchdowns_allowed_per_game <chr>,
#> #   rushing_yards_per_game <chr>, rushing_yards <chr>,
#> #   passing_yards_per_game <chr>, passing_first_downs_allowed <chr>,
#> #   passing_yards_allowed <chr>, third_down_conversions <chr>,
#> #   receiving_yards_per_reception <chr>, rushing_yards_per_attempt <chr>,
#> #   time_of_possession_per_game_rank <chr>, passing_first_downs <chr>, …
# }
```

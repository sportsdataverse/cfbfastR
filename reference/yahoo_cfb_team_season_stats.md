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
#> ℹ Data updated: 2026-12-27 20:27:25 UTC
#> # A tibble: 10 × 101
#>    team  team_abbreviation receptions interception_return_…¹ passing_completions
#>    <chr> <chr>             <chr>      <chr>                  <chr>              
#>  1 Clem… CLEM              331        2                      331                
#>  2 Duke  DUKE              280        1                      280                
#>  3 Flor… FSU               179        0                      179                
#>  4 Geor… GT                269        1                      269                
#>  5 Mary… UMD               315        0                      315                
#>  6 N. C… UNC               230        3                      230                
#>  7 NC S… NCST              255        2                      255                
#>  8 Virg… UVA               246        0                      246                
#>  9 Wake… WAKE              248        0                      248                
#> 10 Bost… BC                207        3                      207                
#> # ℹ abbreviated name: ¹​interception_return_touchdowns
#> # ℹ 96 more variables: rushing_attempts_allowed_per_game <chr>,
#> #   time_of_possession_per_game <chr>, games_defense <chr>,
#> #   rushing_touchdowns_allowed <chr>, receiving_yards_per_game <chr>,
#> #   receiving_yards <chr>, rushing_attempts <chr>,
#> #   third_down_conversion_percentage <chr>,
#> #   rushing_touchdowns_allowed_per_game <chr>, …
# }
```

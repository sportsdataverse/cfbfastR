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
#> ℹ Data updated: 2026-12-16 03:57:36 UTC
#> # A tibble: 10 × 101
#>    team  team_abbreviation passing_touchdowns receiving_touchdowns…¹ first_downs
#>    <chr> <chr>             <chr>              <chr>                  <chr>      
#>  1 Clem… CLEM              37                 22                     337        
#>  2 Duke  DUKE              28                 19                     229        
#>  3 Flor… FSU               11                 16                     182        
#>  4 Geor… GT                17                 24                     282        
#>  5 Mary… UMD               21                 22                     259        
#>  6 N. C… UNC               18                 19                     272        
#>  7 NC S… NCST              21                 19                     263        
#>  8 Virg… UVA               16                 20                     234        
#>  9 Wake… WAKE              17                 23                     262        
#> 10 Bost… BC                24                 17                     251        
#> # ℹ abbreviated name: ¹​receiving_touchdowns_allowed
#> # ℹ 96 more variables: total_yards_allowed_per_game <chr>,
#> #   passing_yards_allowed_per_game_rank <chr>, sacks_yards_lost <chr>,
#> #   offensive_penalty_yards_lost <chr>, receptions_allowed <chr>,
#> #   interceptions_forced_rank <chr>, receptions <chr>,
#> #   rushing_yards_rank <chr>, rushing_touchdowns <chr>,
#> #   offensive_penalties <chr>, sacks_taken <chr>, games_receiving <chr>, …
# }
```

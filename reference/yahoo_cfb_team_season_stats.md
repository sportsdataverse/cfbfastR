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
#> ℹ Data updated: 2026-12-13 03:53:43 UTC
#> # A tibble: 10 × 101
#>    team   team_abbreviation points rushing_yards_per_at…¹ receptions_allowed_p…²
#>    <chr>  <chr>             <chr>  <chr>                  <chr>                 
#>  1 Clems… CLEM              486    5.1                    18.8                  
#>  2 Duke   DUKE              342    3.2                    18.9                  
#>  3 Flori… FSU               185    2.9                    17.0                  
#>  4 Georg… GT                376    5.0                    19.5                  
#>  5 Maryl… UMD               284    3.6                    20.0                  
#>  6 N. Ca… UNC               402    4.8                    16.7                  
#>  7 NC St… NCST              371    4.5                    20.1                  
#>  8 Virgi… UVA               272    3.7                    20.3                  
#>  9 Wake … WAKE              308    3.5                    26.7                  
#> 10 Bosto… BC                366    4.1                    20.8                  
#> # ℹ abbreviated names: ¹​rushing_yards_per_attempt, ²​receptions_allowed_per_game
#> # ℹ 96 more variables: passing_completions_per_game <chr>,
#> #   rushing_attempts_per_game <chr>, receiving_yards_allowed <chr>,
#> #   games_punting <chr>, passing_yards_rank <chr>,
#> #   rushing_first_downs_allowed <chr>, passing_yards_per_game_rank <chr>,
#> #   passing_yards_allowed_per_game_rank <chr>,
#> #   passing_attempts_allowed_per_game <chr>, team_penalty_yards_lost <chr>, …
# }
```

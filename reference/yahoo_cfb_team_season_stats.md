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
#> ℹ Data updated: 2026-12-24 13:17:14 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation sacks_rank passing_yards_allowed
#>    <chr>        <chr>             <chr>      <chr>                
#>  1 Clemson      CLEM              36         2989                 
#>  2 Duke         DUKE              5          2775                 
#>  3 Florida St.  FSU               93         2415                 
#>  4 Georgia Tech GT                208        2869                 
#>  5 Maryland     UMD               243        2896                 
#>  6 N. Carolina  UNC               11         2942                 
#>  7 NC State     NCST              140        3040                 
#>  8 Virginia     UVA               197        3157                 
#>  9 Wake Forest  WAKE              178        3334                 
#> 10 Boston Coll. BC                64         3195                 
#> # ℹ 97 more variables: rushing_yards_allowed <chr>,
#> #   completion_percentage_allowed <chr>, total_offensive_yards_per_game <chr>,
#> #   time_of_possession_per_game <chr>, interceptions_forced_rank <chr>,
#> #   rushing_touchdowns_allowed <chr>, passing_interceptions <chr>,
#> #   rushing_yards_per_game_rank <chr>, receiving_touchdowns <chr>,
#> #   receiving_yards_allowed_per_game <chr>, offensive_penalties <chr>,
#> #   time_of_possession_per_game_rank <chr>, …
# }
```

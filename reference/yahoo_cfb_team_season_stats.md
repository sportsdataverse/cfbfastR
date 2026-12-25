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
#> ℹ Data updated: 2026-12-25 21:49:42 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation passing_yards_per_game receiving_yards_allowed
#>    <chr>        <chr>             <chr>                  <chr>                  
#>  1 Clemson      CLEM              278.5                  2989                   
#>  2 Duke         DUKE              244.3                  2775                   
#>  3 Florida St.  FSU               180.3                  2415                   
#>  4 Georgia Tech GT                237.5                  2869                   
#>  5 Maryland     UMD               275.7                  2896                   
#>  6 N. Carolina  UNC               224.4                  2942                   
#>  7 NC State     NCST              232.6                  3040                   
#>  8 Virginia     UVA               229.0                  3157                   
#>  9 Wake Forest  WAKE              240.1                  3334                   
#> 10 Boston Coll. BC                199.3                  3195                   
#> # ℹ 97 more variables: points_allowed_rank <chr>, team_penalties <chr>,
#> #   receiving_yards_per_game <chr>, passing_yards_allowed <chr>,
#> #   passing_yards_allowed_per_game <chr>, rushing_first_downs <chr>,
#> #   passing_yards_rank <chr>, rushing_yards_per_game <chr>,
#> #   passing_interceptions <chr>, rushing_touchdowns <chr>, points <chr>,
#> #   passing_yards_per_attempt <chr>, third_down_attempts <chr>,
#> #   rushing_yards_allowed_per_game <chr>, …
# }
```

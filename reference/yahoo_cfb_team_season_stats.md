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
#> ℹ Data updated: 2026-12-30 06:44:21 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation rushing_yards_allowed…¹ rushing_touchdowns_a…²
#>    <chr>        <chr>             <chr>                   <chr>                 
#>  1 Clemson      CLEM              4.7                     1.3                   
#>  2 Duke         DUKE              3.7                     1.2                   
#>  3 Florida St.  FSU               4.6                     1.8                   
#>  4 Georgia Tech GT                4.1                     1.2                   
#>  5 Maryland     UMD               3.8                     1.6                   
#>  6 N. Carolina  UNC               3.9                     1.6                   
#>  7 NC State     NCST              4.8                     1.9                   
#>  8 Virginia     UVA               4.1                     1.7                   
#>  9 Wake Forest  WAKE              4.6                     1.7                   
#> 10 Boston Coll. BC                3.6                     1.2                   
#> # ℹ abbreviated names: ¹​rushing_yards_allowed_per_attempt,
#> #   ²​rushing_touchdowns_allowed_per_game
#> # ℹ 97 more variables: passing_yards <chr>, passing_yards_per_game_rank <chr>,
#> #   time_of_possession_per_game_rank <chr>,
#> #   passing_yards_allowed_per_game <chr>, rushing_touchdowns_allowed <chr>,
#> #   third_down_conversion_percentage <chr>, receptions_per_game <chr>,
#> #   passing_touchdowns_allowed <chr>, passing_touchdowns <chr>, …
# }
```

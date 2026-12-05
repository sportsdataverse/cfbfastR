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
#> ℹ Data updated: 2026-12-05 17:40:20 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation receiving_yards_per_r…¹ passing_yards_per_at…²
#>    <chr>        <chr>             <chr>                   <chr>                 
#>  1 Clemson      CLEM              11.8                    7.3                   
#>  2 Duke         DUKE              11.4                    6.8                   
#>  3 Florida St.  FSU               12.1                    6.1                   
#>  4 Georgia Tech GT                11.5                    7.5                   
#>  5 Maryland     UMD               10.5                    6.7                   
#>  6 N. Carolina  UNC               12.7                    7.4                   
#>  7 NC State     NCST              11.9                    7.7                   
#>  8 Virginia     UVA               11.2                    6.9                   
#>  9 Wake Forest  WAKE              11.6                    7.1                   
#> 10 Boston Coll. BC                12.5                    7.9                   
#> # ℹ abbreviated names: ¹​receiving_yards_per_reception,
#> #   ²​passing_yards_per_attempt
#> # ℹ 97 more variables: rushing_yards_allowed_per_game_rank <chr>,
#> #   passing_attempts_per_game <chr>, receiving_touchdowns <chr>,
#> #   rushing_yards_per_game <chr>, receptions_allowed <chr>,
#> #   completion_percentage <chr>, rushing_attempts_allowed_per_game <chr>,
#> #   passing_attempts <chr>, interception_return_touchdowns <chr>, …
# }
```

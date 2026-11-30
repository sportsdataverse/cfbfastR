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
#> ℹ Data updated: 2026-11-30 08:43:12 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation receiving_first_downs total_yards_allowed_pe…¹
#>    <chr>        <chr>             <chr>                 <chr>                   
#>  1 Clemson      CLEM              170                   161                     
#>  2 Duke         DUKE              141                   139                     
#>  3 Florida St.  FSU               103                   187                     
#>  4 Georgia Tech GT                138                   100                     
#>  5 Maryland     UMD               157                   175                     
#>  6 N. Carolina  UNC               122                   165                     
#>  7 NC State     NCST              137                   192                     
#>  8 Virginia     UVA               116                   219                     
#>  9 Wake Forest  WAKE              137                   263                     
#> 10 Boston Coll. BC                112                   132                     
#> # ℹ abbreviated name: ¹​total_yards_allowed_per_game_rank
#> # ℹ 97 more variables: passing_touchdowns_allowed_per_game <chr>,
#> #   games_punting <chr>, receptions_per_game <chr>,
#> #   receiving_touchdowns_allowed_per_game <chr>,
#> #   rushing_first_downs_allowed <chr>, time_of_possession_per_game <chr>,
#> #   fourth_down_conversion_percentage <chr>, passing_interceptions <chr>,
#> #   points_allowed_per_game <chr>, sacks_yards_lost <chr>, …
# }
```

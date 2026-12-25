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
#> ℹ Data updated: 2026-12-25 09:42:50 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation receiving_first_downs receptions_allowed
#>    <chr>        <chr>             <chr>                 <chr>             
#>  1 Clemson      CLEM              170                   263               
#>  2 Duke         DUKE              141                   246               
#>  3 Florida St.  FSU               103                   204               
#>  4 Georgia Tech GT                138                   253               
#>  5 Maryland     UMD               157                   240               
#>  6 N. Carolina  UNC               122                   217               
#>  7 NC State     NCST              137                   261               
#>  8 Virginia     UVA               116                   243               
#>  9 Wake Forest  WAKE              137                   320               
#> 10 Boston Coll. BC                112                   271               
#> # ℹ 97 more variables: points_allowed_rank <chr>,
#> #   interception_return_touchdowns <chr>,
#> #   receiving_touchdowns_allowed_per_game <chr>, receptions_per_game <chr>,
#> #   receiving_first_downs_allowed <chr>,
#> #   rushing_touchdowns_allowed_per_game <chr>, passing_touchdowns <chr>,
#> #   third_down_conversion_percentage <chr>, games_defense <chr>,
#> #   fourth_down_conversion_percentage <chr>, …
# }
```

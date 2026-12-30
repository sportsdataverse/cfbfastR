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
#> ℹ Data updated: 2026-12-30 17:47:50 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation passing_first_downs receiving_yards
#>    <chr>        <chr>             <chr>               <chr>          
#>  1 Clemson      CLEM              170                 3908           
#>  2 Duke         DUKE              141                 3180           
#>  3 Florida St.  FSU               103                 2164           
#>  4 Georgia Tech GT                138                 3088           
#>  5 Maryland     UMD               157                 3320           
#>  6 N. Carolina  UNC               122                 2919           
#>  7 NC State     NCST              137                 3031           
#>  8 Virginia     UVA               116                 2748           
#>  9 Wake Forest  WAKE              137                 2881           
#> 10 Boston Coll. BC                112                 2591           
#> # ℹ 97 more variables: fourth_down_conversion_percentage <chr>,
#> #   interceptions_forced <chr>, passing_yards_per_game_rank <chr>,
#> #   total_offensive_yards_per_game_rank <chr>, receptions_per_game <chr>,
#> #   receptions <chr>, offensive_penalties <chr>,
#> #   passing_yards_allowed_per_game <chr>, games_offense <chr>,
#> #   games_kicking <chr>, points_rank <chr>,
#> #   receiving_yards_per_reception <chr>, total_offensive_yards <chr>, …
# }
```

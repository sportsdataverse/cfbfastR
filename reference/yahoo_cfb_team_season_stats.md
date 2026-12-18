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
#> ℹ Data updated: 2026-12-18 23:12:52 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation sacks_yards_lost fourth_down_conversions
#>    <chr>        <chr>             <chr>            <chr>                  
#>  1 Clemson      CLEM              -170             12                     
#>  2 Duke         DUKE              -94              7                      
#>  3 Florida St.  FSU               -287             20                     
#>  4 Georgia Tech GT                -36              16                     
#>  5 Maryland     UMD               -200             14                     
#>  6 N. Carolina  UNC               -225             13                     
#>  7 NC State     NCST              -150             11                     
#>  8 Virginia     UVA               -303             15                     
#>  9 Wake Forest  WAKE              -226             16                     
#> 10 Boston Coll. BC                -178             17                     
#> # ℹ 97 more variables: passing_attempts_per_game <chr>,
#> #   points_per_game_rank <chr>, games_kicking <chr>, receptions <chr>,
#> #   games_receiving <chr>, passing_yards_allowed <chr>, points_per_game <chr>,
#> #   receiving_yards <chr>, games_offense <chr>,
#> #   offensive_penalty_yards_lost <chr>, receiving_yards_per_reception <chr>,
#> #   passing_completions <chr>, passing_first_downs_allowed <chr>,
#> #   total_offensive_yards_per_game_rank <chr>, points_allowed_per_game <chr>, …
# }
```

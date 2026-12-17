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
#> ℹ Data updated: 2026-12-17 03:45:43 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation rushing_attempts_per_game games_passing
#>    <chr>        <chr>             <chr>                     <chr>        
#>  1 Clemson      CLEM              33.8                      14           
#>  2 Duke         DUKE              29.3                      13           
#>  3 Florida St.  FSU               31.5                      12           
#>  4 Georgia Tech GT                37.8                      13           
#>  5 Maryland     UMD               30.8                      12           
#>  6 N. Carolina  UNC               38.2                      13           
#>  7 NC State     NCST              32.4                      13           
#>  8 Virginia     UVA               36.0                      12           
#>  9 Wake Forest  WAKE              37.0                      12           
#> 10 Boston Coll. BC                40.7                      13           
#> # ℹ 97 more variables: passing_completions_allowed_per_game <chr>,
#> #   rushing_touchdowns <chr>, rushing_yards_per_game <chr>,
#> #   passing_touchdowns <chr>, receiving_touchdowns <chr>,
#> #   offensive_penalties <chr>, passing_yards_allowed_per_game_rank <chr>,
#> #   fourth_down_attempts <chr>, longest_rush <chr>,
#> #   passing_completions_per_game <chr>, rushing_attempts <chr>,
#> #   team_penalty_yards_lost <chr>, receiving_touchdowns_allowed <chr>, …
# }
```

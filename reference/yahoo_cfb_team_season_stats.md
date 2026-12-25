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
#> ℹ Data updated: 2026-12-25 02:07:05 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation receiving_touchdowns games_offense
#>    <chr>        <chr>             <chr>                <chr>        
#>  1 Clemson      CLEM              37                   14           
#>  2 Duke         DUKE              28                   13           
#>  3 Florida St.  FSU               11                   12           
#>  4 Georgia Tech GT                17                   13           
#>  5 Maryland     UMD               21                   12           
#>  6 N. Carolina  UNC               18                   13           
#>  7 NC State     NCST              21                   13           
#>  8 Virginia     UVA               16                   12           
#>  9 Wake Forest  WAKE              17                   12           
#> 10 Boston Coll. BC                24                   13           
#> # ℹ 97 more variables: rushing_touchdowns_allowed_per_game <chr>,
#> #   passing_attempts_per_game <chr>, fourth_down_conversions <chr>,
#> #   games_receiving <chr>, points_allowed_per_game <chr>,
#> #   passing_yards_per_attempt <chr>, third_down_conversions <chr>,
#> #   completion_percentage <chr>, rushing_yards_allowed_per_attempt <chr>,
#> #   points_allowed_rank <chr>, rushing_attempts_per_game <chr>,
#> #   time_of_possession_per_game <chr>, receiving_yards_per_game <chr>, …
# }
```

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
#> ℹ Data updated: 2026-12-22 03:59:14 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation third_down_attempts rushing_touchdowns
#>    <chr>        <chr>             <chr>               <chr>             
#>  1 Clemson      CLEM              197                 23                
#>  2 Duke         DUKE              176                 13                
#>  3 Florida St.  FSU               160                 8                 
#>  4 Georgia Tech GT                170                 29                
#>  5 Maryland     UMD               180                 15                
#>  6 N. Carolina  UNC               176                 26                
#>  7 NC State     NCST              155                 21                
#>  8 Virginia     UVA               182                 14                
#>  9 Wake Forest  WAKE              171                 18                
#> 10 Boston Coll. BC                179                 24                
#> # ℹ 97 more variables: total_offensive_yards <chr>, first_downs_per_game <chr>,
#> #   fourth_down_conversions <chr>, total_yards_allowed_per_game <chr>,
#> #   rushing_yards_per_game <chr>, points_allowed_per_game <chr>,
#> #   sacks_yards_lost <chr>, rushing_attempts_allowed_per_game <chr>,
#> #   passing_completions_allowed_per_game <chr>, team_penalty_yards_lost <chr>,
#> #   games_defense <chr>, receptions_allowed_per_game <chr>,
#> #   points_per_game <chr>, rushing_yards_rank <chr>, …
# }
```

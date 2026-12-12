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
#> ℹ Data updated: 2026-12-12 05:52:49 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation interception_return_t…¹ total_offensive_yard…²
#>    <chr>        <chr>             <chr>                   <chr>                 
#>  1 Clemson      CLEM              2                       451.9                 
#>  2 Duke         DUKE              1                       336.8                 
#>  3 Florida St.  FSU               0                       270.3                 
#>  4 Georgia Tech GT                1                       424.5                 
#>  5 Maryland     UMD               0                       386.1                 
#>  6 N. Carolina  UNC               3                       406.7                 
#>  7 NC State     NCST              2                       377.8                 
#>  8 Virginia     UVA               0                       360.9                 
#>  9 Wake Forest  WAKE              0                       370.7                 
#> 10 Boston Coll. BC                3                       365.4                 
#> # ℹ abbreviated names: ¹​interception_return_touchdowns,
#> #   ²​total_offensive_yards_per_game
#> # ℹ 97 more variables: passing_first_downs <chr>, rushing_touchdowns <chr>,
#> #   rushing_touchdowns_allowed_per_game <chr>, first_downs_per_game <chr>,
#> #   interceptions_forced <chr>, sacks_taken <chr>,
#> #   completion_percentage_allowed <chr>, rushing_first_downs_allowed <chr>,
#> #   time_of_possession_per_game_rank <chr>, receiving_touchdowns <chr>, …
# }
```

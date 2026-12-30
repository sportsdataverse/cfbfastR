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
#> ℹ Data updated: 2026-12-30 21:32:55 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation longest_pass longest_rush first_downs
#>    <chr>        <chr>             <chr>        <chr>        <chr>      
#>  1 Clemson      CLEM              76           83           337        
#>  2 Duke         DUKE              86           44           229        
#>  3 Florida St.  FSU               71           42           182        
#>  4 Georgia Tech GT                60           68           282        
#>  5 Maryland     UMD               75           75           259        
#>  6 N. Carolina  UNC               58           75           272        
#>  7 NC State     NCST              75           94           263        
#>  8 Virginia     UVA               68           75           234        
#>  9 Wake Forest  WAKE              51           60           262        
#> 10 Boston Coll. BC                72           47           251        
#> # ℹ 96 more variables: passing_attempts_allowed_per_game <chr>,
#> #   first_downs_per_game <chr>, rushing_yards_per_attempt <chr>,
#> #   receiving_first_downs_allowed <chr>, rushing_yards <chr>,
#> #   third_down_conversions <chr>, points_allowed_per_game <chr>,
#> #   third_down_attempts <chr>, interception_return_touchdowns <chr>,
#> #   games_defense <chr>, rushing_yards_allowed_per_attempt <chr>,
#> #   rushing_touchdowns <chr>, fourth_down_attempts <chr>, …
# }
```

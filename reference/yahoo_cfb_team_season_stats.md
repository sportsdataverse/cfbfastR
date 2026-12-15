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
#> ℹ Data updated: 2026-12-15 10:53:01 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation receptions points_rank games_rushing
#>    <chr>        <chr>             <chr>      <chr>       <chr>        
#>  1 Clemson      CLEM              331        20          14           
#>  2 Duke         DUKE              280        80          13           
#>  3 Florida St.  FSU               179        133         12           
#>  4 Georgia Tech GT                269        56          13           
#>  5 Maryland     UMD               315        102         12           
#>  6 N. Carolina  UNC               230        46          13           
#>  7 NC State     NCST              255        63          13           
#>  8 Virginia     UVA               246        109         12           
#>  9 Wake Forest  WAKE              248        89          12           
#> 10 Boston Coll. BC                207        68          13           
#> # ℹ 96 more variables: time_of_possession_per_game <chr>,
#> #   completion_percentage_allowed <chr>, fourth_down_conversions <chr>,
#> #   time_of_possession_per_game_rank <chr>, passing_touchdowns <chr>,
#> #   longest_rush <chr>, receiving_touchdowns_allowed_per_game <chr>,
#> #   receiving_yards_per_reception <chr>, passing_yards_per_attempt <chr>,
#> #   longest_pass <chr>, third_down_conversion_percentage <chr>,
#> #   receiving_yards_rank <chr>, passing_yards_allowed_per_game_rank <chr>, …
# }
```

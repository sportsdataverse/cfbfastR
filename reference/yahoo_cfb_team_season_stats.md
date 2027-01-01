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
#> ℹ Data updated: 2027-01-01 03:32:22 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation third_down_conversions passing_yards_allowed
#>    <chr>        <chr>             <chr>                  <chr>                
#>  1 Clemson      CLEM              87                     2989                 
#>  2 Duke         DUKE              52                     2775                 
#>  3 Florida St.  FSU               46                     2415                 
#>  4 Georgia Tech GT                69                     2869                 
#>  5 Maryland     UMD               72                     2896                 
#>  6 N. Carolina  UNC               66                     2942                 
#>  7 NC State     NCST              58                     3040                 
#>  8 Virginia     UVA               62                     3157                 
#>  9 Wake Forest  WAKE              67                     3334                 
#> 10 Boston Coll. BC                78                     3195                 
#> # ℹ 97 more variables: receiving_first_downs <chr>,
#> #   passing_attempts_allowed_per_game <chr>, rushing_attempts <chr>,
#> #   passing_first_downs <chr>, receiving_yards_allowed_per_game <chr>,
#> #   passing_attempts <chr>, passing_completions_allowed_per_game <chr>,
#> #   receiving_yards <chr>, third_down_conversion_percentage <chr>,
#> #   points_allowed_per_game_rank <chr>, games_defense <chr>, receptions <chr>,
#> #   team_penalty_yards_lost <chr>, games_rushing <chr>, …
# }
```

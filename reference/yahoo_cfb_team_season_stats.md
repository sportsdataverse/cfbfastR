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
#> ℹ Data updated: 2026-12-05 13:20:28 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation games_receiving receiving_first_downs_allowed
#>    <chr>        <chr>             <chr>           <chr>                        
#>  1 Clemson      CLEM              14              133                          
#>  2 Duke         DUKE              13              123                          
#>  3 Florida St.  FSU               12              110                          
#>  4 Georgia Tech GT                13              125                          
#>  5 Maryland     UMD               12              126                          
#>  6 N. Carolina  UNC               13              112                          
#>  7 NC State     NCST              13              133                          
#>  8 Virginia     UVA               12              123                          
#>  9 Wake Forest  WAKE              12              170                          
#> 10 Boston Coll. BC                13              153                          
#> # ℹ 97 more variables: rushing_yards_rank <chr>, rushing_touchdowns <chr>,
#> #   rushing_yards_allowed_per_game <chr>, points_allowed_per_game_rank <chr>,
#> #   receiving_yards_allowed <chr>, points_allowed_rank <chr>,
#> #   completion_percentage_allowed <chr>, fourth_down_conversions <chr>,
#> #   passing_first_downs_allowed <chr>, games_offense <chr>,
#> #   receiving_yards <chr>, total_yards_allowed_per_game_rank <chr>,
#> #   receiving_first_downs <chr>, team_penalties <chr>, …
# }
```

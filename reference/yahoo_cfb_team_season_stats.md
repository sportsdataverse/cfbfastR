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
#> ℹ Data updated: 2026-12-03 11:06:33 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation games_passing fourth_down_conversion_percent…¹
#>    <chr>        <chr>             <chr>         <chr>                           
#>  1 Clemson      CLEM              14            57.1                            
#>  2 Duke         DUKE              13            38.9                            
#>  3 Florida St.  FSU               12            62.5                            
#>  4 Georgia Tech GT                13            55.2                            
#>  5 Maryland     UMD               12            45.2                            
#>  6 N. Carolina  UNC               13            48.1                            
#>  7 NC State     NCST              13            55.0                            
#>  8 Virginia     UVA               12            51.7                            
#>  9 Wake Forest  WAKE              12            64.0                            
#> 10 Boston Coll. BC                13            45.9                            
#> # ℹ abbreviated name: ¹​fourth_down_conversion_percentage
#> # ℹ 97 more variables: passing_completions <chr>, points_per_game_rank <chr>,
#> #   passing_completions_allowed_per_game <chr>, receiving_first_downs <chr>,
#> #   longest_pass <chr>, receiving_first_downs_allowed <chr>,
#> #   passing_completions_per_game <chr>, interceptions_forced <chr>,
#> #   passing_touchdowns_allowed_per_game <chr>,
#> #   passing_touchdowns_allowed <chr>, …
# }
```

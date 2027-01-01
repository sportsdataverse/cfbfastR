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
#> ℹ Data updated: 2027-01-01 17:20:13 UTC
#> # A tibble: 10 × 101
#>    team    team_abbreviation rushing_attempts first_downs receiving_first_down…¹
#>    <chr>   <chr>             <chr>            <chr>       <chr>                 
#>  1 Clemson CLEM              473              337         133                   
#>  2 Duke    DUKE              381              229         123                   
#>  3 Florid… FSU               378              182         110                   
#>  4 Georgi… GT                491              282         125                   
#>  5 Maryla… UMD               370              259         126                   
#>  6 N. Car… UNC               496              272         112                   
#>  7 NC Sta… NCST              421              263         133                   
#>  8 Virgin… UVA               432              234         123                   
#>  9 Wake F… WAKE              444              262         170                   
#> 10 Boston… BC                529              251         153                   
#> # ℹ abbreviated name: ¹​receiving_first_downs_allowed
#> # ℹ 96 more variables: passing_yards_rank <chr>, passing_first_downs <chr>,
#> #   passing_completions_per_game <chr>, longest_pass <chr>,
#> #   passing_touchdowns_allowed <chr>, passing_yards_allowed <chr>,
#> #   fourth_down_conversion_percentage <chr>, rushing_touchdowns_allowed <chr>,
#> #   total_offensive_yards_rank <chr>, total_yards_allowed_per_game_rank <chr>,
#> #   rushing_yards_rank <chr>, points_per_game_rank <chr>, …
# }
```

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
#> ℹ Data updated: 2026-12-15 16:28:53 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation completion_percentage passing_yards_allowed_…¹
#>    <chr>        <chr>             <chr>                 <chr>                   
#>  1 Clemson      CLEM              62.1                  213.5                   
#>  2 Duke         DUKE              60.0                  213.5                   
#>  3 Florida St.  FSU               50.4                  201.3                   
#>  4 Georgia Tech GT                65.3                  220.7                   
#>  5 Maryland     UMD               63.8                  241.3                   
#>  6 N. Carolina  UNC               58.7                  226.3                   
#>  7 NC State     NCST              65.2                  233.8                   
#>  8 Virginia     UVA               61.3                  263.1                   
#>  9 Wake Forest  WAKE              61.4                  277.8                   
#> 10 Boston Coll. BC                62.7                  245.8                   
#> # ℹ abbreviated name: ¹​passing_yards_allowed_per_game
#> # ℹ 97 more variables: rushing_yards_allowed <chr>, games_passing <chr>,
#> #   receptions_allowed <chr>, passing_completions_per_game <chr>,
#> #   passing_yards_allowed_per_game_rank <chr>, games_kicking <chr>,
#> #   team_penalties <chr>, games_rushing <chr>, team_penalty_yards_lost <chr>,
#> #   total_yards_allowed_per_game <chr>, rushing_yards <chr>,
#> #   points_per_game_rank <chr>, rushing_yards_allowed_per_game <chr>, …
# }
```

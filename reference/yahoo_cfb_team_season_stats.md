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
#> ℹ Data updated: 2026-12-01 18:20:41 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation total_offensive_yards_per_g…¹ rushing_attempts
#>    <chr>        <chr>             <chr>                         <chr>           
#>  1 Clemson      CLEM              451.9                         473             
#>  2 Duke         DUKE              336.8                         381             
#>  3 Florida St.  FSU               270.3                         378             
#>  4 Georgia Tech GT                424.5                         491             
#>  5 Maryland     UMD               386.1                         370             
#>  6 N. Carolina  UNC               406.7                         496             
#>  7 NC State     NCST              377.8                         421             
#>  8 Virginia     UVA               360.9                         432             
#>  9 Wake Forest  WAKE              370.7                         444             
#> 10 Boston Coll. BC                365.4                         529             
#> # ℹ abbreviated name: ¹​total_offensive_yards_per_game
#> # ℹ 97 more variables: passing_attempts_allowed_per_game <chr>,
#> #   passing_first_downs_allowed <chr>, longest_rush <chr>,
#> #   rushing_yards_per_attempt <chr>, longest_pass <chr>,
#> #   passing_yards_allowed_per_game <chr>,
#> #   third_down_conversion_percentage <chr>, receiving_yards_per_game <chr>,
#> #   rushing_yards_per_game <chr>, total_offensive_yards_rank <chr>, …
# }
```

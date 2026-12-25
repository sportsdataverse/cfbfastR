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
#> ℹ Data updated: 2026-12-25 23:10:22 UTC
#> # A tibble: 10 × 101
#>    team       team_abbreviation total_offensive_yards games_passing longest_pass
#>    <chr>      <chr>             <chr>                 <chr>         <chr>       
#>  1 Clemson    CLEM              6326                  14            76          
#>  2 Duke       DUKE              4378                  13            86          
#>  3 Florida S… FSU               3243                  12            71          
#>  4 Georgia T… GT                5519                  13            60          
#>  5 Maryland   UMD               4633                  12            75          
#>  6 N. Caroli… UNC               5287                  13            58          
#>  7 NC State   NCST              4911                  13            75          
#>  8 Virginia   UVA               4331                  12            68          
#>  9 Wake Fore… WAKE              4448                  12            51          
#> 10 Boston Co… BC                4750                  13            72          
#> # ℹ 96 more variables: rushing_touchdowns_allowed_per_game <chr>,
#> #   passing_yards_rank <chr>, receptions_allowed_per_game <chr>,
#> #   receiving_touchdowns <chr>, rushing_touchdowns <chr>,
#> #   offensive_penalties <chr>, receiving_yards_allowed <chr>,
#> #   passing_yards_per_attempt <chr>, rushing_yards_allowed_per_attempt <chr>,
#> #   passing_yards <chr>, points_rank <chr>, first_downs <chr>,
#> #   receiving_first_downs <chr>, third_down_conversions <chr>, …
# }
```

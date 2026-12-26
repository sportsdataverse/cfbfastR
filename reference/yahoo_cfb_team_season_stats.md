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
#> ℹ Data updated: 2026-12-26 00:47:02 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation rushing_yards_per_game team_penalties
#>    <chr>        <chr>             <chr>                  <chr>         
#>  1 Clemson      CLEM              173.4                  69            
#>  2 Duke         DUKE              92.5                   67            
#>  3 Florida St.  FSU               89.9                   67            
#>  4 Georgia Tech GT                187.0                  69            
#>  5 Maryland     UMD               110.4                  77            
#>  6 N. Carolina  UNC               182.3                  98            
#>  7 NC State     NCST              145.2                  66            
#>  8 Virginia     UVA               131.9                  62            
#>  9 Wake Forest  WAKE              130.6                  61            
#> 10 Boston Coll. BC                166.1                  58            
#> # ℹ 97 more variables: passing_touchdowns_allowed_per_game <chr>,
#> #   points_rank <chr>, rushing_attempts_allowed_per_game <chr>,
#> #   receptions <chr>, rushing_first_downs <chr>, rushing_yards_allowed <chr>,
#> #   team_penalty_yards_lost <chr>, passing_attempts_allowed_per_game <chr>,
#> #   games_passing <chr>, receiving_touchdowns <chr>, games_receiving <chr>,
#> #   passing_yards_rank <chr>, rushing_yards_per_attempt <chr>,
#> #   points_per_game_rank <chr>, points_allowed <chr>, games_punting <chr>, …
# }
```

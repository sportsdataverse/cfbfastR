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
#> ℹ Data updated: 2026-11-30 03:01:14 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation interceptions_forced passing_yards sacks_rank
#>    <chr>        <chr>             <chr>                <chr>         <chr>     
#>  1 Clemson      CLEM              16                   3899          36        
#>  2 Duke         DUKE              13                   3176          5         
#>  3 Florida St.  FSU               4                    2164          93        
#>  4 Georgia Tech GT                5                    3088          208       
#>  5 Maryland     UMD               9                    3308          243       
#>  6 N. Carolina  UNC               9                    2917          11        
#>  7 NC State     NCST              10                   3024          140       
#>  8 Virginia     UVA               9                    2748          197       
#>  9 Wake Forest  WAKE              11                   2881          178       
#> 10 Boston Coll. BC                17                   2591          64        
#> # ℹ 96 more variables: rushing_yards_allowed_per_game_rank <chr>,
#> #   rushing_yards_allowed <chr>, receiving_yards_allowed_per_game <chr>,
#> #   passing_yards_rank <chr>, passing_attempts_allowed_per_game <chr>,
#> #   team_penalty_yards_lost <chr>, games_kicking <chr>, rushing_attempts <chr>,
#> #   passing_yards_allowed <chr>, points_per_game_rank <chr>,
#> #   rushing_yards_per_attempt <chr>, rushing_attempts_allowed_per_game <chr>,
#> #   receiving_yards_rank <chr>, passing_interceptions <chr>, …
# }
```

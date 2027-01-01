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
#> ℹ Data updated: 2027-01-01 16:40:46 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation rushing_touchdowns total_offensive_yards_per…¹
#>    <chr>        <chr>             <chr>              <chr>                      
#>  1 Clemson      CLEM              23                 17                         
#>  2 Duke         DUKE              13                 191                        
#>  3 Florida St.  FSU               8                  260                        
#>  4 Georgia Tech GT                29                 52                         
#>  5 Maryland     UMD               15                 111                        
#>  6 N. Carolina  UNC               26                 76                         
#>  7 NC State     NCST              21                 128                        
#>  8 Virginia     UVA               14                 156                        
#>  9 Wake Forest  WAKE              18                 141                        
#> 10 Boston Coll. BC                24                 149                        
#> # ℹ abbreviated name: ¹​total_offensive_yards_per_game_rank
#> # ℹ 97 more variables: rushing_yards_allowed_per_attempt <chr>,
#> #   receptions <chr>, sacks_yards_lost <chr>,
#> #   rushing_yards_allowed_per_game <chr>, completion_percentage_allowed <chr>,
#> #   offensive_penalties <chr>, receptions_per_game <chr>,
#> #   rushing_yards_rank <chr>, longest_rush <chr>, first_downs_per_game <chr>,
#> #   points_per_game_rank <chr>, total_yards_allowed_per_game_rank <chr>, …
# }
```

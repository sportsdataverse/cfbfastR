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
#> ℹ Data updated: 2026-12-05 19:29:26 UTC
#> # A tibble: 10 × 101
#>    team         team_abbreviation fourth_down_attempts receptions
#>    <chr>        <chr>             <chr>                <chr>     
#>  1 Clemson      CLEM              21                   331       
#>  2 Duke         DUKE              18                   280       
#>  3 Florida St.  FSU               32                   179       
#>  4 Georgia Tech GT                29                   269       
#>  5 Maryland     UMD               31                   315       
#>  6 N. Carolina  UNC               27                   230       
#>  7 NC State     NCST              20                   255       
#>  8 Virginia     UVA               29                   246       
#>  9 Wake Forest  WAKE              25                   248       
#> 10 Boston Coll. BC                37                   207       
#> # ℹ 97 more variables: time_of_possession_per_game_rank <chr>,
#> #   passing_yards_allowed <chr>, rushing_first_downs <chr>,
#> #   total_yards_allowed_per_game <chr>, total_offensive_yards_per_game <chr>,
#> #   rushing_attempts <chr>, rushing_yards_allowed_per_game <chr>,
#> #   passing_touchdowns_allowed_per_game <chr>, points_allowed <chr>,
#> #   receiving_yards_rank <chr>, total_offensive_yards_rank <chr>,
#> #   receiving_touchdowns_allowed <chr>, …
# }
```

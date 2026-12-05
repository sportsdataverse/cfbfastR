# **Get Yahoo Sports college football scoreboard**

Two shangrila calls: `leagueGameIdsByDate` lists the week's game ids
(games with an FBS or FCS team, including their D2, D3 and NAIA
opponents), then `scoreboardGame` fetches those games. Postseason games
carry on the week count (bowls and the CFP run to about week 21).
Unscheduled postseason slots are listed too, as `TBD @ TBD` games whose
team ids are both `ncaaf.t.0`. Yahoo retired the editorial scoreboard
this used to wrap on 2026-11-20; the columns changed with it (they match
`sportsdataverse-py`).

## Usage

``` r
yahoo_cfb_scoreboard(season = most_recent_cfb_season(), week = 1, count = 500)
```

## Arguments

- season:

  (integer): Season year. Defaults to `most_recent_cfb_season()`.

- week:

  (integer): Schedule week. Defaults to `1`.

- count:

  (integer): Ignored, kept so existing calls still work;
  `leagueGameIdsByDate` returns the whole week.

## Value

A `cfbfastR`-tagged tibble with one row per game:

- `game_id`: character.: Yahoo game id (`ncaaf.g.*`).

- `display_name`: character.: Game name ("Away @ Home").

- `start_time`: character.: Kickoff, ISO 8601 with offset.

- `start_date`: character.: Game date.

- `status`: character.: Game status (e.g. `FINAL`).

- `status_display_name`: character.: Display status.

- `season`: integer.: Season.

- `season_phase`: character.: Season phase (e.g. regular season,
  postseason).

- `week`: integer.: Week.

- `home_team_id`, `away_team_id`: character.: Yahoo team ids
  (`ncaaf.t.*`).

- `home_team`, `away_team`: character.: Team names.

- `home_abbreviation`, `away_abbreviation`: character.: Team
  abbreviations.

- `home_score`, `away_score`: integer.: Points.

- `winning_team_id`: character.: Winner's team id.

- `display_result`: character.: Result line.

- `venue`: character.: Venue name.

A week with no games is no data: a message and an empty frame with these
columns. If Yahoo lists the week's games but `scoreboardGame` then
returns none of a batch of them (an HTTP error, a 204, an empty body or
no games), the call raises a `cfbfastR_error`; if it returns only some,
the call warns (`cfbfastR_warning`) with the missing ids and returns the
rest.

## See also

Other Yahoo CFB Functions:
[`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md),
[`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md),
[`yahoo_cfb_player_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats_legacy.md),
[`yahoo_cfb_team_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats.md),
[`yahoo_cfb_team_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats_legacy.md)

## Examples

``` r
# \donttest{
  try(yahoo_cfb_scoreboard(season = 2024, week = 1))
#> ── Scoreboard from Yahoo Sports (shangrila) ────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-05 19:29:25 UTC
#> # A tibble: 138 × 20
#>    game_id  display_name start_time start_date status status_display_name season
#>    <chr>    <chr>        <chr>      <chr>      <chr>  <chr>                <int>
#>  1 ncaaf.g… Florida Sta… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  2 ncaaf.g… McNeese @ T… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  3 ncaaf.g… Montana Sta… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  4 ncaaf.g… Southeast M… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  5 ncaaf.g… Florida A&M… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  6 ncaaf.g… SMU @ Nevada 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  7 ncaaf.g… Delaware St… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  8 ncaaf.g… Howard @ Ru… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#>  9 ncaaf.g… Youngstown … 2024-08-2… 2024-08-2… FINAL  Final                 2024
#> 10 ncaaf.g… Western Car… 2024-08-2… 2024-08-2… FINAL  Final                 2024
#> # ℹ 128 more rows
#> # ℹ 13 more variables: season_phase <chr>, week <int>, home_team_id <chr>,
#> #   home_team <chr>, home_abbreviation <chr>, home_score <int>,
#> #   away_team_id <chr>, away_team <chr>, away_abbreviation <chr>,
#> #   away_score <int>, winning_team_id <chr>, display_result <chr>, venue <chr>
# }
```

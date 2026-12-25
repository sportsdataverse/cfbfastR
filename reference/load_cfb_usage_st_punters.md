# **Load ESPN college football special teams punters from the SportsDataverse data repo**

Loads season-level punting, one row per punter and team: punts, gross
yards, returns allowed and EPA. Published to the
`espn_cfb_usage_st_punters` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_usage_st_punters(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2004 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2004)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `cfbfastR_data` tibble. When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead. In that mode, if a requested season's file cannot
be read, the load stops and nothing is written; a default load skips the
current season until its file is published.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season the rows were summed over, keyed by the season's starting calendar year – the same season stamp the released play-by-play carries. |
| pos_team_id | integer | ESPN team id of the punting team (the punter's own team); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the punting team (the punter's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| punts | integer | Punts by the punter that stood (punts nullified by penalty are excluded). |
| punt_yards | double | Gross punt distance summed over the punts (yds_punted). |
| punt_touchbacks | integer | Punts that resulted in a touchback. |
| punt_inside_20 | integer | Punts that landed inside the receiving team's 20: yards to the end zone at the snap minus punt distance between 0 and 20, touchbacks excluded. |
| punt_fair_catches | integer | Punts that were fair caught. |
| punt_downed | integer | Punts downed by the coverage team. |
| punt_out_of_bounds | integer | Punts that went out of bounds. |
| punt_blocked | integer | Punts by the punter that were blocked. |
| punt_returns_allowed | integer | Punts that were returned: not a touchback, fair catch, downed, out of bounds or blocked, and with a named returner. |
| punt_return_yards_allowed | double | Return yards allowed on the returned punts. |
| punt_return_tds_allowed | integer | Returned punts that were taken back for a touchdown. |
| punt_epa | double | Play EPA summed over the punts (the punting team is the possession team on a punt, so this already reads from the punter's side). |
| punt_long | double | Longest punt, in yards (a season maximum, not a sum). |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| punt_net_yards | double | punt_yards minus punt_return_yards_allowed minus 20 yards per touchback. |
| punt_avg | double | punt_yards / punts: gross punting average; null with no punts. |
| punt_net_avg | double | punt_net_yards / punts: net punting average; null with no punts. |
| punt_inside_20_rate | double | punt_inside_20 / punts; null with no punts. |
| punt_return_avg_allowed | double | punt_return_yards_allowed / punt_returns_allowed; null with no returns allowed. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_st_punters(2024))
#> ── ESPN college football special teams punters from the SportsDataverse data rep
#> ℹ Data updated: 2026-12-25 09:39:10 UTC
#> # A tibble: 332 × 24
#>    season pos_team_id pos_team            player_id player_name punts punt_yards
#>     <int>       <int> <chr>                   <int> <chr>       <int>      <dbl>
#>  1   2024          48 Delaware Blue Hens    4694314 Brandon Ra…     1         46
#>  2   2024          48 Delaware Blue Hens    4694952 Josh Cupitt    27       1150
#>  3   2024        2803 Bryant Bulldogs       4876074 Jimmy O'Br…     2         85
#>  4   2024        2803 Bryant Bulldogs       5171042 Sean O'Nei…     4        146
#>  5   2024         149 Montana Grizzlies     5225224 Ty Morrison     4        181
#>  6   2024        2623 Missouri State Bea…   4572500 Grant Burk…    46       2017
#>  7   2024        2449 North Dakota State…   4693340 Kaedin Ste…    42       1849
#>  8   2024        2634 Tennessee State Ti…   4575706 Jackson Fo…     3        125
#>  9   2024        2634 Tennessee State Ti…   5160096 Mark Sheno…     4        159
#> 10   2024        2448 North Carolina A&T…   5226779 DJ Page         6        233
#> # ℹ 322 more rows
#> # ℹ 17 more variables: punt_touchbacks <int>, punt_inside_20 <int>,
#> #   punt_fair_catches <int>, punt_downed <int>, punt_out_of_bounds <int>,
#> #   punt_blocked <int>, punt_returns_allowed <int>,
#> #   punt_return_yards_allowed <dbl>, punt_return_tds_allowed <int>,
#> #   punt_epa <dbl>, punt_long <dbl>, games <int>, punt_net_yards <dbl>,
#> #   punt_avg <dbl>, punt_net_avg <dbl>, punt_inside_20_rate <dbl>, …
# }
```

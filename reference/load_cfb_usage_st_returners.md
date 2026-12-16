# **Load ESPN college football special teams returners from the SportsDataverse data repo**

Loads season-level kickoff and punt returns, one row per returner and
team: returns, yards, touchdowns, EPA and the longest return. Published
to the `espn_cfb_usage_st_returners` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_st_returners(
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
| pos_team_id | integer | ESPN team id of the returning team (the returner's own team); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the returning team (the returner's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| kick_returns | integer | Kickoff returns by the returner (kickoffs that were neither a touchback, onside, out of bounds nor fair caught). |
| kick_return_yards | double | Kickoff return yards summed over the returns (yds_kickoff_return). |
| kick_return_tds | integer | Kickoff returns that scored a touchdown. |
| kick_return_epa | double | Play EPA summed over the kickoff returns (the returning team is the possession team on a kickoff, so this reads from the returner's side). |
| punt_returns | integer | Punt returns by the returner (punts that were neither a touchback, fair catch, downed, out of bounds nor blocked). |
| punt_return_yards | double | Punt return yards summed over the returns (yds_punt_return). |
| punt_return_tds | integer | Punt returns that scored a touchdown. |
| punt_return_epa | double | Play EPA summed over the punt returns, negated so it reads from the return team's side (the punting team is the possession team on a punt). |
| kick_return_long | double | Longest kickoff return, in yards (a season maximum, not a sum). |
| punt_return_long | double | Longest punt return, in yards (a season maximum, not a sum). |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| kick_return_avg | double | kick_return_yards / kick_returns; null with no kickoff returns. |
| punt_return_avg | double | punt_return_yards / punt_returns; null with no punt returns. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_st_returners(2024))
#> ── ESPN college football special teams returners from the SportsDataverse data r
#> ℹ Data updated: 2026-12-16 03:52:15 UTC
#> # A tibble: 1,082 × 18
#>    season pos_team_id pos_team                player_id player_name kick_returns
#>     <int>       <int> <chr>                       <int> <chr>              <int>
#>  1   2024          48 Delaware Blue Hens        4690298 Jake Thaw              2
#>  2   2024          48 Delaware Blue Hens        5153853 Anthony Cr…            1
#>  3   2024          48 Delaware Blue Hens        5224763 Mysonne Po…           13
#>  4   2024        2803 Bryant Bulldogs           4576298 Keegan Wil…            1
#>  5   2024         149 Montana Grizzlies         4807489 Xavier Har…            2
#>  6   2024         149 Montana Grizzlies         4876182 Drew Deck              0
#>  7   2024         149 Montana Grizzlies         4887898 Isiah Chil…            1
#>  8   2024        2623 Missouri State Bears      4511722 Hunter Wood            0
#>  9   2024        2449 North Dakota State Bis…   4879264 Truman Wer…            1
#> 10   2024        2449 North Dakota State Bis…   5087160 John Gores             0
#> # ℹ 1,072 more rows
#> # ℹ 12 more variables: kick_return_yards <dbl>, kick_return_tds <int>,
#> #   kick_return_epa <dbl>, punt_returns <int>, punt_return_yards <dbl>,
#> #   punt_return_tds <int>, punt_return_epa <dbl>, kick_return_long <dbl>,
#> #   punt_return_long <dbl>, games <int>, kick_return_avg <dbl>,
#> #   punt_return_avg <dbl>
# }
```

# **Load ESPN college football team special teams from the SportsDataverse data repo**

Loads season-level special teams, one row per team: its own kickoffs,
field goals, punts and returns, plus the returns it allowed. Published
to the `espn_cfb_usage_st_team` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_usage_st_team(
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
| pos_team_id | integer | ESPN team id of the team (its own kicking, punting and returns, plus what it allowed); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the team (its own kicking, punting and returns, plus what it allowed), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| kickoffs | integer | Kickoffs by the team that stood (kicks nullified by penalty are excluded). |
| kickoff_touchbacks | integer | The team's kickoffs that resulted in a touchback. |
| kickoff_returns_allowed | integer | Kickoffs that were returned: not a touchback, onside, out of bounds or fair catch, and with a named returner. |
| kickoff_return_yards_allowed | double | Return yards allowed on the team's returned kickoffs. |
| kickoff_return_tds_allowed | integer | The team's kickoffs that were returned for a touchdown. |
| kickoff_epa | double | Play EPA summed over the kickoffs from the kicking side (the play EPA negated, because the receiving team is the possession team on a kickoff). |
| kick_returns | integer | Kickoff returns by the team (kickoffs received that were neither a touchback, onside, out of bounds nor fair caught). |
| kick_return_yards | double | Kickoff return yards summed over the team's returns (yds_kickoff_return). |
| kick_return_tds | integer | The team's kickoff returns that scored a touchdown. |
| kick_return_epa | double | Play EPA summed over the team's kickoff returns (the returning team is the possession team on a kickoff). |
| punts | integer | Punts by the team that stood (punts nullified by penalty are excluded). |
| punt_yards | double | Gross punt distance summed over the team's punts (yds_punted). |
| punt_touchbacks | integer | The team's punts that resulted in a touchback. |
| punts_blocked | integer | The team's punts that were blocked. |
| punt_returns_allowed | integer | Punts that were returned: not a touchback, fair catch, downed, out of bounds or blocked, and with a named returner. |
| punt_return_yards_allowed | double | Return yards allowed on the team's returned punts. |
| punt_return_tds_allowed | integer | The team's punts that were returned for a touchdown. |
| punt_epa | double | Play EPA summed over the team's punts (the punting team is the possession team on a punt). |
| punt_returns | integer | Punt returns by the team (punts received that were neither a touchback, fair catch, downed, out of bounds nor blocked). |
| punt_return_yards | double | Punt return yards summed over the team's returns (yds_punt_return). |
| punt_return_tds | integer | The team's punt returns that scored a touchdown. |
| punt_return_epa | double | Play EPA summed over the team's punt returns, negated so it reads from the return team's side. |
| fg_attempts | integer | The team's field-goal attempts that stood. |
| fg_made | integer | The team's field goals made. |
| fgs_blocked | integer | The team's field-goal attempts that were blocked. |
| fg_epa | double | Play EPA summed over the team's field-goal attempts. |
| punt_blocks_by | integer | Opponent punts the team blocked. |
| fg_blocks_by | integer | Opponent field-goal attempts the team blocked. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| punt_net_yards | double | punt_yards minus punt_return_yards_allowed minus 20 yards per touchback. |
| kickoff_touchback_rate | double | kickoff_touchbacks / kickoffs; null with no kickoffs. |
| kickoff_return_avg_allowed | double | kickoff_return_yards_allowed / kickoff_returns_allowed; null with no returns allowed. |
| fg_pct | double | fg_made / fg_attempts; null with no attempts. |
| punt_avg | double | punt_yards / punts: gross punting average; null with no punts. |
| punt_net_avg | double | punt_net_yards / punts: net punting average; null with no punts. |
| punt_return_avg_allowed | double | punt_return_yards_allowed / punt_returns_allowed; null with no returns allowed. |
| kick_return_avg | double | kick_return_yards / kick_returns; null with no kickoff returns. |
| punt_return_avg | double | punt_return_yards / punt_returns; null with no punt returns. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_st_team(2024))
#> ── ESPN college football team special teams from the SportsDataverse data repo ─
#> ℹ Data updated: 2026-12-25 09:39:12 UTC
#> # A tibble: 235 × 41
#>    season pos_team_id pos_team                       kickoffs kickoff_touchbacks
#>     <int>       <int> <chr>                             <int>              <int>
#>  1   2024          48 Delaware Blue Hens                   71                 47
#>  2   2024        2803 Bryant Bulldogs                       4                  1
#>  3   2024         149 Montana Grizzlies                     6                  5
#>  4   2024        2623 Missouri State Bears                 77                 24
#>  5   2024        2449 North Dakota State Bison            113                 70
#>  6   2024        2634 Tennessee State Tigers                2                  0
#>  7   2024        2448 North Carolina A&T Aggies             7                  2
#>  8   2024        2193 East Tennessee State Buccanee…        9                  2
#>  9   2024        2815 Lindenwood Lions                      5                  3
#> 10   2024          16 Sacramento State Hornets             65                 23
#> # ℹ 225 more rows
#> # ℹ 36 more variables: kickoff_returns_allowed <int>,
#> #   kickoff_return_yards_allowed <dbl>, kickoff_return_tds_allowed <int>,
#> #   kickoff_epa <dbl>, kick_returns <int>, kick_return_yards <dbl>,
#> #   kick_return_tds <int>, kick_return_epa <dbl>, punts <int>,
#> #   punt_yards <dbl>, punt_touchbacks <int>, punts_blocked <int>,
#> #   punt_returns_allowed <int>, punt_return_yards_allowed <dbl>, …
# }
```

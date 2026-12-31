# **Load ESPN college football special teams kickers from the SportsDataverse data repo**

Loads season-level kicking, one row per kicker and team: kickoffs
(touchbacks, onside kicks, returns allowed and EPA), field goals and
extra points. ESPN's 2004 text names no kicker on a kickoff, so that
season's kickoff columns are 0 or `NA`. Published to the
`espn_cfb_usage_st_kickers` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_usage_st_kickers(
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
| pos_team_id | integer | ESPN team id of the kicking team (the kicker's own team); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the kicking team (the kicker's own team), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| kickoffs | integer | Kickoffs by the kicker that stood (kicks nullified by penalty are excluded). |
| kickoff_yards | double | Kickoff distance summed over the kickoffs (yds_kickoff). |
| kickoff_touchbacks | integer | Kickoffs that resulted in a touchback. |
| kickoff_onside | integer | Onside kicks attempted by the kicker. |
| kickoff_out_of_bounds | integer | Kickoffs that went out of bounds. |
| kickoff_returns_allowed | integer | Kickoffs that were returned: not a touchback, onside, out of bounds or fair catch, and with a named returner. |
| kickoff_return_yards_allowed | double | Return yards allowed on the returned kickoffs. |
| kickoff_return_tds_allowed | integer | Returned kickoffs that were taken back for a touchdown. |
| kickoff_epa | double | Play EPA summed over the kickoffs from the kicking side (the play EPA negated, because the receiving team is the possession team on a kickoff). |
| fg_attempts | integer | Field-goal attempts by the kicker that stood (attempts nullified by penalty are excluded). |
| fg_made | integer | Field goals made by the kicker. |
| fg_blocked | integer | Field-goal attempts that were blocked (the play's type or text says so, whether or not a blocker is named). |
| fg_0_39_attempts | integer | Field-goal attempts from under 40 yards. |
| fg_0_39_made | integer | Field goals made from under 40 yards. |
| fg_40_49_attempts | integer | Field-goal attempts from 40 to 49 yards. |
| fg_40_49_made | integer | Field goals made from 40 to 49 yards. |
| fg_50_plus_attempts | integer | Field-goal attempts from 50 yards or more. |
| fg_50_plus_made | integer | Field goals made from 50 yards or more. |
| fg_epa | double | Play EPA summed over the field-goal attempts. |
| xp_attempts | integer | Extra-point kick attempts by the kicker that stood. |
| xp_made | integer | Extra-point kicks made by the kicker. |
| fg_long | double | Longest field goal made, in yards (a season maximum, not a sum). |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| kickoff_avg | double | kickoff_yards / kickoffs; null with no kickoffs. |
| kickoff_touchback_rate | double | kickoff_touchbacks / kickoffs; null with no kickoffs. |
| kickoff_return_avg_allowed | double | kickoff_return_yards_allowed / kickoff_returns_allowed; null with no returns allowed. |
| fg_pct | double | fg_made / fg_attempts; null with no attempts. |
| xp_pct | double | xp_made / xp_attempts; null with no attempts. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_st_kickers(2024))
#> ── ESPN college football special teams kickers from the SportsDataverse data rep
#> ℹ Data updated: 2026-12-31 06:54:30 UTC
#> # A tibble: 494 × 33
#>    season pos_team_id pos_team      player_id player_name kickoffs kickoff_yards
#>     <int>       <int> <chr>             <int> <chr>          <int>         <dbl>
#>  1   2024          48 Delaware Blu…   5153872 Nate Reed         71          4388
#>  2   2024        2803 Bryant Bulld…   5088884 Bryce Soli         0             0
#>  3   2024        2803 Bryant Bulld…   5157439 Lucas Bisa…        4           191
#>  4   2024         149 Montana Griz…   5122287 Grant Glas…        6           386
#>  5   2024         149 Montana Griz…   5225224 Ty Morrison        0             0
#>  6   2024        2623 Missouri Sta…   5155163 Yousef Obe…       76          4341
#>  7   2024        2449 North Dakota…   4572531 Griffin Cr…        0             0
#>  8   2024        2449 North Dakota…   5157006 Eli Ozick        113          6924
#>  9   2024        2634 Tennessee St…   4695072 James Lowe…        2           104
#> 10   2024          48 Delaware Blu…   4694314 Brandon Ra…        0             0
#> # ℹ 484 more rows
#> # ℹ 26 more variables: kickoff_touchbacks <int>, kickoff_onside <int>,
#> #   kickoff_out_of_bounds <int>, kickoff_returns_allowed <int>,
#> #   kickoff_return_yards_allowed <dbl>, kickoff_return_tds_allowed <int>,
#> #   kickoff_epa <dbl>, fg_attempts <int>, fg_made <int>, fg_blocked <int>,
#> #   fg_0_39_attempts <int>, fg_0_39_made <int>, fg_40_49_attempts <int>,
#> #   fg_40_49_made <int>, fg_50_plus_attempts <int>, fg_50_plus_made <int>, …
# }
```

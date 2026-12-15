# **Load ESPN college football special teams blocks from the SportsDataverse data repo**

Loads season-level blocked kicks, one row per player and team: blocked
punts and field-goal attempts. The files start in 2008. Published to the
`espn_cfb_usage_st_blocks` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_st_blocks(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2008 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2008)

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
| def_pos_team_id | integer | ESPN team id of the team that made the block (the defense on the kick). |
| def_pos_team | character | Display name of the team that made the block (the defense on the kick). |
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| punt_blocks | integer | Punts the player blocked (credited as the punt_block_player on the play). |
| fg_blocks | integer | Field-goal attempts the player blocked (credited as the fg_block_player on the play). |
| blocks | integer | punt_blocks plus fg_blocks. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_st_blocks(2024))
#> ── ESPN college football special teams blocks from the SportsDataverse data repo
#> ℹ Data updated: 2026-12-15 10:46:40 UTC
#> # A tibble: 80 × 9
#>    season def_pos_team_id def_pos_team         player_id player_name punt_blocks
#>     <int>           <int> <chr>                    <int> <chr>             <int>
#>  1   2024            2815 Lindenwood Lions            NA Ashtin Rus…           0
#>  2   2024             219 Pennsylvania Quakers   5084416 Francesco …           1
#>  3   2024            2305 Kansas Jayhawks        4427096 Dylan Down…           1
#>  4   2024               5 UAB Blazers            4688754 Sirad Brya…           1
#>  5   2024            2466 Northwestern State …   4880614 Cam Hardy             0
#>  6   2024            2633 Tennessee Volunteers   5112647 Jordan Ross           1
#>  7   2024              97 Louisville Cardinals   4431292 Devin Neal            1
#>  8   2024              97 Louisville Cardinals   5218985 Jr. Dan Fo…           1
#>  9   2024            2509 Purdue Boilermakers    5219086 Leland Smi…           1
#> 10   2024             295 Old Dominion Monarc…   5082426 Markus Kni…           1
#> # ℹ 70 more rows
#> # ℹ 3 more variables: fg_blocks <int>, blocks <int>, games <int>
# }
```

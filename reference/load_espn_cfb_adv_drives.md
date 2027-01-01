# **Load college football advanced drives from the SportsDataverse data repo**

Loads season-level advanced drive aggregates – one row per team with
drive-level scoring, efficiency, and field-position splits. Published to
the `espn_cfb_adv_drives` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_adv_drives(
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
| pos_team_id | integer | ESPN team id of the team on offense. Present for every season 2004+. |
| pos_team | character | Name of the team the row describes. |
| drive_total_available_yards | double | Sum over the team's drives of each drive's starting distance to the opponent end zone, one row per drive. A drive counts under ESPN's drive team (all its snaps when none are that team's), and a start of 0 counts as missing. |
| drive_total_gained_yards | integer | Sum of ESPN's per-drive yardage over the team's drives, one row per drive. |
| avg_field_position | double | Mean distance to the opponent end zone at drive start over the team's drives with a known start, one row per drive. |
| plays_per_drive | double | Mean of ESPN's per-drive offensivePlays over the team's drives, one row per drive. |
| yards_per_drive | double | Mean of ESPN's per-drive yardage over the team's drives, one row per drive. |
| drives | integer | Number of distinct ESPN drive ids credited to the team: drives ESPN labels with the team on which it ran at least one scrimmage play. |
| drive_total_gained_yards_rate | double | Available-yards conversion as a percentage from 0 to 100: each drive's yardage capped at its available yards, summed over the team's drives and divided by drive_total_available_yards. NA when no drive start is known. |
| avg_start_ep | double | Mean expected points of the offense's drive starts, from sportsdataverse-py's college field-position curve at each drive's first scrimmage snap; a drive with no scrimmage snap is left out. |
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |
| week | integer | Game week of the season. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_adv_drives(2004))
#> ── college football advanced drives from the SportsDataverse data repo ─────────
#> ℹ Data updated: 2027-01-01 03:27:07 UTC
#> # A tibble: 926 × 13
#>    pos_team_id pos_team            drive_total_availabl…¹ drive_total_gained_y…²
#>          <int> <chr>                                <dbl>                  <int>
#>  1         259 Virginia Tech Hoki…                    904                    295
#>  2          30 USC Trojans                            759                    370
#>  3         254 Utah Utes                             1038                    538
#>  4         245 Texas A&M Aggies                      1112                    400
#>  5        2050 Ball State Cardina…                    896                    207
#>  6         103 Boston College Eag…                   1117                    305
#>  7        2628 TCU Horned Frogs                      1164                    514
#>  8          77 Northwestern Wildc…                    946                    655
#>  9           9 Arizona State Sun …                   1055                    484
#> 10        2638 UTEP Miners                           1363                    350
#> # ℹ 916 more rows
#> # ℹ abbreviated names: ¹​drive_total_available_yards, ²​drive_total_gained_yards
#> # ℹ 9 more variables: avg_field_position <dbl>, plays_per_drive <dbl>,
#> #   yards_per_drive <dbl>, drives <int>, drive_total_gained_yards_rate <dbl>,
#> #   avg_start_ep <dbl>, game_id <int>, season <int>, week <int>
# }
```

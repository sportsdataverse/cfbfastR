# **Load ESPN college football drives from the SportsDataverse data repo**

Loads season-level drive summaries – one row per drive with start/end
field position, result, plays, yards, and clock. Published to the
`espn_cfb_drives` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_drives(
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
| drive_id | character | ESPN drive id, unique within the season. |
| team_id | integer | ESPN team id. |
| result | character | Drive result code (e.g. `PUNT`, `TD`). |
| display_result | character | Drive-result label (e.g. `Punt`, `Touchdown`). |
| short_display_result | character | Short drive-result label. |
| description | character | Summary of the drive, for example "8 plays, 75 yards, 3:28". |
| yards | integer | Total yards gained on the drive. |
| offensive_plays | integer | Number of offensive plays on the drive. |
| is_score | logical | TRUE if the drive resulted in a score. |
| start_period | integer | Period (quarter) in which the drive starts. |
| start_yard_line | integer | Yard line where the drive started, measured from the home team's goal line (0-100). |
| start_clock | character | Game clock display value at the start of the drive. |
| start_text | character | Field-position text at the start of the drive. |
| end_period | integer | Period (quarter) in which the drive ends. |
| end_yard_line | integer | Yard line where the drive ended, measured from the home team's goal line (0-100). |
| end_clock | character | Game clock display value at the end of the drive. |
| time_elapsed | character | Elapsed game time for the drive (`MM:SS`). |
| n_plays | integer | Number of entries in ESPN's raw plays array for the drive, which is generally at least offensive_plays because it also counts penalties and other non-offensive snaps. |
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_drives(2004))
#> ── ESPN college football drives from the SportsDataverse data repo ─────────────
#> ℹ Data updated: 2026-12-25 21:44:51 UTC
#> # A tibble: 16,414 × 20
#>    drive_id team_id result display_result short_display_result description yards
#>    <chr>      <int> <chr>  <chr>          <chr>                <chr>       <int>
#>  1 2424102…     259 PUNT   Punt           PUNT                 5 plays, 6…     6
#>  2 2424102…      30 PUNT   Punt           PUNT                 8 plays, 4…    42
#>  3 2424102…     259 INT    Interception   INT                  7 plays, 4…    46
#>  4 2424102…      30 PASSI… Passing TD     PASSING TD           5 plays, 4…    46
#>  5 2424102…     259 KICKO… Kickoff        KICKOFF              NA              0
#>  6 2424102…     259 MADE … Made FG        MADE FG              9 plays, 6…    62
#>  7 2424102…      30 KICKO… Kickoff        KICKOFF              NA              0
#>  8 2424102…      30 MISSE… Missed FG      MISSED FG            11 plays, …    59
#>  9 2424102…     259 PASSI… Passing TD     PASSING TD           10 plays, …    83
#> 10 2424102…      30 KICKO… Kickoff        KICKOFF              NA              0
#> # ℹ 16,404 more rows
#> # ℹ 13 more variables: offensive_plays <int>, is_score <lgl>,
#> #   start_period <int>, start_yard_line <int>, start_clock <chr>,
#> #   start_text <chr>, end_period <int>, end_yard_line <int>, end_clock <chr>,
#> #   time_elapsed <chr>, n_plays <int>, game_id <int>, season <int>
# }
```

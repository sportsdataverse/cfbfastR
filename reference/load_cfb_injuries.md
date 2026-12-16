# **Load ESPN college football injury reports from the SportsDataverse data repo**

Loads ESPN's college football injury list as captured daily (a few days
missed): one row per listed injury per `as_of_date`, so an injury that
stays listed repeats on every snapshot. Filter to one `as_of_date` for
the list on that day. ESPN lists few college injuries (3 teams in 2026).
Capture began 2026-09-03; ESPN serves only the current list, so earlier
dates cannot be backfilled. `team_id` and `athlete_id` are cast to
integer. Published to the `espn_cfb_injuries` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_injuries(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2026 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2026)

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
| as_of_date | Date | UTC date the snapshot was taken. ESPN reports current state only, so the file stacks one snapshot per day (a rerun replaces that day's rows). |
| league | character | League slug of the ESPN injuries endpoint (always cfb here). |
| season | integer | Season year ESPN's injuries payload reports. |
| team_id | integer | ESPN team id (Int64; joins to the ESPN roster and schedule assets). |
| team_display_name | character | Team's full display name on ESPN (e.g. Florida Gators). |
| injury_id | integer | ESPN identifier of the injury record. |
| athlete_id | integer | ESPN athlete id (Int64), recovered from the player-card link (or the headshot URL) because ESPN omits athlete.id on this endpoint. |
| athlete_display_name | character | Athlete's full name on ESPN. |
| athlete_short_name | character | Athlete's short name on ESPN (e.g. K. Jackson). |
| athlete_position | character | Position abbreviation (e.g. WR, PK). |
| athlete_position_name | character | Position name (e.g. Wide Receiver). |
| status | character | Injury status as displayed (e.g. Out, Active). |
| injury_date | character | Date and time ESPN gives the injury record, ISO 8601 in UTC (e.g. 2020-11-21T18:31Z); can be seasons older than as_of_date. |
| type_id | integer | ESPN identifier of the injury status type. |
| type_name | character | ESPN constant naming the injury status (e.g. INJURY_STATUS_OUT). |
| type_abbreviation | character | Injury status abbreviation (e.g. O, A). |
| type_description | character | Injury status in lower case (e.g. out, active). |
| detail_type | character | Body part or kind of injury from ESPN's details object; null in every CFB row published so far (ESPN sends no details for these records). |
| detail_location | character | Body region of the injury; null in every CFB row published so far. |
| detail_detail | character | Finer detail of the injury; null in every CFB row published so far. |
| detail_side | character | Side of the body injured; null in every CFB row published so far. |
| detail_return_date | character | Expected return date; null in every CFB row published so far. |
| detail_fantasy_status | character | Fantasy-game status description; null in every CFB row published so far. |
| short_comment | character | Short news note on the injury. |
| long_comment | character | Longer news note on the injury. |
| source_id | integer | ESPN identifier of the injury record's source. |
| source_description | character | Where ESPN's injury record came from (e.g. basic/manual). |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_injuries(2026))
#> ── ESPN college football injury reports from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-16 03:51:22 UTC
#> # A tibble: 297 × 27
#>    as_of_date league season team_id team_display_name  injury_id athlete_id
#>    <date>     <chr>   <int>   <int> <chr>                  <int>      <int>
#>  1 2026-09-03 cfb      2026      57 Florida Gators        139830    4693740
#>  2 2026-09-03 cfb      2026     242 Rice Owls             169675    4869581
#>  3 2026-09-03 cfb      2026     258 Virginia Cavaliers    167600    4871220
#>  4 2026-09-04 cfb      2026      57 Florida Gators        139830    4693740
#>  5 2026-09-04 cfb      2026     242 Rice Owls             169675    4869581
#>  6 2026-09-04 cfb      2026     258 Virginia Cavaliers    167600    4871220
#>  7 2026-09-05 cfb      2026      57 Florida Gators        139830    4693740
#>  8 2026-09-05 cfb      2026     242 Rice Owls             169675    4869581
#>  9 2026-09-05 cfb      2026     258 Virginia Cavaliers    167600    4871220
#> 10 2026-09-06 cfb      2026      57 Florida Gators        139830    4693740
#> # ℹ 287 more rows
#> # ℹ 20 more variables: athlete_display_name <chr>, athlete_short_name <chr>,
#> #   athlete_position <chr>, athlete_position_name <chr>, status <chr>,
#> #   injury_date <chr>, type_id <int>, type_name <chr>, type_abbreviation <chr>,
#> #   type_description <chr>, detail_type <chr>, detail_location <chr>,
#> #   detail_detail <chr>, detail_side <chr>, detail_return_date <chr>,
#> #   detail_fantasy_status <chr>, short_comment <chr>, long_comment <chr>, …
# }
```

# **Load NCAA men's football drives (stats.ncaa.org) from the SportsDataverse data repo**

Loads season-level NCAA men's football drive summaries parsed from
stats.ncaa.org; one row per drive. Published to the `ncaa_mfb_drives`
release tag on the sportsdataverse-data repo.

## Usage

``` r
load_ncaa_mfb_drives(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2013 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2013)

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
| contest_id | character | stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
| drive_number | integer | Sequence number of the drive within the game, counted across both teams and starting at 1. |
| quarter | integer | Quarter in which the drive started (1-4 for regulation, 5+ for overtime periods). |
| period | integer | Period of the drive; 5 and up are overtime. |
| team | character | Name of the team in possession on the drive. |
| start_period | integer | Period of the game in which the drive started, with 1-4 for the four quarters. |
| start_how | character | How the drive began: KO (kickoff), PUNT, DOWNS, INT (interception), FUMB (fumble), FGA (field goal attempt) or UNKNOWN. |
| start_clock | character | Game clock when the drive started, as time remaining in the period in MM:SS format. |
| start_yard_line | character | Field position where the drive started, as a team abbreviation for the side of the field followed by the yard line, such as MSU25. |
| end_period | integer | Period of the game in which the drive ended, with 1-4 for the four quarters. |
| end_how | character | How the drive ended, such as PUNT, TD, FG, DOWNS, INT, FUMB or HALF. |
| end_clock | character | Game clock when the drive ended, as time remaining in the period in MM:SS format. |
| end_yard_line | character | Field position where the drive ended, as a team abbreviation for the side of the field followed by the yard line, such as DUQ31. |
| n_plays | integer | Number of plays run during the drive. |
| yards | integer | Net yards gained on the drive, negative when the team lost ground. |
| espn_game_id | character | ESPN game id matched to the NCAA contest; null when no match was found. |
| season | integer | Season, as the year it starts in. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_ncaa_mfb_drives(2013))
#> ── NCAA men's football drives (stats.ncaa.org) from the SportsDataverse data rep
#> ℹ Data updated: 2026-12-25 09:39:45 UTC
#> # A tibble: 42,185 × 17
#>    contest_id drive_number quarter period team  start_period start_how
#>    <chr>             <int>   <int>  <int> <chr>        <int> <chr>    
#>  1 688871                1       1      1 UCF              1 KO       
#>  2 688871                2       1      1 Akron            1 KO       
#>  3 688871                3       1      1 UCF              1 PUNT     
#>  4 688871                4       1      1 Akron            1 KO       
#>  5 688871                5       2      2 UCF              2 PUNT     
#>  6 688871                6       2      2 Akron            2 PUNT     
#>  7 688871                7       2      2 UCF              2 FUMB     
#>  8 688871                8       2      2 Akron            2 PUNT     
#>  9 688871                9       2      2 UCF              2 PUNT     
#> 10 688871               10       2      2 Akron            2 KO       
#> # ℹ 42,175 more rows
#> # ℹ 10 more variables: start_clock <chr>, start_yard_line <chr>,
#> #   end_period <int>, end_how <chr>, end_clock <chr>, end_yard_line <chr>,
#> #   n_plays <int>, yards <int>, espn_game_id <chr>, season <int>
# }
```

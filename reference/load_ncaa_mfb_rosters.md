# **Load NCAA men's football rosters (stats.ncaa.org) from the SportsDataverse data repo**

Loads season-level NCAA men's football rosters from stats.ncaa.org; one
row per player-team-season. Published to the `ncaa_mfb_rosters` release
tag on the sportsdataverse-data repo.

## Usage

``` r
load_ncaa_mfb_rosters(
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
| team_id | character | stats.ncaa.org team id for the season; not the ESPN team id. |
| team_name | character | Team name. |
| player_id | character | stats.ncaa.org player id. |
| player_name | character | Name of the player as listed on the roster. |
| jersey | character | Jersey number. |
| statcrew_jersey | character | Jersey number in the NCAA StatCrew feed; it can differ from the number worn. |
| player_class | character | Class year, such as "Fr.", "So.", "Jr." or "Sr."; "—" when not listed. |
| position | character | Position listed on the roster. |
| height | character | Height as feet and inches ("6-2"); "-" when not listed. |
| weight | integer | Listed weight (lbs). |
| hometown | character | Hometown, such as "Houston, TX". |
| high_school | character | High school the player attended; null when not listed. |
| games_played | integer | Games played in the season. |
| games_started | integer | Games started in the season. |
| academic_year | integer | Academic year of the roster, as the year it ends in; `season` is the year it starts in. |
| season | integer | Season, as the year it starts in. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_ncaa_mfb_rosters(2013))
#> ── NCAA men's football rosters (stats.ncaa.org) from the SportsDataverse data re
#> ℹ Data updated: 2026-12-25 23:07:27 UTC
#> # A tibble: 25,041 × 16
#>    team_id team_name  player_id player_name  jersey statcrew_jersey player_class
#>    <chr>   <chr>      <chr>     <chr>        <chr>  <chr>           <chr>       
#>  1 62681   Akron Zips 4188918   Emmanuel La… 31     NA              Sr.         
#>  2 62681   Akron Zips 4188920   Jarrod Pugh… 76     NA              Sr.         
#>  3 62681   Akron Zips 4188921   Dee Frieson  83     NA              Sr.         
#>  4 62681   Akron Zips 4188925   Jerrod Dill… 88     NA              Sr.         
#>  5 62681   Akron Zips 4188926   Jon Root     86     NA              Sr.         
#>  6 62681   Akron Zips 4244986   Nick Rossi   44     NA              Jr.         
#>  7 62681   Akron Zips 4243814   Bill Alexan… 21     NA              Sr.         
#>  8 62681   Akron Zips 4243815   Broderick A… 2      NA              Sr.         
#>  9 62681   Akron Zips 4243816   Andrew Bohan 85     NA              So.         
#> 10 62681   Akron Zips 4243817   Dylan Brumb… 75     NA              So.         
#> # ℹ 25,031 more rows
#> # ℹ 9 more variables: position <chr>, height <chr>, weight <int>,
#> #   hometown <chr>, high_school <chr>, games_played <int>, games_started <int>,
#> #   academic_year <int>, season <int>
# }
```

# **Load college football team talent composite from the SportsDataverse data repo**

Loads the 247Sports team talent composite – one row per team-season.
Published to the `cfb_team_talent` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_team_talent(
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
  The composite sums four recruiting classes, and 247Sports rated few of
  the 2001 class, so 2004 values run low; compare them with later
  seasons with care. Pass `seasons = TRUE` for every published season.
  (Min: 2004)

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
| season | integer | Season (4-digit year). |
| team_id | integer | ESPN team id. |
| team | character | Team name. |
| talent_composite | double | Sum of composite recruiting ratings across the counted signing classes (the Team Talent measure). |
| talent_rank | integer | Dense rank of talent_composite within the season (1 = most talented roster). |
| blue_chip_ratio | double | Share of the team's counted signees rated four or five stars over the rolling class window. |
| n_recruits | integer | Number of signees counted in the blue-chip-ratio window. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_team_talent(2004))
#> ── college football team talent composite from the SportsDataverse data repo ───
#> ℹ Data updated: 2026-12-25 21:44:17 UTC
#> # A tibble: 121 × 7
#>    season team_id team   talent_composite talent_rank blue_chip_ratio n_recruits
#>     <int>   <int> <chr>             <dbl>       <int>           <dbl>      <int>
#>  1   2004      52 Flori…            1292.           1           0.662         74
#>  2   2004      99 LSU T…            1256.           2           0.451        102
#>  3   2004    2390 Miami…            1245.           3           0.579         76
#>  4   2004      30 USC T…            1203.           4           0.482         83
#>  5   2004    2633 Tenne…            1188.           5           0.456         90
#>  6   2004     251 Texas…            1186.           6           0.488         84
#>  7   2004     194 Ohio …            1186.           7           0.488         80
#>  8   2004     201 Oklah…            1166.           8           0.440         84
#>  9   2004      57 Flori…            1158.           9           0.420         88
#> 10   2004     130 Michi…            1157.          10           0.5           80
#> # ℹ 111 more rows
# }
```

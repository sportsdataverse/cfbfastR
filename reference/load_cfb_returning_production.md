# **Load college football returning production from the SportsDataverse data repo**

Loads returning production shares – one row per team-season with the
share of prior-season production returning, overall and by unit.
Published to the `cfb_returning_production` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_returning_production(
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
| season | integer | Season (4-digit year). |
| team_id | integer | ESPN team id. |
| off_returning | double | Share of the team's prior-season offensive production returning for the season. |
| def_returning | double | Share of the team's prior-season defensive production returning for the season. |
| overall_returning | double | Usage-weighted blend of the offensive and defensive returning-production shares. |
| n_returning | integer | Number of returning players counted in the returning-production calculation. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_returning_production(2005))
#> ── college football returning production from the SportsDataverse data repo ────
#> ℹ Data updated: 2026-12-25 09:38:53 UTC
#> # A tibble: 161 × 9
#>    season team_id off_returning def_returning overall_returning n_returning
#>     <int>   <int>         <dbl>         <dbl>             <dbl>       <int>
#>  1   2005    2026         1                NA             1               5
#>  2   2005    2460         1                NA             1               5
#>  3   2005    2502         1                NA             1               3
#>  4   2005    2464         1                NA             1               4
#>  5   2005     311         1                NA             1               6
#>  6   2005     113         1                NA             1               4
#>  7   2005    2466         1                NA             1               5
#>  8   2005    2630         0.997            NA             0.997           6
#>  9   2005    2546         0.986            NA             0.986           6
#> 10   2005    2710         0.982            NA             0.982           5
#> # ℹ 151 more rows
#> # ℹ 3 more variables: def_basis <chr>, overall_basis <chr>, is_estimated <lgl>
# }
```

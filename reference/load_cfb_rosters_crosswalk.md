# **Load college football roster id crosswalk from the SportsDataverse data repo**

Loads the roster-level id crosswalk linking ESPN, Fox Sports, and Yahoo
Sports athlete ids. A single snapshot of current rosters, not a
per-season series: the providers' roster endpoints only expose the
current roster. It carries no CFBD athlete id. Published to the
`cfb_crosswalk` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_rosters_crosswalk(..., dbConnection = NULL, tablename = NULL)
```

## Arguments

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
is returned instead. In that mode, if the file cannot be read, the load
stops and nothing is written.

|                  |           |             |
|------------------|-----------|-------------|
| col_name         | types     | description |
| espn_team_id     | integer   |             |
| fox_team_id      | character |             |
| person_key       | character |             |
| espn_athlete_id  | integer   |             |
| fox_athlete_id   | character |             |
| yahoo_athlete_id | character |             |
| name             | character |             |
| espn_jersey      | character |             |
| fox_jersey       | character |             |
| espn_position    | character |             |
| fox_position     | character |             |
| yahoo_position   | character |             |
| match_method     | character |             |
| matched_sources  | character |             |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_rosters_crosswalk())
#> ── college football roster id crosswalk from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-15 10:46:18 UTC
#> # A tibble: 47,905 × 14
#>    espn_team_id fox_team_id person_key      espn_athlete_id fox_athlete_id
#>           <int> <chr>       <chr>                     <int> <chr>         
#>  1          344 106         canon boone             4688755 187323        
#>  2          344 106         fluff bothwell          5220197 222396        
#>  3          344 106         camden capehart         5246589 251305        
#>  4          344 106         dj chester              4923054 212007        
#>  5          344 106         zayion cotton           5273782 251301        
#>  6          344 106         jayden cration          5274314 251322        
#>  7          344 106         cooper crosby           5280784 251315        
#>  8          344 106         zion crumpton           5245413 251310        
#>  9          344 106         wesley davis            5085239 206416        
#> 10          344 106         isaiah dent             5218765 222855        
#> # ℹ 47,895 more rows
#> # ℹ 9 more variables: yahoo_athlete_id <chr>, name <chr>, espn_jersey <chr>,
#> #   fox_jersey <chr>, espn_position <chr>, fox_position <chr>,
#> #   yahoo_position <chr>, match_method <chr>, matched_sources <chr>
# }
```

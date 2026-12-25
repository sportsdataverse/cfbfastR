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
#> ℹ Data updated: 2026-12-25 02:00:35 UTC
#> # A tibble: 47,866 × 14
#>    espn_team_id fox_team_id person_key      espn_athlete_id fox_athlete_id
#>           <int> <chr>       <chr>                     <int> <chr>         
#>  1         2032 41          nasir allen             5246591 239286        
#>  2         2032 41          cameron ambrose         5091003 205183        
#>  3         2032 41          josh austin             5379737 251098        
#>  4         2032 41          solomon baggett         5327235 NA            
#>  5         2032 41          jaylen bonelli          4870601 NA            
#>  6         2032 41          dallas boozer           5291661 251102        
#>  7         2032 41          ezra burgess            5221070 228157        
#>  8         2032 41          joshua burrell          4432669 NA            
#>  9         2032 41          nana burris             4877014 234258        
#> 10         2032 41          jabari bush             5221048 222479        
#> # ℹ 47,856 more rows
#> # ℹ 9 more variables: yahoo_athlete_id <chr>, name <chr>, espn_jersey <chr>,
#> #   fox_jersey <chr>, espn_position <chr>, fox_position <chr>,
#> #   yahoo_position <chr>, match_method <chr>, matched_sources <chr>
# }
```

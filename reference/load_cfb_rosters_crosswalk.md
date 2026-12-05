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

Returns a `cfbfastR_data` tibble.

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
#> ℹ Data updated: 2026-12-05 19:24:07 UTC
#> # A tibble: 47,934 × 14
#>    espn_team_id fox_team_id person_key      espn_athlete_id fox_athlete_id
#>           <int> <chr>       <chr>                     <int> <chr>         
#>  1         2292 521         gavin alexander         2989631 NA            
#>  2         2292 521         connor barthel          2989638 NA            
#>  3         2292 521         jordan bedan            2989703 NA            
#>  4         2292 521         joe bell                 499399 NA            
#>  5         2292 521         greg bonomini           3069728 NA            
#>  6         2292 521         michael brandes         2989694 NA            
#>  7         2292 521         phil brinkman           2989697 NA            
#>  8         2292 521         frank brock             2989633 NA            
#>  9         2292 521         austen brow             2989626 NA            
#> 10         2292 521         aaron bruning            538070 NA            
#> # ℹ 47,924 more rows
#> # ℹ 9 more variables: yahoo_athlete_id <chr>, name <chr>, espn_jersey <chr>,
#> #   fox_jersey <chr>, espn_position <chr>, fox_position <chr>,
#> #   yahoo_position <chr>, match_method <chr>, matched_sources <chr>
# }
```

# **Load college football team percentile profiles from the SportsDataverse data repo**

Loads season-level team percentile profiles – one row per team with
league-percentile placements across the summary metrics. Published to
the `espn_cfb_percentiles` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_percentiles(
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
| pctile | double | Percentile bucket the row reports, from 0 to 100. |
| GEI | double | Value of game excitement index at the percentile this row reports. |
| EPAplay | double | Value of EPA generated per play at the percentile this row reports. |
| pass_success | double | Value of success rate on pass plays at the percentile this row reports. |
| rush_success | double | Value of success rate on rush plays at the percentile this row reports. |
| early_down_success | double | Value of success rate on early downs at the percentile this row reports. |
| early_down_EPA | double | Value of EPA per early-down play at the percentile this row reports. |
| late_down_success | double | Value of success rate on late downs at the percentile this row reports. |
| success | double | Value of success rate across the team plays at the percentile this row reports. |
| yardsplay | double | Value of yards per play (an interception counts as 0 yards) at the percentile this row reports. |
| dropbacks | double | Value of dropbacks taken by the passer at the percentile this row reports. |
| rushes | double | Value of rushing attempts at the percentile this row reports. |
| EPAdropback | double | Value of EPA generated per dropback at the percentile this row reports. |
| EPArush | double | Value of EPA generated per rushing attempt at the percentile this row reports. |
| yardsdropback | double | Value of yards per dropback at the percentile this row reports. |
| pass_explosive | double | Value of explosive-play rate on pass plays at the percentile this row reports. |
| rush_explosive | double | Value of explosive-play rate on rush plays at the percentile this row reports. |
| explosive | double | Value of explosive-play rate at the percentile this row reports. |
| third_down_success | double | Value of success rate on third down at the percentile this row reports. |
| red_zone_success | double | Value of success rate in the red zone at the percentile this row reports. |
| play_stuffed | double | Value of run-stuff rate (the share of rushes stopped for 0 or fewer yards) at the percentile this row reports. |
| nonExplosiveEpaPerPlay | double | Value of EPA per play excluding explosive plays at the percentile this row reports. |
| havoc | double | Value of havoc rate at the percentile this row reports. |
| yardsrush | double | Value of yards per rush at the percentile this row reports. |
| lineyards | double | Value of line yards per rush at the percentile this row reports. |
| opportunity_run | double | Value of opportunity-run rate (the share of rushes gaining 4 or more yards) at the percentile this row reports. |
| third_down_distance | double | Value of average yards to go on third down at the percentile this row reports. |
| run_stopped | double | Run-stop rate at the percentile this row reports. A team-game's rate is its share of rushes stopped for 2 yards or fewer; a rushing touchdown, a fumbled run or a safety is not a stop. |
| power_success | double | Power success rate at the percentile this row reports. A team-game's rate is its successful power-situation rushes over all of them; team-games with fewer than 2 are left out. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_percentiles(2004))
#> ── college football team percentile profiles from the SportsDataverse data repo 
#> ℹ Data updated: 2026-12-31 17:36:32 UTC
#> # A tibble: 99 × 29
#>    pctile   GEI EPAplay pass_success rush_success early_down_success
#>     <dbl> <dbl>   <dbl>        <dbl>        <dbl>              <dbl>
#>  1   0.01 0.834  -0.542        0.143        0.154              0.199
#>  2   0.02 1.01   -0.483        0.180        0.179              0.226
#>  3   0.03 1.12   -0.445        0.205        0.2                0.244
#>  4   0.04 1.18   -0.395        0.222        0.213              0.25 
#>  5   0.05 1.23   -0.374        0.233        0.229              0.259
#>  6   0.06 1.30   -0.354        0.242        0.238              0.265
#>  7   0.07 1.33   -0.338        0.25         0.242              0.277
#>  8   0.08 1.38   -0.331        0.259        0.256              0.281
#>  9   0.09 1.42   -0.313        0.263        0.263              0.289
#> 10   0.1  1.50   -0.295        0.273        0.268              0.296
#> # ℹ 89 more rows
#> # ℹ 23 more variables: early_down_EPA <dbl>, late_down_success <dbl>,
#> #   success <dbl>, yardsplay <dbl>, dropbacks <dbl>, rushes <dbl>,
#> #   EPAdropback <dbl>, EPArush <dbl>, yardsdropback <dbl>,
#> #   pass_explosive <dbl>, rush_explosive <dbl>, explosive <dbl>,
#> #   third_down_success <dbl>, red_zone_success <dbl>, play_stuffed <dbl>,
#> #   nonExplosiveEpaPerPlay <dbl>, havoc <dbl>, yardsrush <dbl>, …
# }
```

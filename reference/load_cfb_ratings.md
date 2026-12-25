# **Load college football season power ratings from the SportsDataverse data repo**

Loads season-end team power ratings from the cfbfastR modeling suite –
one row per team with overall/offense/defense/special-teams ratings on
the points scale. Published to the `cfb_ratings` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_ratings(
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
| adj_off_epa | double | Opponent-adjusted offensive EPA per play: the team's raw per-game EPA on pass and rush plays net of each opponent's ridge-fitted defensive strength, averaged over its games. |
| adj_def_epa | double | Opponent-adjusted EPA per play allowed, netted the same way as the offensive rating, so lower is better because it measures EPA surrendered. |
| adj_st_epa | double | Special-teams composite in EPA units: per-play mean EPA on field goals, punts, and kick returns, each centered on that unit's league mean and summed across the three units. |
| adj_net | double | adj_off_epa minus adj_def_epa, the team's overall efficiency rating in EPA per play; special teams is deliberately excluded. |
| fei_off | double | Drive-level offensive rating from a ridge fit on per-drive EPA, the Fremeau-style drive-efficiency counterpart to adj_off_epa. |
| fei_def | double | Drive-level defensive rating from the same per-drive ridge fit, on the same scale as fei_off. |
| fei_net | double | fei_off minus fei_def, the team's overall drive-efficiency rating, with the ridge's dropped reference team pinned at zero. |
| games | integer | Number of games counted. |
| off_pace | double | Tempo measure: scrimmage plays (pass plus rush) per game, centering near 65 and used as the pace input to the totals model. |
| off_rank | integer | Dense rank of adj_off_epa in descending order, so rank 1 is the season's most efficient offense. |
| def_rank | integer | Dense rank of adj_def_epa in ascending order, so rank 1 is the season's stingiest defense. |
| net_rank | integer | Dense rank of adj_net in descending order, so rank 1 is the season's strongest overall team. |
| net_z | double | adj_net restated as a z-score against the mean and standard deviation of adj_net across the rated teams that season. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_ratings(2004))
#> ── college football season power ratings from the SportsDataverse data repo ────
#> ℹ Data updated: 2026-12-25 09:38:48 UTC
#> # A tibble: 118 × 18
#>    season team_id adj_off_epa adj_def_epa adj_st_epa  adj_net fei_off fei_def
#>     <int>   <int>       <dbl>       <dbl>      <dbl>    <dbl>   <dbl>   <dbl>
#>  1   2004      23     -0.142       0.127     -0.936  -0.269    0.339   0.457 
#>  2   2004    2711      0.0521      0.149     -1.38   -0.0973   0.0632  0.914 
#>  3   2004     349     -0.314       0.202      0.757  -0.516   -0.478   0.487 
#>  4   2004     142     -0.0467     -0.162     -0.858   0.116   -0.499  -0.539 
#>  5   2004     277      0.0950     -0.0842    -0.853   0.179    0.0513 -0.0110
#>  6   2004    2567     -0.0663      0.0720     0.0359 -0.138   -0.433   0.0704
#>  7   2004    2459      0.0485      0.0444    -0.261   0.00414  0.474  -0.101 
#>  8   2004    2050     -0.262       0.309      1.21   -0.570   -0.257   1.09  
#>  9   2004      57      0.217      -0.0519     0.901   0.269    0.712   0.232 
#> 10   2004     333     -0.0532     -0.158      0.541   0.105   -0.223  -0.361 
#> # ℹ 108 more rows
#> # ℹ 10 more variables: fei_net <dbl>, games <int>, off_pace <dbl>,
#> #   off_rank <int>, def_rank <int>, net_rank <int>, net_z <dbl>,
#> #   fei_off_rank <int>, fei_def_rank <int>, fei_net_rank <int>
# }
```

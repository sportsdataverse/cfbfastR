# **Load college football team transfer counts from the SportsDataverse data repo**

Loads incoming and outgoing Division I transfers, one row per season and
team, counted by comparing ESPN rosters: a player counts as a transfer
when his ESPN athlete id was on a different Division I team's roster the
season before. FBS and FCS teams are mixed. Arrivals from junior
colleges and lower divisions are not counted.

The talent columns match players to recruiting stars by name; a player
with no match gets the 0-star value. Published to the `cfb_team_portal`
release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_team_portal(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2015 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2015)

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
| season | integer | Destination season of the roster comparison: the prior season's rosters are diffed against this one's. |
| team_id | integer | ESPN team id of the team whose roster is counted. |
| roster_n | integer | Distinct ESPN athletes on the team's roster this season (the portal_share denominator). |
| transfers_in_n | integer | Players on this season's roster whose ESPN athlete id sat on a different D-I team's roster the prior season. |
| transfers_out_n | integer | Players from the team's prior-season roster whose ESPN athlete id sits on a different D-I team's roster this season. |
| portal_share | double | Incoming D-I transfers as a share of the roster (transfers_in_n / roster_n); JUCO and non-D-I arrivals are not counted. |
| transfer_talent_in | double | Recruit-star talent points summed over incoming transfers, name-joined to cfb_recruits (unmatched players count the 0-star default). |
| transfer_talent_out | double | Recruit-star talent points summed over outgoing transfers, name-joined to cfb_recruits (unmatched players count the 0-star default). |
| net_transfer_talent | double | Incoming minus outgoing transfer talent points (transfer_talent_in - transfer_talent_out); positive means the team gained talent. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_team_portal(2024))
#> ── College football team transfer portal counts from the SportsDataverse data re
#> ℹ Data updated: 2026-12-31 06:54:21 UTC
#> # A tibble: 236 × 9
#>    season team_id roster_n transfers_in_n transfers_out_n portal_share
#>     <int>   <int>    <int>          <int>           <int>        <dbl>
#>  1   2024       2      120             16              21       0.133 
#>  2   2024       5      119             19              15       0.160 
#>  3   2024       6      121             15              10       0.124 
#>  4   2024       8      124             23              26       0.185 
#>  5   2024       9      119             30              24       0.252 
#>  6   2024      12      112             27              23       0.241 
#>  7   2024      13      120              3               6       0.025 
#>  8   2024      16      119             11               6       0.0924
#>  9   2024      21      110             28              26       0.255 
#> 10   2024      23      101             14              18       0.139 
#> # ℹ 226 more rows
#> # ℹ 3 more variables: transfer_talent_in <dbl>, transfer_talent_out <dbl>,
#> #   net_transfer_talent <dbl>
# }
```

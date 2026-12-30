# **Load ESPN college football betting lines from the SportsDataverse data repo**

Loads season-level betting lines – long format, one row per book per
selection per market type (spread, moneyline, total), with open/close
prices. Published to the `espn_cfb_betting` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_betting(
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
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |
| week | integer | Game week of the season. |
| game_spread | double | Point spread for the game in points, signed from the home team's side, so a positive value means the home team is the underdog. |
| over_under | double | Pregame over/under total. |
| home_favorite | logical | TRUE if the home team is the favorite. |
| home_team_spread | double | Point spread for the game expressed from the home team's side, in points (e.g., -13.5). |
| game_spread_available | logical | TRUE when a point spread was available for the game from an odds source. |
| over_under_available | logical | TRUE when `over_under` is a market total, FALSE when it is missing or a default. |
| odds_source | character | Where the spread and total came from: `summary_pickcenter` (ESPN's game page), `core_odds_api` (ESPN's odds endpoint), `injected` (filled in later) or `default` (no odds found). |
| odds_provider | character | Sportsbook of the line, from ESPN's odds feed. NA in every season published so far. |
| odds_line_type | character | Which of the book's quotes the line is: "close", "current" or "open". NA in every season published so far. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_betting(2004))
#> ── ESPN college football betting lines from the SportsDataverse data repo ──────
#> ℹ Data updated: 2026-12-30 06:39:39 UTC
#> # A tibble: 712 × 12
#>      game_id season  week game_spread over_under home_favorite home_team_spread
#>        <int>  <int> <int>       <dbl>      <dbl> <lgl>                    <dbl>
#>  1 242410259   2004     1         2.5       55.5 TRUE                      -2.5
#>  2 242410193   2004     1         2.5       55.5 TRUE                      -2.5
#>  3 242460254   2004     2         2.5       55.5 TRUE                      -2.5
#>  4 242462199   2004     2         2.5       55.5 TRUE                      -2.5
#>  5 242462050   2004     2         2.5       55.5 TRUE                      -2.5
#>  6 242462711   2004     2         2.5       55.5 TRUE                      -2.5
#>  7 242462628   2004     2         2.5       55.5 TRUE                      -2.5
#>  8 242460009   2004     2         2.5       55.5 TRUE                      -2.5
#>  9 242470167   2004     2         2.5       55.5 TRUE                      -2.5
#> 10 242480201   2004     2         2.5       55.5 TRUE                      -2.5
#> # ℹ 702 more rows
#> # ℹ 5 more variables: game_spread_available <lgl>, over_under_available <lgl>,
#> #   odds_source <chr>, odds_provider <chr>, odds_line_type <chr>
# }
```

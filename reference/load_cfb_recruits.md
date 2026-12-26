# **Load college football recruiting rankings from the SportsDataverse data repo**

Loads player recruiting rankings – one row per recruit-season with
stars, rating, position, and school commitment. Published to the
`cfb_recruits` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_recruits(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2002 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2002)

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
| team_id_247 | character | 247Sports' own team key for the recruit's committed or signed school; not interchangeable with the ESPN/CFBD team id. |
| team | character | Team name. |
| recruit_id | character | 247Sports key of the recruit. |
| player_name | character | Full name of the recruit, including suffixes such as "Jr." when present (e.g., "Chris Durr Jr."). |
| stars | integer | Recruit star rating on the 247Sports scale (2-5). |
| grade | double | 247Sports rating of the recruit, on a scale that tops out at 100; null when unrated. |
| position | character | Position the recruit is listed at. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_recruits(2002))
#> ── college football recruiting rankings from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-26 00:41:29 UTC
#> # A tibble: 2,058 × 9
#>    season team_id team_id_247 team   recruit_id player_name stars grade position
#>     <int> <chr>   <chr>       <chr>  <chr>      <chr>       <int> <dbl> <chr>   
#>  1   2002 265     162         Washi… 51246      Matt Mulle…     2  76.7 ILB     
#>  2   2002 61      172         Georg… 49964      Leonard Po…     4  93.3 TE      
#>  3   2002 265     162         Washi… 51240      Don Jackson    NA  NA   ILB     
#>  4   2002 2390    13          Miami… 26668      Ryan Moore      5  99.9 WR      
#>  5   2002 265     162         Washi… 51230      Robert Fra…     2  76.7 ATH     
#>  6   2002 2390    13          Miami… 18057      Devin Hest…     5  98.8 ATH     
#>  7   2002 127     73          Michi… 50790      Brandon Fi…     2  76.7 K       
#>  8   2002 265     162         Washi… 51265      Jesse Tayl…     4  90   TE      
#>  9   2002 265     162         Washi… 51212      Cody Boyd       3  86.7 TE      
#> 10   2002 265     162         Washi… 51264      Jonathan S…     4  90   APB     
#> # ℹ 2,048 more rows
# }
```

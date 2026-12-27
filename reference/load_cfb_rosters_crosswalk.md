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

|  |  |  |
|----|----|----|
| col_name | types | description |
| espn_team_id | integer | ESPN team id of the roster the player was matched on. |
| fox_team_id | character | Fox Sports team id paired with the ESPN team, stored as text. |
| person_key | character | Normalized player name used for the join: lower case, ASCII only, no punctuation, initials merged (e.g. "josh brown"). |
| espn_athlete_id | integer | ESPN athlete id of the player; null when the player is not on the ESPN roster. |
| fox_athlete_id | character | Fox Sports athlete id of the player, stored as text; null when the player has no Fox roster match. |
| yahoo_athlete_id | character | Yahoo Sports player id, such as "ncaaf.p.336280"; null when the player has no Yahoo roster match. |
| name | character | Player name. |
| espn_jersey | character | Jersey number from the ESPN roster, stored as text. |
| fox_jersey | character | Jersey number from the Fox Sports roster; empty in the published file. |
| espn_position | character | Position abbreviation from the ESPN roster (e.g., 'QB'); null when the player is not on the ESPN roster. |
| fox_position | character | Position abbreviation from the Fox Sports roster (e.g. 'QB', 'OL', 'DB'); null when the player has no Fox roster match or Fox lists no position. |
| yahoo_position | character | Position abbreviation from the Yahoo Sports roster; null when the player has no Yahoo roster match. |
| match_method | character | How the rosters were joined: "name" when the player was matched on name, "unmatched" when only one roster lists him. |
| matched_sources | character | Rosters that list the player, joined with a plus sign, such as "espn+fox+yahoo", "espn+fox" or "yahoo". |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_rosters_crosswalk())
#> ── college football roster id crosswalk from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-27 20:22:29 UTC
#> # A tibble: 47,833 × 14
#>    espn_team_id fox_team_id person_key         espn_athlete_id fox_athlete_id
#>           <int> <chr>       <chr>                        <int> <chr>         
#>  1         2324 345         tre odom                        NA NA            
#>  2         2324 345         koruth wilson                   NA NA            
#>  3         2324 345         darion henry                    NA NA            
#>  4         2324 345         jacobi johnson                  NA NA            
#>  5         2324 345         jeremiah major                  NA NA            
#>  6         2324 345         kaid barrett                    NA NA            
#>  7         2324 345         gerald martin                   NA NA            
#>  8         2324 345         jamariyea hamilton              NA NA            
#>  9         2324 345         jalen hollins                   NA NA            
#> 10         2324 345         aden hooper                     NA NA            
#> # ℹ 47,823 more rows
#> # ℹ 9 more variables: yahoo_athlete_id <chr>, name <chr>, espn_jersey <chr>,
#> #   fox_jersey <chr>, espn_position <chr>, fox_position <chr>,
#> #   yahoo_position <chr>, match_method <chr>, matched_sources <chr>
# }
```

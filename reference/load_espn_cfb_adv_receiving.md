# **Load college football advanced receiving from the SportsDataverse data repo**

Loads season-level advanced receiving stats – one row per qualifying
receiver with target share, EPA per target, and YAC splits. Published to
the `espn_cfb_adv_receiving` release tag on the sportsdataverse-data
repo. The air-yards columns are empty in most seasons before 2025;
loaded without a season that has values, they come back as logical `NA`.

## Usage

``` r
load_espn_cfb_adv_receiving(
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
| pos_team_id | integer | ESPN team id of the team on offense. Present for every season 2004+. |
| pos_team | character | Name of the team the row describes. |
| receiver_player_name | character | Display name of the targeted receiver – the FIRST participant in that role on the play. |
| Rec | integer | Receptions credited to the receiver, the number of completions on plays where this player was the targeted receiver. |
| Tar | integer | Times the player was targeted on a pass attempt, the denominator behind YPT. |
| Yds | double | Passing yards from the advanced box score. |
| Rec_TD | integer | Receiving touchdowns, the count of the player's targeted plays that ended in a passing touchdown. |
| YPT | double | Receiving yards per target, the mean of receiving yardage over every target rather than over receptions only. |
| EPA | double | Total expected points added on the plays where the player was the targeted receiver. |
| EPA_per_Play | double | EPA per play on the passer's plays. |
| WPA | double | Total win probability added on the plays where the player was the targeted receiver, where 1 is a full win. |
| SR | double | Success rate on the passer's plays. |
| Fum | integer | Count of the receiver's targeted pass plays whose text mentions a fumble; it is a play-level flag, not a fumble charged to this player. |
| Fum_Lost | integer | Count of the receiver's targeted plays on which a fumble was lost to the opponent. |
| AirYds | integer | Air yards: distance past the line of scrimmage the ball traveled in the air, summed over the receiver's targets. In practice from 2025. |
| aDOT | double | Average depth of target: mean air yards of the targets whose text gives a spot, which can be fewer than `Tar`. In practice from 2025. |
| CompAirYds | integer | Air yards on completed passes only. In practice from 2025. |
| YAC | integer | Yards after the catch. In practice from 2025. |
| AirYdsPct | double | Rate published alongside `AirYds`. Despite the name it is not a 0-100 percentage and not `AirYds` over `Yds`. In practice from 2025. |
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |
| week | integer | Game week of the season. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_adv_receiving(2004))
#> ── college football advanced receiving from the SportsDataverse data repo ──────
#> ℹ Data updated: 2027-01-01 16:37:05 UTC
#> # A tibble: 7,293 × 22
#>    pos_team_id pos_team      receiver_player_name   Rec   Tar   Yds Rec_TD   YPT
#>          <int> <chr>         <chr>                <int> <int> <dbl>  <int> <dbl>
#>  1         259 Virginia Tec… NA                       0    15     0      0   0  
#>  2          30 USC Trojans   NA                       0    10     0      0   0  
#>  3          30 USC Trojans   Reggie Bush              5     5   127      3  25.4
#>  4          30 USC Trojans   Steve Smith              4     4    68      0  17  
#>  5         259 Virginia Tec… Jeff King                4     4    65      0  16.2
#>  6          30 USC Trojans   David Kirtman            3     3    32      0  10.7
#>  7         259 Virginia Tec… Richard Johnson          3     3    27      0   9  
#>  8          30 USC Trojans   Alex Holmes              2     2    11      0   5.5
#>  9          30 USC Trojans   Chris McFoy              2     2    11      0   5.5
#> 10          30 USC Trojans   Dwayne Jarrett           2     2    10      0   5  
#> # ℹ 7,283 more rows
#> # ℹ 14 more variables: EPA <dbl>, EPA_per_Play <dbl>, WPA <dbl>, SR <dbl>,
#> #   Fum <int>, Fum_Lost <int>, AirYds <lgl>, aDOT <lgl>, CompAirYds <lgl>,
#> #   YAC <lgl>, AirYdsPct <lgl>, game_id <int>, season <int>, week <int>
# }
```

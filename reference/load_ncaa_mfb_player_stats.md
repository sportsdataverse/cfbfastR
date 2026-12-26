# **Load NCAA men's football player stats (stats.ncaa.org) from the SportsDataverse data repo**

Loads season-level NCAA men's football player box statistics parsed from
stats.ncaa.org; one row per player-game-category. Published to the
`ncaa_mfb_player_stats` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_ncaa_mfb_player_stats(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2013 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2013)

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
| contest_id | character | stats.ncaa.org contest id of the game, stored as text (e.g. "5336664"). |
| team_id | character | stats.ncaa.org team id, which changes every season; not the ESPN team id. |
| number | character | Jersey number. |
| name | character | Player name; "TEAM" and team-name rows hold team totals. |
| position | character | Position of the player as listed in the box score. |
| rush_attempts | character | Rushing attempts. |
| rush_yds_gained | character | Rushing yards gained, before yards lost are taken off. |
| rush_yds_lost | character | Rushing yards lost. |
| yds_rush | character | Net rushing yards (rush_yds_gained minus rush_yds_lost). |
| rush_tds | character | Rushing touchdowns. |
| rush_long | character | Longest single rush of the game. |
| category | character | stats.ncaa.org box-score section of the row, such as passing, rushing, receiving, defense, kicking or other. Columns of other sections are null. |
| espn_game_id | character | ESPN game id matched to the NCAA contest; null when no match was found. |
| pass_attempts | character | Pass attempts. |
| completions | character | Pass completions. |
| pass_yards | character | Passing yards. |
| interceptions | character | Interceptions thrown. |
| pass_tds | character | Passing touchdowns. |
| pass_eff | character | Passer efficiency rating for the game (NCAA formula). |
| yds_per_completion | character | Passing yards divided by completions. |
| pct | character | Completion percentage as a fraction (0.500 = 50%). |
| long_pass | character | Longest completed pass of the game. |
| rec | character | Receptions. |
| receiving_yards | character | Receiving yards. |
| yards_per_reception | character | Receiving yards divided by receptions. |
| rec_td | character | Receiving touchdowns. |
| long_rec | character | Longest reception of the game. |
| yds | character | Total offense yards, rushing and passing together (can be negative). |
| plays | character | Total offense plays. |
| pbu | character | Passes broken up. |
| int | character | Interceptions made on defense. |
| intyds | character | Interception return yards (can be negative). |
| int_ret_tds | character | Touchdowns scored on interception returns. |
| pdef | character | Passes defended. |
| ko_ret | character | Kickoff returns. |
| ko_ret_yds | character | Kickoff return yards. |
| kick_ret_tds | character | Touchdowns scored on kick returns. |
| long_kor | character | Longest kickoff return, in yards. |
| sacks | character | Sacks, with a shared sack counted as 0.5. |
| solo_tack | character | Solo (unassisted) tackles. |
| asst_tack | character | Assisted tackles. |
| tackles | character | Tackles, solo and assisted together. |
| fgm | character | Field goals made. |
| fga | character | Field goals attempted. |
| fg_blocks_allowed | character | Field goal attempts that were blocked. |
| punt_ret | character | Punt returns fielded by the player. |
| punt_ret_yds | character | Punt return yards (can be negative). |
| punt_ret_tds | character | Touchdowns scored on punt returns. |
| long_pr | character | Longest punt return, in yards. |
| season | integer | Season, as the year it starts in. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_ncaa_mfb_player_stats(2013))
#> ── NCAA men's football player stats (stats.ncaa.org) from the SportsDataverse da
#> ℹ Data updated: 2026-12-26 20:07:15 UTC
#> # A tibble: 53,937 × 10
#>    contest_id team_id team  player_id number name           position category
#>    <chr>      <chr>   <chr> <chr>     <chr>  <chr>          <chr>    <chr>   
#>  1 688871     62681   Akron 4260440   7      Jawon Chisholm RB       other   
#>  2 688871     62681   Akron 4243819   11     Zach D'Orazio  YWR      other   
#>  3 688871     62681   Akron 4275370   15     Nick Hirschman QB       other   
#>  4 688871     62681   Akron 4324812   34     Conor Hundley  RB       other   
#>  5 688871     62681   Akron 4335708   25     Denzel Jones   RB       other   
#>  6 688871     62681   Akron 4243826   16     Kyle Pohl      QB       other   
#>  7 688871     62681   Akron NA        NA     Akron          NA       other   
#>  8 688871     62700   UCF   4217808   5      Blake Bortles  QB       other   
#>  9 688871     62700   UCF   4227683   3      Tyler Gabbert  QB       other   
#> 10 688871     62700   UCF   4253556   6      Rannell Hall   WR       other   
#> # ℹ 53,927 more rows
#> # ℹ 2 more variables: espn_game_id <chr>, season <int>
# }
```

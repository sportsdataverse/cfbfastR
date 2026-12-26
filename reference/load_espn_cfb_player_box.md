# **Load ESPN college football player box scores from the SportsDataverse data repo**

Loads season-level player box scores – one row per player-game- category
with the stat lines ESPN publishes per game. Published to the
`espn_cfb_player_box` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_player_box(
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
| stat_1 | character | First value of ESPN's raw athlete stats array, written only when the category's key list does not line up with the stats list; on those rows the named per-category columns are all null. |
| stat_2 | character | Second value of ESPN's raw athlete stats array, written only on rows where the category keys did not line up and the named columns could not be filled. |
| stat_3 | character | Third value of ESPN's raw athlete stats array, written only on rows where the category keys did not line up and the named columns could not be filled. |
| stat_4 | character | Fourth value of ESPN's raw athlete stats array, written only on rows where the category keys did not line up and the named columns could not be filled. |
| stat_5 | character | Fifth value of ESPN's raw athlete stats array, written only on rows where the category keys did not line up and the named columns could not be filled. |
| category | character | ESPN box-score category of the row, such as passing, rushing, receiving, defensive or fumbles. Columns of other categories are null. |
| athlete_id | integer | ESPN athlete id. |
| athlete_name | character | Full name of the player. |
| jersey | character | Jersey number. |
| team_id | integer | ESPN team id. |
| rushingAttempts | character | Rushing attempts. |
| rushingYards | character | Net rushing yards gained. |
| yardsPerRushAttempt | character | Yards gained per rushing attempt. |
| rushingTouchdowns | character | Rushing touchdowns. |
| longRushing | character | Longest rush of the game, in yards. |
| receptions | character | Passes caught by the player in the game; null outside the `receiving` category. |
| receivingYards | character | Receiving yards gained. |
| yardsPerReception | character | Yards gained per reception. |
| receivingTouchdowns | character | Receiving touchdowns. |
| longReception | character | Longest reception of the game, in yards. |
| fumbles | character | Number of times the player fumbled in the game. |
| fumblesLost | character | Number of the player's fumbles lost to the opponent. |
| fumblesRecovered | character | Number of fumbles the player recovered. |
| kickReturns | character | Number of kickoff returns by the player. |
| kickReturnYards | character | Total kickoff-return yards by the player. |
| yardsPerKickReturn | character | Average yards per kickoff return for the player. |
| longKickReturn | character | Player's longest kickoff return of the game, in yards. |
| kickReturnTouchdowns | character | Kickoff returns the player took for touchdowns. |
| puntReturns | character | Punt returns attempted. |
| puntReturnYards | character | Yards gained on punt returns. |
| yardsPerPuntReturn | character | Yards gained per punt return. |
| longPuntReturn | character | Longest punt return of the game, in yards. |
| puntReturnTouchdowns | character | Touchdowns scored on punt returns. |
| fieldGoalsMade/fieldGoalAttempts | character | Field goals made and attempted, as ESPN's combined string. |
| fieldGoalPct | character | Field-goal percentage. |
| longFieldGoalMade | character | Longest field goal made, in yards. |
| extraPointsMade/extraPointAttempts | character | Extra points made and attempted, as ESPN's combined string. |
| totalKickingPoints | character | Total points scored by kicking. |
| punts | character | Punts attempted. |
| puntYards | character | Total punt yards. |
| grossAvgPuntYards | character | Gross average yards per punt, before return yardage. |
| touchbacks | character | Punts or kickoffs that resulted in a touchback. |
| puntsInside20 | character | Punts downed inside the opponent 20-yard line. |
| longPunt | character | Longest punt of the game, in yards. |
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |
| interceptions | character | Interceptions thrown on `passing` rows, and interceptions made on `interceptions` rows. |
| interceptionYards | character | Yards returned on interceptions. |
| interceptionTouchdowns | character | Touchdowns scored on interception returns. |
| totalTackles | character | Player's total tackles, solo plus assisted. |
| soloTackles | character | Player's solo (unassisted) tackles. |
| sacks | character | Sacks credited to the player. |
| tacklesForLoss | character | Player's tackles made behind the line of scrimmage. |
| passesDefended | character | Passes the player broke up or defended. |
| hurries | character | Quarterback hurries credited to the player. |
| defensiveTouchdowns | character | Touchdowns the player scored on defense. |
| completions/passingAttempts | character | Completions and pass attempts, as ESPN's combined string. |
| passingYards | character | Net passing yards gained. |
| yardsPerPassAttempt | character | Yards gained per pass attempt. |
| passingTouchdowns | character | Passing touchdowns. |
| adjQBR | character | Adjusted Total QBR for the quarterback. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_player_box(2004))
#> ── ESPN college football player box scores from the SportsDataverse data repo ──
#> ℹ Data updated: 2026-12-26 00:42:27 UTC
#> # A tibble: 23,981 × 41
#>    completions/passingAttem…¹ passingYards yardsPerPassAttempt passingTouchdowns
#>    <chr>                      <chr>        <chr>               <chr>            
#>  1 19/29                      272          9.4                 3                
#>  2 NA                         NA           NA                  NA               
#>  3 NA                         NA           NA                  NA               
#>  4 NA                         NA           NA                  NA               
#>  5 NA                         NA           NA                  NA               
#>  6 NA                         NA           NA                  NA               
#>  7 NA                         NA           NA                  NA               
#>  8 NA                         NA           NA                  NA               
#>  9 NA                         NA           NA                  NA               
#> 10 NA                         NA           NA                  NA               
#> # ℹ 23,971 more rows
#> # ℹ abbreviated name: ¹​`completions/passingAttempts`
#> # ℹ 37 more variables: interceptions <chr>, adjQBR <chr>, category <chr>,
#> #   athlete_id <int>, athlete_name <chr>, jersey <lgl>, team_id <int>,
#> #   rushingAttempts <chr>, rushingYards <chr>, yardsPerRushAttempt <chr>,
#> #   rushingTouchdowns <chr>, longRushing <chr>, receptions <chr>,
#> #   receivingYards <chr>, yardsPerReception <chr>, receivingTouchdowns <chr>, …
# }
```

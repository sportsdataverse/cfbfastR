# **Load college football model-enriched play-by-play from the SportsDataverse data repo**

Loads season-level model-enriched play-by-play – the modeling-grade pbp
frame with the engineered features the cfbfastR EP/WP model suite trains
on. Published to the `espn_cfb_model_pbp` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_model_pbp(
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
  Early in a new season, until its first file is published, a default
  load warns and returns no rows for it. Pass `seasons = TRUE` for every
  published season. (Min: 2004)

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
| id | character | ESPN play id. |
| sequenceNumber | integer | ESPN's sequence number for the play, a large integer used to order plays within a game. |
| game_play_number | integer | Sequential play number within the game (excludes timeouts/end markers). |
| drive.id | character | ESPN's drive identifier, formed as the game id followed by the drive's sequence number within that game. |
| season | integer | Season (4-digit year). |
| week | integer | Game week of the season. |
| period | integer | Period (quarter) number. |
| pos_team | integer | ESPN team id of the team in possession at the start of the play. |
| def_pos_team | integer | ESPN team id of the team on defense at the start of the play. |
| start.pos_team.name | character | School name of the team with possession at the snap, taken from ESPN's team location field so it carries no mascot. |
| homeTeamId | integer | ESPN team id of the home team, read off the game header and stamped on every play. |
| awayTeamId | integer | ESPN team id of the away team, read off the game header and stamped on every play. |
| homeTeamName | character | Home team's school name from ESPN's team location field, without the mascot. |
| awayTeamName | character | Away team's school name from ESPN's team location field, without the mascot. |
| type.text | character | ESPN's play-type label, for example Rush, Pass Reception, Sack, Punt, Penalty, or Timeout. |
| text | character | Full play description. |
| start.down | integer | Down at the snap as ESPN reports it; 0 marks the small share of rows ESPN leaves without a down, overwhelmingly timeouts and penalty administrations. |
| start.distance | integer | Yards the offense needs for a first down at the snap, carried through from ESPN without correction. |
| start.yardsToEndzone | integer | Distance in yards from the offense's spot at the snap to the opponent's end zone, ranging 0 to 100. |
| pos_score_diff_start | integer | Score differential for the possession team at the start of the play. |
| start.TimeSecsRem | integer | Seconds remaining in the half from ESPN's clock stamp for this play – the end-of-play time in 2005 and 2007+, the snap time in 2004 and most of 2006; tops out at 1800. |
| start.is_home | logical | True when the team holding possession at the snap is the home team. |
| passing_down | logical | True on second and eight or longer, third and five or longer, or fourth and five or longer, the standard obvious-passing-situation flag. |
| pass | logical | TRUE for a passing play (includes sacks). |
| rush | logical | TRUE for a rushing play. |
| completion | logical | TRUE for a completed pass. |
| scoring_play | logical | TRUE if the play resulted in a score. |
| statYardage | integer | Yards gained on the play as ESPN reports it, negative on plays that lost yardage. |
| passer_player_name | character | Display name of the passer – the FIRST participant in that role on the play. |
| passer_player_id | integer | ESPN athlete id of the passer (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
| rusher_player_name | character | Display name of the ball carrier on a rush (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
| rusher_player_id | integer | ESPN athlete id of the ball carrier on a rush (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
| receiver_player_name | character | Display name of the targeted receiver (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
| receiver_player_id | integer | ESPN athlete id of the targeted receiver (the first participant in that role). From ESPN's participants from 2014; earlier, the name is read from the play text and the id matched on the game roster (NA when unmatched). |
| ep_before | double | Expected points before the play. |
| ep_after | double | Expected points after the play. |
| epa | double | Expected points added on the play (`ep_after` minus `ep_before`). |
| wp_before | double | Win probability for the possession team before the play (0-1). |
| wp_after | double | Win probability for the possession team after the play (0-1). |
| wpa | double | Win probability added on the play. |
| completion_prob | double | Modeled probability the pass is completed. |
| cpoe | double | Completion percentage over expected on the pass, the completion result (1 or 0) minus the modeled completion probability, as a fraction where higher is better. |
| model_pbp_version | character | Version of the model-scored play-by-play build. |
| cp_model_version | character | Version of the completion-probability model that scored the play. |
| ep_model_version | character | Version of the expected-points model that scored the play. |
| wp_model_version | character | Version of the win-probability model that scored the play. |
| scored_date | character | Date on which the play was scored by the models. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_model_pbp(2004))
#> ── college football model-enriched play-by-play from the SportsDataverse data re
#> ℹ Data updated: 2026-12-31 17:36:27 UTC
#> # A tibble: 87,214 × 48
#>      game_id id     sequenceNumber game_play_number drive.id season  week period
#>        <int> <chr>           <int>            <int> <chr>     <int> <int>  <int>
#>  1 242410259 24241…              1                1 2424102…   2004     1      1
#>  2 242410259 24241…              2                2 2424102…   2004     1      1
#>  3 242410259 24241…              3                3 2424102…   2004     1      1
#>  4 242410259 24241…              4                4 2424102…   2004     1      1
#>  5 242410259 24241…              5                5 2424102…   2004     1      1
#>  6 242410259 24241…              6                6 2424102…   2004     1      1
#>  7 242410259 24241…              7                7 2424102…   2004     1      1
#>  8 242410259 24241…              8                8 2424102…   2004     1      1
#>  9 242410259 24241…              9                9 2424102…   2004     1      1
#> 10 242410259 24241…              1               10 2424102…   2004     1      1
#> # ℹ 87,204 more rows
#> # ℹ 40 more variables: pos_team <int>, def_pos_team <int>,
#> #   start.pos_team.name <chr>, homeTeamId <int>, awayTeamId <int>,
#> #   homeTeamName <chr>, awayTeamName <chr>, type.text <chr>, text <chr>,
#> #   start.down <int>, start.distance <int>, start.yardsToEndzone <int>,
#> #   pos_score_diff_start <int>, start.TimeSecsRem <int>, start.is_home <lgl>,
#> #   passing_down <lgl>, pass <lgl>, rush <lgl>, completion <lgl>, …
# }
```

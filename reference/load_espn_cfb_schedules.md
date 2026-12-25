# **Load ESPN college football schedules from the SportsDataverse data repo**

Loads season-level college football schedules built from the ESPN events
API by the cfbfastR-cfb-data pipeline. One row per game with
date/venue/broadcast metadata, team ids and names, scores, and status
fields. Published to the `espn_cfb_schedules` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_schedules(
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
| game_id | integer | ESPN game id; one row per game. |
| season | integer | Season year of the game. Bowl and playoff games played in January belong to the season that began the year before. |
| week | integer | Week number within the season type; it restarts at 1 in the postseason, so pair it with `season_type`. |
| season_type | integer | Season type as a number: 2 = regular season, 3 = postseason. ESPN labels some early FCS playoff rounds as regular season. |
| game_date | character | Kickoff date and time (ISO 8601, UTC). |
| neutral_site | logical | TRUE when the game was played at a neutral site. One team is still listed as home. |
| conference_competition | logical | ESPN's own flag for whether the game is a conference game; it can differ from `conference_game` on a few games a season. |
| home_id | integer | ESPN team id of the home team; join on this rather than on the name. |
| away_id | integer | ESPN team id of the away team; join on this rather than on the name. |
| home_team | character | Full name of the home team as ESPN spells it, such as "Indiana Hoosiers". |
| away_team | character | Full name of the away team as ESPN spells it. |
| home_abbreviation | character | ESPN abbreviation of the home team, such as "OSU". Not unique across college football. |
| away_abbreviation | character | ESPN abbreviation of the away team. Not unique across college football. |
| home_score | character | Final score of the home team. |
| away_score | character | Final score of the away team. |
| home_winner | logical | TRUE when the home team won; null when the game was not completed. |
| away_winner | logical | TRUE when the away team won; null when the game was not completed. |
| venue | character | Name of the stadium as ESPN spelled it that season; join on `venue_id`, since names change. |
| attendance | character | Announced attendance; null when none was reported. |
| status | character | ESPN game status, such as "STATUS_FINAL", "STATUS_SCHEDULED", "STATUS_POSTPONED" or "STATUS_CANCELED". |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_schedules(2004))
#> ── ESPN college football schedules from the SportsDataverse data repo ──────────
#> ℹ Data updated: 2026-12-25 09:39:41 UTC
#> # A tibble: 712 × 20
#>      game_id season  week season_type game_date         neutral_site
#>        <int>  <int> <int>       <int> <chr>             <lgl>       
#>  1 242410259   2004     1           2 2004-08-28T23:40Z FALSE       
#>  2 242410193   2004     1           2 2004-08-28T23:00Z FALSE       
#>  3 242460254   2004     2           2 2004-09-02T23:30Z FALSE       
#>  4 242462199   2004     2           2 2004-09-02T23:00Z FALSE       
#>  5 242462050   2004     2           2 2004-09-03T00:00Z FALSE       
#>  6 242462711   2004     2           2 2004-09-03T00:00Z FALSE       
#>  7 242462628   2004     2           2 2004-09-03T01:30Z FALSE       
#>  8 242460009   2004     2           2 2004-09-03T02:00Z FALSE       
#>  9 242470167   2004     2           2 2004-09-04T00:00Z FALSE       
#> 10 242480201   2004     2           2 2004-09-04T16:00Z FALSE       
#> # ℹ 702 more rows
#> # ℹ 14 more variables: conference_competition <lgl>, home_id <int>,
#> #   away_id <int>, home_team <chr>, away_team <chr>, home_abbreviation <chr>,
#> #   away_abbreviation <chr>, home_score <int>, away_score <int>,
#> #   home_winner <lgl>, away_winner <lgl>, venue <chr>, attendance <int>,
#> #   status <chr>
# }
```

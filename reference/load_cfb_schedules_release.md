# **Load college football schedules from the SportsDataverse data repo**

Loads one row per game from the published schedule files: teams, ids,
conferences, scores, venue, kickoff, playoff round and ranks, with no
API key. The files hold only games with an FBS team in 2001 and 2002,
add FCS games from 2003 and Division II and III games from 2020, so
filter on `fbs_game` or `fbs_participant` for FBS schedules.

[`load_cfb_schedules()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedules.md)
is a different function: it calls the CollegeFootballData API (it needs
a `CFBD_API_KEY`) and returns the columns of
[`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.md).
[`load_espn_cfb_schedules()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_schedules.md)
has ESPN's own schedule columns, broadcasts included, from 2004.
Published to the `cfb_schedules` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_schedules_release(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2001 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2001)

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
| season | integer | Season the game belongs to; bowl and playoff games played in January carry the prior calendar year. |
| week | integer | ESPN week number within the season type; it restarts at 1 for the postseason, so pair it with season_type. |
| season_type | character | "regular", "postseason", "offseason" (all-star games), and 2020's "spring_regular" / "spring_postseason". ESPN labels many FCS, Division II and Division III playoff rounds "regular"; notes names the round. |
| season_type_id | integer | ESPN's number for season_type: 2 regular, 3 postseason, 4 offseason, 5 spring regular, 6 spring postseason. |
| start_date | character | Scheduled kickoff, ISO 8601 text in UTC (not local time). |
| start_time_tbd | logical | TRUE while ESPN has announced the date but not the kickoff time; the time in start_date is then a placeholder. |
| completed | logical | TRUE once the game is final. FALSE covers future, postponed and canceled games; status tells them apart. |
| neutral_site | logical | TRUE when neither team was hosting; the home and away labels are still filled. |
| conference_game | logical | TRUE when the two teams share a conference that season, from their conference membership. |
| conference_competition | logical | ESPN's own conference flag on the game record; it differs from conference_game on some games. NA for games ESPN's native feed does not carry. |
| attendance | integer | Announced attendance; NA when no figure was announced (unknown, not zero). |
| venue_id | integer | ESPN venue id; stable when a stadium is renamed. |
| venue | character | Venue name as ESPN spells it that season. |
| status | character | ESPN game status, such as "STATUS_FINAL", "STATUS_POSTPONED" or "STATUS_CANCELED"; NA for games ESPN's native feed does not carry. |
| home_id | integer | ESPN team id of the home team. |
| home_team | character | School name of the home team as ESPN spells it; join on home_id instead. |
| home_abbreviation | character | ESPN abbreviation of the home team; not unique across college football. NA for games ESPN's native feed does not carry. |
| home_division | character | Classification of the home team: "fbs", "fcs", "ii" or "iii"; NA when ESPN publishes none. |
| home_conference | character | Conference of the home team that season. |
| home_points | integer | Final points of the home team; NA until the game is played. |
| home_winner | logical | TRUE when the home team won: ESPN's winner flag, else from the final score. NA when the game is not completed or has no score. |
| away_id | integer | ESPN team id of the away team. |
| away_team | character | School name of the away team as ESPN spells it; join on away_id instead. |
| away_abbreviation | character | ESPN abbreviation of the away team; same notes as home_abbreviation. |
| away_division | character | Classification of the away team; same values as home_division. |
| away_conference | character | Conference of the away team that season. |
| away_points | integer | Final points of the away team; NA until the game is played. |
| away_winner | logical | TRUE when the away team won; same rules as home_winner. |
| fbs_game | logical | TRUE when both teams are FBS; FALSE, never NA, when a division is unknown. |
| fbs_participant | logical | TRUE when at least one team is FBS; FALSE, never NA, when a division is unknown. |
| highlights | character | ESPN highlights link; empty or NA in every season published so far. |
| notes | character | ESPN's note on the game, usually the bowl, event or playoff round name. |
| playoff_competition | character | Playoff the game belongs to ("cfp"); NA for every other game. |
| playoff_format | character | Playoff format in effect, such as "four_team" or "twelve_team_2025". |
| playoff_round | character | Playoff round: "first_round", "quarterfinal", "semifinal" or "championship". |
| playoff_round_name | character | Playoff round as ESPN displays it, such as "Semifinal". |
| playoff_bracket_slot | character | Bracket slot of the game, such as "FR4", "QF1", "SF1" or "CH". |
| playoff_home_seed | integer | Playoff seed of the home team; NA outside the playoff. |
| playoff_away_seed | integer | Playoff seed of the away team; NA outside the playoff. |
| playoff_bowl_name | character | Bowl that hosts the playoff game, such as "Rose Bowl". |
| home_rank | integer | ESPN's displayed Top 25 rank of the home team at kickoff (as of the last capture for an unplayed game): the AP poll until that season's CFP ranking (BCS standings through 2013) is out. NA when unranked, before 2004, and in games with no FBS team. |
| away_rank | integer | Top 25 rank of the away team; same rules as home_rank. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_schedules_release(2024))
#> ── College football schedules from the SportsDataverse data repo ───────────────
#> ℹ Data updated: 2027-01-01 02:51:05 UTC
#> # A tibble: 3,801 × 43
#>      game_id season  week season_type season_type_id start_date   start_time_tbd
#>        <int>  <int> <int> <chr>                <int> <chr>        <lgl>         
#>  1 401628319   2024     1 regular                  2 2024-08-31T… FALSE         
#>  2 401628320   2024     1 regular                  2 2024-08-29T… FALSE         
#>  3 401628321   2024     1 regular                  2 2024-08-31T… FALSE         
#>  4 401628322   2024     1 regular                  2 2024-08-31T… FALSE         
#>  5 401628323   2024     1 regular                  2 2024-08-31T… FALSE         
#>  6 401628324   2024     1 regular                  2 2024-08-31T… FALSE         
#>  7 401628325   2024     1 regular                  2 2024-08-31T… FALSE         
#>  8 401628326   2024     1 regular                  2 2024-08-31T… FALSE         
#>  9 401628327   2024     1 regular                  2 2024-08-30T… FALSE         
#> 10 401628328   2024     1 regular                  2 2024-08-30T… FALSE         
#> # ℹ 3,791 more rows
#> # ℹ 36 more variables: completed <lgl>, neutral_site <lgl>,
#> #   conference_game <lgl>, conference_competition <lgl>, attendance <int>,
#> #   venue_id <int>, venue <chr>, status <chr>, home_id <int>, home_team <chr>,
#> #   home_abbreviation <chr>, home_division <chr>, home_conference <chr>,
#> #   home_points <int>, home_winner <lgl>, away_id <int>, away_team <chr>,
#> #   away_abbreviation <chr>, away_division <chr>, away_conference <chr>, …
# }
```

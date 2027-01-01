# **Load college football matchup lines from the SportsDataverse data repo**

Loads one wide row (268 columns) per game between two FBS teams: both
teams' form before the game and over last season, coaches, talent,
returning production, pace, Elo, betting lines, weather and venue. Bowl
games are left out; College Football Playoff games are kept.

Some parts start later than the table: totals and spreads in 2013,
opening lines in 2021, talent and returning production in 2015.
`home_points`, `away_points` and `home_mov` are the result, and the
quarterback columns name each season's actual main quarterback, which is
known only afterwards (`NA` for every 2026 game), so leave them out of a
pregame model. Published to the `cfb_matchup_line` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_cfb_matchup_line(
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

The table lists the columns that appear once. The rest are the *team
block* (43 columns, twice) and the *form block* (17 measures, eight
times, and 2 more, four times) described above.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | ESPN game id; the row's key. |
| season | integer | Season of the game, the calendar year it started in. |
| week | integer | Week of the game as CollegeFootballData numbers it. |
| season_type | character | "regular" or "postseason". |
| start_date | Date | Day of the game. |
| venue_id | integer | ESPN venue id where the game was played. |
| neutral_site | logical | Whether the game was at a neutral site. |
| conference_game | logical | Whether it was a conference game. |
| notes | character | Name or note of the game, such as a bowl or kickoff game; NA for most. |
| home_team_id | integer | ESPN id of the home team. |
| home_team | character | School name of the home team. |
| away_team_id | integer | ESPN id of the away team. |
| away_team | character | School name of the away team. |
| home_conference | character | Conference of the home team that season. |
| away_conference | character | Conference of the away team that season. |
| home_division | character | Subdivision of the home team ("fbs"). |
| away_division | character | Subdivision of the away team ("fbs"). |
| home_pregame_elo | double | CollegeFootballData Elo rating of the home team before the game. |
| away_pregame_elo | double | CollegeFootballData Elo rating of the away team before the game. |
| home_points | integer | Final score of the home team; NA until the game is played. |
| away_points | integer | Final score of the away team; NA until the game is played. |
| home_mov | integer | Margin for the home team: home_points minus away_points; NA until the game is played. |
| spread_open | double | Opening point spread, home team's side (negative = home team favored): mean over the sportsbooks CollegeFootballData lists. |
| spread | double | Latest point spread, home team's side (negative = home team favored): mean over the sportsbooks CollegeFootballData lists. |
| over_under | double | Latest total points line: mean over the sportsbooks CollegeFootballData lists. |
| over_under_open | double | Opening total points line: mean over the sportsbooks CollegeFootballData lists. |
| temperature | double | Temperature at the game, in degrees Fahrenheit. |
| dew_point | double | Dew point at the game, in degrees Fahrenheit. |
| humidity | double | Relative humidity, 0 to 100. |
| precipitation | double | Precipitation, in inches. |
| snowfall | integer | Snowfall, in inches. |
| wind_direction | integer | Direction the wind came from, in degrees. |
| wind_speed | double | Wind speed, in miles per hour. |
| pressure | double | Air pressure, in millibars. The source writes 0 where it has none, so read 0 as missing. |
| weather_condition_code | integer | Weather condition code of the source. |
| weather_condition | character | Weather condition in words ("Clear", "Fog"). |
| prev_season | integer | The season before: season minus 1. |
| game_type | character | "regular", or "playoff" for a College Football Playoff game. |

## The team block

43 columns describe a team and are repeated for each side with the
prefix `home_` or `away_`, as in `home_talent` and `away_talent`. Team
details (`mascot` to `dome`) are the current ones for each school, not
those of the season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| join_name | character | Name of the team as the joins between sources use it. |
| team_talent_weighted | double | Recruiting talent of the team's roster: a sum of player ratings that counts the best players most. A roster still being filled sums low. |
| talent | double | CollegeFootballData talent composite of the team for the season; 0 for the service academies, which it does not rate. |
| off_rtprod | double | Share of the team's offensive production that returned from last season, 0 to 1. |
| def_rtprod | double | Share of the team's defensive production that returned from last season, 0 to 1. |
| ovr_rtprod | double | Share of the team's production that returned from last season, both sides of the ball, 0 to 1. |
| head_coach | character | Head coach of the team at the start of the season. |
| hc_tenure | integer | Seasons that coach had led the team before this one; 0 in the first. |
| oc_cont | integer | 1 when the team's offensive coordinator was the same as last season, else 0. |
| dc_cont | integer | 1 when the team's defensive coordinator was the same as last season, else 0. |
| athlete_id | integer | ESPN athlete id of the team's main quarterback over the season. Known only after the season, so leave it out of a pregame model. |
| qb_name | character | Name of the team's main quarterback over the season. Known only after the season, so leave it out of a pregame model. |
| returning_qb | integer | 1 when the team's main quarterback also started for it last season (the opener, or the most games), else 0; NA for all of 2026. Known only after the season, so leave it out of a pregame model. |
| qb_starter_years | integer | Earlier seasons in which the team's main quarterback was a starter. Known only after the season, so leave it out of a pregame model. |
| qb_games | integer | College games in which the team's main quarterback had thrown a pass before the season began. Known only after the season, so leave it out of a pregame model. |
| mascot | character | Mascot of the team. |
| abbreviation | character | Abbreviation of the team. |
| alt_name1 | character | First alternate name of the team. |
| alt_name2 | character | Second alternate name of the team. |
| alt_name3 | character | Third alternate name of the team. |
| classification | character | Classification of the team ("fbs"). |
| color | character | Primary color of the team, as a hex code. |
| alt_color | character | Secondary color of the team, as a hex code. |
| logo | character | Address of the team's logo. |
| logo_2 | character | Address of the team's logo for dark backgrounds. |
| twitter | character | Twitter handle of the team. |
| venue_id | integer | ESPN id of the team's home venue. |
| venue_name | character | Name of the team's home venue. |
| city | character | City of the team's home venue. |
| state | character | State of the team's home venue. |
| zip | character | ZIP code of the team's home venue. |
| country_code | character | Country code of the team's home venue. |
| timezone | character | Time zone of the team's home venue. |
| latitude | double | Latitude of the team's home venue. |
| longitude | double | Longitude of the team's home venue. |
| elevation | double | Elevation of the team's home venue, in meters. |
| capacity | integer | Capacity of the team's home venue. |
| year_constructed | integer | Year the team's home venue was built. |
| grass | logical | Whether the team's home venue has natural grass. |
| dome | logical | Whether the team's home venue has a dome. |
| opp_elo_roll_avg | double | Mean of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |
| opp_elo_roll_median | double | Median of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |
| opp_elo_roll_sum | double | Sum of the pregame Elo ratings of the FBS opponents the team had faced before the game; last season's final figure in week 1. |

## The form block

19 measures describe how a team had played, each named side, then unit,
then measure: `home_off_`, `home_def_`, `away_off_` or `away_def_`, as
in `home_off_epa`. The `_off_` columns are the team's own offense; the
`_def_` columns are what its opponents did against it. They cover the
team's earlier games of the season, and last season's figure in its
opener.

The first 17 are repeated with `prev_` in front for the whole of last
season, as in `prev_home_off_epa`; the two `sec_per_play` columns are
not. 2004 has no `prev_` values, so a 2004 opener has no form.

|  |  |  |
|----|----|----|
| col_name | types | description |
| plays_per_game | double | Median rush and pass plays per game. |
| 3d_per_game | double | Median third-down plays per game. |
| epa | double | Mean EPA per rush or pass, from the EPA model of [`load_espn_cfb_adv_team_gamelog()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_adv_team_gamelog.md) (one model for every season). |
| pass_epa | double | Mean EPA per pass, from the same model. |
| rush_epa | double | Mean EPA per rush, from the same model. |
| rroe | double | Rush rate over expected: the mean of rush (1 or 0) minus the modeled chance of a rush in that situation. |
| 1st_down_rush_rate | double | Share of first-down plays that were rushes. |
| scoring_opp_rate_oe | double | Scoring-opportunity rate over expected: the mean over drives started more than 40 yards out of reaching a first down inside the 40 (or scoring a touchdown) minus the modeled chance of it. |
| pts_per_scoring_opp | double | Mean points on the drives that became a scoring opportunity. |
| starting_fp | double | Mean yards to the end zone at the start of drives that followed a punt; lower is better field position for the offense. |
| wepa | double | Mean weighted EPA per play: play-by-play EPA scaled by 120 fitted situational weights. Its 2026 values come from a newer expected-points model and run higher than earlier seasons. |
| success_rate | double | Share of plays that were successful, 0 to 1. |
| early_success_rate | double | Success rate on first and second down, 0 to 1. |
| late_success_rate | double | Success rate on third down, 0 to 1. |
| pass_success_rate | double | Success rate on passes, 0 to 1. |
| rush_success_rate | double | Success rate on rushes, 0 to 1. |
| 3rd_down_pct | double | Share of first-, second- and third-down plays that were third downs; how often third down came up, not a conversion rate. |
| sec_per_play_mean | double | Mean game-clock seconds between consecutive rush or pass plays of a drive. |
| sec_per_play_median | double | Median game-clock seconds between consecutive rush or pass plays of a drive. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_matchup_line(2024))
#> ── College football matchup lines from the SportsDataverse data repo ───────────
#> ℹ Data updated: 2027-01-01 02:50:38 UTC
#> # A tibble: 764 × 268
#>      game_id season  week season_type start_date venue_id neutral_site
#>        <int>  <int> <int> <chr>       <date>        <int> <lgl>       
#>  1 401628319   2024     1 regular     2024-08-31     3657 FALSE       
#>  2 401628322   2024     1 regular     2024-08-31     3634 FALSE       
#>  3 401628323   2024     1 regular     2024-08-31     5348 TRUE        
#>  4 401628324   2024     1 regular     2024-08-31     3683 FALSE       
#>  5 401628328   2024     1 regular     2024-08-30     3835 FALSE       
#>  6 401628329   2024     1 regular     2024-08-31     3994 FALSE       
#>  7 401628331   2024     1 regular     2024-08-31     3910 FALSE       
#>  8 401628332   2024     1 regular     2024-08-31     3795 FALSE       
#>  9 401628333   2024     1 regular     2024-08-31     3973 FALSE       
#> 10 401628334   2024     1 regular     2024-09-01     6501 TRUE        
#> # ℹ 754 more rows
#> # ℹ 261 more variables: conference_game <lgl>, notes <chr>, home_team_id <int>,
#> #   home_team <chr>, away_team_id <int>, away_team <chr>,
#> #   home_conference <chr>, away_conference <chr>, home_division <chr>,
#> #   away_division <chr>, home_pregame_elo <dbl>, away_pregame_elo <dbl>,
#> #   home_points <int>, away_points <int>, home_mov <int>, home_join_name <chr>,
#> #   home_team_talent_weighted <dbl>, home_talent <dbl>, …
# }
```

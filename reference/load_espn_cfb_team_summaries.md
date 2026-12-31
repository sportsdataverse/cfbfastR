# **Load college football team season and weekly summaries from the SportsDataverse data repo**

`load_espn_cfb_team_summaries()` loads season-level team summaries – one
row per team with the full offense/defense/special-teams EPA and
success-rate profile. Published to the `espn_cfb_team_summaries` release
tag on the sportsdataverse-data repo.

`load_cfb_team_summaries_weekly()` loads weekly team summaries – one row
per team-week with the same columns computed cumulative to date, plus
`through_week`. Published to the `cfb_team_summaries_weekly` release tag
on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_team_summaries(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_cfb_team_summaries_weekly(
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

Returns a `cfbfastR_data` tibble. The weekly frame adds `through_week`,
the last row below. When both `dbConnection` and `tablename` are
supplied, the rows are appended to that table and `NULL` is returned
instead. In that mode, if a requested season's file cannot be read, the
load stops and nothing is written; a default load skips the current
season until its file is published.

In the percentile columns (`_conf_pct`) higher is always better, also
where a low value is good; the best of n teams scores
`100 * n / (n + 1)`, less in a tie. They are NA for an independent and
where fewer than 5 teams of the conference have the value. A `_rank` is
NA (unranked, not last) when its value is, or when all teams have the
same value. An `_n` column is NA when the team has no plays in that
split.

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | integer | ESPN team id. |
| pos_team | character | Name of the team the row describes. |
| division | character | Division of the team, such as "fbs". |
| conference | character | Conference of the team. |
| season | integer | Season (4-digit year). |
| passrate_off_n | integer | Sample size behind `passrate_off`: the number of plays it is computed over, with the team on offense. |
| rushrate_off_n | integer | Sample size behind `rushrate_off`: the number of plays it is computed over, with the team on offense. |
| havoc_off_n | integer | Sample size behind `havoc_off`: the number of plays it is computed over, with the team on offense. |
| explosive_off_n | integer | Sample size behind `explosive_off`: the number of plays it is computed over, with the team on offense. |
| EPAplay_off_n | integer | Sample size behind `EPAplay_off`: the number of plays it is computed over, with the team on offense. |
| yardsplay_off_n | integer | Sample size behind `yardsplay_off`: the number of plays it is computed over, with the team on offense. |
| play_stuffed_off_n | integer | Sample size behind `play_stuffed_off`: the number of rushes it is computed over, with the team on offense. |
| success_off_n | integer | Sample size behind `success_off`: the number of plays it is computed over, with the team on offense. |
| red_zone_success_off_n | integer | Sample size behind `red_zone_success_off`: the number of red-zone plays it is computed over, with the team on offense. |
| third_down_success_off_n | integer | Sample size behind `third_down_success_off`: the number of third-down plays it is computed over, with the team on offense. |
| third_down_distance_off_n | integer | Sample size behind `third_down_distance_off`: the number of third-down plays it is computed over, with the team on offense. |
| late_down_success_off_n | integer | Sample size behind `late_down_success_off`: the number of third- and fourth-down plays it is computed over, with the team on offense. |
| early_down_EPA_off_n | integer | Sample size behind `early_down_EPA_off`: the number of early-down plays it is computed over, with the team on offense. |
| nonExplosiveEpaPerPlay_off_n | integer | Sample size behind `nonExplosiveEpaPerPlay_off`: the number of non-explosive plays it is computed over, with the team on offense. |
| line_yards_off_n | integer | Sample size behind `line_yards_off`: the number of rushes it is computed over, with the team on offense. |
| opportunity_rate_off_n | integer | Sample size behind `opportunity_rate_off`: the number of rushes it is computed over, with the team on offense. |
| plays_off | integer | Plays run, with the team on offense. |
| passrate_off | double | Share of plays that were pass plays, with the team on offense. |
| rushrate_off | double | Share of plays that were rush plays, with the team on offense. |
| havoc_off | double | Havoc rate – the share of plays carrying the defensive-disruption flag, with the team on offense. |
| explosive_off | double | Explosive-play rate – the share of plays carrying the explosive flag, with the team on offense. |
| TEPA_off | double | Total EPA summed over every play, with the team on offense. |
| EPAplay_off | double | EPA per play, with the team on offense. |
| yards_off | integer | Total yards gained (an interception counts as 0 yards), with the team on offense. |
| yardsplay_off | double | Yards gained per play (an interception counts as 0 yards), with the team on offense. |
| play_stuffed_off | double | Run-stuff rate – the share of rushes stopped for 0 or fewer yards, with the team on offense. |
| success_off | double | Success rate – the share of plays flagged as successful by EPA, with the team on offense. |
| red_zone_success_off | double | Success rate on red-zone plays, with the team on offense. |
| third_down_success_off | double | Success rate on third-down plays, with the team on offense. |
| third_down_distance_off | double | Average yards to go on third down, with the team on offense. |
| late_down_success_off | double | Success rate on late-down plays, with the team on offense. |
| early_down_EPA_off | double | EPA per early-down play, with the team on offense. |
| start_position_off | double | Average drive start position, measured in yards from the opponent goal line, with the team on offense. |
| start_position_off_n | integer | Sample size behind `start_position_off`: the number of plays with a known drive start it is computed over, with the team on offense. |
| drive_start_ep_off | double | Average expected points (EP) at the first snap of a drive, over the drives the side owned, with the team on offense. |
| nonExplosiveEpaPerPlay_off | double | EPA per play with explosive plays excluded, with the team on offense. |
| line_yards_off | double | Average line yards credited to the offensive line on rushes, with the team on offense. |
| opportunity_rate_off | double | Opportunity rate – the share of rushes gaining 4 or more yards, with the team on offense. |
| playsgame_off_n | integer | Sample size behind `playsgame_off`: the number of games it is computed over, with the team on offense. |
| EPAgame_off_n | integer | Sample size behind `EPAgame_off`: the number of games it is computed over, with the team on offense. |
| yardsgame_off_n | integer | Sample size behind `yardsgame_off`: the number of games it is computed over, with the team on offense. |
| drivesgame_off_n | integer | Sample size behind `drivesgame_off`: the number of games it is computed over, with the team on offense. |
| EPAdrive_off_n | integer | Sample size behind `EPAdrive_off`: the number of drives it is computed over, with the team on offense. |
| yardsdrive_off_n | integer | Sample size behind `yardsdrive_off`: the number of drives it is computed over, with the team on offense. |
| playsdrive_off_n | integer | Sample size behind `playsdrive_off`: the number of drives it is computed over, with the team on offense. |
| turnovers_off_n | integer | Sample size behind `turnovers_off`: the number of games it is computed over. |
| turnovers_off | double | Giveaways per game: interceptions and lost fumbles on every play, special teams included (a muffed punt counts against the return team). Lower is better. |
| playsgame_off | double | Plays run per game, with the team on offense. |
| EPAdrive_off | double | EPA per drive (total EPA divided by drives), with the team on offense. |
| EPAgame_off | double | EPA per game (total EPA divided by games), with the team on offense. |
| yardsgame_off | double | Yards gained per game, with the team on offense. |
| drives_off | integer | Offensive drives, with the team on offense. |
| drivesgame_off | double | Drives per game, with the team on offense. |
| yardsdrive_off | double | Yards gained per drive, with the team on offense. |
| playsdrive_off | double | Plays run per drive, with the team on offense. |
| playsgame_off_rank | double | National rank of the team's plays run per game with the team on offense, where 1 is best. |
| TEPA_off_rank | double | National rank of the team's total EPA summed over every play with the team on offense, where 1 is best. |
| EPAgame_off_rank | double | National rank of the team's EPA per game (total EPA divided by games) with the team on offense, where 1 is best. |
| EPAplay_off_rank | double | National rank of the team's EPA per play with the team on offense, where 1 is best. |
| EPAdrive_off_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) with the team on offense, where 1 is best. |
| early_down_EPA_off_rank | double | National rank of the team's EPA per early-down play with the team on offense, where 1 is best. |
| success_off_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA with the team on offense, where 1 is best. |
| yards_off_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) with the team on offense, where 1 is best. |
| yardsplay_off_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) with the team on offense, where 1 is best. |
| yardsgame_off_rank | double | National rank of the team's yards gained per game with the team on offense, where 1 is best. |
| drivesgame_off_rank | double | National rank of the team's drives per game with the team on offense, where 1 is best. |
| yardsdrive_off_rank | double | National rank of the team's yards gained per drive with the team on offense, where 1 is best. |
| playsdrive_off_rank | double | National rank of the team's plays run per drive with the team on offense, where 1 is best. |
| play_stuffed_off_rank | double | National rank of the team's run-stuff rate – the share of rushes stopped for 0 or fewer yards with the team on offense, where 1 is best. |
| red_zone_success_off_rank | double | National rank of the team's success rate on red-zone plays with the team on offense, where 1 is best. |
| third_down_success_off_rank | double | National rank of the team's success rate on third-down plays with the team on offense, where 1 is best. |
| late_down_success_off_rank | double | National rank of the team's success rate on late-down plays with the team on offense, where 1 is best. |
| third_down_distance_off_rank | double | National rank of the team's average yards to go on third down with the team on offense, where 1 is best. |
| start_position_off_rank | double | National rank of the team's average drive start position, measured in yards from the opponent goal line with the team on offense, where 1 is best. |
| drive_start_ep_off_rank | double | National rank of the team's average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on offense, 1 is best. |
| havoc_off_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag with the team on offense, where 1 is best. |
| turnovers_off_rank | double | National rank of `turnovers_off`, where 1 is best (fewest giveaways per game). |
| explosive_off_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag with the team on offense, where 1 is best. |
| passrate_off_rank | double | National rank of the team's share of plays that were pass plays with the team on offense, where 1 is best. |
| rushrate_off_rank | double | National rank of the team's share of plays that were rush plays with the team on offense, where 1 is best. |
| nonExplosiveEpaPerPlay_off_rank | double | National rank of the team's EPA per play with explosive plays excluded with the team on offense, where 1 is best. |
| line_yards_off_rank | double | National rank of the team's average line yards credited to the offensive line on rushes with the team on offense, where 1 is best. |
| opportunity_rate_off_rank | double | National rank of the team's opportunity rate – the share of rushes gaining 4 or more yards with the team on offense, where 1 is best. |
| passrate_def_n | integer | Sample size behind `passrate_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| rushrate_def_n | integer | Sample size behind `rushrate_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| havoc_def_n | integer | Sample size behind `havoc_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| explosive_def_n | integer | Sample size behind `explosive_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def_n | integer | Sample size behind `EPAplay_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| yardsplay_def_n | integer | Sample size behind `yardsplay_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def_n | integer | Sample size behind `play_stuffed_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
| success_def_n | integer | Sample size behind `success_def`: the number of plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def_n | integer | Sample size behind `red_zone_success_def`: the number of red-zone plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def_n | integer | Sample size behind `third_down_success_def`: the number of third-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def_n | integer | Sample size behind `third_down_distance_def`: the number of third-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def_n | integer | Sample size behind `late_down_success_def`: the number of third- and fourth-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def_n | integer | Sample size behind `early_down_EPA_def`: the number of early-down plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def_n | integer | Sample size behind `nonExplosiveEpaPerPlay_def`: the number of non-explosive plays it is computed over, with the team on defense (i.e. allowed to opponents). |
| line_yards_def_n | integer | Sample size behind `line_yards_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
| opportunity_rate_def_n | integer | Sample size behind `opportunity_rate_def`: the number of rushes it is computed over, with the team on defense (i.e. allowed to opponents). |
| plays_def | integer | Plays run, with the team on defense (i.e. allowed to opponents). |
| passrate_def | double | Share of plays that were pass plays, with the team on defense (i.e. allowed to opponents). |
| rushrate_def | double | Share of plays that were rush plays, with the team on defense (i.e. allowed to opponents). |
| havoc_def | double | Havoc rate – the share of plays carrying the defensive-disruption flag, with the team on defense (i.e. allowed to opponents). |
| explosive_def | double | Explosive-play rate – the share of plays carrying the explosive flag, with the team on defense (i.e. allowed to opponents). |
| TEPA_def | double | Total EPA summed over every play, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def | double | EPA per play, with the team on defense (i.e. allowed to opponents). |
| yards_def | integer | Total yards gained (an interception counts as 0 yards), with the team on defense (i.e. allowed to opponents). |
| yardsplay_def | double | Yards gained per play (an interception counts as 0 yards), with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def | double | Run-stuff rate – the share of rushes stopped for 0 or fewer yards, with the team on defense (i.e. allowed to opponents). |
| success_def | double | Success rate – the share of plays flagged as successful by EPA, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def | double | Success rate on red-zone plays, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def | double | Success rate on third-down plays, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def | double | Average yards to go on third down, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def | double | Success rate on late-down plays, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def | double | EPA per early-down play, with the team on defense (i.e. allowed to opponents). |
| start_position_def | double | Average drive start position, measured in yards from the opponent goal line, with the team on defense (i.e. allowed to opponents). |
| start_position_def_n | integer | Sample size behind `start_position_def`: the number of plays with a known drive start it is computed over, with the team on defense (i.e. allowed to opponents). |
| drive_start_ep_def | double | Average expected points (EP) at the first snap of a drive, over the drives the side owned, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def | double | EPA per play with explosive plays excluded, with the team on defense (i.e. allowed to opponents). |
| line_yards_def | double | Average line yards credited to the offensive line on rushes, with the team on defense (i.e. allowed to opponents). |
| opportunity_rate_def | double | Opportunity rate – the share of rushes gaining 4 or more yards, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_n | integer | Sample size behind `playsgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
| EPAgame_def_n | integer | Sample size behind `EPAgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
| yardsgame_def_n | integer | Sample size behind `yardsgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def_n | integer | Sample size behind `drivesgame_def`: the number of games it is computed over, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def_n | integer | Sample size behind `EPAdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def_n | integer | Sample size behind `yardsdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def_n | integer | Sample size behind `playsdrive_def`: the number of drives it is computed over, with the team on defense (i.e. allowed to opponents). |
| turnovers_def_n | integer | Sample size behind `turnovers_def`: the number of games it is computed over. |
| turnovers_def | double | Takeaways per game: the opponents' giveaways, counted the same way. Higher is better. |
| playsgame_def | double | Plays run per game, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def | double | EPA per drive (total EPA divided by drives), with the team on defense (i.e. allowed to opponents). |
| EPAgame_def | double | EPA per game (total EPA divided by games), with the team on defense (i.e. allowed to opponents). |
| yardsgame_def | double | Yards gained per game, with the team on defense (i.e. allowed to opponents). |
| drives_def | integer | Offensive drives, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def | double | Drives per game, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def | double | Yards gained per drive, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def | double | Plays run per drive, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_rank | double | National rank of the team's plays run per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_def_rank | double | National rank of the team's total EPA summed over every play with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAgame_def_rank | double | National rank of the team's EPA per game (total EPA divided by games) with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAplay_def_rank | double | National rank of the team's EPA per play with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAdrive_def_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) with the team on defense (i.e. allowed to opponents), where 1 is best. |
| early_down_EPA_def_rank | double | National rank of the team's EPA per early-down play with the team on defense (i.e. allowed to opponents), where 1 is best. |
| success_def_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yards_def_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsplay_def_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsgame_def_rank | double | National rank of the team's yards gained per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
| drivesgame_def_rank | double | National rank of the team's drives per game with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsdrive_def_rank | double | National rank of the team's yards gained per drive with the team on defense (i.e. allowed to opponents), where 1 is best. |
| playsdrive_def_rank | double | National rank of the team's plays run per drive with the team on defense (i.e. allowed to opponents), where 1 is best. |
| play_stuffed_def_rank | double | National rank of the team's run-stuff rate – the share of rushes stopped for 0 or fewer yards with the team on defense (i.e. allowed to opponents), where 1 is best. |
| red_zone_success_def_rank | double | National rank of the team's success rate on red-zone plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_success_def_rank | double | National rank of the team's success rate on third-down plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| late_down_success_def_rank | double | National rank of the team's success rate on late-down plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_distance_def_rank | double | National rank of the team's average yards to go on third down with the team on defense (i.e. allowed to opponents), where 1 is best. |
| start_position_def_rank | double | National rank of the team's average drive start position, measured in yards from the opponent goal line with the team on defense (i.e. allowed to opponents), where 1 is best. |
| drive_start_ep_def_rank | double | National rank of the team's average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on defense (i.e. allowed to opponents), 1 is best. |
| havoc_def_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag with the team on defense (i.e. allowed to opponents), where 1 is best. |
| turnovers_def_rank | double | National rank of `turnovers_def`, where 1 is best (most takeaways per game). |
| explosive_def_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag with the team on defense (i.e. allowed to opponents), where 1 is best. |
| passrate_def_rank | double | National rank of the team's share of plays that were pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| rushrate_def_rank | double | National rank of the team's share of plays that were rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| nonExplosiveEpaPerPlay_def_rank | double | National rank of the team's EPA per play with explosive plays excluded with the team on defense (i.e. allowed to opponents), where 1 is best. |
| line_yards_def_rank | double | National rank of the team's average line yards credited to the offensive line on rushes with the team on defense (i.e. allowed to opponents), where 1 is best. |
| opportunity_rate_def_rank | double | National rank of the team's opportunity rate – the share of rushes gaining 4 or more yards with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_margin | double | Margin in total EPA summed over every play: the team's offensive value minus the value it allowed on defense. |
| EPAplay_margin | double | Margin in EPA per play: the team's offensive value minus the value it allowed on defense. |
| EPAdrive_margin | double | Margin in EPA per drive (total EPA divided by drives): the team's offensive value minus the value it allowed on defense. |
| EPAgame_margin | double | Margin in EPA per game (total EPA divided by games): the team's offensive value minus the value it allowed on defense. |
| success_margin | double | Margin in success rate – the share of plays flagged as successful by EPA: the team's offensive value minus the value it allowed on defense. |
| yardsplay_margin | double | Margin in yards gained per play (an interception counts as 0 yards): the team's offensive value minus the value it allowed on defense. |
| TEPA_margin_rank | double | Margin in total EPA summed over every play: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAplay_margin_rank | double | Margin in EPA per play: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAdrive_margin_rank | double | Margin in EPA per drive (total EPA divided by drives): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAgame_margin_rank | double | Margin in EPA per game (total EPA divided by games): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| success_margin_rank | double | Margin in success rate – the share of plays flagged as successful by EPA: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| yardsplay_margin_rank | double | Margin in yards gained per play (an interception counts as 0 yards): the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| explosive_margin | double | Margin in explosive-play rate: the share of plays carrying the explosive flag: the team's offensive value minus the value it allowed on defense. |
| turnover_margin | double | Turnover margin per game: `turnovers_def` minus `turnovers_off` (takeaways minus giveaways). Higher is better. Spelled singular; there is no turnovers_margin column. |
| havoc_margin | double | Havoc-rate margin, as a share of plays: the havoc rate the defense created (`havoc_def`) minus the rate the offense allowed (`havoc_off`). Positive is good: the team disrupts more than it is disrupted. Runs created minus allowed, the opposite direction from the offense-minus-defense margins. |
| explosive_margin_rank | double | Margin in explosive-play rate: the share of plays carrying the explosive flag: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| turnover_margin_rank | double | National rank of `turnover_margin`, 1 = largest margin. |
| havoc_margin_rank | double | National rank of `havoc_margin`, 1 = largest margin. |
| start_position_margin | double | Field-position margin: the team's own average starting field position minus the average starting field position it allowed, both measured as yards gained from their own goal line. Positive means the team started closer to scoring than its opponents. |
| start_position_margin_rank | double | Field-position margin: the team's own average starting field position minus the average starting field position it allowed, both measured as yards gained from their own goal line. Positive means the team started closer to scoring than its opponents. National rank of that margin, 1 = largest. |
| passrate_off_pass_n | integer | Sample size behind `passrate_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| rushrate_off_pass_n | integer | Sample size behind `rushrate_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| havoc_off_pass_n | integer | Sample size behind `havoc_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| explosive_off_pass_n | integer | Sample size behind `explosive_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| EPAplay_off_pass_n | integer | Sample size behind `EPAplay_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| yardsplay_off_pass_n | integer | Sample size behind `yardsplay_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| play_stuffed_off_pass_n | integer | Sample size behind `play_stuffed_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: only rushes carry the stuffed flag. |
| success_off_pass_n | integer | Sample size behind `success_off_pass`: the number of plays it is computed over on pass plays, with the team on offense. |
| red_zone_success_off_pass_n | integer | Sample size behind `red_zone_success_off_pass`: the number of red-zone plays it is computed over on pass plays, with the team on offense. |
| third_down_success_off_pass_n | integer | Sample size behind `third_down_success_off_pass`: the number of third-down plays it is computed over on pass plays, with the team on offense. |
| third_down_distance_off_pass_n | integer | Sample size behind `third_down_distance_off_pass`: the number of third-down plays it is computed over on pass plays, with the team on offense. |
| late_down_success_off_pass_n | integer | Sample size behind `late_down_success_off_pass`: the number of third- and fourth-down plays it is computed over on pass plays, with the team on offense. |
| early_down_EPA_off_pass_n | integer | Sample size behind `early_down_EPA_off_pass`: the number of early-down plays it is computed over on pass plays, with the team on offense. |
| nonExplosiveEpaPerPlay_off_pass_n | integer | Sample size behind `nonExplosiveEpaPerPlay_off_pass`: the number of non-explosive plays it is computed over on pass plays, with the team on offense. |
| line_yards_off_pass_n | integer | Sample size behind `line_yards_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: line yards are credited only on rushes. |
| opportunity_rate_off_pass_n | integer | Sample size behind `opportunity_rate_off_pass`: the number of rushes it is computed over on pass plays, with the team on offense. Always 0 here: only rushes carry the opportunity flag. |
| total_available_yards_off | double | Available yards are the yards a drive could theoretically gain, summed from each drive's starting distance to the opponent goal line. Total available yards on the team's own drives (ESPN's drive team). A drive's start is its header oriented to agree with its first snap, or that snap when the header is a 0 or missing placeholder. |
| total_gained_yards_off | double | Total yards the team gained across its own drives, each drive's gain capped at its available yards. |
| pts_per_opp_off_n | integer | Sample size behind `pts_per_opp_off`: the number of scoring opportunities on the team's own drives. 0 when there were none, and `pts_per_opp_off` is then NA. |
| pts_per_drive_off_n | integer | Sample size behind `pts_per_drive_off`: the number of the team's own drives it is computed over. 0 when there were none, and `pts_per_drive_off` is then NA. Can sit slightly below `drives_off`, which also counts drive ids holding only a stray snap. |
| available_yards_pct_off | double | Share of available yards the team's offense actually gained (total_gained_yards_off divided by total_available_yards_off), from 0 to 1. NA when no available yards are on record. Higher is better. |
| pts_per_opp_off | double | Points per scoring opportunity. A scoring opportunity is a drive with a run or pass snap at or inside the opponent 40, charged only to the drive's owner (ESPN's drive team); it scores the drive as pts_per_drive does, 7 for the owner's touchdown, 3 for its field goal and 0 otherwise. Counted on the team's own drives. NA when the team had no scoring opportunity. |
| pts_per_drive_off | double | Points per drive: 7 for a touchdown (whatever the try), 3 for a field goal and 0 otherwise, read from the drive's plays and not from ESPN's drive result, so a defensive or return touchdown scores 0 for the offense that gave it up. A drive is one with at least one run or pass snap (kneel-downs excluded) in an FBS-vs-FBS game, charged only to its owner: ESPN's drive team, or the team with the most snaps in it when that label fits none of its snaps. Counted on the team's own drives. Higher is better. NA when the team owned no drive. |
| available_yards_pct_off_rank | double | National rank of the team's offensive available-yards share, where 1 is best. |
| pts_per_opp_off_rank | double | National rank of `pts_per_opp_off`, where 1 is best (most points per opportunity). |
| pts_per_drive_off_rank | double | National rank of `pts_per_drive_off`, where 1 is best (most points per drive). Ties share the best place (1, 2, 2, 4). |
| total_available_yards_def | double | Available yards are the yards a drive could theoretically gain, summed from each drive's starting distance to the opponent goal line. Total available yards on opponents' drives against the team's defense (ESPN's drive team). A drive's start is its header oriented to agree with its first snap, or that snap when the header is a 0 or missing placeholder. |
| total_gained_yards_def | double | Total yards the team allowed across opponents' drives against its defense, each drive's gain capped at its available yards. |
| pts_per_opp_def_n | integer | Sample size behind `pts_per_opp_def`: the number of scoring opportunities on opponents' drives against the team's defense. 0 when there were none, and `pts_per_opp_def` is then NA. |
| pts_per_drive_def_n | integer | Sample size behind `pts_per_drive_def`: the number of opponents' drives against the team's defense it is computed over. 0 when there were none, and `pts_per_drive_def` is then NA. Can sit slightly below `drives_def`, which also counts drive ids holding only a stray snap. |
| available_yards_pct_def | double | Share of available yards the team's defense allowed opponents to gain (total_gained_yards_def divided by total_available_yards_def), from 0 to 1. NA when no available yards are on record. Lower is better. |
| pts_per_opp_def | double | Points per scoring opportunity. A scoring opportunity is a drive with a run or pass snap at or inside the opponent 40, charged only to the drive's owner (ESPN's drive team); it scores the drive as pts_per_drive does, 7 for the owner's touchdown, 3 for its field goal and 0 otherwise. Counted on opponents' drives against the team's defense. NA when opponents had no scoring opportunity. |
| pts_per_drive_def | double | Points per drive: 7 for a touchdown (whatever the try), 3 for a field goal and 0 otherwise, read from the drive's plays and not from ESPN's drive result, so a defensive or return touchdown scores 0 for the offense that gave it up. A drive is one with at least one run or pass snap (kneel-downs excluded) in an FBS-vs-FBS game, charged only to its owner: ESPN's drive team, or the team with the most snaps in it when that label fits none of its snaps. Counted on opponents' drives against the team's defense. Lower is better. NA when opponents owned no drive. |
| available_yards_pct_def_rank | double | National rank of the team's defensive available-yards share, where 1 is best. |
| pts_per_opp_def_rank | double | National rank of `pts_per_opp_def`, where 1 is best (fewest points allowed per opportunity). |
| pts_per_drive_def_rank | double | National rank of `pts_per_drive_def`, where 1 is best (fewest points allowed per drive). Ties share the best place (1, 2, 2, 4). |
| total_available_yards_margin | double | Available yards on the team's own drives minus available yards on drives it defended. |
| total_gained_yards_margin | double | Yards the team gained minus yards it allowed. |
| available_yards_pct_margin | double | Available-yards share gained by the offense minus the share allowed by the defense. Higher is better. |
| pts_per_opp_margin | double | `pts_per_opp_off` minus `pts_per_opp_def`. NA when either side is NA. Higher is better. |
| pts_per_drive_margin | double | `pts_per_drive_off` minus `pts_per_drive_def`: the team's points per drive minus its opponents'. NA when either side is NA. Higher is better. |
| drive_start_ep_margin | double | Margin in average expected points (EP) at the first snap of a drive, over the drives the side owned: the team's offensive value minus the value it allowed on defense. |
| total_available_yards_margin_rank | double | National rank of total_available_yards_margin, 1 = largest margin. |
| total_gained_yards_margin_rank | double | National rank of total_gained_yards_margin, 1 = largest margin. |
| available_yards_pct_margin_rank | double | National rank of available_yards_pct_margin, 1 = largest margin. |
| pts_per_opp_margin_rank | double | National rank of `pts_per_opp_margin`, 1 = largest margin. |
| pts_per_drive_margin_rank | double | National rank of `pts_per_drive_margin`, 1 = largest margin. Ties share the best place (1, 2, 2, 4). |
| drive_start_ep_margin_rank | double | Margin in average expected points (EP) at the first snap of a drive, over the drives the side owned: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| plays_off_pass | integer | Plays run on pass plays, with the team on offense. |
| passrate_off_pass | double | Share of plays that were pass plays on pass plays, with the team on offense. |
| rushrate_off_pass | double | Share of plays that were rush plays on pass plays, with the team on offense. |
| havoc_off_pass | double | Havoc rate – the share of plays carrying the defensive-disruption flag on pass plays, with the team on offense. |
| explosive_off_pass | double | Explosive-play rate – the share of plays carrying the explosive flag on pass plays, with the team on offense. |
| TEPA_off_pass | double | Total EPA summed over every play on pass plays, with the team on offense. |
| EPAplay_off_pass | double | EPA per play on pass plays, with the team on offense. |
| yards_off_pass | integer | Total yards gained (an interception counts as 0 yards) on pass plays, with the team on offense. |
| yardsplay_off_pass | double | Yards gained per play (an interception counts as 0 yards) on pass plays, with the team on offense. |
| play_stuffed_off_pass | double | Run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays, with the team on offense. |
| success_off_pass | double | Success rate – the share of plays flagged as successful by EPA on pass plays, with the team on offense. |
| red_zone_success_off_pass | double | Success rate on red-zone plays on pass plays, with the team on offense. |
| third_down_success_off_pass | double | Success rate on third-down plays on pass plays, with the team on offense. |
| third_down_distance_off_pass | double | Average yards to go on third down on pass plays, with the team on offense. |
| late_down_success_off_pass | double | Success rate on late-down plays on pass plays, with the team on offense. |
| early_down_EPA_off_pass | double | EPA per early-down play on pass plays, with the team on offense. |
| nonExplosiveEpaPerPlay_off_pass | double | EPA per play with explosive plays excluded on pass plays, with the team on offense. |
| line_yards_off_pass | double | Average line yards credited to the offensive line on rushes on pass plays, with the team on offense. |
| opportunity_rate_off_pass | double | Opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays, with the team on offense. |
| playsgame_off_pass_n | integer | Sample size behind `playsgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
| EPAgame_off_pass_n | integer | Sample size behind `EPAgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
| yardsgame_off_pass_n | integer | Sample size behind `yardsgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
| drivesgame_off_pass_n | integer | Sample size behind `drivesgame_off_pass`: the number of games it is computed over on pass plays, with the team on offense. |
| EPAdrive_off_pass_n | integer | Sample size behind `EPAdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
| yardsdrive_off_pass_n | integer | Sample size behind `yardsdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
| playsdrive_off_pass_n | integer | Sample size behind `playsdrive_off_pass`: the number of drives it is computed over on pass plays, with the team on offense. |
| playsgame_off_pass | double | Plays run per game on pass plays, with the team on offense. |
| EPAdrive_off_pass | double | EPA per drive (total EPA divided by drives) on pass plays, with the team on offense. |
| EPAgame_off_pass | double | EPA per game (total EPA divided by games) on pass plays, with the team on offense. |
| yardsgame_off_pass | double | Yards gained per game on pass plays, with the team on offense. |
| drives_off_pass | integer | Offensive drives on pass plays, with the team on offense. |
| drivesgame_off_pass | double | Drives per game on pass plays, with the team on offense. |
| yardsdrive_off_pass | double | Yards gained per drive on pass plays, with the team on offense. |
| playsdrive_off_pass | double | Plays run per drive on pass plays, with the team on offense. |
| playsgame_off_pass_rank | double | National rank of the team's plays run per game on pass plays with the team on offense, where 1 is best. |
| TEPA_off_pass_rank | double | National rank of the team's total EPA summed over every play on pass plays with the team on offense, where 1 is best. |
| EPAgame_off_pass_rank | double | National rank of the team's EPA per game (total EPA divided by games) on pass plays with the team on offense, where 1 is best. |
| EPAplay_off_pass_rank | double | National rank of the team's EPA per play on pass plays with the team on offense, where 1 is best. |
| EPAdrive_off_pass_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) on pass plays with the team on offense, where 1 is best. |
| early_down_EPA_off_pass_rank | double | National rank of the team's EPA per early-down play on pass plays with the team on offense, where 1 is best. |
| success_off_pass_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA on pass plays with the team on offense, where 1 is best. |
| yards_off_pass_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) on pass plays with the team on offense, where 1 is best. |
| yardsplay_off_pass_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) on pass plays with the team on offense, where 1 is best. |
| yardsgame_off_pass_rank | double | National rank of the team's yards gained per game on pass plays with the team on offense, where 1 is best. |
| drivesgame_off_pass_rank | double | National rank of the team's drives per game on pass plays with the team on offense, where 1 is best. |
| yardsdrive_off_pass_rank | double | National rank of the team's yards gained per drive on pass plays with the team on offense, where 1 is best. |
| playsdrive_off_pass_rank | double | National rank of the team's plays run per drive on pass plays with the team on offense, where 1 is best. |
| play_stuffed_off_pass_rank | double | National rank of the team's run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on offense, where 1 is best. |
| red_zone_success_off_pass_rank | double | National rank of the team's success rate on red-zone plays on pass plays with the team on offense, where 1 is best. |
| third_down_success_off_pass_rank | double | National rank of the team's success rate on third-down plays on pass plays with the team on offense, where 1 is best. |
| late_down_success_off_pass_rank | double | National rank of the team's success rate on late-down plays on pass plays with the team on offense, where 1 is best. |
| third_down_distance_off_pass_rank | double | National rank of the team's average yards to go on third down on pass plays with the team on offense, where 1 is best. |
| havoc_off_pass_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag on pass plays with the team on offense, where 1 is best. |
| explosive_off_pass_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag on pass plays with the team on offense, where 1 is best. |
| passrate_off_pass_rank | double | National rank of the team's share of plays that were pass plays on pass plays with the team on offense, where 1 is best. |
| rushrate_off_pass_rank | double | National rank of the team's share of plays that were rush plays on pass plays with the team on offense, where 1 is best. |
| nonExplosiveEpaPerPlay_off_pass_rank | double | National rank of the team's EPA per play with explosive plays excluded on pass plays with the team on offense, where 1 is best. |
| line_yards_off_pass_rank | double | National rank of the team's average line yards credited to the offensive line on rushes on pass plays with the team on offense, where 1 is best. |
| opportunity_rate_off_pass_rank | double | National rank of the team's opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on offense, where 1 is best. |
| passrate_def_pass_n | integer | Sample size behind `passrate_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| rushrate_def_pass_n | integer | Sample size behind `rushrate_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| havoc_def_pass_n | integer | Sample size behind `havoc_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| explosive_def_pass_n | integer | Sample size behind `explosive_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def_pass_n | integer | Sample size behind `EPAplay_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsplay_def_pass_n | integer | Sample size behind `yardsplay_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def_pass_n | integer | Sample size behind `play_stuffed_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: only rushes carry the stuffed flag. |
| success_def_pass_n | integer | Sample size behind `success_def_pass`: the number of plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def_pass_n | integer | Sample size behind `red_zone_success_def_pass`: the number of red-zone plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def_pass_n | integer | Sample size behind `third_down_success_def_pass`: the number of third-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def_pass_n | integer | Sample size behind `third_down_distance_def_pass`: the number of third-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def_pass_n | integer | Sample size behind `late_down_success_def_pass`: the number of third- and fourth-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def_pass_n | integer | Sample size behind `early_down_EPA_def_pass`: the number of early-down plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def_pass_n | integer | Sample size behind `nonExplosiveEpaPerPlay_def_pass`: the number of non-explosive plays it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| line_yards_def_pass_n | integer | Sample size behind `line_yards_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: line yards are credited only on rushes. |
| opportunity_rate_def_pass_n | integer | Sample size behind `opportunity_rate_def_pass`: the number of rushes it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). Always 0 here: only rushes carry the opportunity flag. |
| plays_def_pass | integer | Plays run on pass plays, with the team on defense (i.e. allowed to opponents). |
| passrate_def_pass | double | Share of plays that were pass plays on pass plays, with the team on defense (i.e. allowed to opponents). |
| rushrate_def_pass | double | Share of plays that were rush plays on pass plays, with the team on defense (i.e. allowed to opponents). |
| havoc_def_pass | double | Havoc rate – the share of plays carrying the defensive-disruption flag on pass plays, with the team on defense (i.e. allowed to opponents). |
| explosive_def_pass | double | Explosive-play rate – the share of plays carrying the explosive flag on pass plays, with the team on defense (i.e. allowed to opponents). |
| TEPA_def_pass | double | Total EPA summed over every play on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def_pass | double | EPA per play on pass plays, with the team on defense (i.e. allowed to opponents). |
| yards_def_pass | integer | Total yards gained (an interception counts as 0 yards) on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsplay_def_pass | double | Yards gained per play (an interception counts as 0 yards) on pass plays, with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def_pass | double | Run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays, with the team on defense (i.e. allowed to opponents). |
| success_def_pass | double | Success rate – the share of plays flagged as successful by EPA on pass plays, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def_pass | double | Success rate on red-zone plays on pass plays, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def_pass | double | Success rate on third-down plays on pass plays, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def_pass | double | Average yards to go on third down on pass plays, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def_pass | double | Success rate on late-down plays on pass plays, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def_pass | double | EPA per early-down play on pass plays, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def_pass | double | EPA per play with explosive plays excluded on pass plays, with the team on defense (i.e. allowed to opponents). |
| line_yards_def_pass | double | Average line yards credited to the offensive line on rushes on pass plays, with the team on defense (i.e. allowed to opponents). |
| opportunity_rate_def_pass | double | Opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_pass_n | integer | Sample size behind `playsgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAgame_def_pass_n | integer | Sample size behind `EPAgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsgame_def_pass_n | integer | Sample size behind `yardsgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def_pass_n | integer | Sample size behind `drivesgame_def_pass`: the number of games it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def_pass_n | integer | Sample size behind `EPAdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def_pass_n | integer | Sample size behind `yardsdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def_pass_n | integer | Sample size behind `playsdrive_def_pass`: the number of drives it is computed over on pass plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_pass | double | Plays run per game on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def_pass | double | EPA per drive (total EPA divided by drives) on pass plays, with the team on defense (i.e. allowed to opponents). |
| EPAgame_def_pass | double | EPA per game (total EPA divided by games) on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsgame_def_pass | double | Yards gained per game on pass plays, with the team on defense (i.e. allowed to opponents). |
| drives_def_pass | integer | Offensive drives on pass plays, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def_pass | double | Drives per game on pass plays, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def_pass | double | Yards gained per drive on pass plays, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def_pass | double | Plays run per drive on pass plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_pass_rank | double | National rank of the team's plays run per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_def_pass_rank | double | National rank of the team's total EPA summed over every play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAgame_def_pass_rank | double | National rank of the team's EPA per game (total EPA divided by games) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAplay_def_pass_rank | double | National rank of the team's EPA per play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAdrive_def_pass_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| early_down_EPA_def_pass_rank | double | National rank of the team's EPA per early-down play on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| success_def_pass_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yards_def_pass_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsplay_def_pass_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsgame_def_pass_rank | double | National rank of the team's yards gained per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| drivesgame_def_pass_rank | double | National rank of the team's drives per game on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsdrive_def_pass_rank | double | National rank of the team's yards gained per drive on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| playsdrive_def_pass_rank | double | National rank of the team's plays run per drive on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| play_stuffed_def_pass_rank | double | National rank of the team's run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| red_zone_success_def_pass_rank | double | National rank of the team's success rate on red-zone plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_success_def_pass_rank | double | National rank of the team's success rate on third-down plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| late_down_success_def_pass_rank | double | National rank of the team's success rate on late-down plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_distance_def_pass_rank | double | National rank of the team's average yards to go on third down on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| havoc_def_pass_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| explosive_def_pass_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| passrate_def_pass_rank | double | National rank of the team's share of plays that were pass plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| rushrate_def_pass_rank | double | National rank of the team's share of plays that were rush plays on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| nonExplosiveEpaPerPlay_def_pass_rank | double | National rank of the team's EPA per play with explosive plays excluded on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| line_yards_def_pass_rank | double | National rank of the team's average line yards credited to the offensive line on rushes on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| opportunity_rate_def_pass_rank | double | National rank of the team's opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_margin_pass | double | Margin in total EPA summed over every play on pass plays: the team's offensive value minus the value it allowed on defense. |
| EPAplay_margin_pass | double | Margin in EPA per play on pass plays: the team's offensive value minus the value it allowed on defense. |
| EPAdrive_margin_pass | double | Margin in EPA per drive (total EPA divided by drives) on pass plays: the team's offensive value minus the value it allowed on defense. |
| EPAgame_margin_pass | double | Margin in EPA per game (total EPA divided by games) on pass plays: the team's offensive value minus the value it allowed on defense. |
| success_margin_pass | double | Margin in success rate – the share of plays flagged as successful by EPA on pass plays: the team's offensive value minus the value it allowed on defense. |
| yardsplay_margin_pass | double | Margin in yards gained per play (an interception counts as 0 yards) on pass plays: the team's offensive value minus the value it allowed on defense. |
| TEPA_margin_pass_rank | double | Margin in total EPA summed over every play on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAplay_margin_pass_rank | double | Margin in EPA per play on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAdrive_margin_pass_rank | double | Margin in EPA per drive (total EPA divided by drives) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAgame_margin_pass_rank | double | Margin in EPA per game (total EPA divided by games) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| success_margin_pass_rank | double | Margin in success rate – the share of plays flagged as successful by EPA on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| yardsplay_margin_pass_rank | double | Margin in yards gained per play (an interception counts as 0 yards) on pass plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| passrate_off_rush_n | integer | Sample size behind `passrate_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| rushrate_off_rush_n | integer | Sample size behind `rushrate_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| havoc_off_rush_n | integer | Sample size behind `havoc_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| explosive_off_rush_n | integer | Sample size behind `explosive_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| EPAplay_off_rush_n | integer | Sample size behind `EPAplay_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| yardsplay_off_rush_n | integer | Sample size behind `yardsplay_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| play_stuffed_off_rush_n | integer | Sample size behind `play_stuffed_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
| success_off_rush_n | integer | Sample size behind `success_off_rush`: the number of plays it is computed over on rush plays, with the team on offense. |
| red_zone_success_off_rush_n | integer | Sample size behind `red_zone_success_off_rush`: the number of red-zone plays it is computed over on rush plays, with the team on offense. |
| third_down_success_off_rush_n | integer | Sample size behind `third_down_success_off_rush`: the number of third-down plays it is computed over on rush plays, with the team on offense. |
| third_down_distance_off_rush_n | integer | Sample size behind `third_down_distance_off_rush`: the number of third-down plays it is computed over on rush plays, with the team on offense. |
| late_down_success_off_rush_n | integer | Sample size behind `late_down_success_off_rush`: the number of third- and fourth-down plays it is computed over on rush plays, with the team on offense. |
| early_down_EPA_off_rush_n | integer | Sample size behind `early_down_EPA_off_rush`: the number of early-down plays it is computed over on rush plays, with the team on offense. |
| nonExplosiveEpaPerPlay_off_rush_n | integer | Sample size behind `nonExplosiveEpaPerPlay_off_rush`: the number of non-explosive plays it is computed over on rush plays, with the team on offense. |
| line_yards_off_rush_n | integer | Sample size behind `line_yards_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
| opportunity_rate_off_rush_n | integer | Sample size behind `opportunity_rate_off_rush`: the number of rushes it is computed over on rush plays, with the team on offense. |
| plays_off_rush | integer | Plays run on rush plays, with the team on offense. |
| passrate_off_rush | double | Share of plays that were pass plays on rush plays, with the team on offense. |
| rushrate_off_rush | double | Share of plays that were rush plays on rush plays, with the team on offense. |
| havoc_off_rush | double | Havoc rate – the share of plays carrying the defensive-disruption flag on rush plays, with the team on offense. |
| explosive_off_rush | double | Explosive-play rate – the share of plays carrying the explosive flag on rush plays, with the team on offense. |
| TEPA_off_rush | double | Total EPA summed over every play on rush plays, with the team on offense. |
| EPAplay_off_rush | double | EPA per play on rush plays, with the team on offense. |
| yards_off_rush | integer | Total yards gained (an interception counts as 0 yards) on rush plays, with the team on offense. |
| yardsplay_off_rush | double | Yards gained per play (an interception counts as 0 yards) on rush plays, with the team on offense. |
| play_stuffed_off_rush | double | Run-stuff rate – the share of rushes stopped for 0 or fewer yards on rush plays, with the team on offense. |
| success_off_rush | double | Success rate – the share of plays flagged as successful by EPA on rush plays, with the team on offense. |
| red_zone_success_off_rush | double | Success rate on red-zone plays on rush plays, with the team on offense. |
| third_down_success_off_rush | double | Success rate on third-down plays on rush plays, with the team on offense. |
| third_down_distance_off_rush | double | Average yards to go on third down on rush plays, with the team on offense. |
| late_down_success_off_rush | double | Success rate on late-down plays on rush plays, with the team on offense. |
| early_down_EPA_off_rush | double | EPA per early-down play on rush plays, with the team on offense. |
| nonExplosiveEpaPerPlay_off_rush | double | EPA per play with explosive plays excluded on rush plays, with the team on offense. |
| line_yards_off_rush | double | Average line yards credited to the offensive line on rushes on rush plays, with the team on offense. |
| opportunity_rate_off_rush | double | Opportunity rate – the share of rushes gaining 4 or more yards on rush plays, with the team on offense. |
| playsgame_off_rush_n | integer | Sample size behind `playsgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
| EPAgame_off_rush_n | integer | Sample size behind `EPAgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
| yardsgame_off_rush_n | integer | Sample size behind `yardsgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
| drivesgame_off_rush_n | integer | Sample size behind `drivesgame_off_rush`: the number of games it is computed over on rush plays, with the team on offense. |
| EPAdrive_off_rush_n | integer | Sample size behind `EPAdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
| yardsdrive_off_rush_n | integer | Sample size behind `yardsdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
| playsdrive_off_rush_n | integer | Sample size behind `playsdrive_off_rush`: the number of drives it is computed over on rush plays, with the team on offense. |
| playsgame_off_rush | double | Plays run per game on rush plays, with the team on offense. |
| EPAdrive_off_rush | double | EPA per drive (total EPA divided by drives) on rush plays, with the team on offense. |
| EPAgame_off_rush | double | EPA per game (total EPA divided by games) on rush plays, with the team on offense. |
| yardsgame_off_rush | double | Yards gained per game on rush plays, with the team on offense. |
| drives_off_rush | integer | Offensive drives on rush plays, with the team on offense. |
| drivesgame_off_rush | double | Drives per game on rush plays, with the team on offense. |
| yardsdrive_off_rush | double | Yards gained per drive on rush plays, with the team on offense. |
| playsdrive_off_rush | double | Plays run per drive on rush plays, with the team on offense. |
| playsgame_off_rush_rank | double | National rank of the team's plays run per game on rush plays with the team on offense, where 1 is best. |
| TEPA_off_rush_rank | double | National rank of the team's total EPA summed over every play on rush plays with the team on offense, where 1 is best. |
| EPAgame_off_rush_rank | double | National rank of the team's EPA per game (total EPA divided by games) on rush plays with the team on offense, where 1 is best. |
| EPAplay_off_rush_rank | double | National rank of the team's EPA per play on rush plays with the team on offense, where 1 is best. |
| EPAdrive_off_rush_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) on rush plays with the team on offense, where 1 is best. |
| early_down_EPA_off_rush_rank | double | National rank of the team's EPA per early-down play on rush plays with the team on offense, where 1 is best. |
| success_off_rush_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA on rush plays with the team on offense, where 1 is best. |
| yards_off_rush_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) on rush plays with the team on offense, where 1 is best. |
| yardsplay_off_rush_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) on rush plays with the team on offense, where 1 is best. |
| yardsgame_off_rush_rank | double | National rank of the team's yards gained per game on rush plays with the team on offense, where 1 is best. |
| drivesgame_off_rush_rank | double | National rank of the team's drives per game on rush plays with the team on offense, where 1 is best. |
| yardsdrive_off_rush_rank | double | National rank of the team's yards gained per drive on rush plays with the team on offense, where 1 is best. |
| playsdrive_off_rush_rank | double | National rank of the team's plays run per drive on rush plays with the team on offense, where 1 is best. |
| play_stuffed_off_rush_rank | double | National rank of the team's run-stuff rate – the share of rushes stopped for 0 or fewer yards on rush plays with the team on offense, where 1 is best. |
| red_zone_success_off_rush_rank | double | National rank of the team's success rate on red-zone plays on rush plays with the team on offense, where 1 is best. |
| third_down_success_off_rush_rank | double | National rank of the team's success rate on third-down plays on rush plays with the team on offense, where 1 is best. |
| late_down_success_off_rush_rank | double | National rank of the team's success rate on late-down plays on rush plays with the team on offense, where 1 is best. |
| third_down_distance_off_rush_rank | double | National rank of the team's average yards to go on third down on rush plays with the team on offense, where 1 is best. |
| havoc_off_rush_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag on rush plays with the team on offense, where 1 is best. |
| explosive_off_rush_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag on rush plays with the team on offense, where 1 is best. |
| passrate_off_rush_rank | double | National rank of the team's share of plays that were pass plays on rush plays with the team on offense, where 1 is best. |
| rushrate_off_rush_rank | double | National rank of the team's share of plays that were rush plays on rush plays with the team on offense, where 1 is best. |
| nonExplosiveEpaPerPlay_off_rush_rank | double | National rank of the team's EPA per play with explosive plays excluded on rush plays with the team on offense, where 1 is best. |
| line_yards_off_rush_rank | double | National rank of the team's average line yards credited to the offensive line on rushes on rush plays with the team on offense, where 1 is best. |
| opportunity_rate_off_rush_rank | double | National rank of the team's opportunity rate – the share of rushes gaining 4 or more yards on rush plays with the team on offense, where 1 is best. |
| passrate_def_rush_n | integer | Sample size behind `passrate_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| rushrate_def_rush_n | integer | Sample size behind `rushrate_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| havoc_def_rush_n | integer | Sample size behind `havoc_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| explosive_def_rush_n | integer | Sample size behind `explosive_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def_rush_n | integer | Sample size behind `EPAplay_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsplay_def_rush_n | integer | Sample size behind `yardsplay_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def_rush_n | integer | Sample size behind `play_stuffed_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| success_def_rush_n | integer | Sample size behind `success_def_rush`: the number of plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def_rush_n | integer | Sample size behind `red_zone_success_def_rush`: the number of red-zone plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def_rush_n | integer | Sample size behind `third_down_success_def_rush`: the number of third-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def_rush_n | integer | Sample size behind `third_down_distance_def_rush`: the number of third-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def_rush_n | integer | Sample size behind `late_down_success_def_rush`: the number of third- and fourth-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def_rush_n | integer | Sample size behind `early_down_EPA_def_rush`: the number of early-down plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def_rush_n | integer | Sample size behind `nonExplosiveEpaPerPlay_def_rush`: the number of non-explosive plays it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| line_yards_def_rush_n | integer | Sample size behind `line_yards_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| opportunity_rate_def_rush_n | integer | Sample size behind `opportunity_rate_def_rush`: the number of rushes it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| plays_def_rush | integer | Plays run on rush plays, with the team on defense (i.e. allowed to opponents). |
| passrate_def_rush | double | Share of plays that were pass plays on rush plays, with the team on defense (i.e. allowed to opponents). |
| rushrate_def_rush | double | Share of plays that were rush plays on rush plays, with the team on defense (i.e. allowed to opponents). |
| havoc_def_rush | double | Havoc rate – the share of plays carrying the defensive-disruption flag on rush plays, with the team on defense (i.e. allowed to opponents). |
| explosive_def_rush | double | Explosive-play rate – the share of plays carrying the explosive flag on rush plays, with the team on defense (i.e. allowed to opponents). |
| TEPA_def_rush | double | Total EPA summed over every play on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAplay_def_rush | double | EPA per play on rush plays, with the team on defense (i.e. allowed to opponents). |
| yards_def_rush | integer | Total yards gained (an interception counts as 0 yards) on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsplay_def_rush | double | Yards gained per play (an interception counts as 0 yards) on rush plays, with the team on defense (i.e. allowed to opponents). |
| play_stuffed_def_rush | double | Run-stuff rate – the share of rushes stopped for 0 or fewer yards on rush plays, with the team on defense (i.e. allowed to opponents). |
| success_def_rush | double | Success rate – the share of plays flagged as successful by EPA on rush plays, with the team on defense (i.e. allowed to opponents). |
| red_zone_success_def_rush | double | Success rate on red-zone plays on rush plays, with the team on defense (i.e. allowed to opponents). |
| third_down_success_def_rush | double | Success rate on third-down plays on rush plays, with the team on defense (i.e. allowed to opponents). |
| third_down_distance_def_rush | double | Average yards to go on third down on rush plays, with the team on defense (i.e. allowed to opponents). |
| late_down_success_def_rush | double | Success rate on late-down plays on rush plays, with the team on defense (i.e. allowed to opponents). |
| early_down_EPA_def_rush | double | EPA per early-down play on rush plays, with the team on defense (i.e. allowed to opponents). |
| nonExplosiveEpaPerPlay_def_rush | double | EPA per play with explosive plays excluded on rush plays, with the team on defense (i.e. allowed to opponents). |
| line_yards_def_rush | double | Average line yards credited to the offensive line on rushes on rush plays, with the team on defense (i.e. allowed to opponents). |
| opportunity_rate_def_rush | double | Opportunity rate – the share of rushes gaining 4 or more yards on rush plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_rush_n | integer | Sample size behind `playsgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAgame_def_rush_n | integer | Sample size behind `EPAgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsgame_def_rush_n | integer | Sample size behind `yardsgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def_rush_n | integer | Sample size behind `drivesgame_def_rush`: the number of games it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def_rush_n | integer | Sample size behind `EPAdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def_rush_n | integer | Sample size behind `yardsdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def_rush_n | integer | Sample size behind `playsdrive_def_rush`: the number of drives it is computed over on rush plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_rush | double | Plays run per game on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAdrive_def_rush | double | EPA per drive (total EPA divided by drives) on rush plays, with the team on defense (i.e. allowed to opponents). |
| EPAgame_def_rush | double | EPA per game (total EPA divided by games) on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsgame_def_rush | double | Yards gained per game on rush plays, with the team on defense (i.e. allowed to opponents). |
| drives_def_rush | integer | Offensive drives on rush plays, with the team on defense (i.e. allowed to opponents). |
| drivesgame_def_rush | double | Drives per game on rush plays, with the team on defense (i.e. allowed to opponents). |
| yardsdrive_def_rush | double | Yards gained per drive on rush plays, with the team on defense (i.e. allowed to opponents). |
| playsdrive_def_rush | double | Plays run per drive on rush plays, with the team on defense (i.e. allowed to opponents). |
| playsgame_def_rush_rank | double | National rank of the team's plays run per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_def_rush_rank | double | National rank of the team's total EPA summed over every play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAgame_def_rush_rank | double | National rank of the team's EPA per game (total EPA divided by games) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAplay_def_rush_rank | double | National rank of the team's EPA per play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| EPAdrive_def_rush_rank | double | National rank of the team's EPA per drive (total EPA divided by drives) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| early_down_EPA_def_rush_rank | double | National rank of the team's EPA per early-down play on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| success_def_rush_rank | double | National rank of the team's success rate – the share of plays flagged as successful by EPA on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yards_def_rush_rank | double | National rank of the team's total yards gained (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsplay_def_rush_rank | double | National rank of the team's yards gained per play (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsgame_def_rush_rank | double | National rank of the team's yards gained per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| drivesgame_def_rush_rank | double | National rank of the team's drives per game on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| yardsdrive_def_rush_rank | double | National rank of the team's yards gained per drive on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| playsdrive_def_rush_rank | double | National rank of the team's plays run per drive on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| play_stuffed_def_rush_rank | double | National rank of the team's run-stuff rate – the share of rushes stopped for 0 or fewer yards on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| red_zone_success_def_rush_rank | double | National rank of the team's success rate on red-zone plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_success_def_rush_rank | double | National rank of the team's success rate on third-down plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| late_down_success_def_rush_rank | double | National rank of the team's success rate on late-down plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| third_down_distance_def_rush_rank | double | National rank of the team's average yards to go on third down on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| havoc_def_rush_rank | double | National rank of the team's havoc rate – the share of plays carrying the defensive-disruption flag on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| explosive_def_rush_rank | double | National rank of the team's explosive-play rate – the share of plays carrying the explosive flag on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| passrate_def_rush_rank | double | National rank of the team's share of plays that were pass plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| rushrate_def_rush_rank | double | National rank of the team's share of plays that were rush plays on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| nonExplosiveEpaPerPlay_def_rush_rank | double | National rank of the team's EPA per play with explosive plays excluded on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| line_yards_def_rush_rank | double | National rank of the team's average line yards credited to the offensive line on rushes on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| opportunity_rate_def_rush_rank | double | National rank of the team's opportunity rate – the share of rushes gaining 4 or more yards on rush plays with the team on defense (i.e. allowed to opponents), where 1 is best. |
| TEPA_margin_rush | double | Margin in total EPA summed over every play on rush plays: the team's offensive value minus the value it allowed on defense. |
| EPAplay_margin_rush | double | Margin in EPA per play on rush plays: the team's offensive value minus the value it allowed on defense. |
| EPAdrive_margin_rush | double | Margin in EPA per drive (total EPA divided by drives) on rush plays: the team's offensive value minus the value it allowed on defense. |
| EPAgame_margin_rush | double | Margin in EPA per game (total EPA divided by games) on rush plays: the team's offensive value minus the value it allowed on defense. |
| success_margin_rush | double | Margin in success rate – the share of plays flagged as successful by EPA on rush plays: the team's offensive value minus the value it allowed on defense. |
| yardsplay_margin_rush | double | Margin in yards gained per play (an interception counts as 0 yards) on rush plays: the team's offensive value minus the value it allowed on defense. |
| TEPA_margin_rush_rank | double | Margin in total EPA summed over every play on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAplay_margin_rush_rank | double | Margin in EPA per play on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAdrive_margin_rush_rank | double | Margin in EPA per drive (total EPA divided by drives) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| EPAgame_margin_rush_rank | double | Margin in EPA per game (total EPA divided by games) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| success_margin_rush_rank | double | Margin in success rate – the share of plays flagged as successful by EPA on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| yardsplay_margin_rush_rank | double | Margin in yards gained per play (an interception counts as 0 yards) on rush plays: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| havoc_EPAgame_off | double | EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps, with the team on offense. |
| havoc_EPAgame_def | double | EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps, with the team on defense (i.e. allowed to opponents). |
| havoc_EPAgame_margin | double | Margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps: the team's offensive value minus the value it allowed on defense. |
| expected_turnovers_off | double | Expected giveaways per game: half of every scrimmage fumble, plus interceptions at the season's national share of passes defensed (INT + PBU) that were intercepted, counted on the team's own plays. Breakups come from ESPN's game box passesDefended (breakups only, so passes defensed = INT + PD) in seasons where it covers at least 95% of team-games (2024 on), and from the play text otherwise. Lower is better. |
| expected_turnovers_def | double | Expected takeaways per game: half of every scrimmage fumble, plus interceptions at the season's national share of passes defensed (INT + PBU) that were intercepted, counted on opponents' plays against the team's defense. Breakups come from ESPN's game box passesDefended (breakups only, so passes defensed = INT + PD) in seasons where it covers at least 95% of team-games (2024 on), and from the play text otherwise. Higher is better. |
| expected_turnover_margin | double | Expected turnover margin per game: `expected_turnovers_def` minus `expected_turnovers_off` (expected takeaways minus expected giveaways). Higher is better. Spelled singular, like `turnover_margin`. |
| havoc_EPAgame_off_rank | double | National rank of the team's EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on offense, 1 is best. |
| havoc_EPAgame_def_rank | double | National rank of the team's EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on defense (i.e. allowed to opponents), 1 is best. |
| havoc_EPAgame_margin_rank | double | Margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps: the team's offensive value minus the value it allowed on defense. National rank of that margin, 1 = largest. |
| expected_turnovers_off_rank | double | National rank of `expected_turnovers_off`, where 1 is best (fewest expected giveaways per game). |
| expected_turnovers_def_rank | double | National rank of `expected_turnovers_def`, where 1 is best (most expected takeaways per game). |
| expected_turnover_margin_rank | double | National rank of `expected_turnover_margin`, 1 = largest margin. |
| turnover_luck_off | double | Offensive turnover luck in points per game: 5 points for every giveaway fewer than expected: 5 x (`expected_turnovers_off` minus `turnovers_off`). Positive = lucky. |
| turnover_luck_def | double | Defensive turnover luck in points per game: 5 points for every takeaway more than expected: 5 x (`turnovers_def` minus `expected_turnovers_def`). Positive = lucky. |
| turnover_luck | double | Turnover luck in points per game: 5 x (`turnover_margin` minus `expected_turnover_margin`), the part of the turnover margin the team's fumble and pass-defensed volume did not earn; `turnover_luck_off` plus `turnover_luck_def`. Positive = lucky. |
| turnover_luck_off_rank | double | National rank of `turnover_luck_off`, 1 = luckiest (largest). |
| turnover_luck_def_rank | double | National rank of `turnover_luck_def`, 1 = luckiest (largest). |
| turnover_luck_rank | double | National rank of `turnover_luck`, 1 = luckiest (largest). |
| fumbles_off | integer | The team's own fumbles and muffs over every play of the team's games, special teams included, less plays a penalty wiped out. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
| luck_fumble_rec_pct_off | double | Share (0 to 1) of the team's own fumbles it kept: 1 minus fumbles lost / `fumbles_off`. NA with no fumbles. Higher is luckier. |
| luck_fumble_rec_pct_off_n | integer | Sample size behind `luck_fumble_rec_pct_off`: the team's own fumbles, equal to `fumbles_off`. |
| fumbles_forced_def | integer | The opponents' fumbles and muffs over every play of the team's games, special teams included, less plays a penalty wiped out. Counts every opponent fumble, forced or not. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
| luck_fumble_rec_pct_def | double | Share (0 to 1) of the opponents' fumbles they lost to the team: opponents' fumbles lost / `fumbles_forced_def`. NA with no opponent fumbles. Higher is luckier. |
| luck_fumble_rec_pct_def_n | integer | Sample size behind `luck_fumble_rec_pct_def`: the opponents' fumbles, equal to `fumbles_forced_def`. |
| opp_fg_att_def | integer | Opponents' field-goal attempts against the team, less attempts a penalty nullified. A running count, not per game: the whole season, or the weeks up to `through_week` in the weekly table. |
| luck_opp_fg_pct_def | double | Opponents' field-goal percentage against the team, as a share (0 to 1): makes / `opp_fg_att_def`. NA with no attempts. Lower is luckier. |
| luck_opp_fg_pct_def_n | integer | Sample size behind `luck_opp_fg_pct_def`: the opponents' field-goal attempts, equal to `opp_fg_att_def`. |
| luck_fumble_rec_pct_off_rank | double | National rank of `luck_fumble_rec_pct_off`, 1 = luckiest (kept the largest share of its own fumbles). |
| luck_fumble_rec_pct_def_rank | double | National rank of `luck_fumble_rec_pct_def`, 1 = luckiest (took the largest share of the opponents' fumbles). |
| luck_opp_fg_pct_def_rank | double | National rank of `luck_opp_fg_pct_def`, 1 = luckiest (opponents made the smallest share of their field goals). |
| fbs_class | character | Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership (Notre Dame is classified with the power group). NA for teams outside FBS. |
| valid_games | integer | Number of the team's games that produced both an offensive and a defensive adjusted-EPA value; teams below two valid games are dropped from the adjusted ratings. |
| adj_off_epa | double | Offensive opponent-adjusted EPA per play from the ridge (RAPM-style) regression on offense/defense team indicators plus home field – cfbfastR's adjust_epa adjustment, fit in-sample across the season, so the value is descriptive of that window rather than predictive. |
| adj_def_epa | double | Defensive opponent-adjusted EPA per play from the ridge (RAPM-style) regression on offense/defense team indicators plus home field – cfbfastR's adjust_epa adjustment, fit in-sample across the season, so the value is descriptive of that window rather than predictive. Lower is better – it is EPA allowed. |
| off_strength_faced | double | Average strength of the opposing offenses the team's defense faced: the mean over its games of each opponent's ridge-fitted offensive EPA per play. Higher means a tougher slate. NA when the team has fewer than two valid games. |
| def_strength_faced | double | Average strength of the opposing defenses the team's offense faced: the mean over its games of the EPA per play each opponent's defense is fitted to allow. Lower means a tougher slate. NA when the team has fewer than two valid games. |
| net_adj_epa | double | Net opponent-adjusted EPA per play: adj_off_epa minus adj_def_epa. Higher is better. |
| adj_off_epa_rank | double | National rank of the team's adj_off_epa, where 1 is best. |
| adj_def_epa_rank | double | National rank of the team's adj_def_epa, where 1 is best (fewest EPA allowed). |
| net_adj_epa_rank | double | National rank of the team's net_adj_epa, 1 = largest net adjusted EPA. |
| off_strength_faced_rank | double | National rank of `off_strength_faced`, where 1 = toughest slate (the strongest opposing offenses). Ties share the best place (1, 2, 2, 4). |
| def_strength_faced_rank | double | National rank of `def_strength_faced`, where 1 = toughest slate (the strongest opposing defenses, i.e. the lowest `def_strength_faced`). Ties share the best place (1, 2, 2, 4). |
| playsgame_off_conf_pct | double | Percentile (0-100) of plays run per game with the team on offense among teams in the same conference, higher is better. |
| TEPA_off_conf_pct | double | Percentile (0-100) of total EPA summed over every play with the team on offense among teams in the same conference, higher is better. |
| EPAgame_off_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) with the team on offense among teams in the same conference, higher is better. |
| EPAplay_off_conf_pct | double | Percentile (0-100) of EPA per play with the team on offense among teams in the same conference, higher is better. |
| EPAdrive_off_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) with the team on offense among teams in the same conference, higher is better. |
| early_down_EPA_off_conf_pct | double | Percentile (0-100) of EPA per early-down play with the team on offense among teams in the same conference, higher is better. |
| success_off_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA with the team on offense among teams in the same conference, higher is better. |
| yards_off_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) with the team on offense among teams in the same conference, higher is better. |
| yardsplay_off_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) with the team on offense among teams in the same conference, higher is better. |
| yardsgame_off_conf_pct | double | Percentile (0-100) of yards gained per game with the team on offense among teams in the same conference, higher is better. |
| drivesgame_off_conf_pct | double | Percentile (0-100) of drives per game with the team on offense among teams in the same conference, higher is better. |
| yardsdrive_off_conf_pct | double | Percentile (0-100) of yards gained per drive with the team on offense among teams in the same conference, higher is better. |
| playsdrive_off_conf_pct | double | Percentile (0-100) of plays run per drive with the team on offense among teams in the same conference, higher is better. |
| play_stuffed_off_conf_pct | double | Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards with the team on offense among teams in the same conference, higher is better. |
| red_zone_success_off_conf_pct | double | Percentile (0-100) of success rate on red-zone plays with the team on offense among teams in the same conference, higher is better. |
| third_down_success_off_conf_pct | double | Percentile (0-100) of success rate on third-down plays with the team on offense among teams in the same conference, higher is better. |
| late_down_success_off_conf_pct | double | Percentile (0-100) of success rate on late-down plays with the team on offense among teams in the same conference, higher is better. |
| third_down_distance_off_conf_pct | double | Percentile (0-100) of average yards to go on third down with the team on offense among teams in the same conference, higher is better. |
| havoc_off_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag with the team on offense among teams in the same conference, higher is better. |
| turnovers_off_conf_pct | double | Percentile (0-100) of `turnovers_off` among teams in the same conference, higher is better. |
| explosive_off_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag with the team on offense among teams in the same conference, higher is better. |
| passrate_off_conf_pct | double | Percentile (0-100) of share of plays that were pass plays with the team on offense among teams in the same conference, higher is better. |
| rushrate_off_conf_pct | double | Percentile (0-100) of share of plays that were rush plays with the team on offense among teams in the same conference, higher is better. |
| nonExplosiveEpaPerPlay_off_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded with the team on offense among teams in the same conference, higher is better. |
| line_yards_off_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes with the team on offense among teams in the same conference, higher is better. |
| opportunity_rate_off_conf_pct | double | Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards with the team on offense among teams in the same conference, higher is better. |
| playsgame_def_conf_pct | double | Percentile (0-100) of plays run per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_def_conf_pct | double | Percentile (0-100) of total EPA summed over every play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAgame_def_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAplay_def_conf_pct | double | Percentile (0-100) of EPA per play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAdrive_def_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| early_down_EPA_def_conf_pct | double | Percentile (0-100) of EPA per early-down play with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| success_def_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yards_def_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsplay_def_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsgame_def_conf_pct | double | Percentile (0-100) of yards gained per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| drivesgame_def_conf_pct | double | Percentile (0-100) of drives per game with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsdrive_def_conf_pct | double | Percentile (0-100) of yards gained per drive with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| playsdrive_def_conf_pct | double | Percentile (0-100) of plays run per drive with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| play_stuffed_def_conf_pct | double | Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| red_zone_success_def_conf_pct | double | Percentile (0-100) of success rate on red-zone plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_success_def_conf_pct | double | Percentile (0-100) of success rate on third-down plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| late_down_success_def_conf_pct | double | Percentile (0-100) of success rate on late-down plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_distance_def_conf_pct | double | Percentile (0-100) of average yards to go on third down with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| havoc_def_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| turnovers_def_conf_pct | double | Percentile (0-100) of `turnovers_def` among teams in the same conference, higher is better. |
| explosive_def_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| passrate_def_conf_pct | double | Percentile (0-100) of share of plays that were pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| rushrate_def_conf_pct | double | Percentile (0-100) of share of plays that were rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| nonExplosiveEpaPerPlay_def_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| line_yards_def_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| opportunity_rate_def_conf_pct | double | Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_margin_conf_pct | double | Percentile (0-100) of the margin in total EPA summed over every play (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAplay_margin_conf_pct | double | Percentile (0-100) of the margin in EPA per play (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAdrive_margin_conf_pct | double | Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAgame_margin_conf_pct | double | Percentile (0-100) of the margin in EPA per game (total EPA divided by games) (offense minus defense allowed) among teams in the same conference, higher is better. |
| success_margin_conf_pct | double | Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA (offense minus defense allowed) among teams in the same conference, higher is better. |
| yardsplay_margin_conf_pct | double | Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) (offense minus defense allowed) among teams in the same conference, higher is better. |
| explosive_margin_conf_pct | double | Percentile (0-100) of the margin in explosive-play rate: the share of plays carrying the explosive flag (offense minus defense allowed) among teams in the same conference, higher is better. |
| turnover_margin_conf_pct | double | Percentile (0-100) of `turnover_margin` among teams in the same conference, higher is better. |
| havoc_margin_conf_pct | double | Percentile (0-100) of `havoc_margin` (the rate the defense created minus the rate the offense allowed) among teams in the same conference, higher is better. |
| available_yards_pct_off_conf_pct | double | Percentile (0-100) of `available_yards_pct_off` among teams in the same conference, higher is better. |
| pts_per_opp_off_conf_pct | double | Percentile (0-100) of `pts_per_opp_off` among teams in the same conference, higher is better. |
| pts_per_drive_off_conf_pct | double | Percentile (0-100) of `pts_per_drive_off` among teams in the same conference, higher is better. |
| start_position_off_conf_pct | double | Percentile (0-100) of average drive start position, measured in yards from the opponent goal line with the team on offense among teams in the same conference, higher is better. |
| drive_start_ep_off_conf_pct | double | Percentile (0-100) of average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on offense among teams in the same conference, higher is better. |
| available_yards_pct_def_conf_pct | double | Percentile (0-100) of `available_yards_pct_def` among teams in the same conference, higher is better. |
| pts_per_opp_def_conf_pct | double | Percentile (0-100) of `pts_per_opp_def` among teams in the same conference, higher is better. |
| pts_per_drive_def_conf_pct | double | Percentile (0-100) of `pts_per_drive_def` among teams in the same conference, higher is better. |
| start_position_def_conf_pct | double | Percentile (0-100) of average drive start position, measured in yards from the opponent goal line with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| drive_start_ep_def_conf_pct | double | Percentile (0-100) of average expected points (EP) at the first snap of a drive, over the drives the side owned with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| total_available_yards_margin_conf_pct | double | Percentile (0-100) of `total_available_yards_margin` among teams in the same conference, higher is better. |
| total_gained_yards_margin_conf_pct | double | Percentile (0-100) of `total_gained_yards_margin` among teams in the same conference, higher is better. |
| available_yards_pct_margin_conf_pct | double | Percentile (0-100) of `available_yards_pct_margin` among teams in the same conference, higher is better. |
| pts_per_opp_margin_conf_pct | double | Percentile (0-100) of `pts_per_opp_margin` among teams in the same conference, higher is better. |
| pts_per_drive_margin_conf_pct | double | Percentile (0-100) of `pts_per_drive_margin` among teams in the same conference, higher is better. |
| drive_start_ep_margin_conf_pct | double | Percentile (0-100) of the margin in average expected points (EP) at the first snap of a drive, over the drives the side owned (offense minus defense allowed) among teams in the same conference, higher is better. |
| start_position_margin_conf_pct | double | Percentile (0-100) of `start_position_margin` (own average start minus the opponents', in yards from each team's own goal line) among teams in the same conference, higher is better. |
| playsgame_off_pass_conf_pct | double | Percentile (0-100) of plays run per game on pass plays with the team on offense among teams in the same conference, higher is better. |
| TEPA_off_pass_conf_pct | double | Percentile (0-100) of total EPA summed over every play on pass plays with the team on offense among teams in the same conference, higher is better. |
| EPAgame_off_pass_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) on pass plays with the team on offense among teams in the same conference, higher is better. |
| EPAplay_off_pass_conf_pct | double | Percentile (0-100) of EPA per play on pass plays with the team on offense among teams in the same conference, higher is better. |
| EPAdrive_off_pass_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) on pass plays with the team on offense among teams in the same conference, higher is better. |
| early_down_EPA_off_pass_conf_pct | double | Percentile (0-100) of EPA per early-down play on pass plays with the team on offense among teams in the same conference, higher is better. |
| success_off_pass_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on pass plays with the team on offense among teams in the same conference, higher is better. |
| yards_off_pass_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) on pass plays with the team on offense among teams in the same conference, higher is better. |
| yardsplay_off_pass_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on pass plays with the team on offense among teams in the same conference, higher is better. |
| yardsgame_off_pass_conf_pct | double | Percentile (0-100) of yards gained per game on pass plays with the team on offense among teams in the same conference, higher is better. |
| drivesgame_off_pass_conf_pct | double | Percentile (0-100) of drives per game on pass plays with the team on offense among teams in the same conference, higher is better. |
| yardsdrive_off_pass_conf_pct | double | Percentile (0-100) of yards gained per drive on pass plays with the team on offense among teams in the same conference, higher is better. |
| playsdrive_off_pass_conf_pct | double | Percentile (0-100) of plays run per drive on pass plays with the team on offense among teams in the same conference, higher is better. |
| play_stuffed_off_pass_conf_pct | double | Percentile (0-100) of run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on offense among teams in the same conference, higher is better. |
| red_zone_success_off_pass_conf_pct | double | Percentile (0-100) of success rate on red-zone plays on pass plays with the team on offense among teams in the same conference, higher is better. |
| third_down_success_off_pass_conf_pct | double | Percentile (0-100) of success rate on third-down plays on pass plays with the team on offense among teams in the same conference, higher is better. |
| late_down_success_off_pass_conf_pct | double | Percentile (0-100) of success rate on late-down plays on pass plays with the team on offense among teams in the same conference, higher is better. |
| third_down_distance_off_pass_conf_pct | double | Percentile (0-100) of average yards to go on third down on pass plays with the team on offense among teams in the same conference, higher is better. |
| havoc_off_pass_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on pass plays with the team on offense among teams in the same conference, higher is better. |
| explosive_off_pass_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on pass plays with the team on offense among teams in the same conference, higher is better. |
| passrate_off_pass_conf_pct | double | Percentile (0-100) of share of plays that were pass plays on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
| rushrate_off_pass_conf_pct | double | Percentile (0-100) of share of plays that were rush plays on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
| nonExplosiveEpaPerPlay_off_pass_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded on pass plays with the team on offense among teams in the same conference, higher is better. |
| line_yards_off_pass_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes on pass plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
| opportunity_rate_off_pass_conf_pct | double | Percentile (0-100) of opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on offense among teams in the same conference, higher is better. |
| playsgame_def_pass_conf_pct | double | Percentile (0-100) of plays run per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_def_pass_conf_pct | double | Percentile (0-100) of total EPA summed over every play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAgame_def_pass_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAplay_def_pass_conf_pct | double | Percentile (0-100) of EPA per play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAdrive_def_pass_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| early_down_EPA_def_pass_conf_pct | double | Percentile (0-100) of EPA per early-down play on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| success_def_pass_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yards_def_pass_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsplay_def_pass_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsgame_def_pass_conf_pct | double | Percentile (0-100) of yards gained per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| drivesgame_def_pass_conf_pct | double | Percentile (0-100) of drives per game on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsdrive_def_pass_conf_pct | double | Percentile (0-100) of yards gained per drive on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| playsdrive_def_pass_conf_pct | double | Percentile (0-100) of plays run per drive on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| play_stuffed_def_pass_conf_pct | double | Percentile (0-100) of run-stuff rate (always NA: only rushes carry the stuffed flag) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| red_zone_success_def_pass_conf_pct | double | Percentile (0-100) of success rate on red-zone plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_success_def_pass_conf_pct | double | Percentile (0-100) of success rate on third-down plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| late_down_success_def_pass_conf_pct | double | Percentile (0-100) of success rate on late-down plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_distance_def_pass_conf_pct | double | Percentile (0-100) of average yards to go on third down on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| havoc_def_pass_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| explosive_def_pass_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| passrate_def_pass_conf_pct | double | Percentile (0-100) of share of plays that were pass plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
| rushrate_def_pass_conf_pct | double | Percentile (0-100) of share of plays that were rush plays on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
| nonExplosiveEpaPerPlay_def_pass_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| line_yards_def_pass_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
| opportunity_rate_def_pass_conf_pct | double | Percentile (0-100) of opportunity rate (always NA: only rushes carry the opportunity flag) on pass plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_margin_pass_conf_pct | double | Percentile (0-100) of the margin in total EPA summed over every play on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAplay_margin_pass_conf_pct | double | Percentile (0-100) of the margin in EPA per play on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAdrive_margin_pass_conf_pct | double | Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAgame_margin_pass_conf_pct | double | Percentile (0-100) of the margin in EPA per game (total EPA divided by games) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| success_margin_pass_conf_pct | double | Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| yardsplay_margin_pass_conf_pct | double | Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) on pass plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| playsgame_off_rush_conf_pct | double | Percentile (0-100) of plays run per game on rush plays with the team on offense among teams in the same conference, higher is better. |
| TEPA_off_rush_conf_pct | double | Percentile (0-100) of total EPA summed over every play on rush plays with the team on offense among teams in the same conference, higher is better. |
| EPAgame_off_rush_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) on rush plays with the team on offense among teams in the same conference, higher is better. |
| EPAplay_off_rush_conf_pct | double | Percentile (0-100) of EPA per play on rush plays with the team on offense among teams in the same conference, higher is better. |
| EPAdrive_off_rush_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) on rush plays with the team on offense among teams in the same conference, higher is better. |
| early_down_EPA_off_rush_conf_pct | double | Percentile (0-100) of EPA per early-down play on rush plays with the team on offense among teams in the same conference, higher is better. |
| success_off_rush_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on rush plays with the team on offense among teams in the same conference, higher is better. |
| yards_off_rush_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) on rush plays with the team on offense among teams in the same conference, higher is better. |
| yardsplay_off_rush_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on rush plays with the team on offense among teams in the same conference, higher is better. |
| yardsgame_off_rush_conf_pct | double | Percentile (0-100) of yards gained per game on rush plays with the team on offense among teams in the same conference, higher is better. |
| drivesgame_off_rush_conf_pct | double | Percentile (0-100) of drives per game on rush plays with the team on offense among teams in the same conference, higher is better. |
| yardsdrive_off_rush_conf_pct | double | Percentile (0-100) of yards gained per drive on rush plays with the team on offense among teams in the same conference, higher is better. |
| playsdrive_off_rush_conf_pct | double | Percentile (0-100) of plays run per drive on rush plays with the team on offense among teams in the same conference, higher is better. |
| play_stuffed_off_rush_conf_pct | double | Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards on rush plays with the team on offense among teams in the same conference, higher is better. |
| red_zone_success_off_rush_conf_pct | double | Percentile (0-100) of success rate on red-zone plays on rush plays with the team on offense among teams in the same conference, higher is better. |
| third_down_success_off_rush_conf_pct | double | Percentile (0-100) of success rate on third-down plays on rush plays with the team on offense among teams in the same conference, higher is better. |
| late_down_success_off_rush_conf_pct | double | Percentile (0-100) of success rate on late-down plays on rush plays with the team on offense among teams in the same conference, higher is better. |
| third_down_distance_off_rush_conf_pct | double | Percentile (0-100) of average yards to go on third down on rush plays with the team on offense among teams in the same conference, higher is better. |
| havoc_off_rush_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on rush plays with the team on offense among teams in the same conference, higher is better. |
| explosive_off_rush_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on rush plays with the team on offense among teams in the same conference, higher is better. |
| passrate_off_rush_conf_pct | double | Percentile (0-100) of share of plays that were pass plays on rush plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
| rushrate_off_rush_conf_pct | double | Percentile (0-100) of share of plays that were rush plays on rush plays with the team on offense among teams in the same conference, higher is better. NA in every season. |
| nonExplosiveEpaPerPlay_off_rush_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded on rush plays with the team on offense among teams in the same conference, higher is better. |
| line_yards_off_rush_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes on rush plays with the team on offense among teams in the same conference, higher is better. |
| opportunity_rate_off_rush_conf_pct | double | Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards on rush plays with the team on offense among teams in the same conference, higher is better. |
| playsgame_def_rush_conf_pct | double | Percentile (0-100) of plays run per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_def_rush_conf_pct | double | Percentile (0-100) of total EPA summed over every play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAgame_def_rush_conf_pct | double | Percentile (0-100) of EPA per game (total EPA divided by games) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAplay_def_rush_conf_pct | double | Percentile (0-100) of EPA per play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| EPAdrive_def_rush_conf_pct | double | Percentile (0-100) of EPA per drive (total EPA divided by drives) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| early_down_EPA_def_rush_conf_pct | double | Percentile (0-100) of EPA per early-down play on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| success_def_rush_conf_pct | double | Percentile (0-100) of success rate: the share of plays flagged as successful by EPA on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yards_def_rush_conf_pct | double | Percentile (0-100) of total yards gained (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsplay_def_rush_conf_pct | double | Percentile (0-100) of yards gained per play (an interception counts as 0 yards) on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsgame_def_rush_conf_pct | double | Percentile (0-100) of yards gained per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| drivesgame_def_rush_conf_pct | double | Percentile (0-100) of drives per game on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| yardsdrive_def_rush_conf_pct | double | Percentile (0-100) of yards gained per drive on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| playsdrive_def_rush_conf_pct | double | Percentile (0-100) of plays run per drive on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| play_stuffed_def_rush_conf_pct | double | Percentile (0-100) of run-stuff rate: the share of rushes stopped for 0 or fewer yards on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| red_zone_success_def_rush_conf_pct | double | Percentile (0-100) of success rate on red-zone plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_success_def_rush_conf_pct | double | Percentile (0-100) of success rate on third-down plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| late_down_success_def_rush_conf_pct | double | Percentile (0-100) of success rate on late-down plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| third_down_distance_def_rush_conf_pct | double | Percentile (0-100) of average yards to go on third down on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| havoc_def_rush_conf_pct | double | Percentile (0-100) of havoc rate: the share of plays carrying the defensive-disruption flag on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| explosive_def_rush_conf_pct | double | Percentile (0-100) of explosive-play rate: the share of plays carrying the explosive flag on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| passrate_def_rush_conf_pct | double | Percentile (0-100) of share of plays that were pass plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
| rushrate_def_rush_conf_pct | double | Percentile (0-100) of share of plays that were rush plays on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. NA in every season. |
| nonExplosiveEpaPerPlay_def_rush_conf_pct | double | Percentile (0-100) of EPA per play with explosive plays excluded on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| line_yards_def_rush_conf_pct | double | Percentile (0-100) of average line yards credited to the offensive line on rushes on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| opportunity_rate_def_rush_conf_pct | double | Percentile (0-100) of opportunity rate: the share of rushes gaining 4 or more yards on rush plays with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| TEPA_margin_rush_conf_pct | double | Percentile (0-100) of the margin in total EPA summed over every play on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAplay_margin_rush_conf_pct | double | Percentile (0-100) of the margin in EPA per play on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAdrive_margin_rush_conf_pct | double | Percentile (0-100) of the margin in EPA per drive (total EPA divided by drives) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| EPAgame_margin_rush_conf_pct | double | Percentile (0-100) of the margin in EPA per game (total EPA divided by games) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| success_margin_rush_conf_pct | double | Percentile (0-100) of the margin in success rate: the share of plays flagged as successful by EPA on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| yardsplay_margin_rush_conf_pct | double | Percentile (0-100) of the margin in yards gained per play (an interception counts as 0 yards) on rush plays (offense minus defense allowed) among teams in the same conference, higher is better. |
| havoc_EPAgame_off_conf_pct | double | Percentile (0-100) of EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on offense among teams in the same conference, higher is better. |
| havoc_EPAgame_def_conf_pct | double | Percentile (0-100) of EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps with the team on defense (i.e. allowed to opponents) among teams in the same conference, higher is better. |
| havoc_EPAgame_margin_conf_pct | double | Percentile (0-100) of the margin in EPA per game on havoc-flagged plays: the EPA cost of the disruption to the offense on those snaps (offense minus defense allowed) among teams in the same conference, higher is better. |
| expected_turnovers_off_conf_pct | double | Percentile (0-100) of `expected_turnovers_off` among teams in the same conference, higher is better. |
| expected_turnovers_def_conf_pct | double | Percentile (0-100) of `expected_turnovers_def` among teams in the same conference, higher is better. |
| expected_turnover_margin_conf_pct | double | Percentile (0-100) of `expected_turnover_margin` among teams in the same conference, higher is better. |
| turnover_luck_off_conf_pct | double | Percentile (0-100) of `turnover_luck_off` among teams in the same conference, higher is better. |
| turnover_luck_def_conf_pct | double | Percentile (0-100) of `turnover_luck_def` among teams in the same conference, higher is better. |
| turnover_luck_conf_pct | double | Percentile (0-100) of `turnover_luck` among teams in the same conference, higher is better. |
| luck_fumble_rec_pct_off_conf_pct | double | Percentile (0-100) of `luck_fumble_rec_pct_off` among teams in the same conference, higher is better. |
| luck_fumble_rec_pct_def_conf_pct | double | Percentile (0-100) of `luck_fumble_rec_pct_def` among teams in the same conference, higher is better. |
| luck_opp_fg_pct_def_conf_pct | double | Percentile (0-100) of `luck_opp_fg_pct_def` among teams in the same conference, higher is better. |
| adj_off_epa_conf_pct | double | Percentile (0-100) of `adj_off_epa` among teams in the same conference, higher is better. |
| adj_def_epa_conf_pct | double | Percentile (0-100) of `adj_def_epa` among teams in the same conference, higher is better. |
| net_adj_epa_conf_pct | double | Percentile (0-100) of `net_adj_epa` among teams in the same conference, higher is better. |
| off_strength_faced_conf_pct | double | Percentile (0-100) of `off_strength_faced` among teams in the same conference, higher is better. |
| def_strength_faced_conf_pct | double | Percentile (0-100) of `def_strength_faced` among teams in the same conference, higher is better. |
| deserved_wins | double | Sum of the team's paper_share over the games in the row's span: the wins the Paper Index says its play earned (sportsdataverse.analytics.paper_index.deserved_wins). |
| luck_wins | double | wins minus `deserved_wins`; positive means the team won more games than its play deserved. |
| luck_z | double | `luck_wins` / sqrt(sum(p \* (1 - p))) over the team's game shares p: luck in standard deviations of a sum of independent Bernoulli(p) wins; NA when that variance is 0. |
| luck_wins_rank | double | National rank of `luck_wins`, 1 = the most wins above what its play deserved. |
| luck_z_rank | double | National rank of `luck_z`, 1 = the luckiest in standard deviations. |
| paper_index_games_n | integer | Games in the row's span that the Paper Index scored for the team (completed, not tied, both sides at least 20 scrimmage snaps); `deserved_wins` and luck are sums over these games. |
| paper_index_span | character | Where the season sits relative to the Paper Index fit (sportsdataverse.analytics.paper_index TRAIN_SEASONS / HOLDOUT_SEASONS): train (in-sample, its games were part of the fit), holdout (scored out of sample) or out_of_span (scored, never seen by the fit). |
| paper_index_wins | integer | Games the team actually won among the `paper_index_games_n` the Paper Index scored, the result `deserved_wins` is set against (0 when the team has no scored game). |
| through_week | integer | Weekly frame only. Regular-season week this cumulative snapshot covers – the row reflects the team's state through the end of that week. One asset holds every week, so filter on this column. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_team_summaries(2004))
#> ── college football team season summaries from the SportsDataverse data repo ───
#> ℹ Data updated: 2026-12-31 17:36:42 UTC
#> # A tibble: 118 × 804
#>    team_id pos_team     division conference season passrate_off_n rushrate_off_n
#>      <int> <chr>        <chr>    <chr>       <int>          <int>          <int>
#>  1     103 Boston Coll… fbs      Big East     2004            785            785
#>  2      12 Arizona      fbs      Pac-10       2004            629            629
#>  3     120 Maryland     fbs      ACC          2004            738            738
#>  4     127 Michigan St… fbs      Big Ten      2004            895            895
#>  5     130 Michigan     fbs      Big Ten      2004            815            815
#>  6     135 Minnesota    fbs      Big Ten      2004            690            690
#>  7     142 Missouri     fbs      Big 12       2004            830            830
#>  8     145 Ole Miss     fbs      SEC          2004            784            784
#>  9     150 Duke         fbs      ACC          2004            559            559
#> 10     151 East Caroli… fbs      Conferenc…   2004            280            280
#> # ℹ 108 more rows
#> # ℹ 797 more variables: havoc_off_n <int>, explosive_off_n <int>,
#> #   EPAplay_off_n <int>, yardsplay_off_n <int>, play_stuffed_off_n <int>,
#> #   success_off_n <int>, red_zone_success_off_n <int>,
#> #   third_down_success_off_n <int>, third_down_distance_off_n <int>,
#> #   late_down_success_off_n <int>, early_down_EPA_off_n <int>,
#> #   nonExplosiveEpaPerPlay_off_n <int>, line_yards_off_n <int>, …
# }
# \donttest{
  try(load_cfb_team_summaries_weekly(2004))
#> ── college football weekly team summaries from the SportsDataverse data repo ───
#> ℹ Data updated: 2026-12-31 17:36:43 UTC
#> # A tibble: 1,585 × 805
#>    team_id pos_team     division conference season passrate_off_n rushrate_off_n
#>      <int> <chr>        <chr>    <chr>       <int>          <int>          <int>
#>  1     259 Virginia Te… fbs      ACC          2004             63             63
#>  2      30 USC          fbs      Pac-10       2004             58             58
#>  3     103 Boston Coll… fbs      Big East     2004             67             67
#>  4     120 Maryland     fbs      ACC          2004             68             68
#>  5     127 Michigan St… fbs      Big Ten      2004             62             62
#>  6     130 Michigan     fbs      Big Ten      2004             68             68
#>  7     135 Minnesota    fbs      Big Ten      2004             81             81
#>  8     142 Missouri     fbs      Big 12       2004             58             58
#>  9     145 Ole Miss     fbs      SEC          2004             61             61
#> 10     150 Duke         fbs      ACC          2004             61             61
#> # ℹ 1,575 more rows
#> # ℹ 798 more variables: havoc_off_n <int>, explosive_off_n <int>,
#> #   EPAplay_off_n <int>, yardsplay_off_n <int>, play_stuffed_off_n <int>,
#> #   success_off_n <int>, red_zone_success_off_n <int>,
#> #   third_down_success_off_n <int>, third_down_distance_off_n <int>,
#> #   late_down_success_off_n <int>, early_down_EPA_off_n <int>,
#> #   nonExplosiveEpaPerPlay_off_n <int>, line_yards_off_n <int>, …
# }
```

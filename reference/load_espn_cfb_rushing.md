# **Load college football rushing EPA splits from the SportsDataverse data repo**

Loads season-level rushing EPA splits – one row per team (offense and
defense views) with rush EPA, success, line yards, and stuff-rate
aggregates. Published to the `espn_cfb_rushing` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_rushing(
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

In the percentile columns (`_pct`, `_pos_pct`) higher is always better,
also where a low value is good; the best of n players scores
`100 * n / (n + 1)`, less in a tie. `_pos_pct` compares players of the
same `position_group`, from 2014, and is NA where fewer than 10 of them
qualify. An `_n` column is 0 where its value is NA.

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | integer | ESPN team id. |
| pos_team | character | Name of the team the row describes. |
| division | character | Division of the team, such as "fbs". |
| conference | character | Conference of the team. |
| season | integer | Season (4-digit year). |
| player_id | integer | ESPN athlete id of the player; negative when the plays are filed to the team. |
| rusher_player_name | character | Display name of the ball carrier on a rush – the FIRST participant in that role on the play. |
| plays | integer | Rushing plays counted for the season. |
| games | integer | Number of games counted. |
| team_games | integer | Games the team played, used as the per-game denominator. |
| TEPA | double | Total EPA summed over every play. |
| EPAplay | double | EPA generated per play. |
| yards | integer | Total rushing yards for the season. |
| success | double | Success rate across the team plays. |
| rushing_td | double | Rushing touchdowns. |
| fumbles | double | Count of the ball carrier's rush attempts across the season whose play text mentions a fumble by either team. |
| playsgame | double | Plays per game. |
| EPAgame | double | EPA generated per game. |
| yardsplay | double | Yards per play. |
| yardsgame | double | Yards per game. |
| dispersion_games | integer | Games with at least one carry by the rusher: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
| EPAplay_sd | double | Population standard deviation (ddof=0) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`. NA below 3 games. |
| EPAplay_p10 | double | 10th percentile (the floor) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
| EPAplay_p90 | double | 90th percentile (the ceiling) of the rusher's per-game EPA per play (a game's EPA summed over the rusher's carries, divided by those carries), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
| boom_rate | double | Share of `dispersion_games` in which the rusher's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
| bust_rate | double | Share of `dispersion_games` in which the rusher's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
| line_yards_share | double | Share of the rusher's carries that gained 4 or fewer yards, losses included (the line-yards tier of Football Outsiders' cut-points), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
| second_level_share | double | Share of the rusher's carries that gained 5 to 10 yards (the second-level tier), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
| open_field_share | double | Share of the rusher's carries that gained 11 or more yards (the open-field tier), on the carry's own yds_rushed (penalty yardage excluded), over carries with a recorded yds_rushed; `line_yards_share` + `second_level_share` + `open_field_share` = 1. |
| stuff_rate | double | Share of the rusher's carries for 0 or fewer yards, over carries with a recorded yds_rushed. A stuff is also a line-yards-tier carry. |
| EPAplay_one_score | double | EPA per carry on the rusher's carries with the offense within 8 points either way at the snap (`pos_score_diff_start`, the margin before the play). NA when there were none. |
| EPAplay_one_score_n | integer | Sample size behind `EPAplay_one_score`: the number of carries with the offense within 8 points either way at the snap the rusher's value is computed over. |
| EPAplay_not_one_score | double | EPA per carry on the rusher's carries with the offense more than 8 points ahead or behind at the snap (`pos_score_diff_start`). NA when there were none. |
| EPAplay_not_one_score_n | integer | Sample size behind `EPAplay_not_one_score`: the number of carries with the offense more than 8 points ahead or behind at the snap the rusher's value is computed over. |
| TEPA_rank | double | National rank of the team's total EPA summed over every play, where 1 is best. |
| EPAgame_rank | double | National rank of the team's EPA generated per game, where 1 is best. |
| EPAplay_rank | double | National rank of the team's EPA generated per play, where 1 is best. |
| success_rank | double | National rank of the team's success rate across the team plays, where 1 is best. |
| plays_rank | double | Ordinal rank of the player's plays among qualifying players that season; ties share a fractional rank. |
| yards_rank | double | National rank of the team's total yards, where 1 is best. |
| rushing_td_rank | double | Ordinal rank of the player's rushing touchdowns among qualifying players that season; ties share a fractional rank. |
| fumbles_rank | double | Ordinal rank of the player's fumbles among qualifying players that season; ties share a fractional rank. From 2005. |
| yardsplay_rank | double | National rank of the team's yards per play, where 1 is best. |
| yardsgame_rank | double | National rank of the team's yards per game, where 1 is best. |
| boom_rate_rank | double | Rank of the rusher's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game, 1 is best. |
| stuff_rate_rank | double | Rank of the rusher's stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game, 1 is best. |
| TEPA_pct | double | Percentile position (0-100) of the player's total EPA among qualifying players that season. |
| EPAgame_pct | double | Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
| EPAplay_pct | double | Percentile position (0-100) of the player's EPA per play among qualifying players that season. |
| success_pct | double | Percentile position (0-100) of the player's success rate among qualifying players that season. |
| plays_pct | double | Percentile position (0-100) of the player's plays among qualifying players that season. |
| yards_pct | double | Percentile position (0-100) of the player's yards among qualifying players that season. |
| rushing_td_pct | double | Percentile position (0-100) of the player's rushing touchdowns among qualifying players that season. |
| fumbles_pct | double | Percentile position (0-100) of the player's fumbles among qualifying players that season. From 2005. |
| yardsplay_pct | double | Percentile position (0-100) of the player's yards per play among qualifying players that season. |
| yardsgame_pct | double | Percentile position (0-100) of the player's yards per game among qualifying players that season. |
| boom_rate_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game, higher is better. |
| stuff_rate_pct | double | Percentile (0-100) of stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game, higher is better. |
| EPAplay_n | integer | Sample size behind `EPAplay`: the number of carries the rusher's value is computed over. |
| success_n | integer | Sample size behind success: the number of carries the rusher's value is computed over. |
| yardsplay_n | integer | Sample size behind `yardsplay`: the number of carries the rusher's value is computed over. |
| EPAgame_n | integer | Sample size behind `EPAgame`: the number of games the rusher's value is computed over. |
| yardsgame_n | integer | Sample size behind `yardsgame`: the number of games the rusher's value is computed over. |
| playsgame_n | integer | Sample size behind `playsgame`: the number of games the rusher's value is computed over. |
| fbs_class | character | Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
| position_group | character | Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the \_pos_pct columns. From 2014. |
| TEPA_pos_pct | double | Percentile (0-100) of total EPA summed over every play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| EPAgame_pos_pct | double | Percentile (0-100) of EPA generated per game among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| EPAplay_pos_pct | double | Percentile (0-100) of EPA generated per play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| success_pos_pct | double | Percentile (0-100) of success rate across their plays among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| plays_pos_pct | double | Percentile (0-100) of plays among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| yards_pos_pct | double | Percentile (0-100) of total yards among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| rushing_td_pos_pct | double | Percentile (0-100) of rushing touchdowns among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| fumbles_pos_pct | double | Percentile (0-100) of fumbles among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| yardsplay_pos_pct | double | Percentile (0-100) of yards per play among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| yardsgame_pos_pct | double | Percentile (0-100) of yards per game among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| boom_rate_pos_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |
| stuff_rate_pos_pct | double | Percentile (0-100) of stuff rate (share of carries for 0 or fewer yards) among rushers clearing the leaderboard minimum of 6.25 plays per team game in the same `position_group`, higher is better. From 2014. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_rushing(2004))
#> ── college football rushing EPA splits from the SportsDataverse data repo ──────
#> ℹ Data updated: 2027-01-01 03:27:40 UTC
#> # A tibble: 1,121 × 78
#>    team_id pos_team      division conference season player_id rusher_player_name
#>      <int> <chr>         <chr>    <chr>       <int>     <int> <chr>             
#>  1      21 San Diego St… fbs      Mountain …   2004    147789 Brett Swain       
#>  2      52 Florida State fbs      ACC          2004    116842 Willie Reid       
#>  3     202 Tulsa         fbs      Western A…   2004    147941 Brandon Diles     
#>  4      41 Connecticut   fbs      Big East     2004    127174 Jon Wholley       
#>  5      87 Notre Dame    fbs      FBS Indep…   2004    161739 Darius Walker     
#>  6     164 Rutgers       fbs      Big East     2004    146317 Terrence Shawell  
#>  7     254 Utah          fbs      Mountain …   2004    134661 Steve Savoy       
#>  8    2309 Kent State    fbs      Mid-Ameri…   2004    116199 Joshua Cribbs     
#>  9    2751 Wyoming       fbs      Mountain …   2004    136977 Josh Barge        
#> 10    2032 Arkansas Sta… fbs      Sun Belt     2004    150596 Shermar Bracey    
#> # ℹ 1,111 more rows
#> # ℹ 71 more variables: plays <int>, games <int>, team_games <int>, TEPA <dbl>,
#> #   EPAplay <dbl>, yards <int>, success <dbl>, rushing_td <dbl>, fumbles <dbl>,
#> #   playsgame <dbl>, EPAgame <dbl>, yardsplay <dbl>, yardsgame <dbl>,
#> #   dispersion_games <int>, EPAplay_sd <dbl>, EPAplay_p10 <dbl>,
#> #   EPAplay_p90 <dbl>, boom_rate <dbl>, bust_rate <dbl>,
#> #   line_yards_share <dbl>, second_level_share <dbl>, open_field_share <dbl>, …
# }
```

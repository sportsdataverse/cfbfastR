# **Load college football passing EPA splits from the SportsDataverse data repo**

Loads season-level passing EPA splits – one row per team (offense and
defense views) with dropback EPA, success, and explosiveness aggregates.
Published to the `espn_cfb_passing` release tag on the
sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_passing(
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
| passer_player_name | character | Display name of the passer – the FIRST participant in that role on the play. |
| plays | integer | Passing plays counted for the season. |
| games | integer | Number of games counted. |
| team_games | integer | Games the team played, used as the per-game denominator. |
| TEPA | double | Total EPA summed over every play. |
| EPAplay | double | EPA generated per play. |
| yards | double | Total passing yards for the season. |
| success | double | Success rate over the passer's dropbacks (completions, incompletions, sacks and interceptions), like EPAplay. A sack keeps its own success value; an interception is never a success. |
| comp | double | Completed passes. |
| att | double | Pass attempts thrown. |
| comppct | double | Completion percentage. |
| passing_td | double | Passing touchdowns. |
| playsgame | double | Plays per game. |
| EPAgame | double | EPA generated per game. |
| yardsplay | double | Yards per play. |
| yardsgame | double | Yards per game. |
| sacked | integer | Times the passer was sacked. |
| sack_yds | integer | Yards lost to sacks. |
| sack_epa | double | EPA lost on the sacks the team's passers took – the expected-points cost of those plays. |
| pass_int | integer | Interceptions thrown. |
| int_epa | double | EPA lost on the team's interceptions thrown – the expected-points cost of the turnovers, not a count. |
| detmer | double | Detmer rating – the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition. |
| detmergame | double | Detmer rating expressed per game. |
| dropbacks | double | Dropbacks taken by the passer. |
| yards_per_att | double | Passing yards per throw: yards / (att + `pass_int`), since att leaves interceptions out. Sacks do not count as throws. NA for a passer with no throw (162 of 11,723 player-seasons, 2004-2026). |
| sack_adj_yards | double | Passing yards adjusted for sack yardage lost. |
| yardsdropback | double | Yards per dropback. |
| dispersion_games | integer | Games with at least one dropback by the passer: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
| EPAplay_sd | double | Population standard deviation (ddof=0) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`. NA below 3 games. |
| EPAplay_p10 | double | 10th percentile (the floor) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
| EPAplay_p90 | double | 90th percentile (the ceiling) of the passer's per-game EPA per play (a game's EPA summed over the passer's dropbacks, divided by those dropbacks), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. |
| boom_rate | double | Share of `dispersion_games` in which the passer's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
| bust_rate | double | Share of `dispersion_games` in which the passer's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. |
| TEPA_rank | double | National rank of the team's total EPA summed over every play, where 1 is best. |
| EPAgame_rank | double | National rank of the team's EPA generated per game, where 1 is best. |
| EPAplay_rank | double | National rank of the team's EPA generated per play, where 1 is best. |
| success_rank | double | Rank of the passer's success rate over dropbacks among passers clearing the leaderboard minimum of 14 dropbacks per team game, where 1 is best. |
| comppct_rank | double | National rank of the team's completion percentage, where 1 is best. |
| yards_rank | double | National rank of the team's total yards, where 1 is best. |
| yardsplay_rank | double | National rank of the team's yards per play, where 1 is best. |
| yardsgame_rank | double | National rank of the team's yards per game, where 1 is best. |
| sack_adj_yards_rank | double | National rank of the team's passing yards adjusted for sack yardage lost, where 1 is best. |
| yardsdropback_rank | double | National rank of the team's yards per dropback, where 1 is best. |
| detmer_rank | double | National rank of the team's detmer rating – the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition, where 1 is best. |
| detmergame_rank | double | National rank of the team's detmer rating expressed per game, where 1 is best. |
| passing_td_rank | double | Ordinal rank of the player's passing touchdowns among qualifying players that season; ties share a fractional rank. |
| pass_int_rank | double | Ordinal rank of the player's interceptions thrown among qualifying players that season; ties share a fractional rank. |
| sacked_rank | double | Ordinal rank of the player's times sacked among qualifying players that season; ties share a fractional rank. |
| boom_rate_rank | double | Rank of the passer's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game, 1 is best. |
| TEPA_pct | double | Percentile position (0-100) of the player's total EPA among qualifying players that season. |
| EPAgame_pct | double | Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
| EPAplay_pct | double | Percentile position (0-100) of the player's EPA per play among qualifying players that season. |
| success_pct | double | Percentile position (0-100) of the player's success rate among qualifying players that season. |
| comppct_pct | double | Percentile position (0-100) of the player's completion percentage among qualifying players that season. |
| yards_pct | double | Percentile position (0-100) of the player's yards among qualifying players that season. |
| yardsplay_pct | double | Percentile position (0-100) of the player's yards per play among qualifying players that season. |
| yardsgame_pct | double | Percentile position (0-100) of the player's yards per game among qualifying players that season. |
| sack_adj_yards_pct | double | Percentile position (0-100) of the player's sack-adjusted yards among qualifying players that season. |
| yardsdropback_pct | double | Percentile position (0-100) of the player's yards per dropback among qualifying players that season. |
| detmer_pct | double | Percentile position (0-100) of the player's Detmer rating among qualifying players that season. |
| detmergame_pct | double | Percentile position (0-100) of the player's Detmer rating per game among qualifying players that season. |
| passing_td_pct | double | Percentile position (0-100) of the player's passing touchdowns among qualifying players that season. |
| pass_int_pct | double | Percentile position (0-100) of the player's interceptions thrown among qualifying players that season. |
| sacked_pct | double | Percentile position (0-100) of the player's times sacked among qualifying players that season. |
| boom_rate_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game, higher is better. |
| EPAplay_n | integer | Sample size behind `EPAplay`: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
| yardsdropback_n | integer | Sample size behind `yardsdropback`: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
| comppct_n | integer | Sample size behind `comppct`: the number of throws (including interceptions, excluding sacks) the passer's value is computed over. |
| success_n | integer | Sample size behind success: the number of dropbacks (completions, incompletions, sacks and interceptions) the passer's value is computed over. |
| yardsplay_n | integer | Sample size behind `yardsplay`: the number of completions and incompletions (interceptions and sacks excluded) the passer's value is computed over. |
| detmer_n | integer | Sample size behind detmer: the number of games the passer's value is computed over. |
| detmergame_n | integer | Sample size behind `detmergame`: the number of games the passer's value is computed over. |
| EPAgame_n | integer | Sample size behind `EPAgame`: the number of games the passer's value is computed over. |
| yardsgame_n | integer | Sample size behind `yardsgame`: the number of games the passer's value is computed over. |
| playsgame_n | integer | Sample size behind `playsgame`: the number of games the passer's value is computed over. |
| fbs_class | character | Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
| position_group | character | Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the \_pos_pct columns. From 2014. |
| TEPA_pos_pct | double | Percentile (0-100) of total EPA summed over every play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| EPAgame_pos_pct | double | Percentile (0-100) of EPA generated per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| EPAplay_pos_pct | double | Percentile (0-100) of EPA generated per play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| success_pos_pct | double | Percentile (0-100) of success rate across their plays among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| comppct_pos_pct | double | Percentile (0-100) of completion percentage among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| yards_pos_pct | double | Percentile (0-100) of total yards among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| yardsplay_pos_pct | double | Percentile (0-100) of yards per play among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| yardsgame_pos_pct | double | Percentile (0-100) of yards per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| sack_adj_yards_pos_pct | double | Percentile (0-100) of passing yards adjusted for sack yardage lost among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| yardsdropback_pos_pct | double | Percentile (0-100) of yards per dropback among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| detmer_pos_pct | double | Percentile (0-100) of detmer rating: the composite passing-efficiency measure this pipeline publishes, named for the college passing-efficiency tradition among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| detmergame_pos_pct | double | Percentile (0-100) of detmer rating expressed per game among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| passing_td_pos_pct | double | Percentile (0-100) of passing touchdowns among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| pass_int_pos_pct | double | Percentile (0-100) of interceptions thrown among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| sacked_pos_pct | double | Percentile (0-100) of times sacked among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |
| boom_rate_pos_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among passers clearing the leaderboard minimum of 14 dropbacks per team game in the same `position_group`, higher is better. From 2014. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_passing(2004))
#> ── college football passing EPA splits from the SportsDataverse data repo ──────
#> ℹ Data updated: 2026-12-30 06:39:47 UTC
#> # A tibble: 373 × 99
#>    team_id pos_team      division conference season player_id passer_player_name
#>      <int> <chr>         <chr>    <chr>       <int>     <int> <chr>             
#>  1    2305 Kansas        fbs      Big 12       2004    134200 Charles Gordon    
#>  2     259 Virginia Tech fbs      ACC          2004    116153 Richard Johnson   
#>  3     238 Vanderbilt    fbs      SEC          2004    115374 Jay Cutler        
#>  4     251 Texas         fbs      Big 12       2004    135107 Vince Young       
#>  5      87 Notre Dame    fbs      FBS Indep…   2004    150329 Brady Quinn       
#>  6       8 Arkansas      fbs      SEC          2004    166182 Jeremy Davis      
#>  7       5 UAB           fbs      Conferenc…   2004    115044 Darrell Hackney   
#>  8     135 Minnesota     fbs      Big Ten      2004    115811 Jakari Wallace    
#>  9      99 LSU           fbs      SEC          2004    146744 Matt Flynn        
#> 10      23 San Jose Sta… fbs      Western A…   2004    148370 Adam Tafralis     
#> # ℹ 363 more rows
#> # ℹ 92 more variables: plays <int>, games <int>, team_games <int>, TEPA <dbl>,
#> #   EPAplay <dbl>, yards <dbl>, success <dbl>, comp <dbl>, att <dbl>,
#> #   comppct <dbl>, passing_td <dbl>, playsgame <dbl>, EPAgame <dbl>,
#> #   yardsplay <dbl>, yardsgame <dbl>, sacked <int>, sack_yds <int>,
#> #   sack_epa <dbl>, pass_int <int>, int_epa <dbl>, detmer <dbl>,
#> #   detmergame <dbl>, dropbacks <dbl>, yards_per_att <dbl>, …
# }
```

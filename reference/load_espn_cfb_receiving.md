# **Load college football receiving EPA splits from the SportsDataverse data repo**

Loads season-level receiving EPA splits – one row per team with target,
catch, and yards-after-catch aggregates. Published to the
`espn_cfb_receiving` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_receiving(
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
qualify. An `_n` column is 0 where its value is NA. The per-target
columns are NA before 2012 and in 2021-2024, when too many incompletions
name no receiver.

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | integer | ESPN team id. |
| pos_team | character | Name of the team the row describes. |
| division | character | Division of the team, such as "fbs". |
| conference | character | Conference of the team. |
| season | integer | Season (4-digit year). |
| player_id | integer | ESPN athlete id of the player; negative when the plays are filed to the team. |
| receiver_player_name | character | Display name of the targeted receiver – the FIRST participant in that role on the play. |
| plays | integer | Attributed targets: pass plays naming the receiver as the target or the catcher. |
| games | integer | Number of games counted. |
| team_games | integer | Games the team played, used as the per-game denominator. |
| TEPA | double | Total EPA summed over every play. |
| EPAplay | double | EPA per target. NA, with any \_rank, \_pct and \_pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
| yards | integer | Total receiving yards for the season. |
| success | double | Success rate over the receiver's targets. NA, with any \_rank, \_pct and \_pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
| comp | integer | Completed passes. |
| targets | integer | Attributed targets: passes ESPN charts to this receiver. An incompletion that names no receiver counts for nobody, so this undercounts real targets: 22-24% of incompletions name no receiver in 2014-2020, 42-77% in 2021-2024 and under 10% from 2025. |
| passing_td | double | Receiving touchdowns. |
| fumbles | double | Count of the receiver's targeted pass plays across the season whose play text mentions a fumble by either team. |
| playsgame | double | Plays per game. |
| EPAgame | double | EPA generated per game. |
| yardsplay | double | Yards per target. NA, with any \_rank, \_pct and \_pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
| yardsgame | double | Yards per game. |
| catchpct | double | Catch rate on a 0-to-1 scale, receptions divided by targets for the season. NA, with any \_rank, \_pct and \_pos_pct, in seasons where more than 30% of incompletions name no receiver (2021-2024): those throws drop out of every receiver's targets, so per-target rates would read high. |
| yards_per_catch | double | Receiving yards per catch: yards / comp. NA for a player with targets and no catch (2,621 of 45,547 player-seasons, 2004-2026). Unlike `yardsplay` it does not use targets, so 2021-2024 have it too. |
| dispersion_games | integer | Games with at least one target by the receiver: the sample the dispersion columns (`EPAplay_sd`, `EPAplay_p10`, `EPAplay_p90`, `boom_rate`, `bust_rate`) are computed over. Those five are NA below 3 games. |
| EPAplay_sd | double | Population standard deviation (ddof=0) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`. NA below 3 games. From 2012 without 2021-2024. |
| EPAplay_p10 | double | 10th percentile (the floor) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. From 2012 without 2021-2024. |
| EPAplay_p90 | double | 90th percentile (the ceiling) of the receiver's per-game EPA per play (a game's EPA summed over the receiver's targets, divided by those targets), across `dispersion_games`; linear interpolation (R type 7). NA below 3 games. From 2012 without 2021-2024. |
| boom_rate | double | Share of `dispersion_games` in which the receiver's EPA per play was more than one `EPAplay_sd` ABOVE their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. From 2012 without 2021-2024. |
| bust_rate | double | Share of `dispersion_games` in which the receiver's EPA per play was more than one `EPAplay_sd` BELOW their own unweighted per-game mean (not the play-weighted `EPAplay`). Strict, so a player whose games are all equal is neither a boom nor a bust. NA below 3 games. From 2012 without 2021-2024. |
| TEPA_rank | double | National rank of the team's total EPA summed over every play, where 1 is best. |
| EPAgame_rank | double | National rank of the team's EPA generated per game, where 1 is best. |
| EPAplay_rank | double | National rank of the team's EPA generated per play, where 1 is best. |
| success_rank | double | National rank of the team's success rate across the team plays, where 1 is best. |
| comp_rank | double | Ordinal rank of the player's completions among qualifying players that season; ties share a fractional rank. |
| targets_rank | double | Ordinal rank of the player's targets among qualifying players that season; ties share a fractional rank. |
| catchpct_rank | double | Season rank of catchpct with the best catch rate first, computed only for receivers clearing the leaderboard minimum of 1.875 targets per team game and using averaged ranks for ties. |
| yards_rank | double | National rank of the team's total yards, where 1 is best. |
| passing_td_rank | double | Ordinal rank of the player's receiving touchdowns among qualifying players that season; ties share a fractional rank. |
| fumbles_rank | double | Ordinal rank of the player's fumbles among qualifying players that season; ties share a fractional rank. From 2005. |
| yardsplay_rank | double | National rank of the team's yards per play, where 1 is best. |
| yardsgame_rank | double | National rank of the team's yards per game, where 1 is best. |
| boom_rate_rank | double | Rank of the receiver's boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game, 1 is best. From 2012 without 2021-2024. |
| TEPA_pct | double | Percentile position (0-100) of the player's total EPA among qualifying players that season. |
| EPAgame_pct | double | Percentile position (0-100) of the player's EPA per game among qualifying players that season. |
| EPAplay_pct | double | Percentile position (0-100) of the player's EPA per play among qualifying players that season. From 2012 without 2021-2024. |
| success_pct | double | Percentile position (0-100) of the player's success rate among qualifying players that season. From 2012 without 2021-2024. |
| comp_pct | double | Percentile position (0-100) of the player's completions among qualifying players that season. |
| targets_pct | double | Percentile position (0-100) of the player's targets among qualifying players that season. |
| catchpct_pct | double | Percentile position (0-100) of the player's catch rate among qualifying players that season. From 2012 without 2021-2024. |
| yards_pct | double | Percentile position (0-100) of the player's yards among qualifying players that season. |
| passing_td_pct | double | Percentile position (0-100) of the player's receiving touchdowns among qualifying players that season. |
| fumbles_pct | double | Percentile position (0-100) of the player's fumbles among qualifying players that season. From 2005. |
| yardsplay_pct | double | Percentile position (0-100) of the player's yards per play among qualifying players that season. From 2012 without 2021-2024. |
| yardsgame_pct | double | Percentile position (0-100) of the player's yards per game among qualifying players that season. |
| boom_rate_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game, higher is better. From 2012 without 2021-2024. |
| EPAplay_n | integer | Sample size behind `EPAplay`: the number of targets the receiver's value is computed over. |
| success_n | integer | Sample size behind success: the number of targets the receiver's value is computed over. |
| yardsplay_n | integer | Sample size behind `yardsplay`: the number of targets the receiver's value is computed over. |
| catchpct_n | integer | Sample size behind `catchpct`: the number of targets the receiver's value is computed over. |
| EPAgame_n | integer | Sample size behind `EPAgame`: the number of games the receiver's value is computed over. |
| yardsgame_n | integer | Sample size behind `yardsgame`: the number of games the receiver's value is computed over. |
| playsgame_n | integer | Sample size behind `playsgame`: the number of games the receiver's value is computed over. |
| fbs_class | character | Power/Group classification for the season: P4 or G6 from 2024 on, P5 or G5 through 2023, derived from conference membership. NA for teams outside FBS. |
| position_group | character | Position group from the season's ESPN roster: QB; RB (RB and FB); WR; TE; other for any other listed position. NA when the player is not on the season roster, is listed without a position ('-'), or is listed under two different groups. The cohort of the \_pos_pct columns. From 2014. |
| TEPA_pos_pct | double | Percentile (0-100) of total EPA summed over every play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| EPAgame_pos_pct | double | Percentile (0-100) of EPA generated per game among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| EPAplay_pos_pct | double | Percentile (0-100) of EPA generated per play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
| success_pos_pct | double | Percentile (0-100) of success rate across their plays among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
| comp_pos_pct | double | Percentile (0-100) of completions among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| targets_pos_pct | double | Percentile (0-100) of targets among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| catchpct_pos_pct | double | Percentile (0-100) of catch rate among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
| yards_pos_pct | double | Percentile (0-100) of total yards among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| passing_td_pos_pct | double | Percentile (0-100) of passing touchdowns among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| fumbles_pos_pct | double | Percentile (0-100) of fumbles among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| yardsplay_pos_pct | double | Percentile (0-100) of yards per play among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |
| yardsgame_pos_pct | double | Percentile (0-100) of yards per game among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014. |
| boom_rate_pos_pct | double | Percentile (0-100) of boom rate (share of games more than one standard deviation above their own per-game EPA per play) among receivers clearing the leaderboard minimum of 1.875 targets per team game in the same `position_group`, higher is better. From 2014 without 2021-2024. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_receiving(2004))
#> ── college football receiving EPA splits from the SportsDataverse data repo ────
#> ℹ Data updated: 2026-12-30 20:47:53 UTC
#> # A tibble: 1,421 × 78
#>    team_id pos_team    division conference season player_id receiver_player_name
#>      <int> <chr>       <chr>    <chr>       <int>     <int> <chr>               
#>  1    2132 Cincinnati  fbs      Conferenc…   2004    149888 Doug Jones          
#>  2     349 Army        fbs      Conferenc…   2004    143062 Carlton Jones       
#>  3     356 Illinois    fbs      Big Ten      2004    157182 Brock Bolen         
#>  4      36 Colorado S… fbs      Mountain …   2004    116497 Uldis Jaunarajs     
#>  5      61 Georgia     fbs      SEC          2004    156474 A.J. Bryant         
#>  6     204 Oregon Sta… fbs      Pac-10       2004    133965 Mike Hass           
#>  7      25 California  fbs      Pac-10       2004    144980 J.J. Arrington      
#>  8     349 Army        fbs      Conferenc…   2004    150187 Tielor Robinson     
#>  9       2 Auburn      fbs      SEC          2004    134986 Ben Obomanu         
#> 10     278 Fresno Sta… fbs      Western A…   2004    135078 Joe Fernandez       
#> # ℹ 1,411 more rows
#> # ℹ 71 more variables: plays <int>, games <int>, team_games <int>, TEPA <dbl>,
#> #   EPAplay <dbl>, yards <int>, success <dbl>, comp <int>, targets <int>,
#> #   passing_td <dbl>, fumbles <dbl>, playsgame <dbl>, EPAgame <dbl>,
#> #   yardsplay <dbl>, yardsgame <dbl>, catchpct <dbl>, yards_per_catch <dbl>,
#> #   dispersion_games <int>, EPAplay_sd <dbl>, EPAplay_p10 <dbl>,
#> #   EPAplay_p90 <dbl>, boom_rate <dbl>, bust_rate <dbl>, TEPA_rank <dbl>, …
# }
```

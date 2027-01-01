# **Get ESPN college football team stats data**

**Get ESPN college football team stats data**

## Usage

``` r
espn_cfb_team_stats(team_id, year, season_type = "regular", total = FALSE)
```

## Arguments

- team_id:

  Team ID

- year:

  Year  
  Minimum value accepted: 2004

- season_type:

  (character, default: regular): Season type - regular or postseason

- total:

  (boolean, default: FALSE): Totals

## Value

Returns a tibble with the following columns:

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | character | ESPN team id. |
| team_guid | character | ESPN globally unique team id. |
| team_uid | character | ESPN universal team id (`s:20~l:23~t:<team_id>`). |
| team_sdr | character | Alternate team id of ESPN's stats feed. |
| team_slug | character | Team name as ESPN writes it in URLs. |
| team_location | character | School name. |
| team_name | character | Team mascot. |
| team_nickname | character | Short school name. |
| team_abbreviation | character | Team abbreviation. |
| team_display_name | character | School name and mascot. |
| team_short_display_name | character | Short school name as ESPN displays it. |
| team_color | character | Primary team color, a hex code without the `#`. |
| team_alternate_color | character | Secondary team color, a hex code without the `#`. |
| is_active | logical | `TRUE` when ESPN lists the team as active. |
| is_all_star | logical | `TRUE` for an all-star team. |
| logo_href | character | URL of the team logo. |
| logo_dark_href | character | URL of the team logo for dark backgrounds. |
| general_fumbles | numeric | Fumbles. |
| general_fumbles_lost | numeric | Fumbles recovered by the opponent. |
| general_fumbles_forced | numeric | Fumbles forced. |
| general_fumbles_recovered | numeric | Fumbles recovered. |
| general_fumbles_touchdowns | numeric | Fumbles returned for a touchdown. |
| general_games_played | numeric | Games played. |
| general_offensive_two_pt_returns | numeric | Two-point attempts returned by the offense. |
| general_offensive_fumbles_touchdowns | numeric | Fumbles the offense returned for a touchdown. |
| general_defensive_fumbles_touchdowns | numeric | Fumbles the defense returned for a touchdown. |
| passing_avg_gain | numeric | Net total yards, with the yards lost to sacks added back, per pass attempt and rush. |
| passing_completion_pct | numeric | Completions per 100 pass attempts. |
| passing_completions | numeric | Completed passes. |
| passing_espnqb_rating | numeric | ESPN's quarterback rating, an unscaled number in the hundreds or thousands; not QBR. |
| passing_interception_pct | numeric | Interceptions thrown per 100 pass attempts. |
| passing_interceptions | numeric | Interceptions thrown. |
| passing_long_passing | numeric | Longest completed pass, in yards. |
| passing_misc_yards | numeric | Miscellaneous yards. |
| passing_net_passing_yards | numeric | Net passing yards; equal to `passing_passing_yards` in college football, where sacks count as rushing. |
| passing_net_passing_yards_per_game | numeric | Net passing yards per game. |
| passing_net_total_yards | numeric | Net passing plus rushing yards. |
| passing_net_yards_per_game | numeric | Net total yards per game. |
| passing_passing_attempts | numeric | Pass attempts. |
| passing_passing_big_plays | numeric | Passes ESPN counts as big plays. |
| passing_passing_first_downs | numeric | First downs gained by passing. |
| passing_passing_fumbles | numeric | Fumbles on passing plays. |
| passing_passing_fumbles_lost | numeric | Fumbles lost on passing plays. |
| passing_passing_touchdown_pct | numeric | Touchdown passes per 100 pass attempts. |
| passing_passing_touchdowns | numeric | Touchdown passes. |
| passing_passing_yards | numeric | Passing yards. |
| passing_passing_yards_after_catch | numeric | Passing yards gained after the catch. |
| passing_passing_yards_at_catch | numeric | Passing yards in the air to the catch. |
| passing_passing_yards_per_game | numeric | Passing yards per game. |
| passing_qb_rating | numeric | NCAA passer efficiency rating. |
| passing_sacks | numeric | Sacks taken. |
| passing_sack_yards_lost | numeric | Yards lost to sacks, as a negative number. |
| passing_team_games_played | numeric | Games the team played. |
| passing_total_offensive_plays | numeric | Pass attempts, rushes and sacks taken. |
| passing_total_points | numeric | Points scored. |
| passing_total_points_per_game | numeric | Points scored per game. |
| passing_total_touchdowns | numeric | Passing, rushing and receiving touchdowns added up, so a team's touchdown pass counts twice; see `scoring_total_touchdowns`. |
| passing_total_yards | numeric | Passing plus rushing yards. |
| passing_total_yards_from_scrimmage | numeric | Yards from scrimmage: rushing plus receiving for a player, total yards for a team. |
| passing_two_point_pass_convs | numeric | Two-point conversions made by passing. |
| passing_two_pt_pass | numeric | Two-point passes completed. |
| passing_two_pt_pass_attempts | numeric | Two-point passes attempted. |
| passing_yards_from_scrimmage_per_game | numeric | Yards from scrimmage per game. |
| passing_yards_per_completion | numeric | Passing yards per completion. |
| passing_yards_per_game | numeric | Total yards per game. |
| passing_yards_per_pass_attempt | numeric | Passing yards per pass attempt. |
| passing_net_yards_per_pass_attempt | numeric | Passing yards per pass attempt or sack. |
| passing_quarterback_rating | numeric | ESPN's `quarterbackRating`; for a team, the NFL passer rating of its season totals. |
| rushing_avg_gain | numeric | Net total yards, with the yards lost to sacks added back, per pass attempt and rush. |
| rushing_espnrb_rating | numeric | ESPN's running back rating, an unscaled number. |
| rushing_long_rushing | numeric | Longest rush, in yards. |
| rushing_misc_yards | numeric | Miscellaneous yards. |
| rushing_net_total_yards | numeric | Net passing plus rushing yards. |
| rushing_net_yards_per_game | numeric | Net total yards per game. |
| rushing_rushing_attempts | numeric | Rushing attempts. |
| rushing_rushing_big_plays | numeric | Rushes of 20 or more yards. |
| rushing_rushing_first_downs | numeric | First downs gained by rushing. |
| rushing_rushing_fumbles | numeric | Fumbles on rushing plays. |
| rushing_rushing_fumbles_lost | numeric | Fumbles lost on rushing plays. |
| rushing_rushing_touchdowns | numeric | Rushing touchdowns. |
| rushing_rushing_yards | numeric | Rushing yards. |
| rushing_rushing_yards_per_game | numeric | Rushing yards per game. |
| rushing_stuffs | numeric | Rushes stopped at or behind the line of scrimmage. |
| rushing_stuff_yards_lost | numeric | Yards lost on stuffed rushes. |
| rushing_team_games_played | numeric | Games the team played. |
| rushing_total_offensive_plays | numeric | Pass attempts, rushes and sacks taken. |
| rushing_total_points | numeric | Points scored. |
| rushing_total_points_per_game | numeric | Points scored per game. |
| rushing_total_touchdowns | numeric | Passing, rushing and receiving touchdowns added up, so a team's touchdown pass counts twice; see `scoring_total_touchdowns`. |
| rushing_total_yards | numeric | Passing plus rushing yards. |
| rushing_total_yards_from_scrimmage | numeric | Yards from scrimmage: rushing plus receiving for a player, total yards for a team. |
| rushing_two_point_rush_convs | numeric | Two-point conversions made by rushing. |
| rushing_two_pt_rush | numeric | Two-point rushes that scored. |
| rushing_two_pt_rush_attempts | numeric | Two-point rushes attempted. |
| rushing_yards_from_scrimmage_per_game | numeric | Yards from scrimmage per game. |
| rushing_yards_per_game | numeric | Total yards per game. |
| rushing_yards_per_rush_attempt | numeric | Rushing yards per attempt. |
| receiving_avg_gain | numeric | Net total yards, with the yards lost to sacks added back, per pass attempt and rush. |
| receiving_espnwr_rating | numeric | ESPN's wide receiver rating, an unscaled number. |
| receiving_long_reception | numeric | Longest reception, in yards. |
| receiving_misc_yards | numeric | Miscellaneous yards. |
| receiving_net_total_yards | numeric | Net passing plus rushing yards. |
| receiving_net_yards_per_game | numeric | Net total yards per game. |
| receiving_receiving_big_plays | numeric | Receptions of 20 or more yards. |
| receiving_receiving_first_downs | numeric | First downs gained by receiving. |
| receiving_receiving_fumbles | numeric | Fumbles after a reception. |
| receiving_receiving_fumbles_lost | numeric | Fumbles lost after a reception. |
| receiving_receiving_targets | numeric | Times targeted. |
| receiving_receiving_touchdowns | numeric | Receiving touchdowns. |
| receiving_receiving_yards | numeric | Receiving yards. |
| receiving_receiving_yards_after_catch | numeric | Receiving yards gained after the catch. |
| receiving_receiving_yards_at_catch | numeric | Receiving yards in the air to the catch. |
| receiving_receiving_yards_per_game | numeric | Receiving yards per game. |
| receiving_receptions | numeric | Receptions. |
| receiving_team_games_played | numeric | Games the team played. |
| receiving_total_offensive_plays | numeric | Pass attempts, rushes and sacks taken. |
| receiving_total_points | numeric | Points scored. |
| receiving_total_points_per_game | numeric | Points scored per game. |
| receiving_total_touchdowns | numeric | Passing, rushing and receiving touchdowns added up, so a team's touchdown pass counts twice; see `scoring_total_touchdowns`. |
| receiving_total_yards | numeric | Passing plus rushing yards. |
| receiving_total_yards_from_scrimmage | numeric | Yards from scrimmage: rushing plus receiving for a player, total yards for a team. |
| receiving_two_point_rec_convs | numeric | Two-point conversions made by receiving. |
| receiving_two_pt_reception | numeric | Two-point receptions. |
| receiving_two_pt_reception_attempts | numeric | Two-point receptions attempted. |
| receiving_yards_from_scrimmage_per_game | numeric | Yards from scrimmage per game. |
| receiving_yards_per_game | numeric | Total yards per game. |
| receiving_yards_per_reception | numeric | Receiving yards per reception. |
| defensive_assist_tackles | numeric | Assisted tackles. |
| defensive_avg_interception_yards | numeric | Return yards per interception. |
| defensive_avg_sack_yards | numeric | Yards lost by the offense per sack. |
| defensive_avg_stuff_yards | numeric | Yards lost by the offense per stuff. |
| defensive_blocked_field_goal_touchdowns | numeric | Blocked field goals returned for a touchdown. |
| defensive_blocked_punt_touchdowns | numeric | Blocked punts returned for a touchdown. |
| defensive_defensive_touchdowns | numeric | Touchdowns scored by the defense. |
| defensive_hurries | numeric | Quarterback hurries. |
| defensive_kicks_blocked | numeric | Kicks blocked. |
| defensive_long_interception | numeric | Longest interception return, in yards. |
| defensive_misc_touchdowns | numeric | Miscellaneous touchdowns. |
| defensive_passes_batted_down | numeric | Passes batted down. |
| defensive_passes_defended | numeric | Passes defended. |
| defensive_two_pt_returns | numeric | Two-point attempts returned by the defense. |
| defensive_sacks | numeric | Sacks made. |
| defensive_sack_yards | numeric | Yards the offense lost on those sacks. |
| defensive_safeties | numeric | Safeties. |
| defensive_solo_tackles | numeric | Solo tackles. |
| defensive_stuffs | numeric | Rushers stopped at or behind the line of scrimmage. |
| defensive_stuff_yards | numeric | Yards the offense lost on stuffs. |
| defensive_tackles_for_loss | numeric | Tackles for a loss. |
| defensive_team_games_played | numeric | Games the team played. |
| defensive_total_tackles | numeric | Solo plus assisted tackles. |
| defensive_yards_allowed | numeric | Yards allowed. |
| defensive_points_allowed | numeric | Points allowed. |
| defensive_one_pt_safeties_made | numeric | One-point safeties made. |
| defensive_interceptions_interceptions | numeric | Interceptions made. |
| defensive_interceptions_interception_touchdowns | numeric | Interceptions returned for a touchdown. |
| defensive_interceptions_interception_yards | numeric | Interception return yards. |
| kicking_avg_kickoff_return_yards | numeric | Yards per kickoff return allowed. |
| kicking_avg_kickoff_yards | numeric | Yards per kickoff. |
| kicking_extra_point_attempts | numeric | Extra points attempted. |
| kicking_extra_point_pct | numeric | Extra points made per 100 attempted. |
| kicking_extra_points_blocked | numeric | Extra points blocked by the opponent. |
| kicking_extra_points_blocked_pct | numeric | Extra points blocked per 100 attempted. |
| kicking_extra_points_made | numeric | Extra points made. |
| kicking_fair_catches | numeric | Kickoffs the opponent fair caught. |
| kicking_fair_catch_pct | numeric | Kickoffs fair caught per 100. |
| kicking_field_goal_attempts | numeric | Field goals attempted. |
| kicking_field_goal_attempts1_19 | numeric | Field goals attempted from 1 to 19 yards. |
| kicking_field_goal_attempts20_29 | numeric | Field goals attempted from 20 to 29 yards. |
| kicking_field_goal_attempts30_39 | numeric | Field goals attempted from 30 to 39 yards. |
| kicking_field_goal_attempts40_49 | numeric | Field goals attempted from 40 to 49 yards. |
| kicking_field_goal_attempts50_59 | numeric | Field goals attempted from 50 to 59 yards. |
| kicking_field_goal_attempts60_99 | numeric | Field goals attempted from 60 or more yards. |
| kicking_field_goal_attempts50 | numeric | Field goals attempted from 50 or more yards. |
| kicking_field_goal_attempt_yards | numeric | Distances of all field goals attempted, added up. |
| kicking_field_goal_pct | numeric | Field goals made per 100 attempted. |
| kicking_field_goals_blocked | numeric | Field goals blocked by the opponent. |
| kicking_field_goals_blocked_pct | numeric | Field goals blocked per 100 attempted. |
| kicking_field_goals_made | numeric | Field goals made. |
| kicking_field_goals_made1_19 | numeric | Field goals made from 1 to 19 yards. |
| kicking_field_goals_made20_29 | numeric | Field goals made from 20 to 29 yards. |
| kicking_field_goals_made30_39 | numeric | Field goals made from 30 to 39 yards. |
| kicking_field_goals_made40_49 | numeric | Field goals made from 40 to 49 yards. |
| kicking_field_goals_made50_59 | numeric | Field goals made from 50 to 59 yards. |
| kicking_field_goals_made60_99 | numeric | Field goals made from 60 or more yards. |
| kicking_field_goals_made50 | numeric | Field goals made from 50 or more yards. |
| kicking_field_goals_made_yards | numeric | Distances of all field goals made, added up. |
| kicking_field_goals_missed_yards | numeric | Distances of all field goals missed, added up. |
| kicking_kickoff_returns | numeric | Kickoff returns allowed. |
| kicking_kickoff_return_touchdowns | numeric | Kickoff returns allowed for a touchdown. |
| kicking_kickoff_return_yards | numeric | Kickoff return yards allowed. |
| kicking_kickoffs | numeric | Kickoffs. |
| kicking_kickoff_yards | numeric | Kickoff yards. |
| kicking_long_field_goal_attempt | numeric | Longest field goal attempted, in yards. |
| kicking_long_field_goal_made | numeric | Longest field goal made, in yards. |
| kicking_long_kickoff | numeric | Longest kickoff, in yards. |
| kicking_team_games_played | numeric | Games the team played. |
| kicking_total_kicking_points | numeric | Points from field goals and extra points. |
| kicking_touchback_pct | numeric | Touchbacks per 100 kickoffs. |
| kicking_touchbacks | numeric | Kickoffs that ended in a touchback. |
| returning_def_fumble_returns | numeric | Fumbles returned by the defense. |
| returning_def_fumble_return_yards | numeric | Fumble return yards by the defense. |
| returning_fumble_recoveries | numeric | Fumbles recovered. |
| returning_fumble_recovery_yards | numeric | Yards gained on fumble recoveries. |
| returning_kick_return_fair_catches | numeric | Kickoffs fair caught. |
| returning_kick_return_fair_catch_pct | numeric | Kickoffs fair caught per 100. |
| returning_kick_return_fumbles | numeric | Fumbles on kickoff returns. |
| returning_kick_return_fumbles_lost | numeric | Fumbles lost on kickoff returns. |
| returning_kick_returns | numeric | Kickoff returns. |
| returning_kick_return_touchdowns | numeric | Kickoffs returned for a touchdown. |
| returning_kick_return_yards | numeric | Kickoff return yards. |
| returning_long_kick_return | numeric | Longest kickoff return, in yards. |
| returning_long_punt_return | numeric | Longest punt return, in yards. |
| returning_misc_fumble_returns | numeric | Miscellaneous fumble returns. |
| returning_misc_fumble_return_yards | numeric | Yards on miscellaneous fumble returns. |
| returning_opp_fumble_recoveries | numeric | Fumbles recovered by the opponent. |
| returning_opp_fumble_recovery_yards | numeric | Yards the opponent gained on fumble recoveries. |
| returning_opp_special_team_fumble_returns | numeric | Fumbles returned by the opponent's special teams. |
| returning_opp_special_team_fumble_return_yards | numeric | Fumble return yards by the opponent's special teams. |
| returning_punt_return_fair_catches | numeric | Punts fair caught. |
| returning_punt_return_fair_catch_pct | numeric | Punts fair caught per 100. |
| returning_punt_return_fumbles | numeric | Fumbles on punt returns. |
| returning_punt_return_fumbles_lost | numeric | Fumbles lost on punt returns. |
| returning_punt_returns | numeric | Punt returns. |
| returning_punt_returns_started_inside_the10 | numeric | Punt returns started inside the returner's own 10. |
| returning_punt_returns_started_inside_the20 | numeric | Punt returns started inside the returner's own 20. |
| returning_punt_return_touchdowns | numeric | Punts returned for a touchdown. |
| returning_punt_return_yards | numeric | Punt return yards. |
| returning_special_team_fumble_returns | numeric | Fumbles returned by special teams. |
| returning_special_team_fumble_return_yards | numeric | Fumble return yards by special teams. |
| returning_team_games_played | numeric | Games counted for the return stats; can be fewer than the games the team played. |
| returning_yards_per_kick_return | numeric | Yards per kickoff return. |
| returning_yards_per_punt_return | numeric | Yards per punt return. |
| returning_yards_per_return | numeric | Yards per kickoff or punt return. |
| punting_avg_punt_return_yards | numeric | Yards per punt return allowed. |
| punting_fair_catches | numeric | Punts the opponent fair caught. |
| punting_gross_avg_punt_yards | numeric | Yards per punt, before returns. |
| punting_long_punt | numeric | Longest punt, in yards. |
| punting_net_avg_punt_yards | numeric | Net yards per punt, as ESPN computes it. |
| punting_punt_returns | numeric | Punt returns allowed. |
| punting_punt_return_yards | numeric | Punt return yards allowed. |
| punting_punts | numeric | Punts. |
| punting_punts_blocked | numeric | Punts blocked by the opponent. |
| punting_punts_blocked_pct | numeric | Punts blocked per 100. |
| punting_punts_inside10 | numeric | Punts downed inside the opponent's 10. |
| punting_punts_inside10pct | numeric | Punts downed inside the opponent's 10, per 100. |
| punting_punts_inside20 | numeric | Punts downed inside the opponent's 20. |
| punting_punts_inside20pct | numeric | Punts downed inside the opponent's 20, per 100. |
| punting_punt_yards | numeric | Gross punt yards. |
| punting_team_games_played | numeric | Games the team played. |
| punting_touchback_pct | numeric | Touchbacks per 100 punts. |
| punting_touchbacks | numeric | Punts that ended in a touchback. |
| scoring_defensive_points | numeric | Points scored by the defense. |
| scoring_field_goals | numeric | Field goals made. |
| scoring_kick_extra_points | numeric | Extra points kicked. |
| scoring_misc_points | numeric | Miscellaneous points. |
| scoring_passing_touchdowns | numeric | Touchdown passes. |
| scoring_receiving_touchdowns | numeric | Receiving touchdowns. |
| scoring_return_touchdowns | numeric | Return touchdowns. |
| scoring_rushing_touchdowns | numeric | Rushing touchdowns. |
| scoring_total_points | numeric | Points scored. |
| scoring_total_points_per_game | numeric | Points scored per game. |
| scoring_total_touchdowns | numeric | Touchdowns scored; a touchdown pass counts for the receiver, not the passer. |
| scoring_total_two_point_convs | numeric | Two-point conversions made. |
| scoring_two_point_pass_convs | numeric | Two-point conversions made by passing. |
| scoring_two_point_rec_convs | numeric | Two-point conversions made by receiving. |
| scoring_two_point_rush_convs | numeric | Two-point conversions made by rushing. |
| scoring_one_pt_safeties_made | numeric | One-point safeties made. |
| miscellaneous_first_downs | numeric | First downs. |
| miscellaneous_first_downs_passing | numeric | First downs gained by passing. |
| miscellaneous_first_downs_penalty | numeric | First downs gained by penalty. |
| miscellaneous_first_downs_per_game | numeric | First downs per game. |
| miscellaneous_first_downs_rushing | numeric | First downs gained by rushing. |
| miscellaneous_fourth_down_attempts | numeric | Fourth downs attempted. |
| miscellaneous_fourth_down_conv_pct | numeric | Fourth downs converted per 100 attempted. |
| miscellaneous_fourth_down_convs | numeric | Fourth downs converted. |
| miscellaneous_fumbles_lost | numeric | Fumbles recovered by the opponent. |
| miscellaneous_possession_time_seconds | numeric | Time of possession over the season, in seconds. |
| miscellaneous_redzone_efficiency_pct | numeric | Red zone trips converted, per 100. |
| miscellaneous_redzone_field_goal_pct | numeric | Red zone trips that ended in a field goal, per 100. |
| miscellaneous_redzone_scoring_pct | numeric | Red zone trips that ended in a score, per 100. |
| miscellaneous_redzone_touchdown_pct | numeric | Red zone trips that ended in a touchdown, per 100. |
| miscellaneous_third_down_attempts | numeric | Third downs attempted. |
| miscellaneous_third_down_conv_pct | numeric | Third downs converted per 100 attempted. |
| miscellaneous_third_down_convs | numeric | Third downs converted. |
| miscellaneous_total_giveaways | numeric | Interceptions thrown plus fumbles lost. |
| miscellaneous_total_penalties | numeric | Penalties. |
| miscellaneous_total_penalty_yards | numeric | Penalty yards. |
| miscellaneous_total_takeaways | numeric | Interceptions made plus fumbles recovered. |
| miscellaneous_total_drives | numeric | Drives. |
| miscellaneous_turn_over_differential | numeric | Takeaways minus giveaways. |

A stat ESPN has no data for is usually 0 rather than `NA`: yards after
the catch, stuffs, targets, big plays and every red zone rate read 0 in
the 12 team seasons checked (2024 and 2025).

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(espn_cfb_team_stats(team_id = 52, year = 2020))
#> ── CFB Team Season stats from ESPN.com ─────────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2027-01-01 02:50:16 UTC
#> # A tibble: 1 × 380
#>   season season_type team_id team_guid team_uid team_sdr team_slug team_location
#>    <dbl> <chr>       <chr>   <chr>     <chr>    <chr>    <chr>     <chr>        
#> 1   2020 regular     52      fa181128… s:20~l:… 5995     florida-… Florida State
#> # ℹ 372 more variables: team_name <chr>, team_nickname <chr>,
#> #   team_abbreviation <chr>, team_display_name <chr>,
#> #   team_short_display_name <chr>, team_color <chr>,
#> #   team_alternate_color <chr>, is_active <lgl>, is_all_star <lgl>,
#> #   logo_href <chr>, logo_dark_href <chr>, logos_href_2 <chr>,
#> #   logos_rel_primary_logo_on_white_color <chr>, logos_href_3 <chr>,
#> #   logos_rel_primary_logo_on_black_color <chr>, logos_href_4 <chr>, …
# }
```

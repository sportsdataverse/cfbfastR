# **Get ESPN college football player stats data**

**Get ESPN college football player stats data**

## Usage

``` r
espn_cfb_player_stats(athlete_id, year, season_type = "regular", total = FALSE)
```

## Arguments

- athlete_id:

  Athlete ID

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
| athlete_id | character | ESPN athlete id. |
| athlete_uid | character | ESPN universal athlete id (`s:20~l:23~a:<athlete_id>`). |
| athlete_guid | character | ESPN globally unique athlete id. |
| athlete_type | character | ESPN sport slug of the athlete, `football`. |
| sdr | character | Alternate athlete id of ESPN's stats feed. |
| first_name | character | Player first name. |
| last_name | character | Player last name. |
| full_name | character | Player full name. |
| display_name | character | Player name as ESPN displays it. |
| short_name | character | Player name with the first name as an initial (`J. Travis`). |
| weight | numeric | Weight in pounds. |
| display_weight | character | Weight as text (`200 lbs`). |
| height | numeric | Height in inches. |
| display_height | character | Height in feet and inches as text. |
| age | integer | Age in years as of the request, not in the season asked for. |
| date_of_birth | character | Date of birth, ISO 8601. |
| birth_place_city | character | City of birth. |
| birth_place_state | character | State of birth. |
| birth_place_country | character | Country of birth. |
| birth_country_alternate_id | character | ESPN id of the birth country. |
| birth_country_abbreviation | character | Abbreviation of the birth country. |
| slug | character | Player name as ESPN writes it in URLs. |
| jersey | character | Jersey number. |
| flag_href | character | URL of the birth country's flag image. |
| flag_alt | character | Alternate text of the flag image. |
| flag_x_country_flag | character | ESPN's tag for the flag image, `country-flag`. |
| position_id | character | ESPN position id. |
| position_name | character | Position name. |
| position_display_name | character | Position name as ESPN displays it. |
| position_abbreviation | character | Position abbreviation. |
| position_leaf | logical | `TRUE` for a most-specific (leaf) position. |
| linked | logical | `TRUE` when ESPN links the player to a player page. |
| experience_years | integer | Class year as a number (4 is a senior). |
| experience_display_value | character | Class year (`Senior`). |
| experience_abbreviation | character | Class year abbreviation (`SR`). |
| active | logical | `TRUE` when ESPN lists the player as active today. |
| status_id | character | ESPN status id. |
| status_name | character | Current status (`Active`, `Inactive`). |
| status_type | character | Current status in lower case. |
| status_abbreviation | character | Current status abbreviation. |
| headshot_href | character | URL of the player's headshot. |
| headshot_alt | character | Alternate text of the headshot, the player's name. |
| general_fumbles | numeric | Fumbles. |
| general_fumbles_lost | numeric | Fumbles recovered by the opponent. |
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
| passing_qbr | numeric | ESPN's Total QBR, from 0 to 100, before the opponent adjustment. |
| passing_adj_qbr | numeric | ESPN's Total QBR adjusted for the opponents faced, from 0 to 100. |
| passing_quarterback_rating | numeric | ESPN's `quarterbackRating`; for a team, the NFL passer rating of its season totals. |
| rushing_avg_gain | numeric | Net total yards, with the yards lost to sacks added back, per pass attempt and rush. |
| rushing_espnrb_rating | numeric | ESPN's running back rating, an unscaled number. |
| rushing_long_rushing | numeric | Longest rush, in yards. |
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
| scoring_defensive_points | numeric | Points scored by the defense. |
| scoring_field_goals | numeric | Field goals made. |
| scoring_kick_extra_points | numeric | Extra points kicked. |
| scoring_kick_extra_points_made | numeric | Extra points made. |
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
| general_fumbles_forced | logical | Fumbles forced. |
| general_fumbles_recovered | logical | Fumbles recovered. |
| passing_misc_yards | logical | Miscellaneous yards. |
| passing_total_points | logical | Points scored. |
| rushing_misc_yards | logical | Miscellaneous yards. |
| rushing_total_points | logical | Points scored. |
| receiving_misc_yards | logical | Miscellaneous yards. |
| receiving_total_points | logical | Points scored. |
| defensive_assist_tackles | logical | Assisted tackles. |
| defensive_avg_interception_yards | logical | Return yards per interception. |
| defensive_avg_sack_yards | logical | Yards lost by the offense per sack. |
| defensive_avg_stuff_yards | logical | Yards lost by the offense per stuff. |
| defensive_blocked_field_goal_touchdowns | logical | Blocked field goals returned for a touchdown. |
| defensive_blocked_punt_touchdowns | logical | Blocked punts returned for a touchdown. |
| defensive_defensive_touchdowns | logical | Touchdowns scored by the defense. |
| defensive_hurries | logical | Quarterback hurries. |
| defensive_kicks_blocked | logical | Kicks blocked. |
| defensive_long_interception | logical | Longest interception return, in yards. |
| defensive_misc_touchdowns | logical | Miscellaneous touchdowns. |
| defensive_missed_field_goal_return_td | numeric | Missed field goals returned for a touchdown. |
| defensive_blocked_punt_ez_rec_td | numeric | Blocked punts recovered in the end zone for a touchdown. |
| defensive_passes_batted_down | logical | Passes batted down. |
| defensive_passes_defended | logical | Passes defended. |
| defensive_two_pt_returns | logical | Two-point attempts returned by the defense. |
| defensive_sacks | logical | Sacks made. |
| defensive_sack_yards | logical | Yards the offense lost on those sacks. |
| defensive_safeties | logical | Safeties. |
| defensive_solo_tackles | logical | Solo tackles. |
| defensive_stuffs | logical | Rushers stopped at or behind the line of scrimmage. |
| defensive_stuff_yards | logical | Yards the offense lost on stuffs. |
| defensive_tackles_for_loss | logical | Tackles for a loss. |
| defensive_team_games_played | logical | Games the team played. |
| defensive_total_tackles | logical | Solo plus assisted tackles. |
| defensive_yards_allowed | logical | Yards allowed. |
| defensive_points_allowed | logical | Points allowed. |
| defensive_one_pt_safeties_made | logical | One-point safeties made. |
| defensive_interceptions_interceptions | logical | Interceptions made. |
| defensive_interceptions_interception_touchdowns | logical | Interceptions returned for a touchdown. |
| defensive_interceptions_interception_yards | logical | Interception return yards. |
| kicking_avg_kickoff_return_yards | logical | Yards per kickoff return allowed. |
| kicking_avg_kickoff_yards | logical | Yards per kickoff. |
| kicking_extra_point_attempts | logical | Extra points attempted. |
| kicking_extra_point_pct | logical | Extra points made per 100 attempted. |
| kicking_extra_points_blocked | logical | Extra points blocked by the opponent. |
| kicking_extra_points_blocked_pct | logical | Extra points blocked per 100 attempted. |
| kicking_extra_points_made | logical | Extra points made. |
| kicking_fair_catches | logical | Kickoffs the opponent fair caught. |
| kicking_fair_catch_pct | logical | Kickoffs fair caught per 100. |
| kicking_field_goal_attempts | logical | Field goals attempted. |
| kicking_field_goal_attempts1_19 | logical | Field goals attempted from 1 to 19 yards. |
| kicking_field_goal_attempts20_29 | logical | Field goals attempted from 20 to 29 yards. |
| kicking_field_goal_attempts30_39 | logical | Field goals attempted from 30 to 39 yards. |
| kicking_field_goal_attempts40_49 | logical | Field goals attempted from 40 to 49 yards. |
| kicking_field_goal_attempts50_59 | logical | Field goals attempted from 50 to 59 yards. |
| kicking_field_goal_attempts60_99 | logical | Field goals attempted from 60 or more yards. |
| kicking_field_goal_attempts50 | logical | Field goals attempted from 50 or more yards. |
| kicking_field_goal_attempt_yards | logical | Distances of all field goals attempted, added up. |
| kicking_field_goal_pct | logical | Field goals made per 100 attempted. |
| kicking_field_goals_blocked | logical | Field goals blocked by the opponent. |
| kicking_field_goals_blocked_pct | logical | Field goals blocked per 100 attempted. |
| kicking_field_goals_made | logical | Field goals made. |
| kicking_field_goals_made1_19 | logical | Field goals made from 1 to 19 yards. |
| kicking_field_goals_made20_29 | logical | Field goals made from 20 to 29 yards. |
| kicking_field_goals_made30_39 | logical | Field goals made from 30 to 39 yards. |
| kicking_field_goals_made40_49 | logical | Field goals made from 40 to 49 yards. |
| kicking_field_goals_made50_59 | logical | Field goals made from 50 to 59 yards. |
| kicking_field_goals_made60_99 | logical | Field goals made from 60 or more yards. |
| kicking_field_goals_made50 | logical | Field goals made from 50 or more yards. |
| kicking_field_goals_made_yards | logical | Distances of all field goals made, added up. |
| kicking_field_goals_missed_yards | logical | Distances of all field goals missed, added up. |
| kicking_kickoff_returns | logical | Kickoff returns allowed. |
| kicking_kickoff_return_touchdowns | logical | Kickoff returns allowed for a touchdown. |
| kicking_kickoff_return_yards | logical | Kickoff return yards allowed. |
| kicking_kickoffs | logical | Kickoffs. |
| kicking_kickoff_yards | logical | Kickoff yards. |
| kicking_long_field_goal_attempt | logical | Longest field goal attempted, in yards. |
| kicking_long_field_goal_made | logical | Longest field goal made, in yards. |
| kicking_long_kickoff | logical | Longest kickoff, in yards. |
| kicking_team_games_played | logical | Games the team played. |
| kicking_total_kicking_points | logical | Points from field goals and extra points. |
| kicking_touchback_pct | logical | Touchbacks per 100 kickoffs. |
| kicking_touchbacks | logical | Kickoffs that ended in a touchback. |
| returning_def_fumble_returns | logical | Fumbles returned by the defense. |
| returning_def_fumble_return_yards | logical | Fumble return yards by the defense. |
| returning_fumble_recoveries | logical | Fumbles recovered. |
| returning_fumble_recovery_yards | logical | Yards gained on fumble recoveries. |
| returning_kick_return_fair_catches | logical | Kickoffs fair caught. |
| returning_kick_return_fair_catch_pct | logical | Kickoffs fair caught per 100. |
| returning_kick_return_fumbles | logical | Fumbles on kickoff returns. |
| returning_kick_return_fumbles_lost | logical | Fumbles lost on kickoff returns. |
| returning_kick_returns | logical | Kickoff returns. |
| returning_kick_return_touchdowns | logical | Kickoffs returned for a touchdown. |
| returning_kick_return_yards | logical | Kickoff return yards. |
| returning_long_kick_return | logical | Longest kickoff return, in yards. |
| returning_long_punt_return | logical | Longest punt return, in yards. |
| returning_misc_fumble_returns | logical | Miscellaneous fumble returns. |
| returning_misc_fumble_return_yards | logical | Yards on miscellaneous fumble returns. |
| returning_opp_fumble_recoveries | logical | Fumbles recovered by the opponent. |
| returning_opp_fumble_recovery_yards | logical | Yards the opponent gained on fumble recoveries. |
| returning_opp_special_team_fumble_returns | logical | Fumbles returned by the opponent's special teams. |
| returning_opp_special_team_fumble_return_yards | logical | Fumble return yards by the opponent's special teams. |
| returning_punt_return_fair_catches | logical | Punts fair caught. |
| returning_punt_return_fair_catch_pct | logical | Punts fair caught per 100. |
| returning_punt_return_fumbles | logical | Fumbles on punt returns. |
| returning_punt_return_fumbles_lost | logical | Fumbles lost on punt returns. |
| returning_punt_returns | logical | Punt returns. |
| returning_punt_returns_started_inside_the10 | logical | Punt returns started inside the returner's own 10. |
| returning_punt_returns_started_inside_the20 | logical | Punt returns started inside the returner's own 20. |
| returning_punt_return_touchdowns | logical | Punts returned for a touchdown. |
| returning_punt_return_yards | logical | Punt return yards. |
| returning_special_team_fumble_returns | logical | Fumbles returned by special teams. |
| returning_special_team_fumble_return_yards | logical | Fumble return yards by special teams. |
| returning_team_games_played | logical | Games counted for the return stats; can be fewer than the games the team played. |
| returning_yards_per_kick_return | logical | Yards per kickoff return. |
| returning_yards_per_punt_return | logical | Yards per punt return. |
| returning_yards_per_return | logical | Yards per kickoff or punt return. |
| punting_avg_punt_return_yards | logical | Yards per punt return allowed. |
| punting_fair_catches | logical | Punts the opponent fair caught. |
| punting_gross_avg_punt_yards | logical | Yards per punt, before returns. |
| punting_long_punt | logical | Longest punt, in yards. |
| punting_net_avg_punt_yards | logical | Net yards per punt, as ESPN computes it. |
| punting_punt_returns | logical | Punt returns allowed. |
| punting_punt_return_yards | logical | Punt return yards allowed. |
| punting_punts | logical | Punts. |
| punting_punts_blocked | logical | Punts blocked by the opponent. |
| punting_punts_blocked_pct | logical | Punts blocked per 100. |
| punting_punts_inside10 | logical | Punts downed inside the opponent's 10. |
| punting_punts_inside10pct | logical | Punts downed inside the opponent's 10, per 100. |
| punting_punts_inside20 | logical | Punts downed inside the opponent's 20. |
| punting_punts_inside20pct | logical | Punts downed inside the opponent's 20, per 100. |
| punting_punt_yards | logical | Gross punt yards. |
| punting_team_games_played | logical | Games the team played. |
| punting_touchback_pct | logical | Touchbacks per 100 punts. |
| punting_touchbacks | logical | Punts that ended in a touchback. |
| miscellaneous_first_downs | logical | First downs. |
| miscellaneous_first_downs_passing | logical | First downs gained by passing. |
| miscellaneous_first_downs_penalty | logical | First downs gained by penalty. |
| miscellaneous_first_downs_per_game | logical | First downs per game. |
| miscellaneous_first_downs_rushing | logical | First downs gained by rushing. |
| miscellaneous_fourth_down_attempts | logical | Fourth downs attempted. |
| miscellaneous_fourth_down_conv_pct | logical | Fourth downs converted per 100 attempted. |
| miscellaneous_fourth_down_convs | logical | Fourth downs converted. |
| miscellaneous_fumbles_lost | logical | Fumbles recovered by the opponent. |
| miscellaneous_possession_time_seconds | logical | Time of possession over the season, in seconds. |
| miscellaneous_redzone_efficiency_pct | logical | Red zone trips converted, per 100. |
| miscellaneous_redzone_field_goal_pct | logical | Red zone trips that ended in a field goal, per 100. |
| miscellaneous_redzone_scoring_pct | logical | Red zone trips that ended in a score, per 100. |
| miscellaneous_redzone_touchdown_pct | logical | Red zone trips that ended in a touchdown, per 100. |
| miscellaneous_third_down_attempts | logical | Third downs attempted. |
| miscellaneous_third_down_conv_pct | logical | Third downs converted per 100 attempted. |
| miscellaneous_third_down_convs | logical | Third downs converted. |
| miscellaneous_total_giveaways | logical | Interceptions thrown plus fumbles lost. |
| miscellaneous_total_penalties | logical | Penalties. |
| miscellaneous_total_penalty_yards | logical | Penalty yards. |
| miscellaneous_total_takeaways | logical | Interceptions made plus fumbles recovered. |
| miscellaneous_total_drives | logical | Drives. |
| miscellaneous_turn_over_differential | logical | Takeaways minus giveaways. |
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

A stat ESPN has no data for is usually 0 rather than `NA`: yards after
the catch, stuffs, targets and big plays read 0 in the player seasons
checked (2013, 2022 and 2025). A category ESPN leaves out for a player
is `NA`.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(espn_cfb_player_stats(athlete_id = 530308, year = 2013))
#> ── CFB Player Season stats from ESPN.com ───────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-31 17:34:06 UTC
#> # A tibble: 1 × 343
#>   season season_type athlete_id athlete_uid      athlete_guid athlete_type sdr  
#>    <dbl> <chr>       <chr>      <chr>            <chr>        <chr>        <chr>
#> 1   2013 regular     530308     s:20~l:23~a:530… 57af2581-ce… football     2969…
#> # ℹ 336 more variables: first_name <chr>, last_name <chr>, full_name <chr>,
#> #   display_name <chr>, short_name <chr>, weight <dbl>, display_weight <chr>,
#> #   height <dbl>, display_height <chr>, age <int>, date_of_birth <chr>,
#> #   birth_place_city <chr>, birth_place_state <chr>, birth_place_country <chr>,
#> #   birth_country_alternate_id <chr>, birth_country_abbreviation <chr>,
#> #   slug <chr>, jersey <chr>, flag_href <chr>, flag_alt <chr>,
#> #   flag_x_country_flag <chr>, position_id <chr>, position_name <chr>, …
  try(espn_cfb_player_stats(athlete_id = 4360799, year = 2022))
#> ── CFB Player Season stats from ESPN.com ───────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-31 17:34:07 UTC
#> # A tibble: 1 × 351
#>   season season_type athlete_id athlete_uid      athlete_guid athlete_type sdr  
#>    <dbl> <chr>       <chr>      <chr>            <chr>        <chr>        <chr>
#> 1   2022 regular     4360799    s:20~l:23~a:436… 3deb6032-be… football     4360…
#> # ℹ 344 more variables: first_name <chr>, last_name <chr>, full_name <chr>,
#> #   display_name <chr>, short_name <chr>, weight <dbl>, display_weight <chr>,
#> #   height <dbl>, display_height <chr>, age <int>, date_of_birth <chr>,
#> #   birth_place_city <chr>, birth_place_state <chr>, birth_place_country <chr>,
#> #   birth_country_alternate_id <chr>, birth_country_abbreviation <chr>,
#> #   slug <chr>, headshot_href <chr>, headshot_alt <chr>, jersey <chr>,
#> #   flag_href <chr>, flag_alt <chr>, flag_x_country_flag <chr>, …
# }
```

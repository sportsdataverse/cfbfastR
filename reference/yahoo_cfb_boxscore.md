# **Get Yahoo Sports college football boxscore (raw JSON)**

Returns the raw shangrila `playbookBoxscore` JSON as a nested list. The
game is `data$games[[1]]`: each side's lineup lists the players Yahoo
features, with up to 12 headline stats each; stat names are in
`data$footballStatTypes` and positions in `data$footballPositions`. The
payload also carries drives, play-by-play and the win-probability
timeline. Shangrila has no full box score (no team-stat rows). Yahoo
retired the editorial box score this used to wrap on 2026-11-20.

## Usage

``` r
yahoo_cfb_boxscore(game_id)
```

## Arguments

- game_id:

  (character, required): Dotted game id (e.g. `"ncaaf.g.202509200023"`).

## Value

The full parsed JSON response as a nested list; `NULL`, with a message,
when Yahoo has no such game (HTTP 204, an empty body, or an empty
`data$games`). A failed request raises a `cfbfastR_error`.

## See also

Other Yahoo CFB Functions:
[`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md),
[`yahoo_cfb_player_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats_legacy.md),
[`yahoo_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_scoreboard.md),
[`yahoo_cfb_team_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats.md),
[`yahoo_cfb_team_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats_legacy.md)

## Examples

``` r
# \donttest{
  try(yahoo_cfb_boxscore(game_id = "ncaaf.g.202509200023"))
#> $data
#> $data$footballPositions
#> $data$footballPositions[[1]]
#> $data$footballPositions[[1]]$positionId
#> [1] "WIDE_RECEIVER"
#> 
#> $data$footballPositions[[1]]$name
#> [1] "Wide Receiver"
#> 
#> $data$footballPositions[[1]]$abbreviation
#> [1] "WR"
#> 
#> 
#> $data$footballPositions[[2]]
#> $data$footballPositions[[2]]$positionId
#> [1] "LEFT_OFFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[2]]$name
#> [1] "Left Offensive Tackle"
#> 
#> $data$footballPositions[[2]]$abbreviation
#> [1] "LO"
#> 
#> 
#> $data$footballPositions[[3]]
#> $data$footballPositions[[3]]$positionId
#> [1] "LEFT_OFFENSIVE_GUARD"
#> 
#> $data$footballPositions[[3]]$name
#> [1] "Left Offensive Guard"
#> 
#> $data$footballPositions[[3]]$abbreviation
#> [1] "LO"
#> 
#> 
#> $data$footballPositions[[4]]
#> $data$footballPositions[[4]]$positionId
#> [1] "CENTER"
#> 
#> $data$footballPositions[[4]]$name
#> [1] "Center"
#> 
#> $data$footballPositions[[4]]$abbreviation
#> [1] "C"
#> 
#> 
#> $data$footballPositions[[5]]
#> $data$footballPositions[[5]]$positionId
#> [1] "RIGHT_OFFENSIVE_GUARD"
#> 
#> $data$footballPositions[[5]]$name
#> [1] "Right Offensive Guard"
#> 
#> $data$footballPositions[[5]]$abbreviation
#> [1] "RO"
#> 
#> 
#> $data$footballPositions[[6]]
#> $data$footballPositions[[6]]$positionId
#> [1] "RIGHT_OFFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[6]]$name
#> [1] "Right Offensive Tackle"
#> 
#> $data$footballPositions[[6]]$abbreviation
#> [1] "RO"
#> 
#> 
#> $data$footballPositions[[7]]
#> $data$footballPositions[[7]]$positionId
#> [1] "TIGHT_END"
#> 
#> $data$footballPositions[[7]]$name
#> [1] "Tight End"
#> 
#> $data$footballPositions[[7]]$abbreviation
#> [1] "TE"
#> 
#> 
#> $data$footballPositions[[8]]
#> $data$footballPositions[[8]]$positionId
#> [1] "QUARTERBACK"
#> 
#> $data$footballPositions[[8]]$name
#> [1] "Quarterback"
#> 
#> $data$footballPositions[[8]]$abbreviation
#> [1] "QB"
#> 
#> 
#> $data$footballPositions[[9]]
#> $data$footballPositions[[9]]$positionId
#> [1] "RUNNING_BACK"
#> 
#> $data$footballPositions[[9]]$name
#> [1] "Running Back"
#> 
#> $data$footballPositions[[9]]$abbreviation
#> [1] "RB"
#> 
#> 
#> $data$footballPositions[[10]]
#> $data$footballPositions[[10]]$positionId
#> [1] "FULLBACK"
#> 
#> $data$footballPositions[[10]]$name
#> [1] "Fullback"
#> 
#> $data$footballPositions[[10]]$abbreviation
#> [1] "FB"
#> 
#> 
#> $data$footballPositions[[11]]
#> $data$footballPositions[[11]]$positionId
#> [1] "LEFT_DEFENSIVE_END"
#> 
#> $data$footballPositions[[11]]$name
#> [1] "Left Defensive End"
#> 
#> $data$footballPositions[[11]]$abbreviation
#> [1] "LD"
#> 
#> 
#> $data$footballPositions[[12]]
#> $data$footballPositions[[12]]$positionId
#> [1] "NOSE_TACKLE"
#> 
#> $data$footballPositions[[12]]$name
#> [1] "Nose Tackle"
#> 
#> $data$footballPositions[[12]]$abbreviation
#> [1] "NT"
#> 
#> 
#> $data$footballPositions[[13]]
#> $data$footballPositions[[13]]$positionId
#> [1] "RIGHT_DEFENSIVE_END"
#> 
#> $data$footballPositions[[13]]$name
#> [1] "Right Defensive End"
#> 
#> $data$footballPositions[[13]]$abbreviation
#> [1] "RD"
#> 
#> 
#> $data$footballPositions[[14]]
#> $data$footballPositions[[14]]$positionId
#> [1] "LEFT_OUTSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[14]]$name
#> [1] "Left Outside Linebacker"
#> 
#> $data$footballPositions[[14]]$abbreviation
#> [1] "LO"
#> 
#> 
#> $data$footballPositions[[15]]
#> $data$footballPositions[[15]]$positionId
#> [1] "LEFT_INSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[15]]$name
#> [1] "Left Inside Linebacker"
#> 
#> $data$footballPositions[[15]]$abbreviation
#> [1] "LI"
#> 
#> 
#> $data$footballPositions[[16]]
#> $data$footballPositions[[16]]$positionId
#> [1] "RIGHT_INSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[16]]$name
#> [1] "Right Inside Linebacker"
#> 
#> $data$footballPositions[[16]]$abbreviation
#> [1] "RI"
#> 
#> 
#> $data$footballPositions[[17]]
#> $data$footballPositions[[17]]$positionId
#> [1] "RIGHT_OUTSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[17]]$name
#> [1] "Right Outside Linebacker"
#> 
#> $data$footballPositions[[17]]$abbreviation
#> [1] "RO"
#> 
#> 
#> $data$footballPositions[[18]]
#> $data$footballPositions[[18]]$positionId
#> [1] "LEFT_CORNERBACK"
#> 
#> $data$footballPositions[[18]]$name
#> [1] "Left Cornerback"
#> 
#> $data$footballPositions[[18]]$abbreviation
#> [1] "LC"
#> 
#> 
#> $data$footballPositions[[19]]
#> $data$footballPositions[[19]]$positionId
#> [1] "RIGHT_CORNERBACK"
#> 
#> $data$footballPositions[[19]]$name
#> [1] "Right Cornerback"
#> 
#> $data$footballPositions[[19]]$abbreviation
#> [1] "RC"
#> 
#> 
#> $data$footballPositions[[20]]
#> $data$footballPositions[[20]]$positionId
#> [1] "STRONG_SAFETY"
#> 
#> $data$footballPositions[[20]]$name
#> [1] "Strong Safety"
#> 
#> $data$footballPositions[[20]]$abbreviation
#> [1] "SS"
#> 
#> 
#> $data$footballPositions[[21]]
#> $data$footballPositions[[21]]$positionId
#> [1] "FREE_SAFETY"
#> 
#> $data$footballPositions[[21]]$name
#> [1] "Free Safety"
#> 
#> $data$footballPositions[[21]]$abbreviation
#> [1] "FS"
#> 
#> 
#> $data$footballPositions[[22]]
#> $data$footballPositions[[22]]$positionId
#> [1] "KICKER"
#> 
#> $data$footballPositions[[22]]$name
#> [1] "Kicker"
#> 
#> $data$footballPositions[[22]]$abbreviation
#> [1] "K"
#> 
#> 
#> $data$footballPositions[[23]]
#> $data$footballPositions[[23]]$positionId
#> [1] "PUNTER"
#> 
#> $data$footballPositions[[23]]$name
#> [1] "Punter"
#> 
#> $data$footballPositions[[23]]$abbreviation
#> [1] "P"
#> 
#> 
#> $data$footballPositions[[24]]
#> $data$footballPositions[[24]]$positionId
#> [1] "LEFT_DEFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[24]]$name
#> [1] "Left Defensive Tackle"
#> 
#> $data$footballPositions[[24]]$abbreviation
#> [1] "LD"
#> 
#> 
#> $data$footballPositions[[25]]
#> $data$footballPositions[[25]]$positionId
#> [1] "RIGHT_DEFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[25]]$name
#> [1] "Right Defensive Tackle"
#> 
#> $data$footballPositions[[25]]$abbreviation
#> [1] "RD"
#> 
#> 
#> $data$footballPositions[[26]]
#> $data$footballPositions[[26]]$positionId
#> [1] "LEFT_LINEBACKER"
#> 
#> $data$footballPositions[[26]]$name
#> [1] "Left Linebacker"
#> 
#> $data$footballPositions[[26]]$abbreviation
#> [1] "LL"
#> 
#> 
#> $data$footballPositions[[27]]
#> $data$footballPositions[[27]]$positionId
#> [1] "MIDDLE_LINEBACKER"
#> 
#> $data$footballPositions[[27]]$name
#> [1] "Middle Linebacker"
#> 
#> $data$footballPositions[[27]]$abbreviation
#> [1] "ML"
#> 
#> 
#> $data$footballPositions[[28]]
#> $data$footballPositions[[28]]$positionId
#> [1] "RIGHT_LINEBACKER"
#> 
#> $data$footballPositions[[28]]$name
#> [1] "Right Linebacker"
#> 
#> $data$footballPositions[[28]]$abbreviation
#> [1] "RL"
#> 
#> 
#> $data$footballPositions[[29]]
#> $data$footballPositions[[29]]$positionId
#> [1] "CORNERBACK"
#> 
#> $data$footballPositions[[29]]$name
#> [1] "Cornerback"
#> 
#> $data$footballPositions[[29]]$abbreviation
#> [1] "CB"
#> 
#> 
#> $data$footballPositions[[30]]
#> $data$footballPositions[[30]]$positionId
#> [1] "LINEBACKER"
#> 
#> $data$footballPositions[[30]]$name
#> [1] "Linebacker"
#> 
#> $data$footballPositions[[30]]$abbreviation
#> [1] "LB"
#> 
#> 
#> $data$footballPositions[[31]]
#> $data$footballPositions[[31]]$positionId
#> [1] "DEFENSIVE_END"
#> 
#> $data$footballPositions[[31]]$name
#> [1] "Defensive End"
#> 
#> $data$footballPositions[[31]]$abbreviation
#> [1] "DE"
#> 
#> 
#> $data$footballPositions[[32]]
#> $data$footballPositions[[32]]$positionId
#> [1] "DEFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[32]]$name
#> [1] "Defensive Tackle"
#> 
#> $data$footballPositions[[32]]$abbreviation
#> [1] "DT"
#> 
#> 
#> $data$footballPositions[[33]]
#> $data$footballPositions[[33]]$positionId
#> [1] "DEFENSIVE_BACK"
#> 
#> $data$footballPositions[[33]]$name
#> [1] "Defensive Back"
#> 
#> $data$footballPositions[[33]]$abbreviation
#> [1] "DB"
#> 
#> 
#> $data$footballPositions[[34]]
#> $data$footballPositions[[34]]$positionId
#> [1] "SAFETY"
#> 
#> $data$footballPositions[[34]]$name
#> [1] "Safety"
#> 
#> $data$footballPositions[[34]]$abbreviation
#> [1] "S"
#> 
#> 
#> $data$footballPositions[[35]]
#> $data$footballPositions[[35]]$positionId
#> [1] "WEAKSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[35]]$name
#> [1] "Weakside Linebacker"
#> 
#> $data$footballPositions[[35]]$abbreviation
#> [1] "WLB"
#> 
#> 
#> $data$footballPositions[[36]]
#> $data$footballPositions[[36]]$positionId
#> [1] "STRONGSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[36]]$name
#> [1] "Strongside Linebacker"
#> 
#> $data$footballPositions[[36]]$abbreviation
#> [1] "SLB"
#> 
#> 
#> $data$footballPositions[[37]]
#> $data$footballPositions[[37]]$positionId
#> [1] "LONG_SNAPPER"
#> 
#> $data$footballPositions[[37]]$name
#> [1] "Long Snapper"
#> 
#> $data$footballPositions[[37]]$abbreviation
#> [1] "LS"
#> 
#> 
#> $data$footballPositions[[38]]
#> $data$footballPositions[[38]]$positionId
#> [1] "UNDEFINED_POSITION"
#> 
#> $data$footballPositions[[38]]$name
#> [1] "Undefined Position"
#> 
#> $data$footballPositions[[38]]$abbreviation
#> [1] "N/A"
#> 
#> 
#> $data$footballPositions[[39]]
#> $data$footballPositions[[39]]$positionId
#> [1] "OFFENSIVE_LINEMAN"
#> 
#> $data$footballPositions[[39]]$name
#> [1] "Offensive Lineman"
#> 
#> $data$footballPositions[[39]]$abbreviation
#> [1] "OL"
#> 
#> 
#> $data$footballPositions[[40]]
#> $data$footballPositions[[40]]$positionId
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> $data$footballPositions[[40]]$name
#> [1] "Defensive Lineman"
#> 
#> $data$footballPositions[[40]]$abbreviation
#> [1] "DL"
#> 
#> 
#> $data$footballPositions[[41]]
#> $data$footballPositions[[41]]$positionId
#> [1] "OFFENSIVE_TACKLE"
#> 
#> $data$footballPositions[[41]]$name
#> [1] "Offensive Tackle"
#> 
#> $data$footballPositions[[41]]$abbreviation
#> [1] "OT"
#> 
#> 
#> $data$footballPositions[[42]]
#> $data$footballPositions[[42]]$positionId
#> [1] "OFFENSIVE_GUARD"
#> 
#> $data$footballPositions[[42]]$name
#> [1] "Offensive Guard"
#> 
#> $data$footballPositions[[42]]$abbreviation
#> [1] "OG"
#> 
#> 
#> $data$footballPositions[[43]]
#> $data$footballPositions[[43]]$positionId
#> [1] "HALFBACK"
#> 
#> $data$footballPositions[[43]]$name
#> [1] "Halfback"
#> 
#> $data$footballPositions[[43]]$abbreviation
#> [1] "HB"
#> 
#> 
#> $data$footballPositions[[44]]
#> $data$footballPositions[[44]]$positionId
#> [1] "SLOT_BACK"
#> 
#> $data$footballPositions[[44]]$name
#> [1] "Slot Back"
#> 
#> $data$footballPositions[[44]]$abbreviation
#> [1] "SB"
#> 
#> 
#> $data$footballPositions[[45]]
#> $data$footballPositions[[45]]$positionId
#> [1] "INSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[45]]$name
#> [1] "Inside Linebacker"
#> 
#> $data$footballPositions[[45]]$abbreviation
#> [1] "ILB"
#> 
#> 
#> $data$footballPositions[[46]]
#> $data$footballPositions[[46]]$positionId
#> [1] "OUTSIDE_LINEBACKER"
#> 
#> $data$footballPositions[[46]]$name
#> [1] "Outside Linebacker"
#> 
#> $data$footballPositions[[46]]$abbreviation
#> [1] "OLB"
#> 
#> 
#> $data$footballPositions[[47]]
#> $data$footballPositions[[47]]$positionId
#> [1] "EDGE"
#> 
#> $data$footballPositions[[47]]$name
#> [1] "Edge"
#> 
#> $data$footballPositions[[47]]$abbreviation
#> [1] "EDGE"
#> 
#> 
#> $data$footballPositions[[48]]
#> $data$footballPositions[[48]]$positionId
#> [1] "SPECIAL_TEAMS"
#> 
#> $data$footballPositions[[48]]$name
#> [1] "Special Teams"
#> 
#> $data$footballPositions[[48]]$abbreviation
#> [1] "SPT"
#> 
#> 
#> $data$footballPositions[[49]]
#> $data$footballPositions[[49]]$positionId
#> [1] "GUARD"
#> 
#> $data$footballPositions[[49]]$name
#> [1] "Guard"
#> 
#> $data$footballPositions[[49]]$abbreviation
#> [1] "G"
#> 
#> 
#> $data$footballPositions[[50]]
#> $data$footballPositions[[50]]$positionId
#> [1] "KICK_RETURNER"
#> 
#> $data$footballPositions[[50]]$name
#> [1] "Kick Returner"
#> 
#> $data$footballPositions[[50]]$abbreviation
#> [1] "KR"
#> 
#> 
#> $data$footballPositions[[51]]
#> $data$footballPositions[[51]]$positionId
#> [1] "PUNT_RETURNER"
#> 
#> $data$footballPositions[[51]]$name
#> [1] "Punt Returner"
#> 
#> $data$footballPositions[[51]]$abbreviation
#> [1] "PR"
#> 
#> 
#> $data$footballPositions[[52]]
#> $data$footballPositions[[52]]$positionId
#> [1] "TACKLE"
#> 
#> $data$footballPositions[[52]]$name
#> [1] "Tackle"
#> 
#> $data$footballPositions[[52]]$abbreviation
#> [1] "T"
#> 
#> 
#> $data$footballPositions[[53]]
#> $data$footballPositions[[53]]$positionId
#> [1] "HOLDER"
#> 
#> $data$footballPositions[[53]]$name
#> [1] "Holder"
#> 
#> $data$footballPositions[[53]]$abbreviation
#> [1] "HL"
#> 
#> 
#> $data$footballPositions[[54]]
#> $data$footballPositions[[54]]$positionId
#> [1] "KICKER_FG"
#> 
#> $data$footballPositions[[54]]$name
#> [1] "Kicker (FG)"
#> 
#> $data$footballPositions[[54]]$abbreviation
#> [1] "KF"
#> 
#> 
#> $data$footballPositions[[55]]
#> $data$footballPositions[[55]]$positionId
#> [1] "KICKER_KO"
#> 
#> $data$footballPositions[[55]]$name
#> [1] "Kicker (KO)"
#> 
#> $data$footballPositions[[55]]$abbreviation
#> [1] "KK"
#> 
#> 
#> $data$footballPositions[[56]]
#> $data$footballPositions[[56]]$positionId
#> [1] "ATHLETE"
#> 
#> $data$footballPositions[[56]]$name
#> [1] "Athlete"
#> 
#> $data$footballPositions[[56]]$abbreviation
#> [1] "ATH"
#> 
#> 
#> $data$footballPositions[[57]]
#> $data$footballPositions[[57]]$positionId
#> [1] "KICKER_PUNTER"
#> 
#> $data$footballPositions[[57]]$name
#> [1] "Kicker/Punter"
#> 
#> $data$footballPositions[[57]]$abbreviation
#> [1] "K/P"
#> 
#> 
#> 
#> $data$footballStatTypes
#> $data$footballStatTypes[[1]]
#> $data$footballStatTypes[[1]]$statId
#> [1] "GAMES_OFFENSE"
#> 
#> $data$footballStatTypes[[1]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[1]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[1]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[1]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[1]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[2]]
#> $data$footballStatTypes[[2]]$statId
#> [1] "POINTS"
#> 
#> $data$footballStatTypes[[2]]$abbreviation
#> [1] "Pts"
#> 
#> $data$footballStatTypes[[2]]$displayName
#> [1] "Points"
#> 
#> $data$footballStatTypes[[2]]$shortName
#> [1] "Points"
#> 
#> $data$footballStatTypes[[2]]$contextAgnosticAbbreviation
#> [1] "Pts"
#> 
#> $data$footballStatTypes[[2]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[3]]
#> $data$footballStatTypes[[3]]$statId
#> [1] "POINTS_PER_GAME"
#> 
#> $data$footballStatTypes[[3]]$abbreviation
#> [1] "Pts/G"
#> 
#> $data$footballStatTypes[[3]]$displayName
#> [1] "Points per Game"
#> 
#> $data$footballStatTypes[[3]]$shortName
#> [1] "Points per Game"
#> 
#> $data$footballStatTypes[[3]]$contextAgnosticAbbreviation
#> [1] "Pts/G"
#> 
#> $data$footballStatTypes[[3]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[4]]
#> $data$footballStatTypes[[4]]$statId
#> [1] "TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[4]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[4]]$displayName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[4]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[4]]$contextAgnosticAbbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[4]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[5]]
#> $data$footballStatTypes[[5]]$statId
#> [1] "TOUCHDOWNS_PER_GAME"
#> 
#> $data$footballStatTypes[[5]]$abbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[5]]$displayName
#> [1] "Touchdowns per Game"
#> 
#> $data$footballStatTypes[[5]]$shortName
#> [1] "Touchdowns per Game"
#> 
#> $data$footballStatTypes[[5]]$contextAgnosticAbbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[5]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[6]]
#> $data$footballStatTypes[[6]]$statId
#> [1] "TOTAL_OFFENSIVE_YARDS"
#> 
#> $data$footballStatTypes[[6]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[6]]$displayName
#> [1] "Total Offensive Yards"
#> 
#> $data$footballStatTypes[[6]]$shortName
#> [1] "Total Offensive Yards"
#> 
#> $data$footballStatTypes[[6]]$contextAgnosticAbbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[6]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[7]]
#> $data$footballStatTypes[[7]]$statId
#> [1] "TOTAL_OFFENSIVE_YARDS_PER_GAME"
#> 
#> $data$footballStatTypes[[7]]$abbreviation
#> [1] "Yds/G"
#> 
#> $data$footballStatTypes[[7]]$displayName
#> [1] "Total Offensive Yards per Game"
#> 
#> $data$footballStatTypes[[7]]$shortName
#> [1] "Total Offensive Yards per Game"
#> 
#> $data$footballStatTypes[[7]]$contextAgnosticAbbreviation
#> [1] "Yds/G"
#> 
#> $data$footballStatTypes[[7]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[8]]
#> $data$footballStatTypes[[8]]$statId
#> [1] "ALL_PURPOSE_YARDS"
#> 
#> $data$footballStatTypes[[8]]$abbreviation
#> [1] "APYds"
#> 
#> $data$footballStatTypes[[8]]$displayName
#> [1] "All-Purpose Yards"
#> 
#> $data$footballStatTypes[[8]]$shortName
#> [1] "All-Purpose Yards"
#> 
#> $data$footballStatTypes[[8]]$contextAgnosticAbbreviation
#> [1] "APYds"
#> 
#> $data$footballStatTypes[[8]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[9]]
#> $data$footballStatTypes[[9]]$statId
#> [1] "FIRST_DOWNS"
#> 
#> $data$footballStatTypes[[9]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[9]]$displayName
#> [1] "First Downs"
#> 
#> $data$footballStatTypes[[9]]$shortName
#> [1] "First Downs"
#> 
#> $data$footballStatTypes[[9]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[9]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[10]]
#> $data$footballStatTypes[[10]]$statId
#> [1] "FIRST_DOWNS_PER_GAME"
#> 
#> $data$footballStatTypes[[10]]$abbreviation
#> [1] "1stD/G"
#> 
#> $data$footballStatTypes[[10]]$displayName
#> [1] "First Downs per Game"
#> 
#> $data$footballStatTypes[[10]]$shortName
#> [1] "First Downs per Game"
#> 
#> $data$footballStatTypes[[10]]$contextAgnosticAbbreviation
#> [1] "1stD/G"
#> 
#> $data$footballStatTypes[[10]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[11]]
#> $data$footballStatTypes[[11]]$statId
#> [1] "THIRD_DOWN_ATTEMPTS"
#> 
#> $data$footballStatTypes[[11]]$abbreviation
#> [1] "3rdA"
#> 
#> $data$footballStatTypes[[11]]$displayName
#> [1] "Third Down Attempts"
#> 
#> $data$footballStatTypes[[11]]$shortName
#> [1] "Third Down Attempts"
#> 
#> $data$footballStatTypes[[11]]$contextAgnosticAbbreviation
#> [1] "3rdA"
#> 
#> $data$footballStatTypes[[11]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[12]]
#> $data$footballStatTypes[[12]]$statId
#> [1] "THIRD_DOWN_CONVERSIONS"
#> 
#> $data$footballStatTypes[[12]]$abbreviation
#> [1] "3rdM"
#> 
#> $data$footballStatTypes[[12]]$displayName
#> [1] "Third Down Conversions"
#> 
#> $data$footballStatTypes[[12]]$shortName
#> [1] "Third Down Conversions"
#> 
#> $data$footballStatTypes[[12]]$contextAgnosticAbbreviation
#> [1] "3rdM"
#> 
#> $data$footballStatTypes[[12]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[13]]
#> $data$footballStatTypes[[13]]$statId
#> [1] "THIRD_DOWN_CONVERSION_PERCENTAGE"
#> 
#> $data$footballStatTypes[[13]]$abbreviation
#> [1] "3rdD%"
#> 
#> $data$footballStatTypes[[13]]$displayName
#> [1] "Third Down Conversion Percentage"
#> 
#> $data$footballStatTypes[[13]]$shortName
#> [1] "Third Down Conversion Percentage"
#> 
#> $data$footballStatTypes[[13]]$contextAgnosticAbbreviation
#> [1] "3rdD%"
#> 
#> $data$footballStatTypes[[13]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[14]]
#> $data$footballStatTypes[[14]]$statId
#> [1] "THIRD_DOWN_CONVERSION_PERCENTAGE_RANK"
#> 
#> $data$footballStatTypes[[14]]$abbreviation
#> [1] "3rdD% Rank"
#> 
#> $data$footballStatTypes[[14]]$displayName
#> [1] "Third Down Conversion Percentage Rank"
#> 
#> $data$footballStatTypes[[14]]$shortName
#> [1] "Third Down Conversion Percentage Rank"
#> 
#> $data$footballStatTypes[[14]]$contextAgnosticAbbreviation
#> [1] "3rdD% Rank"
#> 
#> $data$footballStatTypes[[14]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[15]]
#> $data$footballStatTypes[[15]]$statId
#> [1] "FOURTH_DOWN_ATTEMPTS"
#> 
#> $data$footballStatTypes[[15]]$abbreviation
#> [1] "4thA"
#> 
#> $data$footballStatTypes[[15]]$displayName
#> [1] "Fourth Down Attempts"
#> 
#> $data$footballStatTypes[[15]]$shortName
#> [1] "Fourth Down Attempts"
#> 
#> $data$footballStatTypes[[15]]$contextAgnosticAbbreviation
#> [1] "4thA"
#> 
#> $data$footballStatTypes[[15]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[16]]
#> $data$footballStatTypes[[16]]$statId
#> [1] "FOURTH_DOWN_CONVERSIONS"
#> 
#> $data$footballStatTypes[[16]]$abbreviation
#> [1] "4thM"
#> 
#> $data$footballStatTypes[[16]]$displayName
#> [1] "Fourth Down Conversions"
#> 
#> $data$footballStatTypes[[16]]$shortName
#> [1] "Fourth Down Conversions"
#> 
#> $data$footballStatTypes[[16]]$contextAgnosticAbbreviation
#> [1] "4thM"
#> 
#> $data$footballStatTypes[[16]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[17]]
#> $data$footballStatTypes[[17]]$statId
#> [1] "FOURTH_DOWN_CONVERSION_PERCENTAGE"
#> 
#> $data$footballStatTypes[[17]]$abbreviation
#> [1] "4thD%"
#> 
#> $data$footballStatTypes[[17]]$displayName
#> [1] "Fourth Down Conversion Percentage"
#> 
#> $data$footballStatTypes[[17]]$shortName
#> [1] "Fourth Down Conversion Percentage"
#> 
#> $data$footballStatTypes[[17]]$contextAgnosticAbbreviation
#> [1] "4thD%"
#> 
#> $data$footballStatTypes[[17]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[18]]
#> $data$footballStatTypes[[18]]$statId
#> [1] "OFFENSIVE_PENALTIES"
#> 
#> $data$footballStatTypes[[18]]$abbreviation
#> [1] "PEN"
#> 
#> $data$footballStatTypes[[18]]$displayName
#> [1] "Offensive Penalties"
#> 
#> $data$footballStatTypes[[18]]$shortName
#> [1] "Offensive Penalties"
#> 
#> $data$footballStatTypes[[18]]$contextAgnosticAbbreviation
#> [1] "PEN"
#> 
#> $data$footballStatTypes[[18]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[19]]
#> $data$footballStatTypes[[19]]$statId
#> [1] "OFFENSIVE_PENALTY_YARDS_LOST"
#> 
#> $data$footballStatTypes[[19]]$abbreviation
#> [1] "PYds"
#> 
#> $data$footballStatTypes[[19]]$displayName
#> [1] "Offensive Penalty Yards Lost"
#> 
#> $data$footballStatTypes[[19]]$shortName
#> [1] "Offensive Penalty Yards Lost"
#> 
#> $data$footballStatTypes[[19]]$contextAgnosticAbbreviation
#> [1] "PYds"
#> 
#> $data$footballStatTypes[[19]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[20]]
#> $data$footballStatTypes[[20]]$statId
#> [1] "TIME_OF_POSSESSION"
#> 
#> $data$footballStatTypes[[20]]$abbreviation
#> [1] "ToP"
#> 
#> $data$footballStatTypes[[20]]$displayName
#> [1] "Time of Possession"
#> 
#> $data$footballStatTypes[[20]]$shortName
#> [1] "Time of Possession"
#> 
#> $data$footballStatTypes[[20]]$contextAgnosticAbbreviation
#> [1] "ToP"
#> 
#> $data$footballStatTypes[[20]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[21]]
#> $data$footballStatTypes[[21]]$statId
#> [1] "TIME_OF_POSSESSION_PER_GAME"
#> 
#> $data$footballStatTypes[[21]]$abbreviation
#> [1] "ToP/G"
#> 
#> $data$footballStatTypes[[21]]$displayName
#> [1] "Time of Possession per Game"
#> 
#> $data$footballStatTypes[[21]]$shortName
#> [1] "Time of Possession"
#> 
#> $data$footballStatTypes[[21]]$contextAgnosticAbbreviation
#> [1] "ToP/G"
#> 
#> $data$footballStatTypes[[21]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[22]]
#> $data$footballStatTypes[[22]]$statId
#> [1] "PENALTIES_FOR_FIRST_DOWN"
#> 
#> $data$footballStatTypes[[22]]$abbreviation
#> [1] "Pen 1stD"
#> 
#> $data$footballStatTypes[[22]]$displayName
#> [1] "Penalties for First Down"
#> 
#> $data$footballStatTypes[[22]]$shortName
#> [1] "Penalties for First Down"
#> 
#> $data$footballStatTypes[[22]]$contextAgnosticAbbreviation
#> [1] "Pen 1stD"
#> 
#> $data$footballStatTypes[[22]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[23]]
#> $data$footballStatTypes[[23]]$statId
#> [1] "TOTAL_OFFENSIVE_PLAYS"
#> 
#> $data$footballStatTypes[[23]]$abbreviation
#> [1] "TP"
#> 
#> $data$footballStatTypes[[23]]$displayName
#> [1] "Total Offensive Plays"
#> 
#> $data$footballStatTypes[[23]]$shortName
#> [1] "Total Offensive Plays"
#> 
#> $data$footballStatTypes[[23]]$contextAgnosticAbbreviation
#> [1] "TP"
#> 
#> $data$footballStatTypes[[23]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[24]]
#> $data$footballStatTypes[[24]]$statId
#> [1] "YARDS_PER_OFFENSIVE_PLAY"
#> 
#> $data$footballStatTypes[[24]]$abbreviation
#> [1] "Y/P"
#> 
#> $data$footballStatTypes[[24]]$displayName
#> [1] "Yards Per Play"
#> 
#> $data$footballStatTypes[[24]]$shortName
#> [1] "Yards Per Play"
#> 
#> $data$footballStatTypes[[24]]$contextAgnosticAbbreviation
#> [1] "Y/P"
#> 
#> $data$footballStatTypes[[24]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[25]]
#> $data$footballStatTypes[[25]]$statId
#> [1] "TOTAL_OFFENSIVE_YARDS_RANK"
#> 
#> $data$footballStatTypes[[25]]$abbreviation
#> [1] "Tot Rank"
#> 
#> $data$footballStatTypes[[25]]$displayName
#> [1] "Total Offensive Yards Rank"
#> 
#> $data$footballStatTypes[[25]]$shortName
#> [1] "Total Offensive Yards Rank"
#> 
#> $data$footballStatTypes[[25]]$contextAgnosticAbbreviation
#> [1] "Tot Rank"
#> 
#> $data$footballStatTypes[[25]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[26]]
#> $data$footballStatTypes[[26]]$statId
#> [1] "TOTAL_OFFENSIVE_YARDS_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[26]]$abbreviation
#> [1] "Tot/G Rank"
#> 
#> $data$footballStatTypes[[26]]$displayName
#> [1] "Total Offensive Yards per Game Rank"
#> 
#> $data$footballStatTypes[[26]]$shortName
#> [1] "Total Offensive Yards per Game Rank"
#> 
#> $data$footballStatTypes[[26]]$contextAgnosticAbbreviation
#> [1] "Tot/G Rank"
#> 
#> $data$footballStatTypes[[26]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[27]]
#> $data$footballStatTypes[[27]]$statId
#> [1] "POINTS_RANK"
#> 
#> $data$footballStatTypes[[27]]$abbreviation
#> [1] "Pts Rank"
#> 
#> $data$footballStatTypes[[27]]$displayName
#> [1] "Points Scored Rank"
#> 
#> $data$footballStatTypes[[27]]$shortName
#> [1] "Points Scored Rank"
#> 
#> $data$footballStatTypes[[27]]$contextAgnosticAbbreviation
#> [1] "Pts Rank"
#> 
#> $data$footballStatTypes[[27]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[28]]
#> $data$footballStatTypes[[28]]$statId
#> [1] "POINTS_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[28]]$abbreviation
#> [1] "Pts/G Rank"
#> 
#> $data$footballStatTypes[[28]]$displayName
#> [1] "Points per Game Rank"
#> 
#> $data$footballStatTypes[[28]]$shortName
#> [1] "Points per Game Rank"
#> 
#> $data$footballStatTypes[[28]]$contextAgnosticAbbreviation
#> [1] "Pts/G Rank"
#> 
#> $data$footballStatTypes[[28]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[29]]
#> $data$footballStatTypes[[29]]$statId
#> [1] "TIME_OF_POSSESSION_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[29]]$abbreviation
#> [1] "ToP/G Rank"
#> 
#> $data$footballStatTypes[[29]]$displayName
#> [1] "Time of Possession per Game Rank"
#> 
#> $data$footballStatTypes[[29]]$shortName
#> [1] "Time of Possession per Game Rank"
#> 
#> $data$footballStatTypes[[29]]$contextAgnosticAbbreviation
#> [1] "ToP/G Rank"
#> 
#> $data$footballStatTypes[[29]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[30]]
#> $data$footballStatTypes[[30]]$statId
#> [1] "TWO_POINT_CONVERSIONS"
#> 
#> $data$footballStatTypes[[30]]$abbreviation
#> [1] "2Pt"
#> 
#> $data$footballStatTypes[[30]]$displayName
#> [1] "2 Point Conversions"
#> 
#> $data$footballStatTypes[[30]]$shortName
#> [1] "2 Point Conversions"
#> 
#> $data$footballStatTypes[[30]]$contextAgnosticAbbreviation
#> [1] "2Pt"
#> 
#> $data$footballStatTypes[[30]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[31]]
#> $data$footballStatTypes[[31]]$statId
#> [1] "FUMBLES"
#> 
#> $data$footballStatTypes[[31]]$abbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[31]]$displayName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[31]]$shortName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[31]]$contextAgnosticAbbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[31]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[32]]
#> $data$footballStatTypes[[32]]$statId
#> [1] "FUMBLES_LOST"
#> 
#> $data$footballStatTypes[[32]]$abbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[32]]$displayName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[32]]$shortName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[32]]$contextAgnosticAbbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[32]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[33]]
#> $data$footballStatTypes[[33]]$statId
#> [1] "PASSING_FUMBLES"
#> 
#> $data$footballStatTypes[[33]]$abbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[33]]$displayName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[33]]$shortName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[33]]$contextAgnosticAbbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[33]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[34]]
#> $data$footballStatTypes[[34]]$statId
#> [1] "PASSING_FUMBLES_LOST"
#> 
#> $data$footballStatTypes[[34]]$abbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[34]]$displayName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[34]]$shortName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[34]]$contextAgnosticAbbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[34]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[35]]
#> $data$footballStatTypes[[35]]$statId
#> [1] "RUSHING_FUMBLES"
#> 
#> $data$footballStatTypes[[35]]$abbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[35]]$displayName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[35]]$shortName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[35]]$contextAgnosticAbbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[35]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[36]]
#> $data$footballStatTypes[[36]]$statId
#> [1] "RUSHING_FUMBLES_LOST"
#> 
#> $data$footballStatTypes[[36]]$abbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[36]]$displayName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[36]]$shortName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[36]]$contextAgnosticAbbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[36]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[37]]
#> $data$footballStatTypes[[37]]$statId
#> [1] "RECEIVING_FUMBLES"
#> 
#> $data$footballStatTypes[[37]]$abbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[37]]$displayName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[37]]$shortName
#> [1] "Fumbles"
#> 
#> $data$footballStatTypes[[37]]$contextAgnosticAbbreviation
#> [1] "Fumb"
#> 
#> $data$footballStatTypes[[37]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[38]]
#> $data$footballStatTypes[[38]]$statId
#> [1] "RECEIVING_FUMBLES_LOST"
#> 
#> $data$footballStatTypes[[38]]$abbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[38]]$displayName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[38]]$shortName
#> [1] "Fumbles Lost"
#> 
#> $data$footballStatTypes[[38]]$contextAgnosticAbbreviation
#> [1] "FumL"
#> 
#> $data$footballStatTypes[[38]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[39]]
#> $data$footballStatTypes[[39]]$statId
#> [1] "FUMBLE_RETURN_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[39]]$abbreviation
#> [1] "FRTD"
#> 
#> $data$footballStatTypes[[39]]$displayName
#> [1] "Fumbles Returned for a Touchdown"
#> 
#> $data$footballStatTypes[[39]]$shortName
#> [1] "Fumbles Returned for a Touchdown"
#> 
#> $data$footballStatTypes[[39]]$contextAgnosticAbbreviation
#> [1] "FRTD"
#> 
#> $data$footballStatTypes[[39]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[40]]
#> $data$footballStatTypes[[40]]$statId
#> [1] "GAMES_PASSING"
#> 
#> $data$footballStatTypes[[40]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[40]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[40]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[40]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[40]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[41]]
#> $data$footballStatTypes[[41]]$statId
#> [1] "QB_RATING"
#> 
#> $data$footballStatTypes[[41]]$abbreviation
#> [1] "QBRat"
#> 
#> $data$footballStatTypes[[41]]$displayName
#> [1] "QB Rating"
#> 
#> $data$footballStatTypes[[41]]$shortName
#> [1] "QB Rating"
#> 
#> $data$footballStatTypes[[41]]$contextAgnosticAbbreviation
#> [1] "QBRat"
#> 
#> $data$footballStatTypes[[41]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[42]]
#> $data$footballStatTypes[[42]]$statId
#> [1] "PASSING_COMPLETIONS"
#> 
#> $data$footballStatTypes[[42]]$abbreviation
#> [1] "Comp"
#> 
#> $data$footballStatTypes[[42]]$displayName
#> [1] "Completions"
#> 
#> $data$footballStatTypes[[42]]$shortName
#> [1] "Completions"
#> 
#> $data$footballStatTypes[[42]]$contextAgnosticAbbreviation
#> [1] "Comp"
#> 
#> $data$footballStatTypes[[42]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[43]]
#> $data$footballStatTypes[[43]]$statId
#> [1] "PASSING_COMPLETIONS_PER_GAME"
#> 
#> $data$footballStatTypes[[43]]$abbreviation
#> [1] "Comp/G"
#> 
#> $data$footballStatTypes[[43]]$displayName
#> [1] "Completions per Game"
#> 
#> $data$footballStatTypes[[43]]$shortName
#> [1] "Completions per Game"
#> 
#> $data$footballStatTypes[[43]]$contextAgnosticAbbreviation
#> [1] "Comp/G"
#> 
#> $data$footballStatTypes[[43]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[44]]
#> $data$footballStatTypes[[44]]$statId
#> [1] "PASSING_ATTEMPTS"
#> 
#> $data$footballStatTypes[[44]]$abbreviation
#> [1] "Att"
#> 
#> $data$footballStatTypes[[44]]$displayName
#> [1] "Attempts"
#> 
#> $data$footballStatTypes[[44]]$shortName
#> [1] "Attempts"
#> 
#> $data$footballStatTypes[[44]]$contextAgnosticAbbreviation
#> [1] "Pass Att"
#> 
#> $data$footballStatTypes[[44]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[45]]
#> $data$footballStatTypes[[45]]$statId
#> [1] "PASSING_ATTEMPTS_PER_GAME"
#> 
#> $data$footballStatTypes[[45]]$abbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[45]]$displayName
#> [1] "Attempts per Game"
#> 
#> $data$footballStatTypes[[45]]$shortName
#> [1] "Attempts per Game"
#> 
#> $data$footballStatTypes[[45]]$contextAgnosticAbbreviation
#> [1] "Pass Att/G"
#> 
#> $data$footballStatTypes[[45]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[46]]
#> $data$footballStatTypes[[46]]$statId
#> [1] "COMPLETION_PERCENTAGE"
#> 
#> $data$footballStatTypes[[46]]$abbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[46]]$displayName
#> [1] "Completion Percentage"
#> 
#> $data$footballStatTypes[[46]]$shortName
#> [1] "Completion Percentage"
#> 
#> $data$footballStatTypes[[46]]$contextAgnosticAbbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[46]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[47]]
#> $data$footballStatTypes[[47]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$footballStatTypes[[47]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[47]]$displayName
#> [1] "Passing Yards"
#> 
#> $data$footballStatTypes[[47]]$shortName
#> [1] "Yards"
#> 
#> $data$footballStatTypes[[47]]$contextAgnosticAbbreviation
#> [1] "Pass Yds"
#> 
#> $data$footballStatTypes[[47]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[48]]
#> $data$footballStatTypes[[48]]$statId
#> [1] "PASSING_YARDS_PER_ATTEMPT"
#> 
#> $data$footballStatTypes[[48]]$abbreviation
#> [1] "Y/A"
#> 
#> $data$footballStatTypes[[48]]$displayName
#> [1] "Passing Yards per Attempt"
#> 
#> $data$footballStatTypes[[48]]$shortName
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[48]]$contextAgnosticAbbreviation
#> [1] "Pass Y/A"
#> 
#> $data$footballStatTypes[[48]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[49]]
#> $data$footballStatTypes[[49]]$statId
#> [1] "PASSING_YARDS_PER_GAME"
#> 
#> $data$footballStatTypes[[49]]$abbreviation
#> [1] "PasY/G"
#> 
#> $data$footballStatTypes[[49]]$displayName
#> [1] "Passing Yards per Game"
#> 
#> $data$footballStatTypes[[49]]$shortName
#> [1] "Passing Yards per Game"
#> 
#> $data$footballStatTypes[[49]]$contextAgnosticAbbreviation
#> [1] "Pass Y/G"
#> 
#> $data$footballStatTypes[[49]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[50]]
#> $data$footballStatTypes[[50]]$statId
#> [1] "LONGEST_PASS"
#> 
#> $data$footballStatTypes[[50]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[50]]$displayName
#> [1] "Longest Pass"
#> 
#> $data$footballStatTypes[[50]]$shortName
#> [1] "Longest Pass"
#> 
#> $data$footballStatTypes[[50]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[50]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[51]]
#> $data$footballStatTypes[[51]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[51]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[51]]$displayName
#> [1] "Passing Touchdowns"
#> 
#> $data$footballStatTypes[[51]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[51]]$contextAgnosticAbbreviation
#> [1] "Pass TD"
#> 
#> $data$footballStatTypes[[51]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[52]]
#> $data$footballStatTypes[[52]]$statId
#> [1] "PASSING_TOUCHDOWNS_PER_GAME"
#> 
#> $data$footballStatTypes[[52]]$abbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[52]]$displayName
#> [1] "Passing Touchdowns per Game"
#> 
#> $data$footballStatTypes[[52]]$shortName
#> [1] "Touchdowns per Game"
#> 
#> $data$footballStatTypes[[52]]$contextAgnosticAbbreviation
#> [1] "Pass TD/G"
#> 
#> $data$footballStatTypes[[52]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[53]]
#> $data$footballStatTypes[[53]]$statId
#> [1] "PASSING_INTERCEPTIONS"
#> 
#> $data$footballStatTypes[[53]]$abbreviation
#> [1] "Int"
#> 
#> $data$footballStatTypes[[53]]$displayName
#> [1] "Interceptions"
#> 
#> $data$footballStatTypes[[53]]$shortName
#> [1] "Interceptions"
#> 
#> $data$footballStatTypes[[53]]$contextAgnosticAbbreviation
#> [1] "Int"
#> 
#> $data$footballStatTypes[[53]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[54]]
#> $data$footballStatTypes[[54]]$statId
#> [1] "PASSING_INTERCEPTIONS_PER_GAME"
#> 
#> $data$footballStatTypes[[54]]$abbreviation
#> [1] "Int/G"
#> 
#> $data$footballStatTypes[[54]]$displayName
#> [1] "Interceptions per Game"
#> 
#> $data$footballStatTypes[[54]]$shortName
#> [1] "Interceptions per Game"
#> 
#> $data$footballStatTypes[[54]]$contextAgnosticAbbreviation
#> [1] "Int/G"
#> 
#> $data$footballStatTypes[[54]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[55]]
#> $data$footballStatTypes[[55]]$statId
#> [1] "PASSING_FIRST_DOWNS"
#> 
#> $data$footballStatTypes[[55]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[55]]$displayName
#> [1] "Passing First Downs"
#> 
#> $data$footballStatTypes[[55]]$shortName
#> [1] "Passing First Downs"
#> 
#> $data$footballStatTypes[[55]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[55]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[56]]
#> $data$footballStatTypes[[56]]$statId
#> [1] "PASSING_AIR_YARDS"
#> 
#> $data$footballStatTypes[[56]]$abbreviation
#> [1] "Air YD"
#> 
#> $data$footballStatTypes[[56]]$displayName
#> [1] "Passing Air Yards"
#> 
#> $data$footballStatTypes[[56]]$shortName
#> [1] "Passing Air Yards"
#> 
#> $data$footballStatTypes[[56]]$contextAgnosticAbbreviation
#> [1] "Air YD"
#> 
#> $data$footballStatTypes[[56]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[57]]
#> $data$footballStatTypes[[57]]$statId
#> [1] "PASSING_AVERAGE_POCKET_TIME"
#> 
#> $data$footballStatTypes[[57]]$abbreviation
#> [1] "Avg Pocket Time"
#> 
#> $data$footballStatTypes[[57]]$displayName
#> [1] "Passing Average Pocket Time"
#> 
#> $data$footballStatTypes[[57]]$shortName
#> [1] "Passing Average Pocket Time"
#> 
#> $data$footballStatTypes[[57]]$contextAgnosticAbbreviation
#> [1] "Avg Pocket Time"
#> 
#> $data$footballStatTypes[[57]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[58]]
#> $data$footballStatTypes[[58]]$statId
#> [1] "PASSING_TOTAL_POCKET_TIME"
#> 
#> $data$footballStatTypes[[58]]$abbreviation
#> [1] "Pocket Time"
#> 
#> $data$footballStatTypes[[58]]$displayName
#> [1] "Passing Pocket Time"
#> 
#> $data$footballStatTypes[[58]]$shortName
#> [1] "Passing Pocket Time"
#> 
#> $data$footballStatTypes[[58]]$contextAgnosticAbbreviation
#> [1] "Pocket Time"
#> 
#> $data$footballStatTypes[[58]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[59]]
#> $data$footballStatTypes[[59]]$statId
#> [1] "PASSING_YARDS_RANK"
#> 
#> $data$footballStatTypes[[59]]$abbreviation
#> [1] "Pass Rank"
#> 
#> $data$footballStatTypes[[59]]$displayName
#> [1] "Passing Yards Rank"
#> 
#> $data$footballStatTypes[[59]]$shortName
#> [1] "Passing Yards Rank"
#> 
#> $data$footballStatTypes[[59]]$contextAgnosticAbbreviation
#> [1] "Pass Rank"
#> 
#> $data$footballStatTypes[[59]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[60]]
#> $data$footballStatTypes[[60]]$statId
#> [1] "PASSING_YARDS_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[60]]$abbreviation
#> [1] "Pass/G Rank"
#> 
#> $data$footballStatTypes[[60]]$displayName
#> [1] "Passing Yards per Game Rank"
#> 
#> $data$footballStatTypes[[60]]$shortName
#> [1] "Passing Yards per Game Rank"
#> 
#> $data$footballStatTypes[[60]]$contextAgnosticAbbreviation
#> [1] "Pass/G Rank"
#> 
#> $data$footballStatTypes[[60]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[61]]
#> $data$footballStatTypes[[61]]$statId
#> [1] "SACKS_TAKEN"
#> 
#> $data$footballStatTypes[[61]]$abbreviation
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[61]]$displayName
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[61]]$shortName
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[61]]$contextAgnosticAbbreviation
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[61]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[62]]
#> $data$footballStatTypes[[62]]$statId
#> [1] "SACKS_YARDS_LOST"
#> 
#> $data$footballStatTypes[[62]]$abbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[62]]$displayName
#> [1] "Yards Lost"
#> 
#> $data$footballStatTypes[[62]]$shortName
#> [1] "Yards Lost"
#> 
#> $data$footballStatTypes[[62]]$contextAgnosticAbbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[62]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[63]]
#> $data$footballStatTypes[[63]]$statId
#> [1] "GAMES_RUSHING"
#> 
#> $data$footballStatTypes[[63]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[63]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[63]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[63]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[63]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[64]]
#> $data$footballStatTypes[[64]]$statId
#> [1] "RUSHING_ATTEMPTS"
#> 
#> $data$footballStatTypes[[64]]$abbreviation
#> [1] "Att"
#> 
#> $data$footballStatTypes[[64]]$displayName
#> [1] "Rushing Attempts"
#> 
#> $data$footballStatTypes[[64]]$shortName
#> [1] "Rushing Attempts"
#> 
#> $data$footballStatTypes[[64]]$contextAgnosticAbbreviation
#> [1] "Rush Att"
#> 
#> $data$footballStatTypes[[64]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[65]]
#> $data$footballStatTypes[[65]]$statId
#> [1] "RUSHING_ATTEMPTS_PER_GAME"
#> 
#> $data$footballStatTypes[[65]]$abbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[65]]$displayName
#> [1] "Rushing Attempts per Game"
#> 
#> $data$footballStatTypes[[65]]$shortName
#> [1] "Rushing Attempts per Game"
#> 
#> $data$footballStatTypes[[65]]$contextAgnosticAbbreviation
#> [1] "Rush Att/G"
#> 
#> $data$footballStatTypes[[65]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[66]]
#> $data$footballStatTypes[[66]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$footballStatTypes[[66]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[66]]$displayName
#> [1] "Rushing Yards"
#> 
#> $data$footballStatTypes[[66]]$shortName
#> [1] "Yards"
#> 
#> $data$footballStatTypes[[66]]$contextAgnosticAbbreviation
#> [1] "Rush Yds"
#> 
#> $data$footballStatTypes[[66]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[67]]
#> $data$footballStatTypes[[67]]$statId
#> [1] "RUSHING_YARDS_PER_ATTEMPT"
#> 
#> $data$footballStatTypes[[67]]$abbreviation
#> [1] "Y/A"
#> 
#> $data$footballStatTypes[[67]]$displayName
#> [1] "Rushing Yards per Attempt"
#> 
#> $data$footballStatTypes[[67]]$shortName
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[67]]$contextAgnosticAbbreviation
#> [1] "Rush Y/A"
#> 
#> $data$footballStatTypes[[67]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[68]]
#> $data$footballStatTypes[[68]]$statId
#> [1] "RUSHING_YARDS_PER_GAME"
#> 
#> $data$footballStatTypes[[68]]$abbreviation
#> [1] "RusY/G"
#> 
#> $data$footballStatTypes[[68]]$displayName
#> [1] "Rushing Yards per Game"
#> 
#> $data$footballStatTypes[[68]]$shortName
#> [1] "Rushing Yards per Game"
#> 
#> $data$footballStatTypes[[68]]$contextAgnosticAbbreviation
#> [1] "Rush Y/G"
#> 
#> $data$footballStatTypes[[68]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[69]]
#> $data$footballStatTypes[[69]]$statId
#> [1] "LONGEST_RUSH"
#> 
#> $data$footballStatTypes[[69]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[69]]$displayName
#> [1] "Longest Rush"
#> 
#> $data$footballStatTypes[[69]]$shortName
#> [1] "Longest Rush"
#> 
#> $data$footballStatTypes[[69]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[69]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[70]]
#> $data$footballStatTypes[[70]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[70]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[70]]$displayName
#> [1] "Rushing Touchdowns"
#> 
#> $data$footballStatTypes[[70]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[70]]$contextAgnosticAbbreviation
#> [1] "Rush TD"
#> 
#> $data$footballStatTypes[[70]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[71]]
#> $data$footballStatTypes[[71]]$statId
#> [1] "RUSHING_FIRST_DOWNS"
#> 
#> $data$footballStatTypes[[71]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[71]]$displayName
#> [1] "Rushing First Downs"
#> 
#> $data$footballStatTypes[[71]]$shortName
#> [1] "Rushing First Downs"
#> 
#> $data$footballStatTypes[[71]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[71]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[72]]
#> $data$footballStatTypes[[72]]$statId
#> [1] "RUSHING_YARDS_AFTER_CONTACT"
#> 
#> $data$footballStatTypes[[72]]$abbreviation
#> [1] "YACon"
#> 
#> $data$footballStatTypes[[72]]$displayName
#> [1] "Rushing Yards After Contact"
#> 
#> $data$footballStatTypes[[72]]$shortName
#> [1] "Rushing Yards After Contact"
#> 
#> $data$footballStatTypes[[72]]$contextAgnosticAbbreviation
#> [1] "YACon"
#> 
#> $data$footballStatTypes[[72]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[73]]
#> $data$footballStatTypes[[73]]$statId
#> [1] "RUSHING_BROKEN_TACKLES"
#> 
#> $data$footballStatTypes[[73]]$abbreviation
#> [1] "Broken T"
#> 
#> $data$footballStatTypes[[73]]$displayName
#> [1] "Rushing Broken Tackles"
#> 
#> $data$footballStatTypes[[73]]$shortName
#> [1] "Rushing Broken Tackles"
#> 
#> $data$footballStatTypes[[73]]$contextAgnosticAbbreviation
#> [1] "Broken T"
#> 
#> $data$footballStatTypes[[73]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[74]]
#> $data$footballStatTypes[[74]]$statId
#> [1] "RUSHING_REDZONE_CARRIES"
#> 
#> $data$footballStatTypes[[74]]$abbreviation
#> [1] "RZ Rus"
#> 
#> $data$footballStatTypes[[74]]$displayName
#> [1] "Rushing Redzone Carries"
#> 
#> $data$footballStatTypes[[74]]$shortName
#> [1] "Rushing Redzone Carries"
#> 
#> $data$footballStatTypes[[74]]$contextAgnosticAbbreviation
#> [1] "RZ Rus"
#> 
#> $data$footballStatTypes[[74]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[75]]
#> $data$footballStatTypes[[75]]$statId
#> [1] "RUSHING_TACKLES_FOR_LOSS"
#> 
#> $data$footballStatTypes[[75]]$abbreviation
#> [1] "Rus TFL"
#> 
#> $data$footballStatTypes[[75]]$displayName
#> [1] "Rushing Tackles for a Loss"
#> 
#> $data$footballStatTypes[[75]]$shortName
#> [1] "Rushing Tackles for a Loss"
#> 
#> $data$footballStatTypes[[75]]$contextAgnosticAbbreviation
#> [1] "Rus TFL"
#> 
#> $data$footballStatTypes[[75]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[76]]
#> $data$footballStatTypes[[76]]$statId
#> [1] "RUSHING_TACKLES_FOR_LOSS_YARDS"
#> 
#> $data$footballStatTypes[[76]]$abbreviation
#> [1] "Rus TFL YD"
#> 
#> $data$footballStatTypes[[76]]$displayName
#> [1] "Rushing Tackles for a Loss Yards"
#> 
#> $data$footballStatTypes[[76]]$shortName
#> [1] "Rushing Tackles for a Loss Yards"
#> 
#> $data$footballStatTypes[[76]]$contextAgnosticAbbreviation
#> [1] "Rus TFL YD"
#> 
#> $data$footballStatTypes[[76]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[77]]
#> $data$footballStatTypes[[77]]$statId
#> [1] "RUSHING_YARDS_RANK"
#> 
#> $data$footballStatTypes[[77]]$abbreviation
#> [1] "Rush Rank"
#> 
#> $data$footballStatTypes[[77]]$displayName
#> [1] "Rushing Yards Rank"
#> 
#> $data$footballStatTypes[[77]]$shortName
#> [1] "Rushing Yards Rank"
#> 
#> $data$footballStatTypes[[77]]$contextAgnosticAbbreviation
#> [1] "Rush Rank"
#> 
#> $data$footballStatTypes[[77]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[78]]
#> $data$footballStatTypes[[78]]$statId
#> [1] "RUSHING_YARDS_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[78]]$abbreviation
#> [1] "Rush/G Rank"
#> 
#> $data$footballStatTypes[[78]]$displayName
#> [1] "Rushing Yards per Game Rank"
#> 
#> $data$footballStatTypes[[78]]$shortName
#> [1] "Rushing Yards per Game Rank"
#> 
#> $data$footballStatTypes[[78]]$contextAgnosticAbbreviation
#> [1] "Rush/G Rank"
#> 
#> $data$footballStatTypes[[78]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[79]]
#> $data$footballStatTypes[[79]]$statId
#> [1] "GAMES_RECEIVING"
#> 
#> $data$footballStatTypes[[79]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[79]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[79]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[79]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[79]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[80]]
#> $data$footballStatTypes[[80]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$footballStatTypes[[80]]$abbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[80]]$displayName
#> [1] "Receptions"
#> 
#> $data$footballStatTypes[[80]]$shortName
#> [1] "Receptions"
#> 
#> $data$footballStatTypes[[80]]$contextAgnosticAbbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[80]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[81]]
#> $data$footballStatTypes[[81]]$statId
#> [1] "RECEPTIONS_PER_GAME"
#> 
#> $data$footballStatTypes[[81]]$abbreviation
#> [1] "Rec/G"
#> 
#> $data$footballStatTypes[[81]]$displayName
#> [1] "Receptions per Game"
#> 
#> $data$footballStatTypes[[81]]$shortName
#> [1] "Receptions per Game"
#> 
#> $data$footballStatTypes[[81]]$contextAgnosticAbbreviation
#> [1] "Rec/G"
#> 
#> $data$footballStatTypes[[81]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[82]]
#> $data$footballStatTypes[[82]]$statId
#> [1] "TARGETS"
#> 
#> $data$footballStatTypes[[82]]$abbreviation
#> [1] "Tgt"
#> 
#> $data$footballStatTypes[[82]]$displayName
#> [1] "Targets"
#> 
#> $data$footballStatTypes[[82]]$shortName
#> [1] "Targets"
#> 
#> $data$footballStatTypes[[82]]$contextAgnosticAbbreviation
#> [1] "Tgt"
#> 
#> $data$footballStatTypes[[82]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[83]]
#> $data$footballStatTypes[[83]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$footballStatTypes[[83]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[83]]$displayName
#> [1] "Receiving Yards"
#> 
#> $data$footballStatTypes[[83]]$shortName
#> [1] "Yards"
#> 
#> $data$footballStatTypes[[83]]$contextAgnosticAbbreviation
#> [1] "Rec Yds"
#> 
#> $data$footballStatTypes[[83]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[84]]
#> $data$footballStatTypes[[84]]$statId
#> [1] "RECEIVING_YARDS_PER_RECEPTION"
#> 
#> $data$footballStatTypes[[84]]$abbreviation
#> [1] "Y/R"
#> 
#> $data$footballStatTypes[[84]]$displayName
#> [1] "Yards per Reception"
#> 
#> $data$footballStatTypes[[84]]$shortName
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[84]]$contextAgnosticAbbreviation
#> [1] "Y/R"
#> 
#> $data$footballStatTypes[[84]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[85]]
#> $data$footballStatTypes[[85]]$statId
#> [1] "RECEIVING_YARDS_PER_GAME"
#> 
#> $data$footballStatTypes[[85]]$abbreviation
#> [1] "Y/G"
#> 
#> $data$footballStatTypes[[85]]$displayName
#> [1] "Receiving Yards per Game"
#> 
#> $data$footballStatTypes[[85]]$shortName
#> [1] "Receiving Yards per Game"
#> 
#> $data$footballStatTypes[[85]]$contextAgnosticAbbreviation
#> [1] "Rec Y/G"
#> 
#> $data$footballStatTypes[[85]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[86]]
#> $data$footballStatTypes[[86]]$statId
#> [1] "YARDS_AFTER_CATCH"
#> 
#> $data$footballStatTypes[[86]]$abbreviation
#> [1] "YAC"
#> 
#> $data$footballStatTypes[[86]]$displayName
#> [1] "Yards After Catch"
#> 
#> $data$footballStatTypes[[86]]$shortName
#> [1] "Yards After Catch"
#> 
#> $data$footballStatTypes[[86]]$contextAgnosticAbbreviation
#> [1] "YAC"
#> 
#> $data$footballStatTypes[[86]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[87]]
#> $data$footballStatTypes[[87]]$statId
#> [1] "YARDS_AFTER_CATCH_PER_RECEPTION"
#> 
#> $data$footballStatTypes[[87]]$abbreviation
#> [1] "YAC/R"
#> 
#> $data$footballStatTypes[[87]]$displayName
#> [1] "Yards After Catch per Reception"
#> 
#> $data$footballStatTypes[[87]]$shortName
#> [1] "Yards After Catch per Reception"
#> 
#> $data$footballStatTypes[[87]]$contextAgnosticAbbreviation
#> [1] "YAC/R"
#> 
#> $data$footballStatTypes[[87]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[88]]
#> $data$footballStatTypes[[88]]$statId
#> [1] "LONGEST_RECEPTION"
#> 
#> $data$footballStatTypes[[88]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[88]]$displayName
#> [1] "Longest Reception"
#> 
#> $data$footballStatTypes[[88]]$shortName
#> [1] "Longest Reception"
#> 
#> $data$footballStatTypes[[88]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[88]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[89]]
#> $data$footballStatTypes[[89]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[89]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[89]]$displayName
#> [1] "Receiving Touchdowns"
#> 
#> $data$footballStatTypes[[89]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[89]]$contextAgnosticAbbreviation
#> [1] "Rec TD"
#> 
#> $data$footballStatTypes[[89]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[90]]
#> $data$footballStatTypes[[90]]$statId
#> [1] "RECEIVING_FIRST_DOWNS"
#> 
#> $data$footballStatTypes[[90]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[90]]$displayName
#> [1] "Receiving First Downs"
#> 
#> $data$footballStatTypes[[90]]$shortName
#> [1] "Receiving First Downs"
#> 
#> $data$footballStatTypes[[90]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[90]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[91]]
#> $data$footballStatTypes[[91]]$statId
#> [1] "RECEIVING_AIR_YARDS"
#> 
#> $data$footballStatTypes[[91]]$abbreviation
#> [1] "Rec Air YD"
#> 
#> $data$footballStatTypes[[91]]$displayName
#> [1] "Receiving Air Yards"
#> 
#> $data$footballStatTypes[[91]]$shortName
#> [1] "Receiving Air Yards"
#> 
#> $data$footballStatTypes[[91]]$contextAgnosticAbbreviation
#> [1] "Rec Air YD"
#> 
#> $data$footballStatTypes[[91]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[92]]
#> $data$footballStatTypes[[92]]$statId
#> [1] "RECEIVING_YARDS_AFTER_CATCH"
#> 
#> $data$footballStatTypes[[92]]$abbreviation
#> [1] "Rec YAC"
#> 
#> $data$footballStatTypes[[92]]$displayName
#> [1] "Receiving Yards After Catch"
#> 
#> $data$footballStatTypes[[92]]$shortName
#> [1] "Receiving Yards After Catch"
#> 
#> $data$footballStatTypes[[92]]$contextAgnosticAbbreviation
#> [1] "Rec YAC"
#> 
#> $data$footballStatTypes[[92]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[93]]
#> $data$footballStatTypes[[93]]$statId
#> [1] "RECEIVING_YARDS_AFTER_CONTACT"
#> 
#> $data$footballStatTypes[[93]]$abbreviation
#> [1] "Rec YACon"
#> 
#> $data$footballStatTypes[[93]]$displayName
#> [1] "Receiving Yards After Contact"
#> 
#> $data$footballStatTypes[[93]]$shortName
#> [1] "Receiving Yards After Contact"
#> 
#> $data$footballStatTypes[[93]]$contextAgnosticAbbreviation
#> [1] "Rec YACon"
#> 
#> $data$footballStatTypes[[93]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[94]]
#> $data$footballStatTypes[[94]]$statId
#> [1] "RECEIVING_BROKEN_TACKLES"
#> 
#> $data$footballStatTypes[[94]]$abbreviation
#> [1] "Rec Broken T"
#> 
#> $data$footballStatTypes[[94]]$displayName
#> [1] "Receiving Broken Tackles"
#> 
#> $data$footballStatTypes[[94]]$shortName
#> [1] "Receiving Broken Tackles"
#> 
#> $data$footballStatTypes[[94]]$contextAgnosticAbbreviation
#> [1] "Rec Broken T"
#> 
#> $data$footballStatTypes[[94]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[95]]
#> $data$footballStatTypes[[95]]$statId
#> [1] "RECEIVING_REDZONE_TARGETS"
#> 
#> $data$footballStatTypes[[95]]$abbreviation
#> [1] "Rec RZ Targ"
#> 
#> $data$footballStatTypes[[95]]$displayName
#> [1] "Receiving Redzone Targets"
#> 
#> $data$footballStatTypes[[95]]$shortName
#> [1] "Receiving Redzone Targets"
#> 
#> $data$footballStatTypes[[95]]$contextAgnosticAbbreviation
#> [1] "Rec RZ Targ"
#> 
#> $data$footballStatTypes[[95]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[96]]
#> $data$footballStatTypes[[96]]$statId
#> [1] "RECEIVING_YARDS_RANK"
#> 
#> $data$footballStatTypes[[96]]$abbreviation
#> [1] "Rec Rank"
#> 
#> $data$footballStatTypes[[96]]$displayName
#> [1] "Receiving Yards Rank"
#> 
#> $data$footballStatTypes[[96]]$shortName
#> [1] "Receiving Yards Rank"
#> 
#> $data$footballStatTypes[[96]]$contextAgnosticAbbreviation
#> [1] "Rec Rank"
#> 
#> $data$footballStatTypes[[96]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[97]]
#> $data$footballStatTypes[[97]]$statId
#> [1] "GAMES_RETURNS"
#> 
#> $data$footballStatTypes[[97]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[97]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[97]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[97]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[97]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[98]]
#> $data$footballStatTypes[[98]]$statId
#> [1] "KICKOFF_RETURNS"
#> 
#> $data$footballStatTypes[[98]]$abbreviation
#> [1] "KR"
#> 
#> $data$footballStatTypes[[98]]$displayName
#> [1] "Kickoff Returns"
#> 
#> $data$footballStatTypes[[98]]$shortName
#> [1] "Kickoff Returns"
#> 
#> $data$footballStatTypes[[98]]$contextAgnosticAbbreviation
#> [1] "KR"
#> 
#> $data$footballStatTypes[[98]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[99]]
#> $data$footballStatTypes[[99]]$statId
#> [1] "KICKOFF_RETURN_YARDS"
#> 
#> $data$footballStatTypes[[99]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[99]]$displayName
#> [1] "Kickoff Return Yards"
#> 
#> $data$footballStatTypes[[99]]$shortName
#> [1] "Yards"
#> 
#> $data$footballStatTypes[[99]]$contextAgnosticAbbreviation
#> [1] "KR Yds"
#> 
#> $data$footballStatTypes[[99]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[100]]
#> $data$footballStatTypes[[100]]$statId
#> [1] "RETURN_YARDS_PER_KICKOFF"
#> 
#> $data$footballStatTypes[[100]]$abbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[100]]$displayName
#> [1] "Yards per Kickoff Return"
#> 
#> $data$footballStatTypes[[100]]$shortName
#> [1] "Yards per Kickoff Return"
#> 
#> $data$footballStatTypes[[100]]$contextAgnosticAbbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[100]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[101]]
#> $data$footballStatTypes[[101]]$statId
#> [1] "LONGEST_KICKOFF_RETURN"
#> 
#> $data$footballStatTypes[[101]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[101]]$displayName
#> [1] "Longest Kickoff Return"
#> 
#> $data$footballStatTypes[[101]]$shortName
#> [1] "Longest Kickoff Return"
#> 
#> $data$footballStatTypes[[101]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[101]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[102]]
#> $data$footballStatTypes[[102]]$statId
#> [1] "KICKOFF_RETURN_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[102]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[102]]$displayName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[102]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[102]]$contextAgnosticAbbreviation
#> [1] "KR TD"
#> 
#> $data$footballStatTypes[[102]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[103]]
#> $data$footballStatTypes[[103]]$statId
#> [1] "PUNT_RETURNS"
#> 
#> $data$footballStatTypes[[103]]$abbreviation
#> [1] "PR"
#> 
#> $data$footballStatTypes[[103]]$displayName
#> [1] "Punt Returns"
#> 
#> $data$footballStatTypes[[103]]$shortName
#> [1] "Punt Returns"
#> 
#> $data$footballStatTypes[[103]]$contextAgnosticAbbreviation
#> [1] "PR"
#> 
#> $data$footballStatTypes[[103]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[104]]
#> $data$footballStatTypes[[104]]$statId
#> [1] "PUNT_RETURN_YARDS"
#> 
#> $data$footballStatTypes[[104]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[104]]$displayName
#> [1] "Punt Return Yards"
#> 
#> $data$footballStatTypes[[104]]$shortName
#> [1] "Yards"
#> 
#> $data$footballStatTypes[[104]]$contextAgnosticAbbreviation
#> [1] "PR Yds"
#> 
#> $data$footballStatTypes[[104]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[105]]
#> $data$footballStatTypes[[105]]$statId
#> [1] "RETURN_YARDS_PER_PUNT"
#> 
#> $data$footballStatTypes[[105]]$abbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[105]]$displayName
#> [1] "Yards per Punt Return"
#> 
#> $data$footballStatTypes[[105]]$shortName
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[105]]$contextAgnosticAbbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[105]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[106]]
#> $data$footballStatTypes[[106]]$statId
#> [1] "LONGEST_PUNT_RETURN"
#> 
#> $data$footballStatTypes[[106]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[106]]$displayName
#> [1] "Longest Punt Return"
#> 
#> $data$footballStatTypes[[106]]$shortName
#> [1] "Longest Punt Return"
#> 
#> $data$footballStatTypes[[106]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[106]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[107]]
#> $data$footballStatTypes[[107]]$statId
#> [1] "PUNT_RETURN_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[107]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[107]]$displayName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[107]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[107]]$contextAgnosticAbbreviation
#> [1] "PR TD"
#> 
#> $data$footballStatTypes[[107]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[108]]
#> $data$footballStatTypes[[108]]$statId
#> [1] "TOTAL_RETURN_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[108]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[108]]$displayName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[108]]$shortName
#> [1] "Touchdowns"
#> 
#> $data$footballStatTypes[[108]]$contextAgnosticAbbreviation
#> [1] "Ret TD"
#> 
#> $data$footballStatTypes[[108]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[109]]
#> $data$footballStatTypes[[109]]$statId
#> [1] "KICK_RETURN_FAIR_CATCHES"
#> 
#> $data$footballStatTypes[[109]]$abbreviation
#> [1] "KRFC"
#> 
#> $data$footballStatTypes[[109]]$displayName
#> [1] "Kick Return Fair Catches"
#> 
#> $data$footballStatTypes[[109]]$shortName
#> [1] "Kick Return Fair Catches"
#> 
#> $data$footballStatTypes[[109]]$contextAgnosticAbbreviation
#> [1] "KRFC"
#> 
#> $data$footballStatTypes[[109]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[110]]
#> $data$footballStatTypes[[110]]$statId
#> [1] "PUNT_RETURN_FAIR_CATCHES"
#> 
#> $data$footballStatTypes[[110]]$abbreviation
#> [1] "PRFC"
#> 
#> $data$footballStatTypes[[110]]$displayName
#> [1] "Punt Return Fair Catches"
#> 
#> $data$footballStatTypes[[110]]$shortName
#> [1] "Punt Return Fair Catches"
#> 
#> $data$footballStatTypes[[110]]$contextAgnosticAbbreviation
#> [1] "PRFC"
#> 
#> $data$footballStatTypes[[110]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[111]]
#> $data$footballStatTypes[[111]]$statId
#> [1] "GAMES_DEFENSE"
#> 
#> $data$footballStatTypes[[111]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[111]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[111]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[111]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[111]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[112]]
#> $data$footballStatTypes[[112]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$footballStatTypes[[112]]$abbreviation
#> [1] "Solo"
#> 
#> $data$footballStatTypes[[112]]$displayName
#> [1] "Solo Tackles"
#> 
#> $data$footballStatTypes[[112]]$shortName
#> [1] "Solo Tackles"
#> 
#> $data$footballStatTypes[[112]]$contextAgnosticAbbreviation
#> [1] "Solo"
#> 
#> $data$footballStatTypes[[112]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[113]]
#> $data$footballStatTypes[[113]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$footballStatTypes[[113]]$abbreviation
#> [1] "Ast"
#> 
#> $data$footballStatTypes[[113]]$displayName
#> [1] "Tackle Assists"
#> 
#> $data$footballStatTypes[[113]]$shortName
#> [1] "Tackle Assists"
#> 
#> $data$footballStatTypes[[113]]$contextAgnosticAbbreviation
#> [1] "Ast"
#> 
#> $data$footballStatTypes[[113]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[114]]
#> $data$footballStatTypes[[114]]$statId
#> [1] "TOTAL_TACKLES"
#> 
#> $data$footballStatTypes[[114]]$abbreviation
#> [1] "Total"
#> 
#> $data$footballStatTypes[[114]]$displayName
#> [1] "Total Tackles"
#> 
#> $data$footballStatTypes[[114]]$shortName
#> [1] "Total Tackles"
#> 
#> $data$footballStatTypes[[114]]$contextAgnosticAbbreviation
#> [1] "Tackles"
#> 
#> $data$footballStatTypes[[114]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[115]]
#> $data$footballStatTypes[[115]]$statId
#> [1] "TACKLES_FOR_LOSS"
#> 
#> $data$footballStatTypes[[115]]$abbreviation
#> [1] "TFL"
#> 
#> $data$footballStatTypes[[115]]$displayName
#> [1] "Tackles for Loss"
#> 
#> $data$footballStatTypes[[115]]$shortName
#> [1] "Tackles for Loss"
#> 
#> $data$footballStatTypes[[115]]$contextAgnosticAbbreviation
#> [1] "TFL"
#> 
#> $data$footballStatTypes[[115]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[116]]
#> $data$footballStatTypes[[116]]$statId
#> [1] "FORCED_FUMBLES"
#> 
#> $data$footballStatTypes[[116]]$abbreviation
#> [1] "FF"
#> 
#> $data$footballStatTypes[[116]]$displayName
#> [1] "Forced Fumbles"
#> 
#> $data$footballStatTypes[[116]]$shortName
#> [1] "Forced Fumbles"
#> 
#> $data$footballStatTypes[[116]]$contextAgnosticAbbreviation
#> [1] "FF"
#> 
#> $data$footballStatTypes[[116]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[117]]
#> $data$footballStatTypes[[117]]$statId
#> [1] "OPPONENTS_FUMBLES_RECOVERED"
#> 
#> $data$footballStatTypes[[117]]$abbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[117]]$displayName
#> [1] "Opponent's Fumbles Recovered"
#> 
#> $data$footballStatTypes[[117]]$shortName
#> [1] "Opponent's Fumbles Recovered"
#> 
#> $data$footballStatTypes[[117]]$contextAgnosticAbbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[117]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[118]]
#> $data$footballStatTypes[[118]]$statId
#> [1] "SAFETIES"
#> 
#> $data$footballStatTypes[[118]]$abbreviation
#> [1] "Sfty"
#> 
#> $data$footballStatTypes[[118]]$displayName
#> [1] "Safeties"
#> 
#> $data$footballStatTypes[[118]]$shortName
#> [1] "Safeties"
#> 
#> $data$footballStatTypes[[118]]$contextAgnosticAbbreviation
#> [1] "Sfty"
#> 
#> $data$footballStatTypes[[118]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[119]]
#> $data$footballStatTypes[[119]]$statId
#> [1] "TURNOVERS_FORCED_PER_GAME"
#> 
#> $data$footballStatTypes[[119]]$abbreviation
#> [1] "TO/G"
#> 
#> $data$footballStatTypes[[119]]$displayName
#> [1] "Turnovers Forced per Game"
#> 
#> $data$footballStatTypes[[119]]$shortName
#> [1] "Turnovers Forced per Game"
#> 
#> $data$footballStatTypes[[119]]$contextAgnosticAbbreviation
#> [1] "TO/G"
#> 
#> $data$footballStatTypes[[119]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[120]]
#> $data$footballStatTypes[[120]]$statId
#> [1] "DEFENSIVE_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[120]]$abbreviation
#> [1] "DefTD"
#> 
#> $data$footballStatTypes[[120]]$displayName
#> [1] "Defensive Touchdowns"
#> 
#> $data$footballStatTypes[[120]]$shortName
#> [1] "Defensive Touchdowns"
#> 
#> $data$footballStatTypes[[120]]$contextAgnosticAbbreviation
#> [1] "DefTD"
#> 
#> $data$footballStatTypes[[120]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[121]]
#> $data$footballStatTypes[[121]]$statId
#> [1] "BLITZES"
#> 
#> $data$footballStatTypes[[121]]$abbreviation
#> [1] "Blitz"
#> 
#> $data$footballStatTypes[[121]]$displayName
#> [1] "Blitzes"
#> 
#> $data$footballStatTypes[[121]]$shortName
#> [1] "Blitzes"
#> 
#> $data$footballStatTypes[[121]]$contextAgnosticAbbreviation
#> [1] "Blitz"
#> 
#> $data$footballStatTypes[[121]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[122]]
#> $data$footballStatTypes[[122]]$statId
#> [1] "PASSES_TARGETED"
#> 
#> $data$footballStatTypes[[122]]$abbreviation
#> [1] "Pass Targ"
#> 
#> $data$footballStatTypes[[122]]$displayName
#> [1] "Passes Targeted"
#> 
#> $data$footballStatTypes[[122]]$shortName
#> [1] "Passes Targeted"
#> 
#> $data$footballStatTypes[[122]]$contextAgnosticAbbreviation
#> [1] "Pass Targ"
#> 
#> $data$footballStatTypes[[122]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[123]]
#> $data$footballStatTypes[[123]]$statId
#> [1] "POINTS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[123]]$abbreviation
#> [1] "Pts/G"
#> 
#> $data$footballStatTypes[[123]]$displayName
#> [1] "Points Allowed per Game"
#> 
#> $data$footballStatTypes[[123]]$shortName
#> [1] "Points Allowed per Game"
#> 
#> $data$footballStatTypes[[123]]$contextAgnosticAbbreviation
#> [1] "Pts/G"
#> 
#> $data$footballStatTypes[[123]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[124]]
#> $data$footballStatTypes[[124]]$statId
#> [1] "POINTS_ALLOWED_RANK"
#> 
#> $data$footballStatTypes[[124]]$abbreviation
#> [1] "PA Rank"
#> 
#> $data$footballStatTypes[[124]]$displayName
#> [1] "Points Allowed Rank"
#> 
#> $data$footballStatTypes[[124]]$shortName
#> [1] "Points Allowed Rank"
#> 
#> $data$footballStatTypes[[124]]$contextAgnosticAbbreviation
#> [1] "PA Rank"
#> 
#> $data$footballStatTypes[[124]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[125]]
#> $data$footballStatTypes[[125]]$statId
#> [1] "POINTS_ALLOWED_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[125]]$abbreviation
#> [1] "PA/G Rank"
#> 
#> $data$footballStatTypes[[125]]$displayName
#> [1] "Points Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[125]]$shortName
#> [1] "Points Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[125]]$contextAgnosticAbbreviation
#> [1] "PA/G Rank"
#> 
#> $data$footballStatTypes[[125]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[126]]
#> $data$footballStatTypes[[126]]$statId
#> [1] "TOTAL_YARDS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[126]]$abbreviation
#> [1] "Yds/G"
#> 
#> $data$footballStatTypes[[126]]$displayName
#> [1] "Total Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[126]]$shortName
#> [1] "Total Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[126]]$contextAgnosticAbbreviation
#> [1] "Yds/G"
#> 
#> $data$footballStatTypes[[126]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[127]]
#> $data$footballStatTypes[[127]]$statId
#> [1] "TOTAL_YARDS_ALLOWED_RANK"
#> 
#> $data$footballStatTypes[[127]]$abbreviation
#> [1] "Tot Rank"
#> 
#> $data$footballStatTypes[[127]]$displayName
#> [1] "Total Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[127]]$shortName
#> [1] "Total Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[127]]$contextAgnosticAbbreviation
#> [1] "Tot Rank"
#> 
#> $data$footballStatTypes[[127]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[128]]
#> $data$footballStatTypes[[128]]$statId
#> [1] "TOTAL_YARDS_ALLOWED_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[128]]$abbreviation
#> [1] "Tot/G Rank"
#> 
#> $data$footballStatTypes[[128]]$displayName
#> [1] "Total Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[128]]$shortName
#> [1] "Total Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[128]]$contextAgnosticAbbreviation
#> [1] "Tot/G Rank"
#> 
#> $data$footballStatTypes[[128]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[129]]
#> $data$footballStatTypes[[129]]$statId
#> [1] "BLOCKED_KICKS"
#> 
#> $data$footballStatTypes[[129]]$abbreviation
#> [1] "BK"
#> 
#> $data$footballStatTypes[[129]]$displayName
#> [1] "Blocked Kicks"
#> 
#> $data$footballStatTypes[[129]]$shortName
#> [1] "Blocked Kicks"
#> 
#> $data$footballStatTypes[[129]]$contextAgnosticAbbreviation
#> [1] "BK"
#> 
#> $data$footballStatTypes[[129]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[130]]
#> $data$footballStatTypes[[130]]$statId
#> [1] "EXTRA_POINTS_RETURNED"
#> 
#> $data$footballStatTypes[[130]]$abbreviation
#> [1] "XP Ret"
#> 
#> $data$footballStatTypes[[130]]$displayName
#> [1] "Extra Points Returned"
#> 
#> $data$footballStatTypes[[130]]$shortName
#> [1] "Extra Points Returned"
#> 
#> $data$footballStatTypes[[130]]$contextAgnosticAbbreviation
#> [1] "XP Ret"
#> 
#> $data$footballStatTypes[[130]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[131]]
#> $data$footballStatTypes[[131]]$statId
#> [1] "POINTS_ALLOWED"
#> 
#> $data$footballStatTypes[[131]]$abbreviation
#> [1] "PA"
#> 
#> $data$footballStatTypes[[131]]$displayName
#> [1] "Points Allowed"
#> 
#> $data$footballStatTypes[[131]]$shortName
#> [1] "Points Allowed"
#> 
#> $data$footballStatTypes[[131]]$contextAgnosticAbbreviation
#> [1] "PA"
#> 
#> $data$footballStatTypes[[131]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[132]]
#> $data$footballStatTypes[[132]]$statId
#> [1] "SACKS_FORCED"
#> 
#> $data$footballStatTypes[[132]]$abbreviation
#> [1] "SA"
#> 
#> $data$footballStatTypes[[132]]$displayName
#> [1] "Sacks Forced"
#> 
#> $data$footballStatTypes[[132]]$shortName
#> [1] "Sacks Forced"
#> 
#> $data$footballStatTypes[[132]]$contextAgnosticAbbreviation
#> [1] "SA"
#> 
#> $data$footballStatTypes[[132]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[133]]
#> $data$footballStatTypes[[133]]$statId
#> [1] "PASSING_YARDS_ALLOWED"
#> 
#> $data$footballStatTypes[[133]]$abbreviation
#> [1] "PassYds"
#> 
#> $data$footballStatTypes[[133]]$displayName
#> [1] "Passing Yards Allowed"
#> 
#> $data$footballStatTypes[[133]]$shortName
#> [1] "Passing Yards Allowed"
#> 
#> $data$footballStatTypes[[133]]$contextAgnosticAbbreviation
#> [1] "PassYds"
#> 
#> $data$footballStatTypes[[133]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[134]]
#> $data$footballStatTypes[[134]]$statId
#> [1] "PASSING_YARDS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[134]]$abbreviation
#> [1] "PassYds/G"
#> 
#> $data$footballStatTypes[[134]]$displayName
#> [1] "Passing Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[134]]$shortName
#> [1] "Passing Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[134]]$contextAgnosticAbbreviation
#> [1] "PassYds/G"
#> 
#> $data$footballStatTypes[[134]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[135]]
#> $data$footballStatTypes[[135]]$statId
#> [1] "PASSING_ATTEMPTS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[135]]$abbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[135]]$displayName
#> [1] "Attempts Allowed per Game"
#> 
#> $data$footballStatTypes[[135]]$shortName
#> [1] "Attempts Allowed per Game"
#> 
#> $data$footballStatTypes[[135]]$contextAgnosticAbbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[135]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[136]]
#> $data$footballStatTypes[[136]]$statId
#> [1] "PASSING_COMPLETIONS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[136]]$abbreviation
#> [1] "Comp/G"
#> 
#> $data$footballStatTypes[[136]]$displayName
#> [1] "Completions Allowed per Game"
#> 
#> $data$footballStatTypes[[136]]$shortName
#> [1] "Completions Allowed per Game"
#> 
#> $data$footballStatTypes[[136]]$contextAgnosticAbbreviation
#> [1] "Comp/G"
#> 
#> $data$footballStatTypes[[136]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[137]]
#> $data$footballStatTypes[[137]]$statId
#> [1] "COMPLETION_PERCENTAGE_ALLOWED"
#> 
#> $data$footballStatTypes[[137]]$abbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[137]]$displayName
#> [1] "Completion Percentage Allowed"
#> 
#> $data$footballStatTypes[[137]]$shortName
#> [1] "Completion Percentage Allowed"
#> 
#> $data$footballStatTypes[[137]]$contextAgnosticAbbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[137]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[138]]
#> $data$footballStatTypes[[138]]$statId
#> [1] "PASSING_TOUCHDOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[138]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[138]]$displayName
#> [1] "Passing Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[138]]$shortName
#> [1] "Passing Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[138]]$contextAgnosticAbbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[138]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[139]]
#> $data$footballStatTypes[[139]]$statId
#> [1] "PASSING_TOUCHDOWNS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[139]]$abbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[139]]$displayName
#> [1] "Passing Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[139]]$shortName
#> [1] "Passing Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[139]]$contextAgnosticAbbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[139]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[140]]
#> $data$footballStatTypes[[140]]$statId
#> [1] "INTERCEPTIONS_FORCED"
#> 
#> $data$footballStatTypes[[140]]$abbreviation
#> [1] "Int"
#> 
#> $data$footballStatTypes[[140]]$displayName
#> [1] "Interceptions"
#> 
#> $data$footballStatTypes[[140]]$shortName
#> [1] "Interceptions"
#> 
#> $data$footballStatTypes[[140]]$contextAgnosticAbbreviation
#> [1] "Int"
#> 
#> $data$footballStatTypes[[140]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[141]]
#> $data$footballStatTypes[[141]]$statId
#> [1] "INTERCEPTIONS_FORCED_RANK"
#> 
#> $data$footballStatTypes[[141]]$abbreviation
#> [1] "Int Rank"
#> 
#> $data$footballStatTypes[[141]]$displayName
#> [1] "Interceptions Forced Rank"
#> 
#> $data$footballStatTypes[[141]]$shortName
#> [1] "Interceptions Forced Rank"
#> 
#> $data$footballStatTypes[[141]]$contextAgnosticAbbreviation
#> [1] "Int Rank"
#> 
#> $data$footballStatTypes[[141]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[142]]
#> $data$footballStatTypes[[142]]$statId
#> [1] "INTERCEPTION_RETURN_YARDS"
#> 
#> $data$footballStatTypes[[142]]$abbreviation
#> [1] "IntYds"
#> 
#> $data$footballStatTypes[[142]]$displayName
#> [1] "Interception Return Yards"
#> 
#> $data$footballStatTypes[[142]]$shortName
#> [1] "Interception Return Yards"
#> 
#> $data$footballStatTypes[[142]]$contextAgnosticAbbreviation
#> [1] "IntYds"
#> 
#> $data$footballStatTypes[[142]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[143]]
#> $data$footballStatTypes[[143]]$statId
#> [1] "INTERCEPTION_RETURN_TOUCHDOWNS"
#> 
#> $data$footballStatTypes[[143]]$abbreviation
#> [1] "IntTD"
#> 
#> $data$footballStatTypes[[143]]$displayName
#> [1] "Interception Return Touchdowns"
#> 
#> $data$footballStatTypes[[143]]$shortName
#> [1] "Interception Return Touchdowns"
#> 
#> $data$footballStatTypes[[143]]$contextAgnosticAbbreviation
#> [1] "IntTD"
#> 
#> $data$footballStatTypes[[143]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[144]]
#> $data$footballStatTypes[[144]]$statId
#> [1] "PASSING_FIRST_DOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[144]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[144]]$displayName
#> [1] "Passing First Downs Allowed"
#> 
#> $data$footballStatTypes[[144]]$shortName
#> [1] "Passing First Downs Allowed"
#> 
#> $data$footballStatTypes[[144]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[144]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[145]]
#> $data$footballStatTypes[[145]]$statId
#> [1] "SACKS"
#> 
#> $data$footballStatTypes[[145]]$abbreviation
#> [1] "Sack"
#> 
#> $data$footballStatTypes[[145]]$displayName
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[145]]$shortName
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[145]]$contextAgnosticAbbreviation
#> [1] "Sacks"
#> 
#> $data$footballStatTypes[[145]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[146]]
#> $data$footballStatTypes[[146]]$statId
#> [1] "SACKS_RANK"
#> 
#> $data$footballStatTypes[[146]]$abbreviation
#> [1] "Sack Rank"
#> 
#> $data$footballStatTypes[[146]]$displayName
#> [1] "Sacks Rank"
#> 
#> $data$footballStatTypes[[146]]$shortName
#> [1] "Sacks Rank"
#> 
#> $data$footballStatTypes[[146]]$contextAgnosticAbbreviation
#> [1] "Sack Rank"
#> 
#> $data$footballStatTypes[[146]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[147]]
#> $data$footballStatTypes[[147]]$statId
#> [1] "SACKS_PER_GAME"
#> 
#> $data$footballStatTypes[[147]]$abbreviation
#> [1] "Sack/G"
#> 
#> $data$footballStatTypes[[147]]$displayName
#> [1] "Sacks per Game"
#> 
#> $data$footballStatTypes[[147]]$shortName
#> [1] "Sacks per Game"
#> 
#> $data$footballStatTypes[[147]]$contextAgnosticAbbreviation
#> [1] "Sacks/G"
#> 
#> $data$footballStatTypes[[147]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[148]]
#> $data$footballStatTypes[[148]]$statId
#> [1] "SACKS_YARDS"
#> 
#> $data$footballStatTypes[[148]]$abbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[148]]$displayName
#> [1] "Sack Yards"
#> 
#> $data$footballStatTypes[[148]]$shortName
#> [1] "Sack Yards"
#> 
#> $data$footballStatTypes[[148]]$contextAgnosticAbbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[148]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[149]]
#> $data$footballStatTypes[[149]]$statId
#> [1] "PASSES_DEFENDED"
#> 
#> $data$footballStatTypes[[149]]$abbreviation
#> [1] "PD"
#> 
#> $data$footballStatTypes[[149]]$displayName
#> [1] "Passes Defended"
#> 
#> $data$footballStatTypes[[149]]$shortName
#> [1] "Passes Defended"
#> 
#> $data$footballStatTypes[[149]]$contextAgnosticAbbreviation
#> [1] "PD"
#> 
#> $data$footballStatTypes[[149]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[150]]
#> $data$footballStatTypes[[150]]$statId
#> [1] "LONGEST_PASS_ALLOWED"
#> 
#> $data$footballStatTypes[[150]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[150]]$displayName
#> [1] "Longest Pass Allowed"
#> 
#> $data$footballStatTypes[[150]]$shortName
#> [1] "Longest Pass Allowed"
#> 
#> $data$footballStatTypes[[150]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[150]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[151]]
#> $data$footballStatTypes[[151]]$statId
#> [1] "PASSING_YARDS_ALLOWED_RANK"
#> 
#> $data$footballStatTypes[[151]]$abbreviation
#> [1] "Pass Rank"
#> 
#> $data$footballStatTypes[[151]]$displayName
#> [1] "Passing Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[151]]$shortName
#> [1] "Passing Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[151]]$contextAgnosticAbbreviation
#> [1] "Pass Rank"
#> 
#> $data$footballStatTypes[[151]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[152]]
#> $data$footballStatTypes[[152]]$statId
#> [1] "PASSING_YARDS_ALLOWED_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[152]]$abbreviation
#> [1] "Pass/G Rank"
#> 
#> $data$footballStatTypes[[152]]$displayName
#> [1] "Passing Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[152]]$shortName
#> [1] "Passing Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[152]]$contextAgnosticAbbreviation
#> [1] "Pass/G Rank"
#> 
#> $data$footballStatTypes[[152]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[153]]
#> $data$footballStatTypes[[153]]$statId
#> [1] "RUSHING_YARDS_ALLOWED"
#> 
#> $data$footballStatTypes[[153]]$abbreviation
#> [1] "RushYds"
#> 
#> $data$footballStatTypes[[153]]$displayName
#> [1] "Rushing Yards Allowed"
#> 
#> $data$footballStatTypes[[153]]$shortName
#> [1] "Rushing Yards Allowed"
#> 
#> $data$footballStatTypes[[153]]$contextAgnosticAbbreviation
#> [1] "RushYds"
#> 
#> $data$footballStatTypes[[153]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[154]]
#> $data$footballStatTypes[[154]]$statId
#> [1] "RUSHING_YARDS_ALLOWED_PER_ATTEMPT"
#> 
#> $data$footballStatTypes[[154]]$abbreviation
#> [1] "Y/A"
#> 
#> $data$footballStatTypes[[154]]$displayName
#> [1] "Rushing Yards Allowed per Attempt"
#> 
#> $data$footballStatTypes[[154]]$shortName
#> [1] "Rushing Yards Allowed per Attempt"
#> 
#> $data$footballStatTypes[[154]]$contextAgnosticAbbreviation
#> [1] "Y/A"
#> 
#> $data$footballStatTypes[[154]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[155]]
#> $data$footballStatTypes[[155]]$statId
#> [1] "RUSHING_YARDS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[155]]$abbreviation
#> [1] "RushYds/G"
#> 
#> $data$footballStatTypes[[155]]$displayName
#> [1] "Rushing Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[155]]$shortName
#> [1] "Rushing Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[155]]$contextAgnosticAbbreviation
#> [1] "RushYds/G"
#> 
#> $data$footballStatTypes[[155]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[156]]
#> $data$footballStatTypes[[156]]$statId
#> [1] "RUSHING_ATTEMPTS_ALLOWED"
#> 
#> $data$footballStatTypes[[156]]$abbreviation
#> [1] "Att"
#> 
#> $data$footballStatTypes[[156]]$displayName
#> [1] "Rushing Attempts Allowed"
#> 
#> $data$footballStatTypes[[156]]$shortName
#> [1] "Rushing Attempts Allowed"
#> 
#> $data$footballStatTypes[[156]]$contextAgnosticAbbreviation
#> [1] "Att"
#> 
#> $data$footballStatTypes[[156]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[157]]
#> $data$footballStatTypes[[157]]$statId
#> [1] "RUSHING_ATTEMPTS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[157]]$abbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[157]]$displayName
#> [1] "Rushing Attempts Allowed per Game"
#> 
#> $data$footballStatTypes[[157]]$shortName
#> [1] "Rushing Attempts Allowed per Game"
#> 
#> $data$footballStatTypes[[157]]$contextAgnosticAbbreviation
#> [1] "Att/G"
#> 
#> $data$footballStatTypes[[157]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[158]]
#> $data$footballStatTypes[[158]]$statId
#> [1] "RUSHING_TOUCHDOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[158]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[158]]$displayName
#> [1] "Rushing Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[158]]$shortName
#> [1] "Rushing Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[158]]$contextAgnosticAbbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[158]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[159]]
#> $data$footballStatTypes[[159]]$statId
#> [1] "RUSHING_TOUCHDOWNS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[159]]$abbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[159]]$displayName
#> [1] "Rushing Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[159]]$shortName
#> [1] "Rushing Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[159]]$contextAgnosticAbbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[159]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[160]]
#> $data$footballStatTypes[[160]]$statId
#> [1] "RUSHING_FIRST_DOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[160]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[160]]$displayName
#> [1] "Rushing First Downs Allowed"
#> 
#> $data$footballStatTypes[[160]]$shortName
#> [1] "Rushing First Downs Allowed"
#> 
#> $data$footballStatTypes[[160]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[160]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[161]]
#> $data$footballStatTypes[[161]]$statId
#> [1] "LONGEST_RUSH_ALLOWED"
#> 
#> $data$footballStatTypes[[161]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[161]]$displayName
#> [1] "Longest Rush Allowed"
#> 
#> $data$footballStatTypes[[161]]$shortName
#> [1] "Longest Rush Allowed"
#> 
#> $data$footballStatTypes[[161]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[161]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[162]]
#> $data$footballStatTypes[[162]]$statId
#> [1] "STUFFS"
#> 
#> $data$footballStatTypes[[162]]$abbreviation
#> [1] "Stuff"
#> 
#> $data$footballStatTypes[[162]]$displayName
#> [1] "Stuffs"
#> 
#> $data$footballStatTypes[[162]]$shortName
#> [1] "Stuffs"
#> 
#> $data$footballStatTypes[[162]]$contextAgnosticAbbreviation
#> [1] "Stuff"
#> 
#> $data$footballStatTypes[[162]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[163]]
#> $data$footballStatTypes[[163]]$statId
#> [1] "STUFF_YARDS"
#> 
#> $data$footballStatTypes[[163]]$abbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[163]]$displayName
#> [1] "Stuff Yards"
#> 
#> $data$footballStatTypes[[163]]$shortName
#> [1] "Stuff Yards"
#> 
#> $data$footballStatTypes[[163]]$contextAgnosticAbbreviation
#> [1] "YdsL"
#> 
#> $data$footballStatTypes[[163]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[164]]
#> $data$footballStatTypes[[164]]$statId
#> [1] "RUSHING_YARDS_ALLOWED_RANK"
#> 
#> $data$footballStatTypes[[164]]$abbreviation
#> [1] "Rush Rank"
#> 
#> $data$footballStatTypes[[164]]$displayName
#> [1] "Rushing Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[164]]$shortName
#> [1] "Rushing Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[164]]$contextAgnosticAbbreviation
#> [1] "Rush Rank"
#> 
#> $data$footballStatTypes[[164]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[165]]
#> $data$footballStatTypes[[165]]$statId
#> [1] "RUSHING_YARDS_ALLOWED_PER_GAME_RANK"
#> 
#> $data$footballStatTypes[[165]]$abbreviation
#> [1] "Rush/G Rank"
#> 
#> $data$footballStatTypes[[165]]$displayName
#> [1] "Rushing Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[165]]$shortName
#> [1] "Rushing Yards Allowed per Game Rank"
#> 
#> $data$footballStatTypes[[165]]$contextAgnosticAbbreviation
#> [1] "Rush/G Rank"
#> 
#> $data$footballStatTypes[[165]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[166]]
#> $data$footballStatTypes[[166]]$statId
#> [1] "RECEPTIONS_ALLOWED"
#> 
#> $data$footballStatTypes[[166]]$abbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[166]]$displayName
#> [1] "Receptions Allowed"
#> 
#> $data$footballStatTypes[[166]]$shortName
#> [1] "Receptions Allowed"
#> 
#> $data$footballStatTypes[[166]]$contextAgnosticAbbreviation
#> [1] "Rec"
#> 
#> $data$footballStatTypes[[166]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[167]]
#> $data$footballStatTypes[[167]]$statId
#> [1] "RECEPTIONS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[167]]$abbreviation
#> [1] "Rec/G"
#> 
#> $data$footballStatTypes[[167]]$displayName
#> [1] "Receptions Allowed per Game"
#> 
#> $data$footballStatTypes[[167]]$shortName
#> [1] "Receptions Allowed per Game"
#> 
#> $data$footballStatTypes[[167]]$contextAgnosticAbbreviation
#> [1] "Rec/G"
#> 
#> $data$footballStatTypes[[167]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[168]]
#> $data$footballStatTypes[[168]]$statId
#> [1] "RECEIVING_YARDS_ALLOWED"
#> 
#> $data$footballStatTypes[[168]]$abbreviation
#> [1] "RecYds"
#> 
#> $data$footballStatTypes[[168]]$displayName
#> [1] "Receiving Yards Allowed"
#> 
#> $data$footballStatTypes[[168]]$shortName
#> [1] "Receiving Yards Allowed"
#> 
#> $data$footballStatTypes[[168]]$contextAgnosticAbbreviation
#> [1] "RecYds"
#> 
#> $data$footballStatTypes[[168]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[169]]
#> $data$footballStatTypes[[169]]$statId
#> [1] "RECEIVING_YARDS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[169]]$abbreviation
#> [1] "RecYds/G"
#> 
#> $data$footballStatTypes[[169]]$displayName
#> [1] "Receiving Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[169]]$shortName
#> [1] "Receiving Yards Allowed per Game"
#> 
#> $data$footballStatTypes[[169]]$contextAgnosticAbbreviation
#> [1] "RecYds/G"
#> 
#> $data$footballStatTypes[[169]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[170]]
#> $data$footballStatTypes[[170]]$statId
#> [1] "RECEIVING_TOUCHDOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[170]]$abbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[170]]$displayName
#> [1] "Receiving Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[170]]$shortName
#> [1] "Receiving Touchdowns Allowed"
#> 
#> $data$footballStatTypes[[170]]$contextAgnosticAbbreviation
#> [1] "TD"
#> 
#> $data$footballStatTypes[[170]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[171]]
#> $data$footballStatTypes[[171]]$statId
#> [1] "RECEIVING_TOUCHDOWNS_ALLOWED_PER_GAME"
#> 
#> $data$footballStatTypes[[171]]$abbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[171]]$displayName
#> [1] "Receiving Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[171]]$shortName
#> [1] "Receiving Touchdowns Allowed per Game"
#> 
#> $data$footballStatTypes[[171]]$contextAgnosticAbbreviation
#> [1] "TD/G"
#> 
#> $data$footballStatTypes[[171]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[172]]
#> $data$footballStatTypes[[172]]$statId
#> [1] "RECEIVING_FIRST_DOWNS_ALLOWED"
#> 
#> $data$footballStatTypes[[172]]$abbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[172]]$displayName
#> [1] "Receiving First Downs Allowed"
#> 
#> $data$footballStatTypes[[172]]$shortName
#> [1] "Receiving First Downs Allowed"
#> 
#> $data$footballStatTypes[[172]]$contextAgnosticAbbreviation
#> [1] "1stD"
#> 
#> $data$footballStatTypes[[172]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[173]]
#> $data$footballStatTypes[[173]]$statId
#> [1] "LONGEST_RECEPTION_ALLOWED"
#> 
#> $data$footballStatTypes[[173]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[173]]$displayName
#> [1] "Longest Reception Allowed"
#> 
#> $data$footballStatTypes[[173]]$shortName
#> [1] "Longest Reception Allowed"
#> 
#> $data$footballStatTypes[[173]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[173]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[174]]
#> $data$footballStatTypes[[174]]$statId
#> [1] "RECEIVING_YARDS_ALLOWED_RANK"
#> 
#> $data$footballStatTypes[[174]]$abbreviation
#> [1] "Rec Rank"
#> 
#> $data$footballStatTypes[[174]]$displayName
#> [1] "Receiving Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[174]]$shortName
#> [1] "Receiving Yards Allowed Rank"
#> 
#> $data$footballStatTypes[[174]]$contextAgnosticAbbreviation
#> [1] "Rec Rank"
#> 
#> $data$footballStatTypes[[174]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[175]]
#> $data$footballStatTypes[[175]]$statId
#> [1] "GAMES_KICKING"
#> 
#> $data$footballStatTypes[[175]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[175]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[175]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[175]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[175]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[176]]
#> $data$footballStatTypes[[176]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$footballStatTypes[[176]]$abbreviation
#> [1] "FGM"
#> 
#> $data$footballStatTypes[[176]]$displayName
#> [1] "Field Goals Made"
#> 
#> $data$footballStatTypes[[176]]$shortName
#> [1] "Field Goals Made"
#> 
#> $data$footballStatTypes[[176]]$contextAgnosticAbbreviation
#> [1] "FGM"
#> 
#> $data$footballStatTypes[[176]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[177]]
#> $data$footballStatTypes[[177]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS"
#> 
#> $data$footballStatTypes[[177]]$abbreviation
#> [1] "FGA"
#> 
#> $data$footballStatTypes[[177]]$displayName
#> [1] "Field Goal Attempts"
#> 
#> $data$footballStatTypes[[177]]$shortName
#> [1] "Field Goal Attempts"
#> 
#> $data$footballStatTypes[[177]]$contextAgnosticAbbreviation
#> [1] "FGA"
#> 
#> $data$footballStatTypes[[177]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[178]]
#> $data$footballStatTypes[[178]]$statId
#> [1] "FIELD_GOAL_PERCENTAGE"
#> 
#> $data$footballStatTypes[[178]]$abbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[178]]$displayName
#> [1] "Field Goals Percentage"
#> 
#> $data$footballStatTypes[[178]]$shortName
#> [1] "Field Goals Percentage"
#> 
#> $data$footballStatTypes[[178]]$contextAgnosticAbbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[178]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[179]]
#> $data$footballStatTypes[[179]]$statId
#> [1] "LONGEST_FIELD_GOAL"
#> 
#> $data$footballStatTypes[[179]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[179]]$displayName
#> [1] "Longest Field Goal"
#> 
#> $data$footballStatTypes[[179]]$shortName
#> [1] "Longest Field Goal"
#> 
#> $data$footballStatTypes[[179]]$contextAgnosticAbbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[179]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[180]]
#> $data$footballStatTypes[[180]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$footballStatTypes[[180]]$abbreviation
#> [1] "XPM"
#> 
#> $data$footballStatTypes[[180]]$displayName
#> [1] "Extra Points Made"
#> 
#> $data$footballStatTypes[[180]]$shortName
#> [1] "Extra Points Made"
#> 
#> $data$footballStatTypes[[180]]$contextAgnosticAbbreviation
#> [1] "XPM"
#> 
#> $data$footballStatTypes[[180]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[181]]
#> $data$footballStatTypes[[181]]$statId
#> [1] "EXTRA_POINT_ATTEMPTS"
#> 
#> $data$footballStatTypes[[181]]$abbreviation
#> [1] "XPA"
#> 
#> $data$footballStatTypes[[181]]$displayName
#> [1] "Extra Point Attempts"
#> 
#> $data$footballStatTypes[[181]]$shortName
#> [1] "Extra Point Attempts"
#> 
#> $data$footballStatTypes[[181]]$contextAgnosticAbbreviation
#> [1] "XPA"
#> 
#> $data$footballStatTypes[[181]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[182]]
#> $data$footballStatTypes[[182]]$statId
#> [1] "EXTRA_POINT_PERCENTAGE"
#> 
#> $data$footballStatTypes[[182]]$abbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[182]]$displayName
#> [1] "Extra Point Percentage"
#> 
#> $data$footballStatTypes[[182]]$shortName
#> [1] "Extra Point Percentage"
#> 
#> $data$footballStatTypes[[182]]$contextAgnosticAbbreviation
#> [1] "Pct"
#> 
#> $data$footballStatTypes[[182]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[183]]
#> $data$footballStatTypes[[183]]$statId
#> [1] "POINTS_SCORED_KICKING"
#> 
#> $data$footballStatTypes[[183]]$abbreviation
#> [1] "Points"
#> 
#> $data$footballStatTypes[[183]]$displayName
#> [1] "Points Scored"
#> 
#> $data$footballStatTypes[[183]]$shortName
#> [1] "Points Scored"
#> 
#> $data$footballStatTypes[[183]]$contextAgnosticAbbreviation
#> [1] "Points"
#> 
#> $data$footballStatTypes[[183]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[184]]
#> $data$footballStatTypes[[184]]$statId
#> [1] "FIELD_GOALS_MADE_0_19"
#> 
#> $data$footballStatTypes[[184]]$abbreviation
#> [1] "FGM19"
#> 
#> $data$footballStatTypes[[184]]$displayName
#> [1] "Field Goals Made (0-19 Yards)"
#> 
#> $data$footballStatTypes[[184]]$shortName
#> [1] "Field Goals Made (0-19 Yards)"
#> 
#> $data$footballStatTypes[[184]]$contextAgnosticAbbreviation
#> [1] "FGM19"
#> 
#> $data$footballStatTypes[[184]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[185]]
#> $data$footballStatTypes[[185]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS_0_19"
#> 
#> $data$footballStatTypes[[185]]$abbreviation
#> [1] "FGA19"
#> 
#> $data$footballStatTypes[[185]]$displayName
#> [1] "Field Goals Attempted (0-19 Yards)"
#> 
#> $data$footballStatTypes[[185]]$shortName
#> [1] "Field Goals Attempted (0-19 Yards)"
#> 
#> $data$footballStatTypes[[185]]$contextAgnosticAbbreviation
#> [1] "FGA19"
#> 
#> $data$footballStatTypes[[185]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[186]]
#> $data$footballStatTypes[[186]]$statId
#> [1] "FIELD_GOALS_MADE_20_29"
#> 
#> $data$footballStatTypes[[186]]$abbreviation
#> [1] "FGM29"
#> 
#> $data$footballStatTypes[[186]]$displayName
#> [1] "Field Goals Made (20-29 Yards)"
#> 
#> $data$footballStatTypes[[186]]$shortName
#> [1] "Field Goals Made (20-29 Yards)"
#> 
#> $data$footballStatTypes[[186]]$contextAgnosticAbbreviation
#> [1] "FGM29"
#> 
#> $data$footballStatTypes[[186]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[187]]
#> $data$footballStatTypes[[187]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS_20_29"
#> 
#> $data$footballStatTypes[[187]]$abbreviation
#> [1] "FGA29"
#> 
#> $data$footballStatTypes[[187]]$displayName
#> [1] "Field Goals Attempted (20-29 Yards)"
#> 
#> $data$footballStatTypes[[187]]$shortName
#> [1] "Field Goals Attempted (20-29 Yards)"
#> 
#> $data$footballStatTypes[[187]]$contextAgnosticAbbreviation
#> [1] "FGA29"
#> 
#> $data$footballStatTypes[[187]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[188]]
#> $data$footballStatTypes[[188]]$statId
#> [1] "FIELD_GOALS_MADE_30_39"
#> 
#> $data$footballStatTypes[[188]]$abbreviation
#> [1] "FGM39"
#> 
#> $data$footballStatTypes[[188]]$displayName
#> [1] "Field Goals Made (30-39 Yards)"
#> 
#> $data$footballStatTypes[[188]]$shortName
#> [1] "Field Goals Made (30-39 Yards)"
#> 
#> $data$footballStatTypes[[188]]$contextAgnosticAbbreviation
#> [1] "FGM39"
#> 
#> $data$footballStatTypes[[188]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[189]]
#> $data$footballStatTypes[[189]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS_30_39"
#> 
#> $data$footballStatTypes[[189]]$abbreviation
#> [1] "FGA39"
#> 
#> $data$footballStatTypes[[189]]$displayName
#> [1] "Field Goals Attempted (30-39 Yards)"
#> 
#> $data$footballStatTypes[[189]]$shortName
#> [1] "Field Goals Attempted (30-39 Yards)"
#> 
#> $data$footballStatTypes[[189]]$contextAgnosticAbbreviation
#> [1] "FGA39"
#> 
#> $data$footballStatTypes[[189]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[190]]
#> $data$footballStatTypes[[190]]$statId
#> [1] "FIELD_GOALS_MADE_40_49"
#> 
#> $data$footballStatTypes[[190]]$abbreviation
#> [1] "FGM49"
#> 
#> $data$footballStatTypes[[190]]$displayName
#> [1] "Field Goals Made (40-49 Yards)"
#> 
#> $data$footballStatTypes[[190]]$shortName
#> [1] "Field Goals Made (40-49 Yards)"
#> 
#> $data$footballStatTypes[[190]]$contextAgnosticAbbreviation
#> [1] "FGM49"
#> 
#> $data$footballStatTypes[[190]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[191]]
#> $data$footballStatTypes[[191]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS_40_49"
#> 
#> $data$footballStatTypes[[191]]$abbreviation
#> [1] "FGA49"
#> 
#> $data$footballStatTypes[[191]]$displayName
#> [1] "Field Goals Attempted (40-49 Yards)"
#> 
#> $data$footballStatTypes[[191]]$shortName
#> [1] "Field Goals Attempted (40-49 Yards)"
#> 
#> $data$footballStatTypes[[191]]$contextAgnosticAbbreviation
#> [1] "FGA49"
#> 
#> $data$footballStatTypes[[191]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[192]]
#> $data$footballStatTypes[[192]]$statId
#> [1] "FIELD_GOALS_MADE_50_PLUS"
#> 
#> $data$footballStatTypes[[192]]$abbreviation
#> [1] "FGM50"
#> 
#> $data$footballStatTypes[[192]]$displayName
#> [1] "Field Goals Made (50+ Yards)"
#> 
#> $data$footballStatTypes[[192]]$shortName
#> [1] "Field Goals Made (50+ Yards)"
#> 
#> $data$footballStatTypes[[192]]$contextAgnosticAbbreviation
#> [1] "FGM50"
#> 
#> $data$footballStatTypes[[192]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[193]]
#> $data$footballStatTypes[[193]]$statId
#> [1] "FIELD_GOAL_ATTEMPTS_50_PLUS"
#> 
#> $data$footballStatTypes[[193]]$abbreviation
#> [1] "FGA50"
#> 
#> $data$footballStatTypes[[193]]$displayName
#> [1] "Field Goals Attempted (50+ Yards)"
#> 
#> $data$footballStatTypes[[193]]$shortName
#> [1] "Field Goals Attempted (50+ Yards)"
#> 
#> $data$footballStatTypes[[193]]$contextAgnosticAbbreviation
#> [1] "FGA50"
#> 
#> $data$footballStatTypes[[193]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[194]]
#> $data$footballStatTypes[[194]]$statId
#> [1] "FIELD_GOALS_0_TO_19"
#> 
#> $data$footballStatTypes[[194]]$abbreviation
#> [1] "0-19"
#> 
#> $data$footballStatTypes[[194]]$displayName
#> [1] "0-19 Yards"
#> 
#> $data$footballStatTypes[[194]]$shortName
#> [1] "0-19 Yards"
#> 
#> $data$footballStatTypes[[194]]$contextAgnosticAbbreviation
#> [1] "0-19"
#> 
#> $data$footballStatTypes[[194]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[195]]
#> $data$footballStatTypes[[195]]$statId
#> [1] "FIELD_GOALS_20_TO_29"
#> 
#> $data$footballStatTypes[[195]]$abbreviation
#> [1] "20-29"
#> 
#> $data$footballStatTypes[[195]]$displayName
#> [1] "20-29 Yards"
#> 
#> $data$footballStatTypes[[195]]$shortName
#> [1] "20-29 Yards"
#> 
#> $data$footballStatTypes[[195]]$contextAgnosticAbbreviation
#> [1] "20-29"
#> 
#> $data$footballStatTypes[[195]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[196]]
#> $data$footballStatTypes[[196]]$statId
#> [1] "FIELD_GOALS_30_TO_39"
#> 
#> $data$footballStatTypes[[196]]$abbreviation
#> [1] "30-39"
#> 
#> $data$footballStatTypes[[196]]$displayName
#> [1] "30-39 Yards"
#> 
#> $data$footballStatTypes[[196]]$shortName
#> [1] "30-39 Yards"
#> 
#> $data$footballStatTypes[[196]]$contextAgnosticAbbreviation
#> [1] "30-39"
#> 
#> $data$footballStatTypes[[196]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[197]]
#> $data$footballStatTypes[[197]]$statId
#> [1] "FIELD_GOALS_40_TO_49"
#> 
#> $data$footballStatTypes[[197]]$abbreviation
#> [1] "40-49"
#> 
#> $data$footballStatTypes[[197]]$displayName
#> [1] "40-49 Yards"
#> 
#> $data$footballStatTypes[[197]]$shortName
#> [1] "40-49 Yards"
#> 
#> $data$footballStatTypes[[197]]$contextAgnosticAbbreviation
#> [1] "40-49"
#> 
#> $data$footballStatTypes[[197]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[198]]
#> $data$footballStatTypes[[198]]$statId
#> [1] "FIELD_GOALS_50_PLUS"
#> 
#> $data$footballStatTypes[[198]]$abbreviation
#> [1] "50+"
#> 
#> $data$footballStatTypes[[198]]$displayName
#> [1] "50+ Yards"
#> 
#> $data$footballStatTypes[[198]]$shortName
#> [1] "50+ Yards"
#> 
#> $data$footballStatTypes[[198]]$contextAgnosticAbbreviation
#> [1] "50+"
#> 
#> $data$footballStatTypes[[198]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[199]]
#> $data$footballStatTypes[[199]]$statId
#> [1] "KICKOFFS"
#> 
#> $data$footballStatTypes[[199]]$abbreviation
#> [1] "KO"
#> 
#> $data$footballStatTypes[[199]]$displayName
#> [1] "Kickoffs"
#> 
#> $data$footballStatTypes[[199]]$shortName
#> [1] "Kickoffs"
#> 
#> $data$footballStatTypes[[199]]$contextAgnosticAbbreviation
#> [1] "KO"
#> 
#> $data$footballStatTypes[[199]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[200]]
#> $data$footballStatTypes[[200]]$statId
#> [1] "KICKOFF_YARDS"
#> 
#> $data$footballStatTypes[[200]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[200]]$displayName
#> [1] "Kickoff Yards"
#> 
#> $data$footballStatTypes[[200]]$shortName
#> [1] "Kickoff Yards"
#> 
#> $data$footballStatTypes[[200]]$contextAgnosticAbbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[200]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[201]]
#> $data$footballStatTypes[[201]]$statId
#> [1] "KICKOFF_YARDS_PER_KICKOFF"
#> 
#> $data$footballStatTypes[[201]]$abbreviation
#> [1] "Yds/KO"
#> 
#> $data$footballStatTypes[[201]]$displayName
#> [1] "Yards Kicked per Kickoff"
#> 
#> $data$footballStatTypes[[201]]$shortName
#> [1] "Yards Kicked per Kickoff"
#> 
#> $data$footballStatTypes[[201]]$contextAgnosticAbbreviation
#> [1] "Yds/KO"
#> 
#> $data$footballStatTypes[[201]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[202]]
#> $data$footballStatTypes[[202]]$statId
#> [1] "KICKOFF_TOUCHBACKS"
#> 
#> $data$footballStatTypes[[202]]$abbreviation
#> [1] "TB"
#> 
#> $data$footballStatTypes[[202]]$displayName
#> [1] "Touchbacks"
#> 
#> $data$footballStatTypes[[202]]$shortName
#> [1] "Touchbacks"
#> 
#> $data$footballStatTypes[[202]]$contextAgnosticAbbreviation
#> [1] "TB"
#> 
#> $data$footballStatTypes[[202]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[203]]
#> $data$footballStatTypes[[203]]$statId
#> [1] "KICKOFFS_RETURNED"
#> 
#> $data$footballStatTypes[[203]]$abbreviation
#> [1] "KR"
#> 
#> $data$footballStatTypes[[203]]$displayName
#> [1] "Kickoffs Returned"
#> 
#> $data$footballStatTypes[[203]]$shortName
#> [1] "Kickoffs Returned"
#> 
#> $data$footballStatTypes[[203]]$contextAgnosticAbbreviation
#> [1] "KR"
#> 
#> $data$footballStatTypes[[203]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[204]]
#> $data$footballStatTypes[[204]]$statId
#> [1] "RETURN_YARDS_ALLOWED_PER_KICKOFF"
#> 
#> $data$footballStatTypes[[204]]$abbreviation
#> [1] "Yds/KR"
#> 
#> $data$footballStatTypes[[204]]$displayName
#> [1] "Return Yards Allowed per Kickoff"
#> 
#> $data$footballStatTypes[[204]]$shortName
#> [1] "Return Yards Allowed per Kickoff"
#> 
#> $data$footballStatTypes[[204]]$contextAgnosticAbbreviation
#> [1] "Yds/KR"
#> 
#> $data$footballStatTypes[[204]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[205]]
#> $data$footballStatTypes[[205]]$statId
#> [1] "KICKOFFS_RETURNED_FOR_TOUCHDOWN"
#> 
#> $data$footballStatTypes[[205]]$abbreviation
#> [1] "KR TD"
#> 
#> $data$footballStatTypes[[205]]$displayName
#> [1] "Kickoffs Returned for a Touchdown"
#> 
#> $data$footballStatTypes[[205]]$shortName
#> [1] "Kickoffs Returned for a Touchdown"
#> 
#> $data$footballStatTypes[[205]]$contextAgnosticAbbreviation
#> [1] "KR TD"
#> 
#> $data$footballStatTypes[[205]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[206]]
#> $data$footballStatTypes[[206]]$statId
#> [1] "LONGEST_KICKOFF"
#> 
#> $data$footballStatTypes[[206]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[206]]$displayName
#> [1] "Longest Kickoff"
#> 
#> $data$footballStatTypes[[206]]$shortName
#> [1] "Longest Kickoff"
#> 
#> $data$footballStatTypes[[206]]$contextAgnosticAbbreviation
#> [1] "LNG K"
#> 
#> $data$footballStatTypes[[206]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[207]]
#> $data$footballStatTypes[[207]]$statId
#> [1] "KICKOFFS_FAIR_CAUGHT"
#> 
#> $data$footballStatTypes[[207]]$abbreviation
#> [1] "FC"
#> 
#> $data$footballStatTypes[[207]]$displayName
#> [1] "Fair Catches"
#> 
#> $data$footballStatTypes[[207]]$shortName
#> [1] "Fair Catches"
#> 
#> $data$footballStatTypes[[207]]$contextAgnosticAbbreviation
#> [1] "FC"
#> 
#> $data$footballStatTypes[[207]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[208]]
#> $data$footballStatTypes[[208]]$statId
#> [1] "GAMES_PUNTING"
#> 
#> $data$footballStatTypes[[208]]$abbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[208]]$displayName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[208]]$shortName
#> [1] "Games"
#> 
#> $data$footballStatTypes[[208]]$contextAgnosticAbbreviation
#> [1] "G"
#> 
#> $data$footballStatTypes[[208]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[209]]
#> $data$footballStatTypes[[209]]$statId
#> [1] "PUNTS"
#> 
#> $data$footballStatTypes[[209]]$abbreviation
#> [1] "Punt"
#> 
#> $data$footballStatTypes[[209]]$displayName
#> [1] "Punts"
#> 
#> $data$footballStatTypes[[209]]$shortName
#> [1] "Punts"
#> 
#> $data$footballStatTypes[[209]]$contextAgnosticAbbreviation
#> [1] "Punt"
#> 
#> $data$footballStatTypes[[209]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[210]]
#> $data$footballStatTypes[[210]]$statId
#> [1] "PUNT_YARDS"
#> 
#> $data$footballStatTypes[[210]]$abbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[210]]$displayName
#> [1] "Punting Yards"
#> 
#> $data$footballStatTypes[[210]]$shortName
#> [1] "Punting Yards"
#> 
#> $data$footballStatTypes[[210]]$contextAgnosticAbbreviation
#> [1] "Yds"
#> 
#> $data$footballStatTypes[[210]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[211]]
#> $data$footballStatTypes[[211]]$statId
#> [1] "PUNT_YARDS_PER_PUNT"
#> 
#> $data$footballStatTypes[[211]]$abbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[211]]$displayName
#> [1] "Yards per Punt"
#> 
#> $data$footballStatTypes[[211]]$shortName
#> [1] "Yards per Punt"
#> 
#> $data$footballStatTypes[[211]]$contextAgnosticAbbreviation
#> [1] "Avg"
#> 
#> $data$footballStatTypes[[211]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[212]]
#> $data$footballStatTypes[[212]]$statId
#> [1] "LONGEST_PUNT"
#> 
#> $data$footballStatTypes[[212]]$abbreviation
#> [1] "Long"
#> 
#> $data$footballStatTypes[[212]]$displayName
#> [1] "Longest Punt"
#> 
#> $data$footballStatTypes[[212]]$shortName
#> [1] "Longest Punt"
#> 
#> $data$footballStatTypes[[212]]$contextAgnosticAbbreviation
#> [1] "LNG P"
#> 
#> $data$footballStatTypes[[212]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[213]]
#> $data$footballStatTypes[[213]]$statId
#> [1] "PUNTS_INSIDE_20"
#> 
#> $data$footballStatTypes[[213]]$abbreviation
#> [1] "In20"
#> 
#> $data$footballStatTypes[[213]]$displayName
#> [1] "Punts Inside 20"
#> 
#> $data$footballStatTypes[[213]]$shortName
#> [1] "Punts Inside 20"
#> 
#> $data$footballStatTypes[[213]]$contextAgnosticAbbreviation
#> [1] "In20"
#> 
#> $data$footballStatTypes[[213]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[214]]
#> $data$footballStatTypes[[214]]$statId
#> [1] "PUNTS_INSIDE_10"
#> 
#> $data$footballStatTypes[[214]]$abbreviation
#> [1] "In10"
#> 
#> $data$footballStatTypes[[214]]$displayName
#> [1] "Punts Inside 10"
#> 
#> $data$footballStatTypes[[214]]$shortName
#> [1] "Punts Inside 10"
#> 
#> $data$footballStatTypes[[214]]$contextAgnosticAbbreviation
#> [1] "In10"
#> 
#> $data$footballStatTypes[[214]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[215]]
#> $data$footballStatTypes[[215]]$statId
#> [1] "PUNTS_FAIR_CAUGHT"
#> 
#> $data$footballStatTypes[[215]]$abbreviation
#> [1] "FC"
#> 
#> $data$footballStatTypes[[215]]$displayName
#> [1] "Fair Catches"
#> 
#> $data$footballStatTypes[[215]]$shortName
#> [1] "Fair Catches"
#> 
#> $data$footballStatTypes[[215]]$contextAgnosticAbbreviation
#> [1] "FC"
#> 
#> $data$footballStatTypes[[215]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[216]]
#> $data$footballStatTypes[[216]]$statId
#> [1] "PUNT_TOUCHBACKS"
#> 
#> $data$footballStatTypes[[216]]$abbreviation
#> [1] "TB"
#> 
#> $data$footballStatTypes[[216]]$displayName
#> [1] "Touchbacks"
#> 
#> $data$footballStatTypes[[216]]$shortName
#> [1] "Touchbacks"
#> 
#> $data$footballStatTypes[[216]]$contextAgnosticAbbreviation
#> [1] "TB"
#> 
#> $data$footballStatTypes[[216]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[217]]
#> $data$footballStatTypes[[217]]$statId
#> [1] "PUNTS_BLOCKED"
#> 
#> $data$footballStatTypes[[217]]$abbreviation
#> [1] "BP"
#> 
#> $data$footballStatTypes[[217]]$displayName
#> [1] "Blocked Punts"
#> 
#> $data$footballStatTypes[[217]]$shortName
#> [1] "Blocked Punts"
#> 
#> $data$footballStatTypes[[217]]$contextAgnosticAbbreviation
#> [1] "BP"
#> 
#> $data$footballStatTypes[[217]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[218]]
#> $data$footballStatTypes[[218]]$statId
#> [1] "PUNTS_RETURNED"
#> 
#> $data$footballStatTypes[[218]]$abbreviation
#> [1] "PR"
#> 
#> $data$footballStatTypes[[218]]$displayName
#> [1] "Punts Returned"
#> 
#> $data$footballStatTypes[[218]]$shortName
#> [1] "Punts Returned"
#> 
#> $data$footballStatTypes[[218]]$contextAgnosticAbbreviation
#> [1] "PR"
#> 
#> $data$footballStatTypes[[218]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[219]]
#> $data$footballStatTypes[[219]]$statId
#> [1] "RETURN_YARDS_ALLOWED_PER_PUNT"
#> 
#> $data$footballStatTypes[[219]]$abbreviation
#> [1] "Yds/PR"
#> 
#> $data$footballStatTypes[[219]]$displayName
#> [1] "Return Yards Allowed per Punt"
#> 
#> $data$footballStatTypes[[219]]$shortName
#> [1] "Return Yards Allowed per Punt"
#> 
#> $data$footballStatTypes[[219]]$contextAgnosticAbbreviation
#> [1] "Yds/PR"
#> 
#> $data$footballStatTypes[[219]]$sortOrder
#> [1] "ASCENDING"
#> 
#> 
#> $data$footballStatTypes[[220]]
#> $data$footballStatTypes[[220]]$statId
#> [1] "TEAM_PENALTIES"
#> 
#> $data$footballStatTypes[[220]]$abbreviation
#> [1] "PEN"
#> 
#> $data$footballStatTypes[[220]]$displayName
#> [1] "Team Penalties"
#> 
#> $data$footballStatTypes[[220]]$shortName
#> [1] "Team Penalties"
#> 
#> $data$footballStatTypes[[220]]$contextAgnosticAbbreviation
#> [1] "PEN"
#> 
#> $data$footballStatTypes[[220]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> $data$footballStatTypes[[221]]
#> $data$footballStatTypes[[221]]$statId
#> [1] "TEAM_PENALTY_YARDS_LOST"
#> 
#> $data$footballStatTypes[[221]]$abbreviation
#> [1] "PYds"
#> 
#> $data$footballStatTypes[[221]]$displayName
#> [1] "Team Penalty Yards Lost"
#> 
#> $data$footballStatTypes[[221]]$shortName
#> [1] "Team Penalty Yards Lost"
#> 
#> $data$footballStatTypes[[221]]$contextAgnosticAbbreviation
#> [1] "PYds"
#> 
#> $data$footballStatTypes[[221]]$sortOrder
#> [1] "DESCENDING"
#> 
#> 
#> 
#> $data$games
#> $data$games[[1]]
#> $data$games[[1]]$gameId
#> [1] "ncaaf.g.202509200023"
#> 
#> $data$games[[1]]$displayName
#> [1] "Michigan @ Nebraska"
#> 
#> $data$games[[1]]$displayResult
#> [1] "30-27"
#> 
#> $data$games[[1]]$sport
#> $data$games[[1]]$sport$name
#> [1] "Football"
#> 
#> 
#> $data$games[[1]]$league
#> $data$games[[1]]$league$name
#> [1] "College Football"
#> 
#> $data$games[[1]]$league$fullName
#> [1] "ncaaf"
#> 
#> $data$games[[1]]$league$displayShort
#> [1] "NCAAF"
#> 
#> $data$games[[1]]$league$shortName
#> [1] "NCAAF"
#> 
#> $data$games[[1]]$league$sport
#> $data$games[[1]]$league$sport$name
#> [1] "Football"
#> 
#> 
#> $data$games[[1]]$league$alias
#> $data$games[[1]]$league$alias$url
#> [1] "https://sports.yahoo.com/college-football/"
#> 
#> $data$games[[1]]$league$alias$subpages
#> $data$games[[1]]$league$alias$subpages[[1]]
#> $data$games[[1]]$league$alias$subpages[[1]]$type
#> [1] "schedule"
#> 
#> $data$games[[1]]$league$alias$subpages[[1]]$url
#> [1] "https://sports.yahoo.com/college-football/schedule/"
#> 
#> 
#> $data$games[[1]]$league$alias$subpages[[2]]
#> $data$games[[1]]$league$alias$subpages[[2]]$type
#> [1] "scoreboard"
#> 
#> $data$games[[1]]$league$alias$subpages[[2]]$url
#> [1] "https://sports.yahoo.com/college-football/scoreboard/"
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$alias
#> $data$games[[1]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-wolverines-nebraska-cornhuskers-202509200023/"
#> 
#> 
#> $data$games[[1]]$specialEventType
#> NULL
#> 
#> $data$games[[1]]$awayTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$basicAwayTeam
#> $data$games[[1]]$basicAwayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$basicAwayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$basicAwayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$basicAwayTeam$teamLogoWhite
#> $data$games[[1]]$basicAwayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$basicAwayTeam$teamLogo
#> $data$games[[1]]$basicAwayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$basicAwayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$basicAwayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$basicAwayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$basicAwayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam
#> $data$games[[1]]$awayTeam$fullName
#> [1] "Michigan Wolverines"
#> 
#> $data$games[[1]]$awayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> $data$games[[1]]$awayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$location
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$alias
#> $data$games[[1]]$awayTeam$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/michigan/"
#> 
#> $data$games[[1]]$awayTeam$alias$subpages
#> $data$games[[1]]$awayTeam$alias$subpages[[1]]
#> $data$games[[1]]$awayTeam$alias$subpages[[1]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/michigan/injuries/"
#> 
#> $data$games[[1]]$awayTeam$alias$subpages[[1]]$type
#> [1] "injuries"
#> 
#> 
#> $data$games[[1]]$awayTeam$alias$subpages[[2]]
#> $data$games[[1]]$awayTeam$alias$subpages[[2]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/michigan/schedule/"
#> 
#> $data$games[[1]]$awayTeam$alias$subpages[[2]]$type
#> [1] "schedule"
#> 
#> 
#> $data$games[[1]]$awayTeam$alias$subpages[[3]]
#> $data$games[[1]]$awayTeam$alias$subpages[[3]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/michigan/stats/"
#> 
#> $data$games[[1]]$awayTeam$alias$subpages[[3]]$type
#> [1] "statsLeaders"
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames
#> $data$games[[1]]$awayTeam$lastGames[[1]]
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeScore
#> [1] 45
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$alias
#> $data$games[[1]]$awayTeam$lastGames[[1]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-wolverines-ohio-state-buckeyes-202611280033/"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$displayName
#> [1] "Michigan @ Ohio State"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$gameId
#> [1] "ncaaf.g.202611280033"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$winningTeamId
#> [1] "ncaaf.t.33"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$startTime
#> [1] "2026-11-28T11:00:00-06:00"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$abbreviation
#> [1] "OSU"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$displayName
#> [1] "Ohio St."
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$teamId
#> [1] "ncaaf.t.33"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/vdaacSIJkiMcEHEP0698jA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/ohio_state_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/iGTNysRcuQyQf5QlvirXRg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/ohio_state.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$nickname
#> [1] "Buckeyes"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$primaryColor
#> [1] "bb0000"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$homeTeam$secondaryColor
#> [1] "666666"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$awayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[1]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeScore
#> [1] 18
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayScore
#> [1] 16
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$alias
#> $data$games[[1]]$awayTeam$lastGames[[2]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/ucla-bruins-michigan-wolverines-202611210029/"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$displayName
#> [1] "UCLA @ Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$gameId
#> [1] "ncaaf.g.202611210029"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$winningTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$startTime
#> [1] "2026-11-21T14:30:00-06:00"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$homeTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$abbreviation
#> [1] "UCLA"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$displayName
#> [1] "UCLA"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$teamId
#> [1] "ncaaf.t.64"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/k8rC024J2xkP99jFFDA0LQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181206/500x500/ucla_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/sJT3zj7nWaPnrwW3x1UvDA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181206/500x500/ucla.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$nickname
#> [1] "Bruins"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$primaryColor
#> [1] "77aafd"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$awayTeam$secondaryColor
#> [1] "ffcc00"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[2]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeScore
#> [1] 31
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayScore
#> [1] 7
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$alias
#> $data$games[[1]]$awayTeam$lastGames[[3]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-wolverines-oregon-ducks-202611140060/"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$displayName
#> [1] "Michigan @ Oregon"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$gameId
#> [1] "ncaaf.g.202611140060"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$winningTeamId
#> [1] "ncaaf.t.60"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$startTime
#> [1] "2026-11-14T14:30:00-06:00"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$abbreviation
#> [1] "ORE"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$displayName
#> [1] "Oregon"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$teamId
#> [1] "ncaaf.t.60"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Xt1Vsa6OE1VLWZHzHDRgbA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/20260701/Oregon_Ducks_500_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/2BF4uVns8ffYKFK3joLKQQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/20260701/Oregon_Ducks_500.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$nickname
#> [1] "Ducks"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$primaryColor
#> [1] "003300"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$homeTeam$secondaryColor
#> [1] "f5ed1c"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$awayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[3]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeScore
#> [1] 6
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayScore
#> [1] 15
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$alias
#> $data$games[[1]]$awayTeam$lastGames[[4]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-state-spartans-michigan-wolverines-202611070029/"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$displayName
#> [1] "Michigan State @ Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$gameId
#> [1] "ncaaf.g.202611070029"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$winningTeamId
#> [1] "ncaaf.t.30"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$startTime
#> [1] "2026-11-07T18:30:00-06:00"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$homeTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$abbreviation
#> [1] "MSU"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$displayName
#> [1] "Michigan St."
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$teamId
#> [1] "ncaaf.t.30"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/u_HfNedIyVpOMpivWX0pxg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20190409/500x500/michigan_state_wbgs.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/zBPa1JQ2y_3ckp8v9bLffg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20190409/500x500/michigan_state_s.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$nickname
#> [1] "Spartans"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$primaryColor
#> [1] "18453b"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$awayTeam$secondaryColor
#> [1] "ffffff"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[4]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeScore
#> [1] 21
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayScore
#> [1] 28
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$alias
#> $data$games[[1]]$awayTeam$lastGames[[5]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-wolverines-rutgers-scarlet-knights-202610310013/"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$displayName
#> [1] "Michigan @ Rutgers"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$gameId
#> [1] "ncaaf.g.202610310013"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$winningTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$startTime
#> [1] "2026-10-31T11:30:00-05:00"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$abbreviation
#> [1] "RUTG"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$displayName
#> [1] "Rutgers"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$teamId
#> [1] "ncaaf.t.13"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/F3MLcqnuIBI.S.UVpMEfCw--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181210/500x500/rutgers_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HTbc2oI6ngpg4kxOTcfMkA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181210/500x500/rutgers.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$nickname
#> [1] "Scarlet Knights"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$primaryColor
#> [1] "cc0033"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$homeTeam$secondaryColor
#> [1] "5f6a72"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$awayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> $data$games[[1]]$awayTeam$lastGames[[5]]$playoffSeries
#> NULL
#> 
#> 
#> 
#> $data$games[[1]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HDRwycXms8VOmn.RBTzAqg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$awayTeam$teamLogo
#> $data$games[[1]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/IaYZ_LBAW_I7rO8_6YRPAA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$awayTeam$teamLogoWhiteLarge
#> $data$games[[1]]$awayTeam$teamLogoWhiteLarge$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HDRwycXms8VOmn.RBTzAqg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$awayTeam$teamLogoLarge
#> $data$games[[1]]$awayTeam$teamLogoLarge$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/IaYZ_LBAW_I7rO8_6YRPAA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$awayTeam$teamStandings
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$wins
#> [1] 9
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$gamesPlayed
#> [1] 13
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$ties
#> NULL
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$displayName
#> [1] "9-4"
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$leagueId
#> [1] 1
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$season
#> [1] 2025
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$losses
#> [1] 4
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$played
#> [1] 13
#> 
#> $data$games[[1]]$awayTeam$teamStandings$teamRecord$winPct
#> [1] ".692"
#> 
#> 
#> 
#> $data$games[[1]]$awayTeam$gametimeTicketUrl
#> [1] "https://gametime.co/college-football/eagles-at-wolverines-tickets/9-11-2027-ann-arbor-mi-michigan-stadium/events/6b0f45508e2ae4e52eccefd3?utm_campaign=yahoo_integration&utm_source=yahoo"
#> 
#> $data$games[[1]]$awayTeam$injuredPlayers
#> list()
#> 
#> $data$games[[1]]$awayTeam$rankPolls
#> list()
#> 
#> $data$games[[1]]$awayTeam$playoffSeeds
#> list()
#> 
#> 
#> $data$games[[1]]$awayTeamRecord
#> $data$games[[1]]$awayTeamRecord$displayName
#> [1] "3-1"
#> 
#> $data$games[[1]]$awayTeamRecord$wins
#> [1] 3
#> 
#> $data$games[[1]]$awayTeamRecord$losses
#> [1] 1
#> 
#> 
#> $data$games[[1]]$homeTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$basicHomeTeam
#> $data$games[[1]]$basicHomeTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$basicHomeTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$basicHomeTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$basicHomeTeam$teamLogoWhite
#> $data$games[[1]]$basicHomeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$basicHomeTeam$teamLogo
#> $data$games[[1]]$basicHomeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$basicHomeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$basicHomeTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$basicHomeTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$basicHomeTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam
#> $data$games[[1]]$homeTeam$fullName
#> [1] "Nebraska Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$secondaryColor
#> [1] "000000"
#> 
#> $data$games[[1]]$homeTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$location
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$alias
#> $data$games[[1]]$homeTeam$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/nebraska/"
#> 
#> $data$games[[1]]$homeTeam$alias$subpages
#> $data$games[[1]]$homeTeam$alias$subpages[[1]]
#> $data$games[[1]]$homeTeam$alias$subpages[[1]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/nebraska/injuries/"
#> 
#> $data$games[[1]]$homeTeam$alias$subpages[[1]]$type
#> [1] "injuries"
#> 
#> 
#> $data$games[[1]]$homeTeam$alias$subpages[[2]]
#> $data$games[[1]]$homeTeam$alias$subpages[[2]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/nebraska/schedule/"
#> 
#> $data$games[[1]]$homeTeam$alias$subpages[[2]]$type
#> [1] "schedule"
#> 
#> 
#> $data$games[[1]]$homeTeam$alias$subpages[[3]]
#> $data$games[[1]]$homeTeam$alias$subpages[[3]]$url
#> [1] "https://sports.yahoo.com/ncaaf/teams/nebraska/stats/"
#> 
#> $data$games[[1]]$homeTeam$alias$subpages[[3]]$type
#> [1] "statsLeaders"
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames
#> $data$games[[1]]$homeTeam$lastGames[[1]]
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeScore
#> [1] 31
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayScore
#> [1] 7
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$alias
#> $data$games[[1]]$homeTeam$lastGames[[1]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/nebraska-cornhuskers-iowa-hawkeyes-202611270028/"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$displayName
#> [1] "Nebraska @ Iowa"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$gameId
#> [1] "ncaaf.g.202611270028"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$winningTeamId
#> [1] "ncaaf.t.28"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$startTime
#> [1] "2026-11-27T11:08:00-06:00"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$abbreviation
#> [1] "IOWA"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$displayName
#> [1] "Iowa"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$teamId
#> [1] "ncaaf.t.28"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/CWdJl07nsrMRXZbrRDgolQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181211/500x500/Iowa_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/oLZtbQ_J4YU_fo0r0gD39A--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181211/500x500/Iowa.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$nickname
#> [1] "Hawkeyes"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$primaryColor
#> [1] "000000"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$homeTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$awayTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[1]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeScore
#> [1] 31
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayScore
#> [1] 28
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$alias
#> $data$games[[1]]$homeTeam$lastGames[[2]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/ohio-state-buckeyes-nebraska-cornhuskers-202611210023/"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$displayName
#> [1] "Ohio State @ Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$gameId
#> [1] "ncaaf.g.202611210023"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$winningTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$startTime
#> [1] "2026-11-21T11:00:00-06:00"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$homeTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$abbreviation
#> [1] "OSU"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$displayName
#> [1] "Ohio St."
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$teamId
#> [1] "ncaaf.t.33"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/vdaacSIJkiMcEHEP0698jA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/ohio_state_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/iGTNysRcuQyQf5QlvirXRg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/ohio_state.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$nickname
#> [1] "Buckeyes"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$primaryColor
#> [1] "bb0000"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$awayTeam$secondaryColor
#> [1] "666666"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[2]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayScore
#> [1] 31
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$alias
#> $data$games[[1]]$homeTeam$lastGames[[3]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/nebraska-cornhuskers-rutgers-scarlet-knights-202611140013/"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$displayName
#> [1] "Nebraska @ Rutgers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$gameId
#> [1] "ncaaf.g.202611140013"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$winningTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$startTime
#> [1] "2026-11-14T11:30:00-06:00"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$abbreviation
#> [1] "RUTG"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$displayName
#> [1] "Rutgers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$teamId
#> [1] "ncaaf.t.13"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/F3MLcqnuIBI.S.UVpMEfCw--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181210/500x500/rutgers_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HTbc2oI6ngpg4kxOTcfMkA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181210/500x500/rutgers.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$nickname
#> [1] "Scarlet Knights"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$primaryColor
#> [1] "cc0033"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$homeTeam$secondaryColor
#> [1] "5f6a72"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$awayTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[3]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeScore
#> [1] 24
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayScore
#> [1] 13
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$alias
#> $data$games[[1]]$homeTeam$lastGames[[4]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/nebraska-cornhuskers-illinois-fighting-illini-202611060026/"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$displayName
#> [1] "Nebraska @ Illinois"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$gameId
#> [1] "ncaaf.g.202611060026"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$winningTeamId
#> [1] "ncaaf.t.26"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$startTime
#> [1] "2026-11-06T19:00:00-06:00"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$abbreviation
#> [1] "ILL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$displayName
#> [1] "Illinois"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$teamId
#> [1] "ncaaf.t.26"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/ttqXb_h3Yoz6fkWfkxx9tg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181206/500x500/illinois_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/x2mj7gMsSRFMiLLGskkOXg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/20260702/Illinois_Fighting_Illini500.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$nickname
#> [1] "Fighting Illini"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$primaryColor
#> [1] "13294b"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$homeTeam$secondaryColor
#> [1] "e84a27"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$awayTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[4]]$playoffSeries
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$alias
#> $data$games[[1]]$homeTeam$lastGames[[5]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/washington-huskies-nebraska-cornhuskers-202610310023/"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$displayName
#> [1] "Washington @ Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$gameId
#> [1] "ncaaf.g.202610310023"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$winningTeamId
#> [1] "ncaaf.t.65"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$startTime
#> [1] "2026-10-31T19:00:00-05:00"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$homeTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$abbreviation
#> [1] "UW"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$displayName
#> [1] "Washington"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$teamId
#> [1] "ncaaf.t.65"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/LBUcDawPKoYd8o6iuJ46hA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/washington_wbg.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$teamLogo
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/rLR1gTkiAHPp9NlyU6WyxQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181217/500x500/washington.png"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$nickname
#> [1] "Huskies"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$primaryColor
#> [1] "330066"
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$awayTeam$secondaryColor
#> [1] "cebf8f"
#> 
#> 
#> $data$games[[1]]$homeTeam$lastGames[[5]]$playoffSeries
#> NULL
#> 
#> 
#> 
#> $data$games[[1]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/v_VUwuIavpBJe27TrgyG8g--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$homeTeam$teamLogo
#> $data$games[[1]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/rXflcjOFr.zoHE3ljJfIYw--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$homeTeam$teamLogoWhiteLarge
#> $data$games[[1]]$homeTeam$teamLogoWhiteLarge$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/v_VUwuIavpBJe27TrgyG8g--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$homeTeam$teamLogoLarge
#> $data$games[[1]]$homeTeam$teamLogoLarge$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/rXflcjOFr.zoHE3ljJfIYw--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTE4MDt3PTE4MA--/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png.cf.webp"
#> 
#> 
#> $data$games[[1]]$homeTeam$teamStandings
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$wins
#> [1] 7
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$gamesPlayed
#> [1] 13
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$ties
#> NULL
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$displayName
#> [1] "7-6"
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$leagueId
#> [1] 1
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$season
#> [1] 2025
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$losses
#> [1] 6
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$played
#> [1] 13
#> 
#> $data$games[[1]]$homeTeam$teamStandings$teamRecord$winPct
#> [1] ".538"
#> 
#> 
#> 
#> $data$games[[1]]$homeTeam$gametimeTicketUrl
#> [1] "https://gametime.co/college-football/cornhuskers-at-hawkeyes-tickets/11-27-2026-iowa-city-ia-kinnick-stadium/events/694894c09aa21531736175d2?utm_campaign=yahoo_integration&utm_source=yahoo"
#> 
#> $data$games[[1]]$homeTeam$injuredPlayers
#> list()
#> 
#> $data$games[[1]]$homeTeam$rankPolls
#> list()
#> 
#> $data$games[[1]]$homeTeam$playoffSeeds
#> list()
#> 
#> 
#> $data$games[[1]]$homeTeamRecord
#> $data$games[[1]]$homeTeamRecord$displayName
#> [1] "3-1"
#> 
#> $data$games[[1]]$homeTeamRecord$wins
#> [1] 3
#> 
#> $data$games[[1]]$homeTeamRecord$losses
#> [1] 1
#> 
#> 
#> $data$games[[1]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$startTime
#> [1] "2025-09-20T14:30:00-05:00"
#> 
#> $data$games[[1]]$startDate
#> [1] "2025-09-20-05:00"
#> 
#> $data$games[[1]]$ifNecessary
#> NULL
#> 
#> $data$games[[1]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$statusDisplayName
#> [1] "Final"
#> 
#> $data$games[[1]]$fullStatusDisplayName
#> [1] "Final"
#> 
#> $data$games[[1]]$season
#> [1] 2025
#> 
#> $data$games[[1]]$seasonPhase
#> [1] "REGULAR_SEASON"
#> 
#> $data$games[[1]]$timeLeft
#> [1] ":00.0"
#> 
#> $data$games[[1]]$isHalftime
#> [1] FALSE
#> 
#> $data$games[[1]]$tournamentId
#> NULL
#> 
#> $data$games[[1]]$week
#> [1] 4
#> 
#> $data$games[[1]]$playoffSeries
#> NULL
#> 
#> $data$games[[1]]$playoffGameOrder
#> NULL
#> 
#> $data$games[[1]]$winningTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$broadcastChannels
#> $data$games[[1]]$broadcastChannels[[1]]
#> $data$games[[1]]$broadcastChannels[[1]]$name
#> [1] "CBS"
#> 
#> $data$games[[1]]$broadcastChannels[[1]]$abbr
#> [1] "CBS"
#> 
#> $data$games[[1]]$broadcastChannels[[1]]$displayName
#> [1] "CBS"
#> 
#> 
#> 
#> $data$games[[1]]$newsBreak
#> $data$games[[1]]$newsBreak$subtext
#> [1] ""
#> 
#> $data$games[[1]]$newsBreak$title
#> [1] ""
#> 
#> $data$games[[1]]$newsBreak$url
#> [1] ""
#> 
#> $data$games[[1]]$newsBreak$uuid
#> NULL
#> 
#> 
#> $data$games[[1]]$brief
#> [1] ""
#> 
#> $data$games[[1]]$eventExtendedDisplayName
#> NULL
#> 
#> $data$games[[1]]$gameOddsSummary
#> $data$games[[1]]$gameOddsSummary$pregameOddsDisplay
#> [1] "-1, O/U 47.5"
#> 
#> $data$games[[1]]$gameOddsSummary$favoriteId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$gameOddsSummary$underdogTeamPredictedScore
#> [1] 23.25
#> 
#> $data$games[[1]]$gameOddsSummary$favoriteTeamPredictedScore
#> [1] 24.25
#> 
#> 
#> $data$games[[1]]$bets
#> list()
#> 
#> $data$games[[1]]$partialGameBets
#> list()
#> 
#> $data$games[[1]]$venue
#> $data$games[[1]]$venue$displayName
#> [1] "Memorial Stadium (Lincoln, NE)"
#> 
#> $data$games[[1]]$venue$city
#> [1] "Lincoln"
#> 
#> $data$games[[1]]$venue$coverType
#> NULL
#> 
#> $data$games[[1]]$venue$state
#> [1] "NE"
#> 
#> $data$games[[1]]$venue$venueId
#> [1] "ncaaf.v.23"
#> 
#> $data$games[[1]]$venue$country
#> [1] "USA"
#> 
#> 
#> $data$games[[1]]$tvCoverage
#> [1] "CBS"
#> 
#> $data$games[[1]]$weather
#> NULL
#> 
#> $data$games[[1]]$regularSeasonSeries
#> $data$games[[1]]$regularSeasonSeries$seriesScore
#> [1] "Michigan wins series 1-0"
#> 
#> $data$games[[1]]$regularSeasonSeries$games
#> $data$games[[1]]$regularSeasonSeries$games[[1]]
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$broadcastChannels
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$broadcastChannels[[1]]
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$broadcastChannels[[1]]$name
#> [1] "CBS"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$broadcastChannels[[1]]$abbr
#> [1] "CBS"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$broadcastChannels[[1]]$displayName
#> [1] "CBS"
#> 
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$season
#> [1] 2025
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$gameId
#> [1] "ncaaf.g.202509200023"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$displayName
#> [1] "Michigan @ Nebraska"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$shortName
#> [1] "MICH @ NEB"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$alias
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/michigan-wolverines-nebraska-cornhuskers-202509200023/"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$winningTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$status
#> [1] "FINAL"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$statusDisplayName
#> [1] "Final"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$displayResult
#> [1] "30-27"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$startDate
#> [1] "2025-09-20-05:00"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$startTime
#> [1] "2025-09-20T14:30:00-05:00"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$seasonPhase
#> [1] "REGULAR_SEASON"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$abbreviation
#> [1] "NEB"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$displayName
#> [1] "Nebraska"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$teamLogoWhite
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/PPbI2J0jXp5fBKRL5xEIag--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska_wbg.png"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$teamLogo
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/HLUK4u56fBwyH7HbU0CgJA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181204/500x500/nebraska.png"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$nickname
#> [1] "Cornhuskers"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$primaryColor
#> [1] "e41c38"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$homeTeam$secondaryColor
#> [1] "000000"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$abbreviation
#> [1] "MICH"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$displayName
#> [1] "Michigan"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$teamLogoWhite
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$teamLogoWhite$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/44QusR0aB9fhwxfFZLkPfA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan_wbg.png"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$teamLogo
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$teamLogo$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Nta_wxxKSA6SMVt48wTN4Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTkwO3c9OTA-/https://s.yimg.com/cv/apiv2/default/ncaaf/20181214/500x500/Michigan.png"
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$playoffSeeds
#> list()
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$nickname
#> [1] "Wolverines"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$primaryColor
#> [1] "00274c"
#> 
#> $data$games[[1]]$regularSeasonSeries$games[[1]]$awayTeam$secondaryColor
#> [1] "ffcb05"
#> 
#> 
#> 
#> 
#> $data$games[[1]]$regularSeasonSeries$firstHomeTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$regularSeasonSeries$firstHomeTeamWins
#> [1] 0
#> 
#> $data$games[[1]]$regularSeasonSeries$firstAwayTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$regularSeasonSeries$firstAwayTeamWins
#> [1] 1
#> 
#> $data$games[[1]]$regularSeasonSeries$winningTeamId
#> [1] "ncaaf.t.29"
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$homeTeamProbability
#> [1] 47.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$awayTeamProbability
#> [1] 52.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$clock
#> [1] "Pregame"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$time
#> [1] "2025-09-20T14:28:00-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[1]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$homeTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$awayTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$clock
#> [1] "1st 14:25"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$time
#> [1] "2025-09-20T14:43:05-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[2]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$homeTeamProbability
#> [1] 55.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$awayTeamProbability
#> [1] 44.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$clock
#> [1] "1st 13:06"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$time
#> [1] "2025-09-20T14:44:44-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[3]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$homeTeamProbability
#> [1] 58.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$awayTeamProbability
#> [1] 41.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$clock
#> [1] "1st 11:55"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$time
#> [1] "2025-09-20T14:46:25-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[4]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$homeTeamProbability
#> [1] 45.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$awayTeamProbability
#> [1] 54.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$clock
#> [1] "1st 11:10"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$time
#> [1] "2025-09-20T14:48:00-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[5]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$homeTeamProbability
#> [1] 46.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$awayTeamProbability
#> [1] 53.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$clock
#> [1] "1st 10:37"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$time
#> [1] "2025-09-20T14:51:18-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[6]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$homeTeamProbability
#> [1] 54.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$awayTeamProbability
#> [1] 45.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$clock
#> [1] "1st 9:35"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$time
#> [1] "2025-09-20T14:52:59-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[7]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$homeTeamProbability
#> [1] 54.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$awayTeamProbability
#> [1] 45.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$clock
#> [1] "1st 8:44"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$time
#> [1] "2025-09-20T14:54:36-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[8]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$homeTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$awayTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$clock
#> [1] "1st 8:13"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$time
#> [1] "2025-09-20T14:56:17-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[9]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$homeTeamProbability
#> [1] 55.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$awayTeamProbability
#> [1] 44.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$clock
#> [1] "1st 7:39"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$time
#> [1] "2025-09-20T14:57:52-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[10]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$homeTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$awayTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$clock
#> [1] "1st 5:49"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$time
#> [1] "2025-09-20T14:59:32-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[11]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$homeTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$awayTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$clock
#> [1] "1st 5:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$time
#> [1] "2025-09-20T15:01:08-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[12]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$homeTeamProbability
#> [1] 44.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$awayTeamProbability
#> [1] 55.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$clock
#> [1] "1st 4:29"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$time
#> [1] "2025-09-20T15:04:24-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[13]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$homeTeamProbability
#> [1] 39.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$awayTeamProbability
#> [1] 60.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$clock
#> [1] "1st 3:08"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$time
#> [1] "2025-09-20T15:06:02-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[14]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$homeTeamProbability
#> [1] 37.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$awayTeamProbability
#> [1] 62.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$clock
#> [1] "1st 2:32"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$time
#> [1] "2025-09-20T15:07:38-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[15]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$homeTeamProbability
#> [1] 41.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$awayTeamProbability
#> [1] 58.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$clock
#> [1] "1st 1:48"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$time
#> [1] "2025-09-20T15:09:19-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[16]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$homeTeamProbability
#> [1] 40.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$awayTeamProbability
#> [1] 59.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$clock
#> [1] "1st 1:38"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$time
#> [1] "2025-09-20T15:10:55-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[17]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$homeTeamProbability
#> [1] 41.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$awayTeamProbability
#> [1] 58.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$clock
#> [1] "1st 1:33"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$time
#> [1] "2025-09-20T15:12:33-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[18]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$homeTeamProbability
#> [1] 42.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$awayTeamProbability
#> [1] 57.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$clock
#> [1] "1st 1:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$time
#> [1] "2025-09-20T15:14:11-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[19]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$awayScore
#> [1] 9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$homeTeamProbability
#> [1] 21.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$awayTeamProbability
#> [1] 78.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$clock
#> [1] "1st 0:11"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$time
#> [1] "2025-09-20T15:17:29-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[20]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$homeTeamProbability
#> [1] 21
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$awayTeamProbability
#> [1] 79
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$clock
#> [1] "1st 0:07"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$time
#> [1] "2025-09-20T15:19:08-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[21]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$homeTeamProbability
#> [1] 15.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$awayTeamProbability
#> [1] 84.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$clock
#> [1] "2nd 14:06"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$time
#> [1] "2025-09-20T15:27:14-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[22]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$homeTeamProbability
#> [1] 15.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$awayTeamProbability
#> [1] 84.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$clock
#> [1] "2nd 13:19"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$time
#> [1] "2025-09-20T15:30:27-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[23]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$homeTeamProbability
#> [1] 23.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$awayTeamProbability
#> [1] 76.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$clock
#> [1] "2nd 12:30"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$time
#> [1] "2025-09-20T15:32:11-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[24]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$homeTeamProbability
#> [1] 24.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$awayTeamProbability
#> [1] 75.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$clock
#> [1] "2nd 11:50"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$time
#> [1] "2025-09-20T15:33:46-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[25]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$homeTeamProbability
#> [1] 26.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$awayTeamProbability
#> [1] 73.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$clock
#> [1] "2nd 9:46"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$time
#> [1] "2025-09-20T15:35:30-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[26]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$homeTeamProbability
#> [1] 21
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$awayTeamProbability
#> [1] 79
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$clock
#> [1] "2nd 8:58"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$time
#> [1] "2025-09-20T15:37:09-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[27]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$homeTeamProbability
#> [1] 22.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$awayTeamProbability
#> [1] 77.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$clock
#> [1] "2nd 8:58"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$time
#> [1] "2025-09-20T15:40:29-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[28]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$homeTeamProbability
#> [1] 26.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$awayTeamProbability
#> [1] 73.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$clock
#> [1] "2nd 6:55"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$time
#> [1] "2025-09-20T15:42:10-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[29]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$homeTeamProbability
#> [1] 27.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$awayTeamProbability
#> [1] 72.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$clock
#> [1] "2nd 5:58"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$time
#> [1] "2025-09-20T15:43:43-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[30]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$homeTeamProbability
#> [1] 29.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$awayTeamProbability
#> [1] 70.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$clock
#> [1] "2nd 5:29"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$time
#> [1] "2025-09-20T15:46:53-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[31]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$homeTeamProbability
#> [1] 33.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$awayTeamProbability
#> [1] 66.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$clock
#> [1] "2nd 4:09"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$time
#> [1] "2025-09-20T15:48:25-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[32]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$homeTeamProbability
#> [1] 32.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$awayTeamProbability
#> [1] 67.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$clock
#> [1] "2nd 2:52"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$time
#> [1] "2025-09-20T15:49:55-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[33]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$homeScore
#> [1] 9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$homeTeamProbability
#> [1] 41.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$awayTeamProbability
#> [1] 58.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$clock
#> [1] "2nd 2:01"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$time
#> [1] "2025-09-20T15:51:29-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[34]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$homeTeamProbability
#> [1] 44.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$awayTeamProbability
#> [1] 55.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$clock
#> [1] "2nd 2:01"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$time
#> [1] "2025-09-20T15:53:03-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[35]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$homeTeamProbability
#> [1] 26.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$awayTeamProbability
#> [1] 73.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$clock
#> [1] "2nd 1:51"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$time
#> [1] "2025-09-20T15:56:09-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[36]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$homeTeamProbability
#> [1] 25
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$awayTeamProbability
#> [1] 75
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$clock
#> [1] "2nd 1:51"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$time
#> [1] "2025-09-20T15:57:48-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[37]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$homeTeamProbability
#> [1] 22.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$awayTeamProbability
#> [1] 77.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$clock
#> [1] "2nd 1:46"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$time
#> [1] "2025-09-20T15:59:21-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[38]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$homeTeamProbability
#> [1] 24.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$awayTeamProbability
#> [1] 75.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$clock
#> [1] "2nd 1:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$time
#> [1] "2025-09-20T16:01:04-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[39]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$homeTeamProbability
#> [1] 22.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$awayTeamProbability
#> [1] 77.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$clock
#> [1] "2nd 0:23"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$time
#> [1] "2025-09-20T16:02:44-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[40]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$homeTeamProbability
#> [1] 23.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$awayTeamProbability
#> [1] 76.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$clock
#> [1] "2nd 0:01"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$time
#> [1] "2025-09-20T16:04:19-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[41]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$homeTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$awayTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$clock
#> [1] "3rd 15:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$time
#> [1] "2025-09-20T16:07:34-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[42]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$homeTeamProbability
#> [1] 47.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$awayTeamProbability
#> [1] 52.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$clock
#> [1] "3rd 15:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$time
#> [1] "2025-09-20T16:10:45-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[43]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$homeTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$awayTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$clock
#> [1] "3rd 14:31"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$time
#> [1] "2025-09-20T16:20:17-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[44]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$homeTeamProbability
#> [1] 42.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$awayTeamProbability
#> [1] 57.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$clock
#> [1] "3rd 13:55"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$time
#> [1] "2025-09-20T16:29:42-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[45]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$homeTeamProbability
#> [1] 41.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$awayTeamProbability
#> [1] 58.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$clock
#> [1] "3rd 13:25"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$time
#> [1] "2025-09-20T16:31:16-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[46]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$homeTeamProbability
#> [1] 45.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$awayTeamProbability
#> [1] 54.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$clock
#> [1] "3rd 12:34"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$time
#> [1] "2025-09-20T16:32:48-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[47]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$homeTeamProbability
#> [1] 43.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$awayTeamProbability
#> [1] 56.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$clock
#> [1] "3rd 12:01"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$time
#> [1] "2025-09-20T16:35:48-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[48]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$homeTeamProbability
#> [1] 41
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$awayTeamProbability
#> [1] 59
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$clock
#> [1] "3rd 10:15"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$time
#> [1] "2025-09-20T16:38:32-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[49]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$homeTeamProbability
#> [1] 41
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$awayTeamProbability
#> [1] 59
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$clock
#> [1] "3rd 9:31"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$time
#> [1] "2025-09-20T16:40:02-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[50]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$homeTeamProbability
#> [1] 38.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$awayTeamProbability
#> [1] 61.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$clock
#> [1] "3rd 9:27"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$time
#> [1] "2025-09-20T16:41:37-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[51]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$homeTeamProbability
#> [1] 39
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$awayTeamProbability
#> [1] 61
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$clock
#> [1] "3rd 8:56"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$time
#> [1] "2025-09-20T16:43:09-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[52]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$homeTeamProbability
#> [1] 38.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$awayTeamProbability
#> [1] 61.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$clock
#> [1] "3rd 7:55"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$time
#> [1] "2025-09-20T16:44:40-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[53]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$homeTeamProbability
#> [1] 47.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$awayTeamProbability
#> [1] 52.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$clock
#> [1] "3rd 7:48"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$time
#> [1] "2025-09-20T16:47:45-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[54]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$homeTeamProbability
#> [1] 40.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$awayTeamProbability
#> [1] 59.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$clock
#> [1] "3rd 7:43"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$time
#> [1] "2025-09-20T16:50:40-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[55]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$homeTeamProbability
#> [1] 32.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$awayTeamProbability
#> [1] 67.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$clock
#> [1] "3rd 6:28"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$time
#> [1] "2025-09-20T16:53:16-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[56]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$homeTeamProbability
#> [1] 31.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$awayTeamProbability
#> [1] 68.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$clock
#> [1] "3rd 6:12"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$time
#> [1] "2025-09-20T16:54:51-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[57]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$homeTeamProbability
#> [1] 28.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$awayTeamProbability
#> [1] 71.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$clock
#> [1] "3rd 5:47"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$time
#> [1] "2025-09-20T16:57:55-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[58]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$homeTeamProbability
#> [1] 14.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$awayTeamProbability
#> [1] 85.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$clock
#> [1] "3rd 5:40"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$time
#> [1] "2025-09-20T16:59:28-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[59]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$homeTeamProbability
#> [1] 12
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$awayTeamProbability
#> [1] 88
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$clock
#> [1] "3rd 5:40"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$time
#> [1] "2025-09-20T17:01:06-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[60]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$homeTeamProbability
#> [1] 9.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$awayTeamProbability
#> [1] 90.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$clock
#> [1] "3rd 4:48"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$time
#> [1] "2025-09-20T17:02:48-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[61]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$homeTeamProbability
#> [1] 15.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$awayTeamProbability
#> [1] 84.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$clock
#> [1] "3rd 4:28"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$time
#> [1] "2025-09-20T17:04:21-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[62]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$homeTeamProbability
#> [1] 18.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$awayTeamProbability
#> [1] 81.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$clock
#> [1] "3rd 2:23"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$time
#> [1] "2025-09-20T17:05:55-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[63]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$homeTeamProbability
#> [1] 21
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$awayTeamProbability
#> [1] 79
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$clock
#> [1] "3rd 1:26"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$time
#> [1] "2025-09-20T17:07:35-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[64]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$homeTeamProbability
#> [1] 14.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$awayTeamProbability
#> [1] 85.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$clock
#> [1] "3rd 0:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$time
#> [1] "2025-09-20T17:09:09-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[65]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$homeTeamProbability
#> [1] 12
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$awayTeamProbability
#> [1] 88
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$clock
#> [1] "4th 15:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$time
#> [1] "2025-09-20T17:13:58-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[66]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$homeTeamProbability
#> [1] 14.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$awayTeamProbability
#> [1] 85.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$clock
#> [1] "4th 14:56"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$time
#> [1] "2025-09-20T17:15:32-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[67]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$homeTeamProbability
#> [1] 16.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$awayTeamProbability
#> [1] 83.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$clock
#> [1] "4th 14:52"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$time
#> [1] "2025-09-20T17:17:11-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[68]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$homeTeamProbability
#> [1] 17.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$awayTeamProbability
#> [1] 82.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$clock
#> [1] "4th 14:05"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$time
#> [1] "2025-09-20T17:18:49-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[69]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$homeTeamProbability
#> [1] 19.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$awayTeamProbability
#> [1] 80.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$clock
#> [1] "4th 13:38"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$time
#> [1] "2025-09-20T17:20:31-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[70]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$homeTeamProbability
#> [1] 16.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$awayTeamProbability
#> [1] 83.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$clock
#> [1] "4th 13:32"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$time
#> [1] "2025-09-20T17:22:11-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[71]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$homeTeamProbability
#> [1] 13.6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$awayTeamProbability
#> [1] 86.4
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$clock
#> [1] "4th 12:40"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$time
#> [1] "2025-09-20T17:23:54-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[72]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$homeTeamProbability
#> [1] 12.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$awayTeamProbability
#> [1] 87.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$clock
#> [1] "4th 12:02"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$time
#> [1] "2025-09-20T17:25:32-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[73]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$homeTeamProbability
#> [1] 10.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$awayTeamProbability
#> [1] 89.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$clock
#> [1] "4th 11:27"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$time
#> [1] "2025-09-20T17:27:05-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[74]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$homeTeamProbability
#> [1] 11.1
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$awayTeamProbability
#> [1] 88.9
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$clock
#> [1] "4th 10:44"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$time
#> [1] "2025-09-20T17:28:36-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[75]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$homeTeamProbability
#> [1] 8.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$awayTeamProbability
#> [1] 91.5
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$clock
#> [1] "4th 9:32"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$time
#> [1] "2025-09-20T17:30:11-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[76]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$homeTeamProbability
#> [1] 6
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$awayTeamProbability
#> [1] 94
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$clock
#> [1] "4th 8:41"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$time
#> [1] "2025-09-20T17:31:44-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[77]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$homeTeamProbability
#> [1] 6.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$awayTeamProbability
#> [1] 93.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$clock
#> [1] "4th 7:22"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$time
#> [1] "2025-09-20T17:33:18-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[78]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$homeTeamProbability
#> [1] 3.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$awayTeamProbability
#> [1] 96.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$clock
#> [1] "4th 7:22"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$time
#> [1] "2025-09-20T17:34:54-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[79]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$homeTeamProbability
#> [1] 5.8
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$awayTeamProbability
#> [1] 94.2
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$clock
#> [1] "4th 5:22"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$time
#> [1] "2025-09-20T17:36:33-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[80]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$homeTeamProbability
#> [1] 6.3
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$awayTeamProbability
#> [1] 93.7
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$clock
#> [1] "4th 3:54"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$time
#> [1] "2025-09-20T17:39:43-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[81]]$drawProbability
#> NULL
#> 
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$homeTeamProbability
#> [1] 0
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$awayTeamProbability
#> [1] 100
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$clock
#> [1] "Final"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$time
#> [1] "2025-09-20T17:44:43-05:00"
#> 
#> $data$games[[1]]$gameWinProbabilityTimeLine$winProbabilityTimeline[[82]]$drawProbability
#> NULL
#> 
#> 
#> 
#> 
#> $data$games[[1]]$xmStation
#> $data$games[[1]]$xmStation$homeStationUrl
#> [1] "https://sxm.app.link/Yahoo/ncaaf/team/nebraska"
#> 
#> $data$games[[1]]$xmStation$awayStationUrl
#> [1] "https://sxm.app.link/Yahoo/ncaaf/team/michigan"
#> 
#> $data$games[[1]]$xmStation$shouldShow
#> [1] FALSE
#> 
#> $data$games[[1]]$xmStation$showAt
#> [1] "2025-09-20T14:20:00-05:00"
#> 
#> 
#> $data$games[[1]]$currentPeriod
#> $data$games[[1]]$currentPeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$currentPeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$currentPeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$currentPeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$regulationPeriods
#> $data$games[[1]]$regulationPeriods[[1]]
#> $data$games[[1]]$regulationPeriods[[1]]$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$regulationPeriods[[1]]$period
#> [1] 1
#> 
#> $data$games[[1]]$regulationPeriods[[1]]$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$regulationPeriods[[1]]$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$regulationPeriods[[2]]
#> $data$games[[1]]$regulationPeriods[[2]]$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$regulationPeriods[[2]]$period
#> [1] 2
#> 
#> $data$games[[1]]$regulationPeriods[[2]]$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$regulationPeriods[[2]]$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$regulationPeriods[[3]]
#> $data$games[[1]]$regulationPeriods[[3]]$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$regulationPeriods[[3]]$period
#> [1] 3
#> 
#> $data$games[[1]]$regulationPeriods[[3]]$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$regulationPeriods[[3]]$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$regulationPeriods[[4]]
#> $data$games[[1]]$regulationPeriods[[4]]$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$regulationPeriods[[4]]$period
#> [1] 4
#> 
#> $data$games[[1]]$regulationPeriods[[4]]$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$regulationPeriods[[4]]$overtime
#> [1] FALSE
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup
#> $data$games[[1]]$awayTeamLineup[[1]]
#> $data$games[[1]]$awayTeamLineup[[1]]$player
#> $data$games[[1]]$awayTeamLineup[[1]]$player$displayName
#> [1] "Tre Williams"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$shortDisplayName
#> [1] "T. Williams"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$playerId
#> [1] "ncaaf.p.311710"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[1]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/311710/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[1]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$firstName
#> [1] "Tre"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$lastName
#> [1] "Williams"
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[1]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player
#> $data$games[[1]]$awayTeamLineup[[2]]$player$displayName
#> [1] "Donaven McCulley"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$shortDisplayName
#> [1] "D. McCulley"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerId
#> [1] "ncaaf.p.323602"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[2]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/323602/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[2]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$firstName
#> [1] "Donaven"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$lastName
#> [1] "McCulley"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "39"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[2]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player
#> $data$games[[1]]$awayTeamLineup[[3]]$player$displayName
#> [1] "Rayshaun Benny"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$shortDisplayName
#> [1] "R. Benny"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerId
#> [1] "ncaaf.p.327406"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[3]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/327406/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[3]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_TACKLE"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$firstName
#> [1] "Rayshaun"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$lastName
#> [1] "Benny"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.5"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player
#> $data$games[[1]]$awayTeamLineup[[4]]$player$displayName
#> [1] "TJ Guy"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$shortDisplayName
#> [1] "T. Guy"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerId
#> [1] "ncaaf.p.327412"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[4]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/327412/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[4]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$firstName
#> [1] "TJ"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$lastName
#> [1] "Guy"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player
#> $data$games[[1]]$awayTeamLineup[[5]]$player$displayName
#> [1] "Rod Moore Jr."
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$shortDisplayName
#> [1] "R. Moore Jr."
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerId
#> [1] "ncaaf.p.327421"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[5]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/327421/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$uniformNumber
#> [1] "1"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[5]]$player$positionIds[[1]]
#> [1] "SAFETY"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$firstName
#> [1] "Rod"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$lastName
#> [1] "Moore Jr."
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[5]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/RriUwtvWZm5t5bsuv0F69w--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/327421.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]
#> $data$games[[1]]$awayTeamLineup[[6]]$player
#> $data$games[[1]]$awayTeamLineup[[6]]$player$displayName
#> [1] "Joe Taylor"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$shortDisplayName
#> [1] "J. Taylor"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$playerId
#> [1] "ncaaf.p.327425"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[6]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/327425/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[6]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$firstName
#> [1] "Joe"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$lastName
#> [1] "Taylor"
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[6]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]
#> $data$games[[1]]$awayTeamLineup[[7]]$player
#> $data$games[[1]]$awayTeamLineup[[7]]$player$displayName
#> [1] "Anthony Simpson"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$shortDisplayName
#> [1] "A. Simpson"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$playerId
#> [1] "ncaaf.p.328039"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[7]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/328039/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$teamId
#> [1] "ncaaf.t.55"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$uniformNumber
#> [1] "85"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[7]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$firstName
#> [1] "Anthony"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$lastName
#> [1] "Simpson"
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[7]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player
#> $data$games[[1]]$awayTeamLineup[[8]]$player$displayName
#> [1] "Derrick Moore"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$shortDisplayName
#> [1] "D. Moore"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerId
#> [1] "ncaaf.p.333312"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[8]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333312/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[8]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$firstName
#> [1] "Derrick"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$lastName
#> [1] "Moore"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.5"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[8]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player
#> $data$games[[1]]$awayTeamLineup[[9]]$player$displayName
#> [1] "Jaishawn Barham"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$shortDisplayName
#> [1] "J. Barham"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerId
#> [1] "ncaaf.p.333324"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[9]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333324/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[9]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$firstName
#> [1] "Jaishawn"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$lastName
#> [1] "Barham"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player
#> $data$games[[1]]$awayTeamLineup[[10]]$player$displayName
#> [1] "Ernest Hausmann"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$shortDisplayName
#> [1] "E. Hausmann"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerId
#> [1] "ncaaf.p.333423"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[10]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333423/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[10]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$firstName
#> [1] "Ernest"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$lastName
#> [1] "Hausmann"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "6"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]
#> $data$games[[1]]$awayTeamLineup[[11]]$player
#> $data$games[[1]]$awayTeamLineup[[11]]$player$displayName
#> [1] "Jaden Mangham"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$shortDisplayName
#> [1] "J. Mangham"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$playerId
#> [1] "ncaaf.p.333839"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[11]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333839/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$teamId
#> [1] "ncaaf.t.35"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$uniformNumber
#> [1] "2"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[11]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$firstName
#> [1] "Jaden"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$lastName
#> [1] "Mangham"
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[11]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player
#> $data$games[[1]]$awayTeamLineup[[12]]$player$displayName
#> [1] "Dominic Zvada"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$shortDisplayName
#> [1] "D. Zvada"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerId
#> [1] "ncaaf.p.333922"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[12]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333922/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[12]]$player$positionIds[[1]]
#> [1] "KICKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$firstName
#> [1] "Dominic"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$lastName
#> [1] "Zvada"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]$value
#> [1] "3"
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]
#> $data$games[[1]]$awayTeamLineup[[13]]$player
#> $data$games[[1]]$awayTeamLineup[[13]]$player$displayName
#> [1] "Hudson Hollenbeck"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$shortDisplayName
#> [1] "H. Hollenbeck"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$playerId
#> [1] "ncaaf.p.338368"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[13]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/338368/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$uniformNumber
#> [1] "90"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[13]]$player$positionIds[[1]]
#> [1] "PUNTER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$firstName
#> [1] "Hudson"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$lastName
#> [1] "Hollenbeck"
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[13]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/B3ahTIpfss3W95Ze7vtPIA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/338368.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[13]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player
#> $data$games[[1]]$awayTeamLineup[[14]]$player$displayName
#> [1] "Marlin Klein"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$shortDisplayName
#> [1] "M. Klein"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerId
#> [1] "ncaaf.p.340496"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[14]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/340496/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[14]]$player$positionIds[[1]]
#> [1] "TIGHT_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$firstName
#> [1] "Marlin"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$lastName
#> [1] "Klein"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "21"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[14]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player
#> $data$games[[1]]$awayTeamLineup[[15]]$player$displayName
#> [1] "Jimmy Rolder"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$shortDisplayName
#> [1] "J. Rolder"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerId
#> [1] "ncaaf.p.340505"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[15]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/340505/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[15]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$firstName
#> [1] "Jimmy"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$lastName
#> [1] "Rolder"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[15]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player
#> $data$games[[1]]$awayTeamLineup[[16]]$player$displayName
#> [1] "Brandyn Hillman"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$shortDisplayName
#> [1] "B. Hillman"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerId
#> [1] "ncaaf.p.403634"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[16]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403634/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$teamId
#> [1] "ncaaf.t.8"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$uniformNumber
#> [1] "6"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[16]]$player$positionIds[[1]]
#> [1] "SAFETY"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$firstName
#> [1] "Brandyn"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$lastName
#> [1] "Hillman"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "5"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player
#> $data$games[[1]]$awayTeamLineup[[17]]$player$displayName
#> [1] "Zack Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$shortDisplayName
#> [1] "Z. Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerId
#> [1] "ncaaf.p.403924"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[17]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403924/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$uniformNumber
#> [1] "83"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[17]]$player$positionIds[[1]]
#> [1] "TIGHT_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$firstName
#> [1] "Zack"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$lastName
#> [1] "Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[17]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/R45Ecs_DHL8Ruf6pWELHew--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/403924.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "6"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]
#> $data$games[[1]]$awayTeamLineup[[18]]$player
#> $data$games[[1]]$awayTeamLineup[[18]]$player$displayName
#> [1] "Jyaire Hill"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$shortDisplayName
#> [1] "J. Hill"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$playerId
#> [1] "ncaaf.p.403937"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[18]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403937/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$uniformNumber
#> [1] "0"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[18]]$player$positionIds[[1]]
#> [1] "CORNERBACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$firstName
#> [1] "Jyaire"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$lastName
#> [1] "Hill"
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[18]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/hFyrq657vPqjf5fxI6ubSg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/403937.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[18]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]
#> $data$games[[1]]$awayTeamLineup[[19]]$player
#> $data$games[[1]]$awayTeamLineup[[19]]$player$displayName
#> [1] "Enow Etta"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$shortDisplayName
#> [1] "E. Etta"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$playerId
#> [1] "ncaaf.p.403958"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[19]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403958/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$uniformNumber
#> [1] "17"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[19]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_TACKLE"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$firstName
#> [1] "Enow"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$lastName
#> [1] "Etta"
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[19]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/AU_B3JOwslIM9YdhYz3zQg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/403958.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[19]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player
#> $data$games[[1]]$awayTeamLineup[[20]]$player$displayName
#> [1] "Semaj Morgan"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$shortDisplayName
#> [1] "S. Morgan"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerId
#> [1] "ncaaf.p.403962"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[20]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403962/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$teamId
#> [1] "ncaaf.t.64"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$uniformNumber
#> [1] "4"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[20]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$firstName
#> [1] "Semaj"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$lastName
#> [1] "Morgan"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[20]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/K6yPeI01GlGs_2eTwE0K8w--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/403962.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[1]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[2]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "22"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[20]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]
#> $data$games[[1]]$awayTeamLineup[[21]]$player
#> $data$games[[1]]$awayTeamLineup[[21]]$player$displayName
#> [1] "Evan Link"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$shortDisplayName
#> [1] "E. Link"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$playerId
#> [1] "ncaaf.p.403968"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[21]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403968/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$uniformNumber
#> [1] "71"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[21]]$player$positionIds[[1]]
#> [1] "OFFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$firstName
#> [1] "Evan"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$lastName
#> [1] "Link"
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[21]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Xhh4NVo7agLSlGThEc1GjQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/403968.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[21]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]
#> $data$games[[1]]$awayTeamLineup[[22]]$player
#> $data$games[[1]]$awayTeamLineup[[22]]$player$displayName
#> [1] "Kendrick Bell"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$shortDisplayName
#> [1] "K. Bell"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$playerId
#> [1] "ncaaf.p.404008"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[22]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/404008/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$uniformNumber
#> [1] "0"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[22]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$firstName
#> [1] "Kendrick"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$lastName
#> [1] "Bell"
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[22]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/iPzEsmZ1CI9byMEo.9Jx1Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/404008.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[22]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]
#> $data$games[[1]]$awayTeamLineup[[23]]$player
#> $data$games[[1]]$awayTeamLineup[[23]]$player$displayName
#> [1] "Cam Brandt"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$shortDisplayName
#> [1] "C. Brandt"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$playerId
#> [1] "ncaaf.p.404304"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[23]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/404304/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$uniformNumber
#> [1] "9"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[23]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$firstName
#> [1] "Cam"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$lastName
#> [1] "Brandt"
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[23]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/.MAi_sUo2VNdE1oScw6N6Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/404304.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[23]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player
#> $data$games[[1]]$awayTeamLineup[[24]]$player$displayName
#> [1] "Justice Haynes"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$shortDisplayName
#> [1] "J. Haynes"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerId
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[24]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/404392/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$teamId
#> [1] "ncaaf.t.4"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$uniformNumber
#> [1] "22"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[24]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$firstName
#> [1] "Justice"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$lastName
#> [1] "Haynes"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "149"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "12"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player
#> $data$games[[1]]$awayTeamLineup[[25]]$player$displayName
#> [1] "TJ Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$shortDisplayName
#> [1] "T. Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerId
#> [1] "ncaaf.p.405415"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[25]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/405415/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$teamId
#> [1] "ncaaf.t.71"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$uniformNumber
#> [1] "1"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[25]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$firstName
#> [1] "TJ"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$lastName
#> [1] "Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player
#> $data$games[[1]]$awayTeamLineup[[26]]$player$displayName
#> [1] "Troy Bowles"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$shortDisplayName
#> [1] "T. Bowles"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerId
#> [1] "ncaaf.p.405652"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[26]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/405652/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$uniformNumber
#> [1] "18"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[26]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$firstName
#> [1] "Troy"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$lastName
#> [1] "Bowles"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[26]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/Rexzxt6o_V7nASrwneLYiA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/405652.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player
#> $data$games[[1]]$awayTeamLineup[[27]]$player$displayName
#> [1] "Trey Pierce"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$shortDisplayName
#> [1] "T. Pierce"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerId
#> [1] "ncaaf.p.451303"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[27]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/451303/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$uniformNumber
#> [1] "95"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[27]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_TACKLE"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$firstName
#> [1] "Trey"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$lastName
#> [1] "Pierce"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]
#> $data$games[[1]]$awayTeamLineup[[28]]$player
#> $data$games[[1]]$awayTeamLineup[[28]]$player$displayName
#> [1] "Bryson Kuzdzal"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$shortDisplayName
#> [1] "B. Kuzdzal"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$playerId
#> [1] "ncaaf.p.451314"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[28]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/451314/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$uniformNumber
#> [1] "24"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[28]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$firstName
#> [1] "Bryson"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$lastName
#> [1] "Kuzdzal"
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[28]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]
#> $data$games[[1]]$awayTeamLineup[[29]]$player
#> $data$games[[1]]$awayTeamLineup[[29]]$player$displayName
#> [1] "Tevis Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$shortDisplayName
#> [1] "T. Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$playerId
#> [1] "ncaaf.p.455515"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[29]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/455515/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$teamId
#> [1] "ncaaf.t.71"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$uniformNumber
#> [1] "20"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[29]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$firstName
#> [1] "Tevis"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$lastName
#> [1] "Metcalf"
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[29]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player
#> $data$games[[1]]$awayTeamLineup[[30]]$player$displayName
#> [1] "Jordan Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$shortDisplayName
#> [1] "J. Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerId
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[30]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457591/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$uniformNumber
#> [1] "23"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[30]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$firstName
#> [1] "Jordan"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$lastName
#> [1] "Marshall"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "80"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]
#> $data$games[[1]]$awayTeamLineup[[31]]$player
#> $data$games[[1]]$awayTeamLineup[[31]]$player$displayName
#> [1] "Jo'Ziah Edmond"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$shortDisplayName
#> [1] "J. Edmond"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$playerId
#> [1] "ncaaf.p.457597"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[31]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457597/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$uniformNumber
#> [1] "16"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[31]]$player$positionIds[[1]]
#> [1] "CORNERBACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$firstName
#> [1] "Jo'Ziah"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$lastName
#> [1] "Edmond"
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[31]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/kSn0RcowFxx1PzwOGapdVg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/457597.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[31]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player
#> $data$games[[1]]$awayTeamLineup[[32]]$player$displayName
#> [1] "Cole Sullivan"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$shortDisplayName
#> [1] "C. Sullivan"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerId
#> [1] "ncaaf.p.457602"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[32]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457602/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$teamId
#> [1] "ncaaf.t.24"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$uniformNumber
#> [1] "18"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[32]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$firstName
#> [1] "Cole"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$lastName
#> [1] "Sullivan"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[32]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player
#> $data$games[[1]]$awayTeamLineup[[33]]$player$displayName
#> [1] "Dom Nichols"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$shortDisplayName
#> [1] "D. Nichols"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerId
#> [1] "ncaaf.p.457606"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[33]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457606/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$uniformNumber
#> [1] "8"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[33]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_END"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$firstName
#> [1] "Dom"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$lastName
#> [1] "Nichols"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[33]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/2LAGOMVs7piXa0f1o2m5Xw--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/457606.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[33]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player
#> $data$games[[1]]$awayTeamLineup[[34]]$player$displayName
#> [1] "Channing Goodwin"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$shortDisplayName
#> [1] "C. Goodwin"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerId
#> [1] "ncaaf.p.457613"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[34]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457613/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$uniformNumber
#> [1] "9"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[34]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$firstName
#> [1] "Channing"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$lastName
#> [1] "Goodwin"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[34]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/prncJ.O5OG.APvJ65FODtA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/457613.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "5"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[34]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]
#> $data$games[[1]]$awayTeamLineup[[35]]$player
#> $data$games[[1]]$awayTeamLineup[[35]]$player$displayName
#> [1] "Max Reyes"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$shortDisplayName
#> [1] "M. Reyes"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$playerId
#> [1] "ncaaf.p.458867"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[35]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/458867/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$uniformNumber
#> [1] "39"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[35]]$player$positionIds[[1]]
#> [1] "SAFETY"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$firstName
#> [1] "Max"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$lastName
#> [1] "Reyes"
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[35]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/nFnwn9zjzDMzTvHiWvFJhg--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/458867.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[35]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]
#> $data$games[[1]]$awayTeamLineup[[36]]$player
#> $data$games[[1]]$awayTeamLineup[[36]]$player$displayName
#> [1] "Beckham Sunderland"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$shortDisplayName
#> [1] "B. Sunderland"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$playerId
#> [1] "ncaaf.p.463375"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[36]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/463375/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$teamId
#> [1] "ncaaf.t.31"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$uniformNumber
#> [1] "92"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[36]]$player$positionIds[[1]]
#> [1] "KICKER"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$firstName
#> [1] "Beckham"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$lastName
#> [1] "Sunderland"
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[36]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/w4yeFl6crFRPTo7ZxlxTFA--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08042026/463375.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[36]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player
#> $data$games[[1]]$awayTeamLineup[[37]]$player$displayName
#> [1] "Bryce Underwood"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$shortDisplayName
#> [1] "B. Underwood"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerId
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[37]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/469436/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$uniformNumber
#> [1] "19"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[37]]$player$positionIds[[1]]
#> [1] "QUARTERBACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$firstName
#> [1] "Bryce"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$lastName
#> [1] "Underwood"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[37]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/gij7csvXebu2iJPzFYio1Q--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/469436.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[1]]$value
#> [1] "105"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[2]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "61"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[37]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]
#> $data$games[[1]]$awayTeamLineup[[38]]$player
#> $data$games[[1]]$awayTeamLineup[[38]]$player$displayName
#> [1] "Shamari Earls"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$shortDisplayName
#> [1] "S. Earls"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$playerId
#> [1] "ncaaf.p.469440"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[38]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/469440/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$uniformNumber
#> [1] "2"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[38]]$player$positionIds[[1]]
#> [1] "CORNERBACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$firstName
#> [1] "Shamari"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$lastName
#> [1] "Earls"
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[38]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/GGogmXunIzJe1Z4JJSSJbQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/469440.1.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[38]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player
#> $data$games[[1]]$awayTeamLineup[[39]]$player$displayName
#> [1] "Elijah Dotson"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$shortDisplayName
#> [1] "E. Dotson"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerId
#> [1] "ncaaf.p.474363"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[39]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/474363/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$teamId
#> [1] "ncaaf.t.22"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$uniformNumber
#> [1] "22"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[39]]$player$positionIds[[1]]
#> [1] "SAFETY"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$firstName
#> [1] "Elijah"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$lastName
#> [1] "Dotson"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[39]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player
#> $data$games[[1]]$awayTeamLineup[[40]]$player$displayName
#> [1] "Jayden Sanders"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$shortDisplayName
#> [1] "J. Sanders"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerId
#> [1] "ncaaf.p.474366"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$alias
#> $data$games[[1]]$awayTeamLineup[[40]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/474366/"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$teamId
#> [1] "ncaaf.t.104"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$uniformNumber
#> [1] "12"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$positionIds
#> $data$games[[1]]$awayTeamLineup[[40]]$player$positionIds[[1]]
#> [1] "CORNERBACK"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$firstName
#> [1] "Jayden"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$lastName
#> [1] "Sanders"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$suggestedHeadshot
#> $data$games[[1]]$awayTeamLineup[[40]]$player$suggestedHeadshot$url
#> [1] "https://s.yimg.com/iu/api/res/1.2/cJ.mVzB7V7Ni7XBUQU4nwQ--~B/YXBwaWQ9c2hhcmVkO2ZpPWZpbGw7cT03NTtoPTk2O3c9OTY-/https://s.yimg.com/xe/i/us/sp/v/ncaaf_cutout/players_l/08052026/474366.png"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "5"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$awayTeamLineup[[40]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup
#> $data$games[[1]]$homeTeamLineup[[1]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player
#> $data$games[[1]]$homeTeamLineup[[1]]$player$displayName
#> [1] "Javin Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$shortDisplayName
#> [1] "J. Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerId
#> [1] "ncaaf.p.299700"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[1]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/299700/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[1]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$firstName
#> [1] "Javin"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$lastName
#> [1] "Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "4"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "6"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[1]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]
#> $data$games[[1]]$homeTeamLineup[[2]]$player
#> $data$games[[1]]$homeTeamLineup[[2]]$player$displayName
#> [1] "Marques Watson-Trent"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$shortDisplayName
#> [1] "M. Watson-Trent"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$playerId
#> [1] "ncaaf.p.315007"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[2]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/315007/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[2]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$firstName
#> [1] "Marques"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$lastName
#> [1] "Watson-Trent"
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[2]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player
#> $data$games[[1]]$homeTeamLineup[[3]]$player$displayName
#> [1] "Elijah Jeudy"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$shortDisplayName
#> [1] "E. Jeudy"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerId
#> [1] "ncaaf.p.322308"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[3]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/322308/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[3]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$firstName
#> [1] "Elijah"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$lastName
#> [1] "Jeudy"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[3]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player
#> $data$games[[1]]$homeTeamLineup[[4]]$player$displayName
#> [1] "Heinrich Haarberg"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$shortDisplayName
#> [1] "H. Haarberg"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerId
#> [1] "ncaaf.p.322801"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[4]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/322801/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[4]]$player$positionIds[[1]]
#> [1] "TIGHT_END"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$firstName
#> [1] "Heinrich"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$lastName
#> [1] "Haarberg"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "18"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[4]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player
#> $data$games[[1]]$homeTeamLineup[[5]]$player$displayName
#> [1] "Marques Buford Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$shortDisplayName
#> [1] "M. Buford Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerId
#> [1] "ncaaf.p.322802"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[5]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/322802/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[5]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$firstName
#> [1] "Marques"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$lastName
#> [1] "Buford Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[5]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]
#> $data$games[[1]]$homeTeamLineup[[6]]$player
#> $data$games[[1]]$homeTeamLineup[[6]]$player$displayName
#> [1] "Derek Branch"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$shortDisplayName
#> [1] "D. Branch"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$playerId
#> [1] "ncaaf.p.322815"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[6]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/322815/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[6]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$firstName
#> [1] "Derek"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$lastName
#> [1] "Branch"
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[6]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player
#> $data$games[[1]]$homeTeamLineup[[7]]$player$displayName
#> [1] "Henry Lutovsky"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$shortDisplayName
#> [1] "H. Lutovsky"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerId
#> [1] "ncaaf.p.322827"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[7]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/322827/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[7]]$player$positionIds[[1]]
#> [1] "OFFENSIVE_GUARD"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$firstName
#> [1] "Henry"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$lastName
#> [1] "Lutovsky"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "-12"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[7]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]
#> $data$games[[1]]$homeTeamLineup[[8]]$player
#> $data$games[[1]]$homeTeamLineup[[8]]$player$displayName
#> [1] "Ceyair Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$shortDisplayName
#> [1] "C. Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$playerId
#> [1] "ncaaf.p.326878"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[8]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/326878/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[8]]$player$positionIds[[1]]
#> [1] "CORNERBACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$firstName
#> [1] "Ceyair"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$lastName
#> [1] "Wright"
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[8]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player
#> $data$games[[1]]$homeTeamLineup[[9]]$player$displayName
#> [1] "Dane Key"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$shortDisplayName
#> [1] "D. Key"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerId
#> [1] "ncaaf.p.333286"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[9]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333286/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[9]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$firstName
#> [1] "Dane"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$lastName
#> [1] "Key"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "36"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[9]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player
#> $data$games[[1]]$homeTeamLineup[[10]]$player$displayName
#> [1] "Dasan McCullough"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$shortDisplayName
#> [1] "D. McCullough"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerId
#> [1] "ncaaf.p.333347"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[10]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333347/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[10]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$firstName
#> [1] "Dasan"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$lastName
#> [1] "McCullough"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "1.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[10]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player
#> $data$games[[1]]$homeTeamLineup[[11]]$player$displayName
#> [1] "Emmett Johnson"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$shortDisplayName
#> [1] "E. Johnson"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerId
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[11]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333433/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[11]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$firstName
#> [1] "Emmett"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$lastName
#> [1] "Johnson"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "65"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "32"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "5"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[11]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player
#> $data$games[[1]]$homeTeamLineup[[12]]$player$displayName
#> [1] "Luke Lindenmeyer"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$shortDisplayName
#> [1] "L. Lindenmeyer"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerId
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[12]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/333434/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$uniformNumber
#> [1] "8"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[12]]$player$positionIds[[1]]
#> [1] "TIGHT_END"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$firstName
#> [1] "Luke"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$lastName
#> [1] "Lindenmeyer"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "60"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "7"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[12]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player
#> $data$games[[1]]$homeTeamLineup[[13]]$player$displayName
#> [1] "DeShon Singleton"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$shortDisplayName
#> [1] "D. Singleton"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerId
#> [1] "ncaaf.p.334637"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[13]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/334637/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$uniformNumber
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[13]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$firstName
#> [1] "DeShon"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$lastName
#> [1] "Singleton"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[13]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]
#> $data$games[[1]]$homeTeamLineup[[14]]$player
#> $data$games[[1]]$homeTeamLineup[[14]]$player$displayName
#> [1] "Elijah Pritchett"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$shortDisplayName
#> [1] "E. Pritchett"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$playerId
#> [1] "ncaaf.p.337780"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[14]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/337780/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$uniformNumber
#> [1] "57"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[14]]$player$positionIds[[1]]
#> [1] "OFFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$firstName
#> [1] "Elijah"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$lastName
#> [1] "Pritchett"
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[14]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]
#> $data$games[[1]]$homeTeamLineup[[15]]$player
#> $data$games[[1]]$homeTeamLineup[[15]]$player$displayName
#> [1] "Cameron Lenhardt"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$shortDisplayName
#> [1] "C. Lenhardt"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$playerId
#> [1] "ncaaf.p.403996"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[15]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/403996/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$uniformNumber
#> [1] "2"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[15]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$firstName
#> [1] "Cameron"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$lastName
#> [1] "Lenhardt"
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[15]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player
#> $data$games[[1]]$homeTeamLineup[[16]]$player$displayName
#> [1] "Riley Van Poppel"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$shortDisplayName
#> [1] "R. Van Poppel"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerId
#> [1] "ncaaf.p.404052"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[16]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/404052/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$uniformNumber
#> [1] "44"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[16]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$firstName
#> [1] "Riley"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$lastName
#> [1] "Van Poppel"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[16]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player
#> $data$games[[1]]$homeTeamLineup[[17]]$player$displayName
#> [1] "Nyziah Hunter"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$shortDisplayName
#> [1] "N. Hunter"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerId
#> [1] "ncaaf.p.404124"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[17]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/404124/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$uniformNumber
#> [1] "1"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[17]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$firstName
#> [1] "Nyziah"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$lastName
#> [1] "Hunter"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "34"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[17]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player
#> $data$games[[1]]$homeTeamLineup[[18]]$player$displayName
#> [1] "Andrew Marshall"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$shortDisplayName
#> [1] "A. Marshall"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerId
#> [1] "ncaaf.p.406379"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[18]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/406379/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$uniformNumber
#> [1] "7"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[18]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$firstName
#> [1] "Andrew"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$lastName
#> [1] "Marshall"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[18]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player
#> $data$games[[1]]$homeTeamLineup[[19]]$player$displayName
#> [1] "Kyle Cunanan"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$shortDisplayName
#> [1] "K. Cunanan"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerId
#> [1] "ncaaf.p.451229"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[19]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/451229/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$uniformNumber
#> [1] "91"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[19]]$player$positionIds[[1]]
#> [1] "KICKER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$firstName
#> [1] "Kyle"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$lastName
#> [1] "Cunanan"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[11]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[19]]$player$playerGameStats[[1]]$stats[[12]]$value
#> [1] "3"
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]
#> $data$games[[1]]$homeTeamLineup[[20]]$player
#> $data$games[[1]]$homeTeamLineup[[20]]$player$displayName
#> [1] "Williams Nwaneri"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$shortDisplayName
#> [1] "W. Nwaneri"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$playerId
#> [1] "ncaaf.p.457252"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[20]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457252/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$uniformNumber
#> [1] "96"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[20]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$firstName
#> [1] "Williams"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$lastName
#> [1] "Nwaneri"
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[20]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player
#> $data$games[[1]]$homeTeamLineup[[21]]$player$displayName
#> [1] "Jacory Barney Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$shortDisplayName
#> [1] "J. Barney Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerId
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[21]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457834/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$uniformNumber
#> [1] "2"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[21]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$firstName
#> [1] "Jacory"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$lastName
#> [1] "Barney Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "7"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "120"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "6"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[21]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player
#> $data$games[[1]]$homeTeamLineup[[22]]$player$displayName
#> [1] "Vincent Shavers Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$shortDisplayName
#> [1] "V. Shavers Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerId
#> [1] "ncaaf.p.457838"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[22]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457838/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$uniformNumber
#> [1] "10"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[22]]$player$positionIds[[1]]
#> [1] "LINEBACKER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$firstName
#> [1] "Vincent"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$lastName
#> [1] "Shavers Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "4"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[22]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player
#> $data$games[[1]]$homeTeamLineup[[23]]$player$displayName
#> [1] "Rex Guthrie"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$shortDisplayName
#> [1] "R. Guthrie"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerId
#> [1] "ncaaf.p.457853"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[23]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457853/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$uniformNumber
#> [1] "13"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[23]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$firstName
#> [1] "Rex"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$lastName
#> [1] "Guthrie"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "4"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[23]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player
#> $data$games[[1]]$homeTeamLineup[[24]]$player$displayName
#> [1] "Dylan Raiola"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$shortDisplayName
#> [1] "D. Raiola"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerId
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[24]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457863/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$teamId
#> [1] "ncaaf.t.60"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$uniformNumber
#> [1] "8"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[24]]$player$positionIds[[1]]
#> [1] "QUARTERBACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$firstName
#> [1] "Dylan"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$lastName
#> [1] "Raiola"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[1]]$value
#> [1] "308"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[2]]$value
#> [1] "3"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "-49"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[24]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player
#> $data$games[[1]]$homeTeamLineup[[25]]$player$displayName
#> [1] "Quinn Clark"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$shortDisplayName
#> [1] "Q. Clark"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerId
#> [1] "ncaaf.p.457875"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[25]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457875/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$uniformNumber
#> [1] "18"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[25]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$firstName
#> [1] "Quinn"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$lastName
#> [1] "Clark"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "14"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[25]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player
#> $data$games[[1]]$homeTeamLineup[[26]]$player$displayName
#> [1] "Donovan Jones"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$shortDisplayName
#> [1] "D. Jones"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerId
#> [1] "ncaaf.p.457880"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[26]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/457880/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$uniformNumber
#> [1] "8"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[26]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$firstName
#> [1] "Donovan"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$lastName
#> [1] "Jones"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "4"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "2"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[26]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player
#> $data$games[[1]]$homeTeamLineup[[27]]$player$displayName
#> [1] "Keona Davis"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$shortDisplayName
#> [1] "K. Davis"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerId
#> [1] "ncaaf.p.461399"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[27]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/461399/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$teamId
#> [1] "ncaaf.t.11"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$uniformNumber
#> [1] "97"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[27]]$player$positionIds[[1]]
#> [1] "DEFENSIVE_LINEMAN"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$firstName
#> [1] "Keona"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$lastName
#> [1] "Davis"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[8]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[9]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[10]]$value
#> [1] "0.0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[27]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player
#> $data$games[[1]]$homeTeamLineup[[28]]$player$displayName
#> [1] "Mekhi Nelson"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$shortDisplayName
#> [1] "M. Nelson"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerId
#> [1] "ncaaf.p.461405"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[28]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/461405/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$uniformNumber
#> [1] "13"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[28]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$firstName
#> [1] "Mekhi"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$lastName
#> [1] "Nelson"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "19"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "-4"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[28]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player
#> $data$games[[1]]$homeTeamLineup[[29]]$player$displayName
#> [1] "Cortez Mills Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$shortDisplayName
#> [1] "C. Mills Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerId
#> [1] "ncaaf.p.469559"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[29]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/469559/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$uniformNumber
#> [1] "19"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[29]]$player$positionIds[[1]]
#> [1] "WIDE_RECEIVER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$firstName
#> [1] "Cortez"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$lastName
#> [1] "Mills Jr."
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[3]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[4]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[5]]$value
#> [1] "10"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[6]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[7]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[29]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player
#> $data$games[[1]]$homeTeamLineup[[30]]$player$displayName
#> [1] "Isaiah Mozee"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$shortDisplayName
#> [1] "I. Mozee"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerId
#> [1] "ncaaf.p.469568"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[30]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/469568/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$uniformNumber
#> [1] "22"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[30]]$player$positionIds[[1]]
#> [1] "RUNNING_BACK"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$firstName
#> [1] "Isaiah"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$lastName
#> [1] "Mozee"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]$statId
#> [1] "PASSING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[1]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]$statId
#> [1] "PASSING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[2]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]$statId
#> [1] "RUSHING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[3]]$value
#> [1] "1"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]$statId
#> [1] "RUSHING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[4]]$value
#> [1] "0"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]$statId
#> [1] "RECEIVING_YARDS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[5]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]$statId
#> [1] "RECEPTIONS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[6]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]$statId
#> [1] "RECEIVING_TOUCHDOWNS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[7]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]$statId
#> [1] "SOLO_TACKLES"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[8]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]$statId
#> [1] "TACKLE_ASSISTS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[9]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]$statId
#> [1] "SACKS"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[10]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]$statId
#> [1] "FIELD_GOALS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[11]]$value
#> NULL
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]$statId
#> [1] "EXTRA_POINTS_MADE"
#> 
#> $data$games[[1]]$homeTeamLineup[[30]]$player$playerGameStats[[1]]$stats[[12]]$value
#> NULL
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]
#> $data$games[[1]]$homeTeamLineup[[31]]$player
#> $data$games[[1]]$homeTeamLineup[[31]]$player$displayName
#> [1] "Archie Wilson"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$shortDisplayName
#> [1] "A. Wilson"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$playerId
#> [1] "ncaaf.p.471801"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$alias
#> $data$games[[1]]$homeTeamLineup[[31]]$player$alias$url
#> [1] "https://sports.yahoo.com/ncaaf/players/471801/"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$uniformNumber
#> [1] "83"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$positionIds
#> $data$games[[1]]$homeTeamLineup[[31]]$player$positionIds[[1]]
#> [1] "PUNTER"
#> 
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$firstName
#> [1] "Archie"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$lastName
#> [1] "Wilson"
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$suggestedHeadshot
#> NULL
#> 
#> $data$games[[1]]$homeTeamLineup[[31]]$player$playerGameStats
#> list()
#> 
#> 
#> 
#> 
#> $data$games[[1]]$gameTicketPrice
#> NULL
#> 
#> $data$games[[1]]$gametimeTicketUrl
#> NULL
#> 
#> $data$games[[1]]$gameCoverage
#> $data$games[[1]]$gameCoverage[[1]]
#> $data$games[[1]]$gameCoverage[[1]]$hasStats
#> [1] TRUE
#> 
#> $data$games[[1]]$gameCoverage[[1]]$hasPlays
#> [1] TRUE
#> 
#> $data$games[[1]]$gameCoverage[[1]]$statsDelayMinutes
#> NULL
#> 
#> 
#> 
#> $data$games[[1]]$down
#> NULL
#> 
#> $data$games[[1]]$distance
#> NULL
#> 
#> $data$games[[1]]$fieldPosition
#> NULL
#> 
#> $data$games[[1]]$fieldPositionDisplayName
#> NULL
#> 
#> $data$games[[1]]$homeTimeoutsRemaining
#> [1] 3
#> 
#> $data$games[[1]]$awayTimeoutsRemaining
#> [1] 1
#> 
#> $data$games[[1]]$timeoutsGranted
#> [1] 3
#> 
#> $data$games[[1]]$teamPossessingBall
#> NULL
#> 
#> $data$games[[1]]$awayLineScore
#> $data$games[[1]]$awayLineScore[[1]]
#> $data$games[[1]]$awayLineScore[[1]]$score
#> [1] 10
#> 
#> $data$games[[1]]$awayLineScore[[1]]$period
#> $data$games[[1]]$awayLineScore[[1]]$period$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$awayLineScore[[1]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$awayLineScore[[1]]$period$period
#> [1] 1
#> 
#> $data$games[[1]]$awayLineScore[[1]]$period$displayName
#> [1] "1st Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$awayLineScore[[2]]
#> $data$games[[1]]$awayLineScore[[2]]$score
#> [1] 7
#> 
#> $data$games[[1]]$awayLineScore[[2]]$period
#> $data$games[[1]]$awayLineScore[[2]]$period$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$awayLineScore[[2]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$awayLineScore[[2]]$period$period
#> [1] 2
#> 
#> $data$games[[1]]$awayLineScore[[2]]$period$displayName
#> [1] "2nd Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$awayLineScore[[3]]
#> $data$games[[1]]$awayLineScore[[3]]$score
#> [1] 10
#> 
#> $data$games[[1]]$awayLineScore[[3]]$period
#> $data$games[[1]]$awayLineScore[[3]]$period$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$awayLineScore[[3]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$awayLineScore[[3]]$period$period
#> [1] 3
#> 
#> $data$games[[1]]$awayLineScore[[3]]$period$displayName
#> [1] "3rd Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$awayLineScore[[4]]
#> $data$games[[1]]$awayLineScore[[4]]$score
#> [1] 3
#> 
#> $data$games[[1]]$awayLineScore[[4]]$period
#> $data$games[[1]]$awayLineScore[[4]]$period$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$awayLineScore[[4]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$awayLineScore[[4]]$period$period
#> [1] 4
#> 
#> $data$games[[1]]$awayLineScore[[4]]$period$displayName
#> [1] "4th Quarter"
#> 
#> 
#> 
#> 
#> $data$games[[1]]$homeLineScore
#> $data$games[[1]]$homeLineScore[[1]]
#> $data$games[[1]]$homeLineScore[[1]]$score
#> [1] 0
#> 
#> $data$games[[1]]$homeLineScore[[1]]$period
#> $data$games[[1]]$homeLineScore[[1]]$period$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$homeLineScore[[1]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$homeLineScore[[1]]$period$period
#> [1] 1
#> 
#> $data$games[[1]]$homeLineScore[[1]]$period$displayName
#> [1] "1st Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$homeLineScore[[2]]
#> $data$games[[1]]$homeLineScore[[2]]$score
#> [1] 17
#> 
#> $data$games[[1]]$homeLineScore[[2]]$period
#> $data$games[[1]]$homeLineScore[[2]]$period$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$homeLineScore[[2]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$homeLineScore[[2]]$period$period
#> [1] 2
#> 
#> $data$games[[1]]$homeLineScore[[2]]$period$displayName
#> [1] "2nd Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$homeLineScore[[3]]
#> $data$games[[1]]$homeLineScore[[3]]$score
#> [1] 0
#> 
#> $data$games[[1]]$homeLineScore[[3]]$period
#> $data$games[[1]]$homeLineScore[[3]]$period$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$homeLineScore[[3]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$homeLineScore[[3]]$period$period
#> [1] 3
#> 
#> $data$games[[1]]$homeLineScore[[3]]$period$displayName
#> [1] "3rd Quarter"
#> 
#> 
#> 
#> $data$games[[1]]$homeLineScore[[4]]
#> $data$games[[1]]$homeLineScore[[4]]$score
#> [1] 10
#> 
#> $data$games[[1]]$homeLineScore[[4]]$period
#> $data$games[[1]]$homeLineScore[[4]]$period$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$homeLineScore[[4]]$period$isOvertime
#> [1] FALSE
#> 
#> $data$games[[1]]$homeLineScore[[4]]$period$period
#> [1] 4
#> 
#> $data$games[[1]]$homeLineScore[[4]]$period$displayName
#> [1] "4th Quarter"
#> 
#> 
#> 
#> 
#> $data$games[[1]]$firstPlay
#> $data$games[[1]]$firstPlay[[1]]
#> $data$games[[1]]$firstPlay[[1]]$playId
#> [1] 2
#> 
#> $data$games[[1]]$firstPlay[[1]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$firstPlay[[1]]$period
#> [1] 1
#> 
#> $data$games[[1]]$firstPlay[[1]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$firstPlay[[1]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$firstPlay[[1]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$firstPlay[[1]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$firstPlay[[1]]$gamePeriod
#> $data$games[[1]]$firstPlay[[1]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$firstPlay[[1]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$firstPlay[[1]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$firstPlay[[1]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$firstPlay[[1]]$playerIds
#> list()
#> 
#> $data$games[[1]]$firstPlay[[1]]$playInfo
#> $data$games[[1]]$firstPlay[[1]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$firstPlay[[1]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$firstPlay[[1]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$firstPlay[[1]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$firstPlay[[1]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$firstPlay[[1]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$firstPlay[[1]]$down
#> [1] 1
#> 
#> $data$games[[1]]$firstPlay[[1]]$yardLine
#> [1] "MICH 35"
#> 
#> $data$games[[1]]$firstPlay[[1]]$yardsToEndzone
#> [1] 65
#> 
#> $data$games[[1]]$firstPlay[[1]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$firstPlay[[1]]$subPlays
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$lastPlay
#> $data$games[[1]]$lastPlay[[1]]
#> $data$games[[1]]$lastPlay[[1]]$playId
#> [1] 184
#> 
#> $data$games[[1]]$lastPlay[[1]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$lastPlay[[1]]$period
#> [1] 4
#> 
#> $data$games[[1]]$lastPlay[[1]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$lastPlay[[1]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$lastPlay[[1]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$lastPlay[[1]]$text
#> [1] "End of Game"
#> 
#> $data$games[[1]]$lastPlay[[1]]$gamePeriod
#> $data$games[[1]]$lastPlay[[1]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$lastPlay[[1]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$lastPlay[[1]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$lastPlay[[1]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$lastPlay[[1]]$playerIds
#> list()
#> 
#> $data$games[[1]]$lastPlay[[1]]$playInfo
#> $data$games[[1]]$lastPlay[[1]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$lastPlay[[1]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$lastPlay[[1]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$lastPlay[[1]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$lastPlay[[1]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$lastPlay[[1]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$lastPlay[[1]]$down
#> [1] 3
#> 
#> $data$games[[1]]$lastPlay[[1]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$lastPlay[[1]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$lastPlay[[1]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$lastPlay[[1]]$subPlays
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$recapVideos
#> list()
#> 
#> $data$games[[1]]$playByPlay
#> $data$games[[1]]$playByPlay[[1]]
#> $data$games[[1]]$playByPlay[[1]]$playId
#> [1] 184
#> 
#> $data$games[[1]]$playByPlay[[1]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[1]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[1]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[1]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[1]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[1]]$text
#> [1] "End of Game"
#> 
#> $data$games[[1]]$playByPlay[[1]]$gamePeriod
#> $data$games[[1]]$playByPlay[[1]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[1]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[1]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[1]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[1]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[1]]$playInfo
#> $data$games[[1]]$playByPlay[[1]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[1]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$playByPlay[[1]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[1]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[1]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[1]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[1]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[1]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[1]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[1]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[1]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[2]]
#> $data$games[[1]]$playByPlay[[2]]$playId
#> [1] 183
#> 
#> $data$games[[1]]$playByPlay[[2]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[2]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[2]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[2]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[2]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[2]]$text
#> [1] "End of Regulation"
#> 
#> $data$games[[1]]$playByPlay[[2]]$gamePeriod
#> $data$games[[1]]$playByPlay[[2]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[2]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[2]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[2]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[2]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[2]]$playInfo
#> $data$games[[1]]$playByPlay[[2]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[2]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$playByPlay[[2]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[2]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[2]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[2]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[2]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[2]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[2]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[2]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[2]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[3]]
#> $data$games[[1]]$playByPlay[[3]]$playId
#> [1] 182
#> 
#> $data$games[[1]]$playByPlay[[3]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[3]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[3]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[3]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[3]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[3]]$text
#> [1] "[ncaaf.p.469436] rushed for 2 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[3]]$gamePeriod
#> $data$games[[1]]$playByPlay[[3]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[3]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[3]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[3]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[3]]$playerIds
#> $data$games[[1]]$playByPlay[[3]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> 
#> $data$games[[1]]$playByPlay[[3]]$playInfo
#> $data$games[[1]]$playByPlay[[3]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[3]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[3]]$clock
#> [1] "0:46"
#> 
#> $data$games[[1]]$playByPlay[[3]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[3]]$distance
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[3]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[3]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[3]]$yardLine
#> [1] "NEB 36"
#> 
#> $data$games[[1]]$playByPlay[[3]]$yardsToEndzone
#> [1] 36
#> 
#> $data$games[[1]]$playByPlay[[3]]$yards
#> [1] -2
#> 
#> $data$games[[1]]$playByPlay[[3]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[4]]
#> $data$games[[1]]$playByPlay[[4]]$playId
#> [1] 181
#> 
#> $data$games[[1]]$playByPlay[[4]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[4]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[4]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[4]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[4]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[4]]$text
#> [1] "[ncaaf.p.469436] rushed for 2 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[4]]$gamePeriod
#> $data$games[[1]]$playByPlay[[4]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[4]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[4]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[4]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[4]]$playerIds
#> $data$games[[1]]$playByPlay[[4]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> 
#> $data$games[[1]]$playByPlay[[4]]$playInfo
#> $data$games[[1]]$playByPlay[[4]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[4]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[4]]$clock
#> [1] "1:24"
#> 
#> $data$games[[1]]$playByPlay[[4]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[4]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[4]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[4]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[4]]$yardLine
#> [1] "NEB 34"
#> 
#> $data$games[[1]]$playByPlay[[4]]$yardsToEndzone
#> [1] 34
#> 
#> $data$games[[1]]$playByPlay[[4]]$yards
#> [1] -2
#> 
#> $data$games[[1]]$playByPlay[[4]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[5]]
#> $data$games[[1]]$playByPlay[[5]]$playId
#> [1] 180
#> 
#> $data$games[[1]]$playByPlay[[5]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[5]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[5]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[5]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[5]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[5]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[5]]$gamePeriod
#> $data$games[[1]]$playByPlay[[5]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[5]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[5]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[5]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[5]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[5]]$playInfo
#> $data$games[[1]]$playByPlay[[5]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[5]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[5]]$clock
#> [1] "1:24"
#> 
#> $data$games[[1]]$playByPlay[[5]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[5]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[5]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[5]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[5]]$yardLine
#> [1] "NEB 34"
#> 
#> $data$games[[1]]$playByPlay[[5]]$yardsToEndzone
#> [1] 34
#> 
#> $data$games[[1]]$playByPlay[[5]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[5]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[6]]
#> $data$games[[1]]$playByPlay[[6]]$playId
#> [1] 179
#> 
#> $data$games[[1]]$playByPlay[[6]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[6]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[6]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[6]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[6]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[6]]$text
#> [1] "[ncaaf.p.457591] rushed for 8 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[6]]$gamePeriod
#> $data$games[[1]]$playByPlay[[6]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[6]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[6]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[6]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[6]]$playerIds
#> $data$games[[1]]$playByPlay[[6]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$playByPlay[[6]]$playerIds[[2]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[6]]$playInfo
#> $data$games[[1]]$playByPlay[[6]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[6]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[6]]$clock
#> [1] "1:29"
#> 
#> $data$games[[1]]$playByPlay[[6]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[6]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[6]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[6]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[6]]$yardLine
#> [1] "NEB 42"
#> 
#> $data$games[[1]]$playByPlay[[6]]$yardsToEndzone
#> [1] 42
#> 
#> $data$games[[1]]$playByPlay[[6]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[6]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[7]]
#> $data$games[[1]]$playByPlay[[7]]$playId
#> [1] 178
#> 
#> $data$games[[1]]$playByPlay[[7]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[7]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[7]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[7]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[7]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[7]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[7]]$gamePeriod
#> $data$games[[1]]$playByPlay[[7]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[7]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[7]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[7]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[7]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[7]]$playInfo
#> $data$games[[1]]$playByPlay[[7]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[7]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[7]]$clock
#> [1] "1:29"
#> 
#> $data$games[[1]]$playByPlay[[7]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[7]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[7]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[7]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[7]]$yardLine
#> [1] "NEB 42"
#> 
#> $data$games[[1]]$playByPlay[[7]]$yardsToEndzone
#> [1] 42
#> 
#> $data$games[[1]]$playByPlay[[7]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[7]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[8]]
#> $data$games[[1]]$playByPlay[[8]]$playId
#> [1] 177
#> 
#> $data$games[[1]]$playByPlay[[8]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[8]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[8]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[8]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[8]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[8]]$text
#> [1] "[ncaaf.p.457591] rushed up the middle for 3 yard gain, tackled by [ncaaf.p.404052]"
#> 
#> $data$games[[1]]$playByPlay[[8]]$gamePeriod
#> $data$games[[1]]$playByPlay[[8]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[8]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[8]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[8]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[8]]$playerIds
#> $data$games[[1]]$playByPlay[[8]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$playByPlay[[8]]$playerIds[[2]]
#> [1] "ncaaf.p.404052"
#> 
#> 
#> $data$games[[1]]$playByPlay[[8]]$playInfo
#> $data$games[[1]]$playByPlay[[8]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[8]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[8]]$clock
#> [1] "1:33"
#> 
#> $data$games[[1]]$playByPlay[[8]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[8]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[8]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[8]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[8]]$yardLine
#> [1] "NEB 45"
#> 
#> $data$games[[1]]$playByPlay[[8]]$yardsToEndzone
#> [1] 45
#> 
#> $data$games[[1]]$playByPlay[[8]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[8]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[9]]
#> $data$games[[1]]$playByPlay[[9]]$playId
#> [1] 176
#> 
#> $data$games[[1]]$playByPlay[[9]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[9]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[9]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[9]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[9]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[9]]$text
#> [1] "Nebraska kicked off for 11 yards, [ncaaf.p.404008] returned kickoff for 1 yard"
#> 
#> $data$games[[1]]$playByPlay[[9]]$gamePeriod
#> $data$games[[1]]$playByPlay[[9]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[9]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[9]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[9]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[9]]$playerIds
#> $data$games[[1]]$playByPlay[[9]]$playerIds[[1]]
#> [1] "ncaaf.p.404008"
#> 
#> 
#> $data$games[[1]]$playByPlay[[9]]$playInfo
#> $data$games[[1]]$playByPlay[[9]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[9]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[9]]$clock
#> [1] "1:34"
#> 
#> $data$games[[1]]$playByPlay[[9]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[9]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[9]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[9]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[9]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[9]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[9]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[9]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[10]]
#> $data$games[[1]]$playByPlay[[10]]$playId
#> [1] 175
#> 
#> $data$games[[1]]$playByPlay[[10]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[10]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[10]]$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[10]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[10]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[10]]$text
#> [1] "[ncaaf.p.451229] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[10]]$gamePeriod
#> $data$games[[1]]$playByPlay[[10]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[10]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[10]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[10]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[10]]$playerIds
#> $data$games[[1]]$playByPlay[[10]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[10]]$playInfo
#> $data$games[[1]]$playByPlay[[10]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[10]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[10]]$clock
#> [1] "1:34"
#> 
#> $data$games[[1]]$playByPlay[[10]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[10]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[10]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[10]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[10]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[10]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[10]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[10]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[11]]
#> $data$games[[1]]$playByPlay[[11]]$playId
#> [1] 174
#> 
#> $data$games[[1]]$playByPlay[[11]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[11]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[11]]$homeScore
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[11]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[11]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[11]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.322801] for 3 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[11]]$gamePeriod
#> $data$games[[1]]$playByPlay[[11]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[11]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[11]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[11]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[11]]$playerIds
#> $data$games[[1]]$playByPlay[[11]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[11]]$playerIds[[2]]
#> [1] "ncaaf.p.322801"
#> 
#> 
#> $data$games[[1]]$playByPlay[[11]]$playInfo
#> $data$games[[1]]$playByPlay[[11]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[11]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[11]]$clock
#> [1] "1:38"
#> 
#> $data$games[[1]]$playByPlay[[11]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[11]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo$homeScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[11]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.322801] for 3 yard touchdown ([ncaaf.p.451229] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[11]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[11]]$yardLine
#> [1] "MICH 3"
#> 
#> $data$games[[1]]$playByPlay[[11]]$yardsToEndzone
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[11]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[11]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[12]]
#> $data$games[[1]]$playByPlay[[12]]$playId
#> [1] 173
#> 
#> $data$games[[1]]$playByPlay[[12]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[12]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[12]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[12]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[12]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[12]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the right for 21 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[12]]$gamePeriod
#> $data$games[[1]]$playByPlay[[12]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[12]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[12]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[12]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[12]]$playerIds
#> $data$games[[1]]$playByPlay[[12]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[12]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$playByPlay[[12]]$playerIds[[3]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[12]]$playInfo
#> $data$games[[1]]$playByPlay[[12]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[12]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[12]]$clock
#> [1] "1:44"
#> 
#> $data$games[[1]]$playByPlay[[12]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[12]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[12]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[12]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[12]]$yardLine
#> [1] "MICH 24"
#> 
#> $data$games[[1]]$playByPlay[[12]]$yardsToEndzone
#> [1] 24
#> 
#> $data$games[[1]]$playByPlay[[12]]$yards
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[12]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[13]]
#> $data$games[[1]]$playByPlay[[13]]$playId
#> [1] 172
#> 
#> $data$games[[1]]$playByPlay[[13]]$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[13]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[13]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[13]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[13]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[13]]$text
#> [1] "Michigan committed 15 yard penalty (Pass Interference)"
#> 
#> $data$games[[1]]$playByPlay[[13]]$gamePeriod
#> $data$games[[1]]$playByPlay[[13]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[13]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[13]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[13]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[13]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[13]]$playInfo
#> $data$games[[1]]$playByPlay[[13]]$playInfo$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[13]]$playInfo$displayName
#> [1] "Penalty"
#> 
#> 
#> $data$games[[1]]$playByPlay[[13]]$clock
#> [1] "1:50"
#> 
#> $data$games[[1]]$playByPlay[[13]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[13]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[13]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[13]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[13]]$yardLine
#> [1] "MICH 39"
#> 
#> $data$games[[1]]$playByPlay[[13]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[13]]$yards
#> [1] 15
#> 
#> $data$games[[1]]$playByPlay[[13]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[14]]
#> $data$games[[1]]$playByPlay[[14]]$playId
#> [1] 171
#> 
#> $data$games[[1]]$playByPlay[[14]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[14]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[14]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[14]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[14]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[14]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.322801] to the right for 6 yard gain, tackled by [ncaaf.p.405415]"
#> 
#> $data$games[[1]]$playByPlay[[14]]$gamePeriod
#> $data$games[[1]]$playByPlay[[14]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[14]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[14]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[14]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[14]]$playerIds
#> $data$games[[1]]$playByPlay[[14]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[14]]$playerIds[[2]]
#> [1] "ncaaf.p.322801"
#> 
#> $data$games[[1]]$playByPlay[[14]]$playerIds[[3]]
#> [1] "ncaaf.p.405415"
#> 
#> 
#> $data$games[[1]]$playByPlay[[14]]$playInfo
#> $data$games[[1]]$playByPlay[[14]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[14]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[14]]$clock
#> [1] "2:00"
#> 
#> $data$games[[1]]$playByPlay[[14]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[14]]$distance
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[14]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[14]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[14]]$yardLine
#> [1] "MICH 45"
#> 
#> $data$games[[1]]$playByPlay[[14]]$yardsToEndzone
#> [1] 45
#> 
#> $data$games[[1]]$playByPlay[[14]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[14]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[15]]
#> $data$games[[1]]$playByPlay[[15]]$playId
#> [1] 170
#> 
#> $data$games[[1]]$playByPlay[[15]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[15]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[15]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[15]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[15]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[15]]$text
#> [1] "Two-minute warning"
#> 
#> $data$games[[1]]$playByPlay[[15]]$gamePeriod
#> $data$games[[1]]$playByPlay[[15]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[15]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[15]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[15]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[15]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[15]]$playInfo
#> $data$games[[1]]$playByPlay[[15]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[15]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[15]]$clock
#> [1] "2:00"
#> 
#> $data$games[[1]]$playByPlay[[15]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[15]]$distance
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[15]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[15]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[15]]$yardLine
#> [1] "MICH 45"
#> 
#> $data$games[[1]]$playByPlay[[15]]$yardsToEndzone
#> [1] 45
#> 
#> $data$games[[1]]$playByPlay[[15]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[15]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[16]]
#> $data$games[[1]]$playByPlay[[16]]$playId
#> [1] 169
#> 
#> $data$games[[1]]$playByPlay[[16]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[16]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[16]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[16]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[16]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[16]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.404124] down the middle for 21 yard gain, tackled by [ncaaf.p.474363]"
#> 
#> $data$games[[1]]$playByPlay[[16]]$gamePeriod
#> $data$games[[1]]$playByPlay[[16]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[16]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[16]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[16]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[16]]$playerIds
#> $data$games[[1]]$playByPlay[[16]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[16]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> $data$games[[1]]$playByPlay[[16]]$playerIds[[3]]
#> [1] "ncaaf.p.474363"
#> 
#> 
#> $data$games[[1]]$playByPlay[[16]]$playInfo
#> $data$games[[1]]$playByPlay[[16]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[16]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[16]]$clock
#> [1] "2:11"
#> 
#> $data$games[[1]]$playByPlay[[16]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[16]]$distance
#> [1] 22
#> 
#> $data$games[[1]]$playByPlay[[16]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[16]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[16]]$yardLine
#> [1] "NEB 34"
#> 
#> $data$games[[1]]$playByPlay[[16]]$yardsToEndzone
#> [1] 66
#> 
#> $data$games[[1]]$playByPlay[[16]]$yards
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[16]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[17]]
#> $data$games[[1]]$playByPlay[[17]]$playId
#> [1] 168
#> 
#> $data$games[[1]]$playByPlay[[17]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[17]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[17]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[17]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[17]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[17]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.322827] down the middle for 12 yard loss, tackled by [ncaaf.p.457606]"
#> 
#> $data$games[[1]]$playByPlay[[17]]$gamePeriod
#> $data$games[[1]]$playByPlay[[17]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[17]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[17]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[17]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[17]]$playerIds
#> $data$games[[1]]$playByPlay[[17]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[17]]$playerIds[[2]]
#> [1] "ncaaf.p.322827"
#> 
#> $data$games[[1]]$playByPlay[[17]]$playerIds[[3]]
#> [1] "ncaaf.p.457606"
#> 
#> 
#> $data$games[[1]]$playByPlay[[17]]$playInfo
#> $data$games[[1]]$playByPlay[[17]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[17]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[17]]$clock
#> [1] "2:31"
#> 
#> $data$games[[1]]$playByPlay[[17]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[17]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[17]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[17]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[17]]$yardLine
#> [1] "NEB 46"
#> 
#> $data$games[[1]]$playByPlay[[17]]$yardsToEndzone
#> [1] 54
#> 
#> $data$games[[1]]$playByPlay[[17]]$yards
#> [1] -12
#> 
#> $data$games[[1]]$playByPlay[[17]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[18]]
#> $data$games[[1]]$playByPlay[[18]]$playId
#> [1] 167
#> 
#> $data$games[[1]]$playByPlay[[18]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[18]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[18]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[18]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[18]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[18]]$text
#> [1] "[ncaaf.p.457863] incomplete pass down the middle intended for [ncaaf.p.404124]"
#> 
#> $data$games[[1]]$playByPlay[[18]]$gamePeriod
#> $data$games[[1]]$playByPlay[[18]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[18]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[18]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[18]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[18]]$playerIds
#> $data$games[[1]]$playByPlay[[18]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[18]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> 
#> $data$games[[1]]$playByPlay[[18]]$playInfo
#> $data$games[[1]]$playByPlay[[18]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[18]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[18]]$clock
#> [1] "2:35"
#> 
#> $data$games[[1]]$playByPlay[[18]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[18]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[18]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[18]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[18]]$yardLine
#> [1] "NEB 46"
#> 
#> $data$games[[1]]$playByPlay[[18]]$yardsToEndzone
#> [1] 54
#> 
#> $data$games[[1]]$playByPlay[[18]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[18]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[19]]
#> $data$games[[1]]$playByPlay[[19]]$playId
#> [1] 166
#> 
#> $data$games[[1]]$playByPlay[[19]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[19]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[19]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[19]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[19]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[19]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.469559] to the right for 10 yard gain, tackled by [ncaaf.p.474366]"
#> 
#> $data$games[[1]]$playByPlay[[19]]$gamePeriod
#> $data$games[[1]]$playByPlay[[19]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[19]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[19]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[19]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[19]]$playerIds
#> $data$games[[1]]$playByPlay[[19]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[19]]$playerIds[[2]]
#> [1] "ncaaf.p.469559"
#> 
#> $data$games[[1]]$playByPlay[[19]]$playerIds[[3]]
#> [1] "ncaaf.p.474366"
#> 
#> 
#> $data$games[[1]]$playByPlay[[19]]$playInfo
#> $data$games[[1]]$playByPlay[[19]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[19]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[19]]$clock
#> [1] "2:59"
#> 
#> $data$games[[1]]$playByPlay[[19]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[19]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[19]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[19]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[19]]$yardLine
#> [1] "NEB 36"
#> 
#> $data$games[[1]]$playByPlay[[19]]$yardsToEndzone
#> [1] 64
#> 
#> $data$games[[1]]$playByPlay[[19]]$yards
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[19]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[20]]
#> $data$games[[1]]$playByPlay[[20]]$playId
#> [1] 165
#> 
#> $data$games[[1]]$playByPlay[[20]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[20]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[20]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[20]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[20]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[20]]$text
#> [1] "[ncaaf.p.457863] incomplete pass down the middle intended for [ncaaf.p.333286]"
#> 
#> $data$games[[1]]$playByPlay[[20]]$gamePeriod
#> $data$games[[1]]$playByPlay[[20]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[20]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[20]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[20]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[20]]$playerIds
#> $data$games[[1]]$playByPlay[[20]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[20]]$playerIds[[2]]
#> [1] "ncaaf.p.333286"
#> 
#> 
#> $data$games[[1]]$playByPlay[[20]]$playInfo
#> $data$games[[1]]$playByPlay[[20]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[20]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[20]]$clock
#> [1] "3:07"
#> 
#> $data$games[[1]]$playByPlay[[20]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[20]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[20]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[20]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[20]]$yardLine
#> [1] "NEB 36"
#> 
#> $data$games[[1]]$playByPlay[[20]]$yardsToEndzone
#> [1] 64
#> 
#> $data$games[[1]]$playByPlay[[20]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[20]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[21]]
#> $data$games[[1]]$playByPlay[[21]]$playId
#> [1] 164
#> 
#> $data$games[[1]]$playByPlay[[21]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[21]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[21]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[21]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[21]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[21]]$text
#> [1] "Michigan timeout"
#> 
#> $data$games[[1]]$playByPlay[[21]]$gamePeriod
#> $data$games[[1]]$playByPlay[[21]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[21]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[21]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[21]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[21]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[21]]$playInfo
#> $data$games[[1]]$playByPlay[[21]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[21]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[21]]$clock
#> [1] "3:07"
#> 
#> $data$games[[1]]$playByPlay[[21]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[21]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[21]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[21]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[21]]$yardLine
#> [1] "NEB 36"
#> 
#> $data$games[[1]]$playByPlay[[21]]$yardsToEndzone
#> [1] 64
#> 
#> $data$games[[1]]$playByPlay[[21]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[21]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[22]]
#> $data$games[[1]]$playByPlay[[22]]$playId
#> [1] 163
#> 
#> $data$games[[1]]$playByPlay[[22]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[22]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[22]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[22]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[22]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[22]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333433] to the right for 5 yard gain"
#> 
#> $data$games[[1]]$playByPlay[[22]]$gamePeriod
#> $data$games[[1]]$playByPlay[[22]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[22]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[22]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[22]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[22]]$playerIds
#> $data$games[[1]]$playByPlay[[22]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[22]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> 
#> $data$games[[1]]$playByPlay[[22]]$playInfo
#> $data$games[[1]]$playByPlay[[22]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[22]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[22]]$clock
#> [1] "3:34"
#> 
#> $data$games[[1]]$playByPlay[[22]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[22]]$distance
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[22]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[22]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[22]]$yardLine
#> [1] "NEB 31"
#> 
#> $data$games[[1]]$playByPlay[[22]]$yardsToEndzone
#> [1] 69
#> 
#> $data$games[[1]]$playByPlay[[22]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[22]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[23]]
#> $data$games[[1]]$playByPlay[[23]]$playId
#> [1] 162
#> 
#> $data$games[[1]]$playByPlay[[23]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[23]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[23]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[23]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[23]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[23]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333433] to the right for 6 yard gain, tackled by [ncaaf.p.340505]"
#> 
#> $data$games[[1]]$playByPlay[[23]]$gamePeriod
#> $data$games[[1]]$playByPlay[[23]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[23]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[23]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[23]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[23]]$playerIds
#> $data$games[[1]]$playByPlay[[23]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[23]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[23]]$playerIds[[3]]
#> [1] "ncaaf.p.340505"
#> 
#> 
#> $data$games[[1]]$playByPlay[[23]]$playInfo
#> $data$games[[1]]$playByPlay[[23]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[23]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[23]]$clock
#> [1] "3:54"
#> 
#> $data$games[[1]]$playByPlay[[23]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[23]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[23]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[23]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[23]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[23]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[23]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[23]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[24]]
#> $data$games[[1]]$playByPlay[[24]]$playId
#> [1] 161
#> 
#> $data$games[[1]]$playByPlay[[24]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[24]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[24]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[24]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[24]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[24]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[24]]$gamePeriod
#> $data$games[[1]]$playByPlay[[24]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[24]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[24]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[24]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[24]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[24]]$playInfo
#> $data$games[[1]]$playByPlay[[24]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[24]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[24]]$clock
#> [1] "3:54"
#> 
#> $data$games[[1]]$playByPlay[[24]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[24]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[24]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[24]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[24]]$yardLine
#> [1] "NEB 3"
#> 
#> $data$games[[1]]$playByPlay[[24]]$yardsToEndzone
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[24]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[24]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[25]]
#> $data$games[[1]]$playByPlay[[25]]$playId
#> [1] 160
#> 
#> $data$games[[1]]$playByPlay[[25]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[25]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[25]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[25]]$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[25]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[25]]$text
#> [1] "[ncaaf.p.333922] kicked a 21-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[25]]$gamePeriod
#> $data$games[[1]]$playByPlay[[25]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[25]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[25]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[25]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[25]]$playerIds
#> $data$games[[1]]$playByPlay[[25]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[25]]$playInfo
#> $data$games[[1]]$playByPlay[[25]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[25]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[25]]$clock
#> [1] "3:57"
#> 
#> $data$games[[1]]$playByPlay[[25]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[25]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo$awayScore
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo$scoreTypeId
#> [1] "FIELD_GOAL"
#> 
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[25]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.333922] kicked a 21-yard field goal"
#> 
#> 
#> $data$games[[1]]$playByPlay[[25]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[25]]$yardLine
#> [1] "NEB 3"
#> 
#> $data$games[[1]]$playByPlay[[25]]$yardsToEndzone
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[25]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[25]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[26]]
#> $data$games[[1]]$playByPlay[[26]]$playId
#> [1] 159
#> 
#> $data$games[[1]]$playByPlay[[26]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[26]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[26]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[26]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[26]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[26]]$text
#> [1] "[ncaaf.p.469436] rushed for 1 yard loss, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[26]]$gamePeriod
#> $data$games[[1]]$playByPlay[[26]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[26]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[26]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[26]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[26]]$playerIds
#> $data$games[[1]]$playByPlay[[26]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[26]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[26]]$playInfo
#> $data$games[[1]]$playByPlay[[26]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[26]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[26]]$clock
#> [1] "4:40"
#> 
#> $data$games[[1]]$playByPlay[[26]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[26]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[26]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[26]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[26]]$yardLine
#> [1] "NEB 2"
#> 
#> $data$games[[1]]$playByPlay[[26]]$yardsToEndzone
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[26]]$yards
#> [1] -1
#> 
#> $data$games[[1]]$playByPlay[[26]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[27]]
#> $data$games[[1]]$playByPlay[[27]]$playId
#> [1] 158
#> 
#> $data$games[[1]]$playByPlay[[27]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[27]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[27]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[27]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[27]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[27]]$text
#> [1] "[ncaaf.p.469436] rushed to the right for 6 yard gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[27]]$gamePeriod
#> $data$games[[1]]$playByPlay[[27]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[27]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[27]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[27]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[27]]$playerIds
#> $data$games[[1]]$playByPlay[[27]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[27]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[27]]$playInfo
#> $data$games[[1]]$playByPlay[[27]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[27]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[27]]$clock
#> [1] "5:22"
#> 
#> $data$games[[1]]$playByPlay[[27]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[27]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[27]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[27]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[27]]$yardLine
#> [1] "NEB 8"
#> 
#> $data$games[[1]]$playByPlay[[27]]$yardsToEndzone
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[27]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[27]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[28]]
#> $data$games[[1]]$playByPlay[[28]]$playId
#> [1] 157
#> 
#> $data$games[[1]]$playByPlay[[28]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[28]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[28]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[28]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[28]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[28]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 1 yard gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[28]]$gamePeriod
#> $data$games[[1]]$playByPlay[[28]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[28]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[28]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[28]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[28]]$playerIds
#> $data$games[[1]]$playByPlay[[28]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[28]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[28]]$playInfo
#> $data$games[[1]]$playByPlay[[28]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[28]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[28]]$clock
#> [1] "6:02"
#> 
#> $data$games[[1]]$playByPlay[[28]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[28]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[28]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[28]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[28]]$yardLine
#> [1] "NEB 9"
#> 
#> $data$games[[1]]$playByPlay[[28]]$yardsToEndzone
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[28]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[28]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[29]]
#> $data$games[[1]]$playByPlay[[29]]$playId
#> [1] 156
#> 
#> $data$games[[1]]$playByPlay[[29]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[29]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[29]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[29]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[29]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[29]]$text
#> [1] "[ncaaf.p.469436] rushed to the left for 12 yard gain, tackled by [ncaaf.p.457853]"
#> 
#> $data$games[[1]]$playByPlay[[29]]$gamePeriod
#> $data$games[[1]]$playByPlay[[29]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[29]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[29]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[29]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[29]]$playerIds
#> $data$games[[1]]$playByPlay[[29]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[29]]$playerIds[[2]]
#> [1] "ncaaf.p.457853"
#> 
#> 
#> $data$games[[1]]$playByPlay[[29]]$playInfo
#> $data$games[[1]]$playByPlay[[29]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[29]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[29]]$clock
#> [1] "6:42"
#> 
#> $data$games[[1]]$playByPlay[[29]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[29]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[29]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[29]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[29]]$yardLine
#> [1] "NEB 21"
#> 
#> $data$games[[1]]$playByPlay[[29]]$yardsToEndzone
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[29]]$yards
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[29]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[30]]
#> $data$games[[1]]$playByPlay[[30]]$playId
#> [1] 155
#> 
#> $data$games[[1]]$playByPlay[[30]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[30]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[30]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[30]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[30]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[30]]$text
#> [1] "[ncaaf.p.469436] rushed to the left for 1 yard loss, tackled by [ncaaf.p.461399]"
#> 
#> $data$games[[1]]$playByPlay[[30]]$gamePeriod
#> $data$games[[1]]$playByPlay[[30]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[30]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[30]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[30]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[30]]$playerIds
#> $data$games[[1]]$playByPlay[[30]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[30]]$playerIds[[2]]
#> [1] "ncaaf.p.461399"
#> 
#> 
#> $data$games[[1]]$playByPlay[[30]]$playInfo
#> $data$games[[1]]$playByPlay[[30]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[30]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[30]]$clock
#> [1] "7:22"
#> 
#> $data$games[[1]]$playByPlay[[30]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[30]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[30]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[30]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[30]]$yardLine
#> [1] "NEB 20"
#> 
#> $data$games[[1]]$playByPlay[[30]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[30]]$yards
#> [1] -1
#> 
#> $data$games[[1]]$playByPlay[[30]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[31]]
#> $data$games[[1]]$playByPlay[[31]]$playId
#> [1] 154
#> 
#> $data$games[[1]]$playByPlay[[31]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[31]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[31]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[31]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[31]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[31]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[31]]$gamePeriod
#> $data$games[[1]]$playByPlay[[31]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[31]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[31]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[31]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[31]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[31]]$playInfo
#> $data$games[[1]]$playByPlay[[31]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[31]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[31]]$clock
#> [1] "7:22"
#> 
#> $data$games[[1]]$playByPlay[[31]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[31]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[31]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[31]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[31]]$yardLine
#> [1] "NEB 20"
#> 
#> $data$games[[1]]$playByPlay[[31]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[31]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[31]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[32]]
#> $data$games[[1]]$playByPlay[[32]]$playId
#> [1] 153
#> 
#> $data$games[[1]]$playByPlay[[32]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[32]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[32]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[32]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[32]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[32]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 19 yard gain, tackled by [ncaaf.p.406379]"
#> 
#> $data$games[[1]]$playByPlay[[32]]$gamePeriod
#> $data$games[[1]]$playByPlay[[32]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[32]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[32]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[32]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[32]]$playerIds
#> $data$games[[1]]$playByPlay[[32]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[32]]$playerIds[[2]]
#> [1] "ncaaf.p.406379"
#> 
#> 
#> $data$games[[1]]$playByPlay[[32]]$playInfo
#> $data$games[[1]]$playByPlay[[32]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[32]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[32]]$clock
#> [1] "7:59"
#> 
#> $data$games[[1]]$playByPlay[[32]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[32]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[32]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[32]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[32]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[32]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[32]]$yards
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[32]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[33]]
#> $data$games[[1]]$playByPlay[[33]]$playId
#> [1] 152
#> 
#> $data$games[[1]]$playByPlay[[33]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[33]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[33]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[33]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[33]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[33]]$text
#> [1] "[ncaaf.p.457591] rushed to the right for no gain, tackled by [ncaaf.p.315007]"
#> 
#> $data$games[[1]]$playByPlay[[33]]$gamePeriod
#> $data$games[[1]]$playByPlay[[33]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[33]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[33]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[33]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[33]]$playerIds
#> $data$games[[1]]$playByPlay[[33]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$playByPlay[[33]]$playerIds[[2]]
#> [1] "ncaaf.p.315007"
#> 
#> 
#> $data$games[[1]]$playByPlay[[33]]$playInfo
#> $data$games[[1]]$playByPlay[[33]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[33]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[33]]$clock
#> [1] "8:41"
#> 
#> $data$games[[1]]$playByPlay[[33]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[33]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[33]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[33]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[33]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[33]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[33]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[33]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[34]]
#> $data$games[[1]]$playByPlay[[34]]$playId
#> [1] 151
#> 
#> $data$games[[1]]$playByPlay[[34]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[34]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[34]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[34]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[34]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[34]]$text
#> [1] "[ncaaf.p.469436] incomplete pass intended for [ncaaf.p.328039]"
#> 
#> $data$games[[1]]$playByPlay[[34]]$gamePeriod
#> $data$games[[1]]$playByPlay[[34]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[34]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[34]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[34]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[34]]$playerIds
#> $data$games[[1]]$playByPlay[[34]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[34]]$playerIds[[2]]
#> [1] "ncaaf.p.328039"
#> 
#> 
#> $data$games[[1]]$playByPlay[[34]]$playInfo
#> $data$games[[1]]$playByPlay[[34]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[34]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[34]]$clock
#> [1] "8:44"
#> 
#> $data$games[[1]]$playByPlay[[34]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[34]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[34]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[34]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[34]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[34]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[34]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[34]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[35]]
#> $data$games[[1]]$playByPlay[[35]]$playId
#> [1] 150
#> 
#> $data$games[[1]]$playByPlay[[35]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[35]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[35]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[35]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[35]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[35]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.404392] to the right for 16 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[35]]$gamePeriod
#> $data$games[[1]]$playByPlay[[35]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[35]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[35]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[35]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[35]]$playerIds
#> $data$games[[1]]$playByPlay[[35]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[35]]$playerIds[[2]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[35]]$playerIds[[3]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[35]]$playInfo
#> $data$games[[1]]$playByPlay[[35]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[35]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[35]]$clock
#> [1] "9:22"
#> 
#> $data$games[[1]]$playByPlay[[35]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[35]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[35]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[35]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[35]]$yardLine
#> [1] "MICH 45"
#> 
#> $data$games[[1]]$playByPlay[[35]]$yardsToEndzone
#> [1] 55
#> 
#> $data$games[[1]]$playByPlay[[35]]$yards
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[35]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[36]]
#> $data$games[[1]]$playByPlay[[36]]$playId
#> [1] 149
#> 
#> $data$games[[1]]$playByPlay[[36]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[36]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[36]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[36]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[36]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[36]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the left intended for [ncaaf.p.323602]"
#> 
#> $data$games[[1]]$playByPlay[[36]]$gamePeriod
#> $data$games[[1]]$playByPlay[[36]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[36]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[36]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[36]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[36]]$playerIds
#> $data$games[[1]]$playByPlay[[36]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[36]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[36]]$playInfo
#> $data$games[[1]]$playByPlay[[36]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[36]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[36]]$clock
#> [1] "9:32"
#> 
#> $data$games[[1]]$playByPlay[[36]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[36]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[36]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[36]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[36]]$yardLine
#> [1] "MICH 45"
#> 
#> $data$games[[1]]$playByPlay[[36]]$yardsToEndzone
#> [1] 55
#> 
#> $data$games[[1]]$playByPlay[[36]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[36]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[37]]
#> $data$games[[1]]$playByPlay[[37]]$playId
#> [1] 148
#> 
#> $data$games[[1]]$playByPlay[[37]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[37]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[37]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[37]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[37]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[37]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 1 yard gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[37]]$gamePeriod
#> $data$games[[1]]$playByPlay[[37]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[37]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[37]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[37]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[37]]$playerIds
#> $data$games[[1]]$playByPlay[[37]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[37]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[37]]$playInfo
#> $data$games[[1]]$playByPlay[[37]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[37]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[37]]$clock
#> [1] "10:07"
#> 
#> $data$games[[1]]$playByPlay[[37]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[37]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[37]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[37]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[37]]$yardLine
#> [1] "MICH 44"
#> 
#> $data$games[[1]]$playByPlay[[37]]$yardsToEndzone
#> [1] 56
#> 
#> $data$games[[1]]$playByPlay[[37]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[37]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[38]]
#> $data$games[[1]]$playByPlay[[38]]$playId
#> [1] 147
#> 
#> $data$games[[1]]$playByPlay[[38]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[38]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[38]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[38]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[38]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[38]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.403962] for 6 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[38]]$gamePeriod
#> $data$games[[1]]$playByPlay[[38]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[38]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[38]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[38]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[38]]$playerIds
#> $data$games[[1]]$playByPlay[[38]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[38]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> $data$games[[1]]$playByPlay[[38]]$playerIds[[3]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[38]]$playInfo
#> $data$games[[1]]$playByPlay[[38]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[38]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[38]]$clock
#> [1] "10:44"
#> 
#> $data$games[[1]]$playByPlay[[38]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[38]]$distance
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[38]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[38]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[38]]$yardLine
#> [1] "MICH 38"
#> 
#> $data$games[[1]]$playByPlay[[38]]$yardsToEndzone
#> [1] 62
#> 
#> $data$games[[1]]$playByPlay[[38]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[38]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[39]]
#> $data$games[[1]]$playByPlay[[39]]$playId
#> [1] 146
#> 
#> $data$games[[1]]$playByPlay[[39]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[39]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[39]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[39]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[39]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[39]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for no gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[39]]$gamePeriod
#> $data$games[[1]]$playByPlay[[39]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[39]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[39]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[39]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[39]]$playerIds
#> $data$games[[1]]$playByPlay[[39]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[39]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[39]]$playInfo
#> $data$games[[1]]$playByPlay[[39]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[39]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[39]]$clock
#> [1] "11:27"
#> 
#> $data$games[[1]]$playByPlay[[39]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[39]]$distance
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[39]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[39]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[39]]$yardLine
#> [1] "MICH 38"
#> 
#> $data$games[[1]]$playByPlay[[39]]$yardsToEndzone
#> [1] 62
#> 
#> $data$games[[1]]$playByPlay[[39]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[39]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[40]]
#> $data$games[[1]]$playByPlay[[40]]$playId
#> [1] 145
#> 
#> $data$games[[1]]$playByPlay[[40]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[40]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[40]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[40]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[40]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[40]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 5 yard gain, tackled by [ncaaf.p.322308]"
#> 
#> $data$games[[1]]$playByPlay[[40]]$gamePeriod
#> $data$games[[1]]$playByPlay[[40]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[40]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[40]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[40]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[40]]$playerIds
#> $data$games[[1]]$playByPlay[[40]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[40]]$playerIds[[2]]
#> [1] "ncaaf.p.322308"
#> 
#> 
#> $data$games[[1]]$playByPlay[[40]]$playInfo
#> $data$games[[1]]$playByPlay[[40]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[40]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[40]]$clock
#> [1] "12:02"
#> 
#> $data$games[[1]]$playByPlay[[40]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[40]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[40]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[40]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[40]]$yardLine
#> [1] "MICH 33"
#> 
#> $data$games[[1]]$playByPlay[[40]]$yardsToEndzone
#> [1] 67
#> 
#> $data$games[[1]]$playByPlay[[40]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[40]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[41]]
#> $data$games[[1]]$playByPlay[[41]]$playId
#> [1] 144
#> 
#> $data$games[[1]]$playByPlay[[41]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[41]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[41]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[41]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[41]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[41]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 13 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[41]]$gamePeriod
#> $data$games[[1]]$playByPlay[[41]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[41]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[41]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[41]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[41]]$playerIds
#> $data$games[[1]]$playByPlay[[41]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[41]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[41]]$playInfo
#> $data$games[[1]]$playByPlay[[41]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[41]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[41]]$clock
#> [1] "12:40"
#> 
#> $data$games[[1]]$playByPlay[[41]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[41]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[41]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[41]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[41]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$playByPlay[[41]]$yardsToEndzone
#> [1] 80
#> 
#> $data$games[[1]]$playByPlay[[41]]$yards
#> [1] 13
#> 
#> $data$games[[1]]$playByPlay[[41]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[42]]
#> $data$games[[1]]$playByPlay[[42]]$playId
#> [1] 143
#> 
#> $data$games[[1]]$playByPlay[[42]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[42]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[42]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[42]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[42]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[42]]$text
#> [1] "[ncaaf.p.471801] punted for 56 yards, no return"
#> 
#> $data$games[[1]]$playByPlay[[42]]$gamePeriod
#> $data$games[[1]]$playByPlay[[42]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[42]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[42]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[42]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[42]]$playerIds
#> $data$games[[1]]$playByPlay[[42]]$playerIds[[1]]
#> [1] "ncaaf.p.471801"
#> 
#> 
#> $data$games[[1]]$playByPlay[[42]]$playInfo
#> $data$games[[1]]$playByPlay[[42]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[42]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[42]]$clock
#> [1] "12:51"
#> 
#> $data$games[[1]]$playByPlay[[42]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[42]]$distance
#> [1] 15
#> 
#> $data$games[[1]]$playByPlay[[42]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[42]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[42]]$yardLine
#> [1] "NEB 24"
#> 
#> $data$games[[1]]$playByPlay[[42]]$yardsToEndzone
#> [1] 76
#> 
#> $data$games[[1]]$playByPlay[[42]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[42]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[43]]
#> $data$games[[1]]$playByPlay[[43]]$playId
#> [1] 142
#> 
#> $data$games[[1]]$playByPlay[[43]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[43]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[43]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[43]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[43]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[43]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.333312] and [ncaaf.p.403958] for 3 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[43]]$gamePeriod
#> $data$games[[1]]$playByPlay[[43]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[43]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[43]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[43]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[43]]$playerIds
#> $data$games[[1]]$playByPlay[[43]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[43]]$playerIds[[2]]
#> [1] "ncaaf.p.333312"
#> 
#> $data$games[[1]]$playByPlay[[43]]$playerIds[[3]]
#> [1] "ncaaf.p.403958"
#> 
#> 
#> $data$games[[1]]$playByPlay[[43]]$playInfo
#> $data$games[[1]]$playByPlay[[43]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[43]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[43]]$clock
#> [1] "13:32"
#> 
#> $data$games[[1]]$playByPlay[[43]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[43]]$distance
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[43]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[43]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[43]]$yardLine
#> [1] "NEB 27"
#> 
#> $data$games[[1]]$playByPlay[[43]]$yardsToEndzone
#> [1] 73
#> 
#> $data$games[[1]]$playByPlay[[43]]$yards
#> [1] -3
#> 
#> $data$games[[1]]$playByPlay[[43]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[44]]
#> $data$games[[1]]$playByPlay[[44]]$playId
#> [1] 141
#> 
#> $data$games[[1]]$playByPlay[[44]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[44]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[44]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[44]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[44]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[44]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the right intended for [ncaaf.p.404124]"
#> 
#> $data$games[[1]]$playByPlay[[44]]$gamePeriod
#> $data$games[[1]]$playByPlay[[44]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[44]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[44]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[44]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[44]]$playerIds
#> $data$games[[1]]$playByPlay[[44]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[44]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> 
#> $data$games[[1]]$playByPlay[[44]]$playInfo
#> $data$games[[1]]$playByPlay[[44]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[44]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[44]]$clock
#> [1] "13:38"
#> 
#> $data$games[[1]]$playByPlay[[44]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[44]]$distance
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[44]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[44]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[44]]$yardLine
#> [1] "NEB 27"
#> 
#> $data$games[[1]]$playByPlay[[44]]$yardsToEndzone
#> [1] 73
#> 
#> $data$games[[1]]$playByPlay[[44]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[44]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[45]]
#> $data$games[[1]]$playByPlay[[45]]$playId
#> [1] 140
#> 
#> $data$games[[1]]$playByPlay[[45]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[45]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[45]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[45]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[45]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[45]]$text
#> [1] "[ncaaf.p.333433] rushed for 2 yard loss, tackled by [ncaaf.p.333324]"
#> 
#> $data$games[[1]]$playByPlay[[45]]$gamePeriod
#> $data$games[[1]]$playByPlay[[45]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[45]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[45]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[45]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[45]]$playerIds
#> $data$games[[1]]$playByPlay[[45]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[45]]$playerIds[[2]]
#> [1] "ncaaf.p.333324"
#> 
#> 
#> $data$games[[1]]$playByPlay[[45]]$playInfo
#> $data$games[[1]]$playByPlay[[45]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[45]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[45]]$clock
#> [1] "14:05"
#> 
#> $data$games[[1]]$playByPlay[[45]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[45]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[45]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[45]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[45]]$yardLine
#> [1] "NEB 29"
#> 
#> $data$games[[1]]$playByPlay[[45]]$yardsToEndzone
#> [1] 71
#> 
#> $data$games[[1]]$playByPlay[[45]]$yards
#> [1] -2
#> 
#> $data$games[[1]]$playByPlay[[45]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[46]]
#> $data$games[[1]]$playByPlay[[46]]$playId
#> [1] 139
#> 
#> $data$games[[1]]$playByPlay[[46]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[46]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[46]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[46]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[46]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[46]]$text
#> [1] "[ncaaf.p.338368] punted for 42 yards. [ncaaf.p.457834] returned punt for 2 yards"
#> 
#> $data$games[[1]]$playByPlay[[46]]$gamePeriod
#> $data$games[[1]]$playByPlay[[46]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[46]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[46]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[46]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[46]]$playerIds
#> $data$games[[1]]$playByPlay[[46]]$playerIds[[1]]
#> [1] "ncaaf.p.338368"
#> 
#> $data$games[[1]]$playByPlay[[46]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[46]]$playInfo
#> $data$games[[1]]$playByPlay[[46]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[46]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[46]]$clock
#> [1] "14:14"
#> 
#> $data$games[[1]]$playByPlay[[46]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[46]]$distance
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[46]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[46]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[46]]$yardLine
#> [1] "MICH 31"
#> 
#> $data$games[[1]]$playByPlay[[46]]$yardsToEndzone
#> [1] 69
#> 
#> $data$games[[1]]$playByPlay[[46]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[46]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[47]]
#> $data$games[[1]]$playByPlay[[47]]$playId
#> [1] 138
#> 
#> $data$games[[1]]$playByPlay[[47]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[47]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[47]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[47]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[47]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[47]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the right intended for [ncaaf.p.457613]"
#> 
#> $data$games[[1]]$playByPlay[[47]]$gamePeriod
#> $data$games[[1]]$playByPlay[[47]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[47]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[47]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[47]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[47]]$playerIds
#> $data$games[[1]]$playByPlay[[47]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[47]]$playerIds[[2]]
#> [1] "ncaaf.p.457613"
#> 
#> 
#> $data$games[[1]]$playByPlay[[47]]$playInfo
#> $data$games[[1]]$playByPlay[[47]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[47]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[47]]$clock
#> [1] "14:17"
#> 
#> $data$games[[1]]$playByPlay[[47]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[47]]$distance
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[47]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[47]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[47]]$yardLine
#> [1] "MICH 31"
#> 
#> $data$games[[1]]$playByPlay[[47]]$yardsToEndzone
#> [1] 69
#> 
#> $data$games[[1]]$playByPlay[[47]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[47]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[48]]
#> $data$games[[1]]$playByPlay[[48]]$playId
#> [1] 137
#> 
#> $data$games[[1]]$playByPlay[[48]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[48]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[48]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[48]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[48]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[48]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.403924] to the left for 6 yard gain, tackled by [ncaaf.p.457853]"
#> 
#> $data$games[[1]]$playByPlay[[48]]$gamePeriod
#> $data$games[[1]]$playByPlay[[48]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[48]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[48]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[48]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[48]]$playerIds
#> $data$games[[1]]$playByPlay[[48]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[48]]$playerIds[[2]]
#> [1] "ncaaf.p.403924"
#> 
#> $data$games[[1]]$playByPlay[[48]]$playerIds[[3]]
#> [1] "ncaaf.p.457853"
#> 
#> 
#> $data$games[[1]]$playByPlay[[48]]$playInfo
#> $data$games[[1]]$playByPlay[[48]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[48]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[48]]$clock
#> [1] "14:52"
#> 
#> $data$games[[1]]$playByPlay[[48]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[48]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[48]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[48]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[48]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$playByPlay[[48]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[48]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[48]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[49]]
#> $data$games[[1]]$playByPlay[[49]]$playId
#> [1] 136
#> 
#> $data$games[[1]]$playByPlay[[49]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[49]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[49]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[49]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[49]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[49]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the right intended for [ncaaf.p.403962]"
#> 
#> $data$games[[1]]$playByPlay[[49]]$gamePeriod
#> $data$games[[1]]$playByPlay[[49]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[49]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[49]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[49]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[49]]$playerIds
#> $data$games[[1]]$playByPlay[[49]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[49]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> 
#> $data$games[[1]]$playByPlay[[49]]$playInfo
#> $data$games[[1]]$playByPlay[[49]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[49]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[49]]$clock
#> [1] "14:56"
#> 
#> $data$games[[1]]$playByPlay[[49]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[49]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[49]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[49]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[49]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$playByPlay[[49]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[49]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[49]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[50]]
#> $data$games[[1]]$playByPlay[[50]]$playId
#> [1] 135
#> 
#> $data$games[[1]]$playByPlay[[50]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[50]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[50]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[50]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[50]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[50]]$text
#> [1] "Nebraska kicked off for 64 yards, [ncaaf.p.327425] returned kickoff for no gain"
#> 
#> $data$games[[1]]$playByPlay[[50]]$gamePeriod
#> $data$games[[1]]$playByPlay[[50]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[50]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[50]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[50]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[50]]$playerIds
#> $data$games[[1]]$playByPlay[[50]]$playerIds[[1]]
#> [1] "ncaaf.p.327425"
#> 
#> 
#> $data$games[[1]]$playByPlay[[50]]$playInfo
#> $data$games[[1]]$playByPlay[[50]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[50]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[50]]$clock
#> [1] "14:56"
#> 
#> $data$games[[1]]$playByPlay[[50]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[50]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[50]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[50]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[50]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$playByPlay[[50]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[50]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[50]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[51]]
#> $data$games[[1]]$playByPlay[[51]]$playId
#> [1] 134
#> 
#> $data$games[[1]]$playByPlay[[51]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[51]]$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[51]]$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[51]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[51]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[51]]$text
#> [1] "[ncaaf.p.451229] kicked a 38-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[51]]$gamePeriod
#> $data$games[[1]]$playByPlay[[51]]$gamePeriod$shortDisplayName
#> [1] "4th"
#> 
#> $data$games[[1]]$playByPlay[[51]]$gamePeriod$period
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[51]]$gamePeriod$displayName
#> [1] "4th Quarter"
#> 
#> $data$games[[1]]$playByPlay[[51]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[51]]$playerIds
#> $data$games[[1]]$playByPlay[[51]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[51]]$playInfo
#> $data$games[[1]]$playByPlay[[51]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[51]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[51]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[51]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[51]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo$homeScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo$scoreTypeId
#> [1] "FIELD_GOAL"
#> 
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[51]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.451229] kicked a 38-yard field goal"
#> 
#> 
#> $data$games[[1]]$playByPlay[[51]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[51]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$playByPlay[[51]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[51]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[51]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[52]]
#> $data$games[[1]]$playByPlay[[52]]$playId
#> [1] 132
#> 
#> $data$games[[1]]$playByPlay[[52]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[52]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[52]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[52]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[52]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[52]]$text
#> [1] "End of 3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[52]]$gamePeriod
#> $data$games[[1]]$playByPlay[[52]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[52]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[52]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[52]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[52]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[52]]$playInfo
#> $data$games[[1]]$playByPlay[[52]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[52]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$playByPlay[[52]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[52]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[52]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[52]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[52]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[52]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$playByPlay[[52]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[52]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[52]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[53]]
#> $data$games[[1]]$playByPlay[[53]]$playId
#> [1] 131
#> 
#> $data$games[[1]]$playByPlay[[53]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[53]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[53]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[53]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[53]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[53]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.404124] for 20 yard gain. Nebraska penalty (Illegal Touch)"
#> 
#> $data$games[[1]]$playByPlay[[53]]$gamePeriod
#> $data$games[[1]]$playByPlay[[53]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[53]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[53]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[53]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[53]]$playerIds
#> $data$games[[1]]$playByPlay[[53]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[53]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> 
#> $data$games[[1]]$playByPlay[[53]]$playInfo
#> $data$games[[1]]$playByPlay[[53]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[53]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[53]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[53]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[53]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[53]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[53]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[53]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$playByPlay[[53]]$yardsToEndzone
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[53]]$yards
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[53]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[54]]
#> $data$games[[1]]$playByPlay[[54]]$playId
#> [1] 130
#> 
#> $data$games[[1]]$playByPlay[[54]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[54]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[54]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[54]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[54]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[54]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.333312] for 7 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[54]]$gamePeriod
#> $data$games[[1]]$playByPlay[[54]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[54]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[54]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[54]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[54]]$playerIds
#> $data$games[[1]]$playByPlay[[54]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[54]]$playerIds[[2]]
#> [1] "ncaaf.p.333312"
#> 
#> 
#> $data$games[[1]]$playByPlay[[54]]$playInfo
#> $data$games[[1]]$playByPlay[[54]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[54]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[54]]$clock
#> [1] "0:48"
#> 
#> $data$games[[1]]$playByPlay[[54]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[54]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[54]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[54]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[54]]$yardLine
#> [1] "MICH 13"
#> 
#> $data$games[[1]]$playByPlay[[54]]$yardsToEndzone
#> [1] 13
#> 
#> $data$games[[1]]$playByPlay[[54]]$yards
#> [1] -7
#> 
#> $data$games[[1]]$playByPlay[[54]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[55]]
#> $data$games[[1]]$playByPlay[[55]]$playId
#> [1] 129
#> 
#> $data$games[[1]]$playByPlay[[55]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[55]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[55]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[55]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[55]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[55]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the left for 3 yard gain, tackled by [ncaaf.p.474366]"
#> 
#> $data$games[[1]]$playByPlay[[55]]$gamePeriod
#> $data$games[[1]]$playByPlay[[55]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[55]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[55]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[55]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[55]]$playerIds
#> $data$games[[1]]$playByPlay[[55]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[55]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$playByPlay[[55]]$playerIds[[3]]
#> [1] "ncaaf.p.474366"
#> 
#> 
#> $data$games[[1]]$playByPlay[[55]]$playInfo
#> $data$games[[1]]$playByPlay[[55]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[55]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[55]]$clock
#> [1] "1:26"
#> 
#> $data$games[[1]]$playByPlay[[55]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[55]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[55]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[55]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[55]]$yardLine
#> [1] "MICH 16"
#> 
#> $data$games[[1]]$playByPlay[[55]]$yardsToEndzone
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[55]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[55]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[56]]
#> $data$games[[1]]$playByPlay[[56]]$playId
#> [1] 128
#> 
#> $data$games[[1]]$playByPlay[[56]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[56]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[56]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[56]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[56]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[56]]$text
#> [1] "[ncaaf.p.333433] rushed to the right for 8 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[56]]$gamePeriod
#> $data$games[[1]]$playByPlay[[56]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[56]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[56]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[56]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[56]]$playerIds
#> $data$games[[1]]$playByPlay[[56]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[56]]$playerIds[[2]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[56]]$playInfo
#> $data$games[[1]]$playByPlay[[56]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[56]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[56]]$clock
#> [1] "1:48"
#> 
#> $data$games[[1]]$playByPlay[[56]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[56]]$distance
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[56]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[56]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[56]]$yardLine
#> [1] "MICH 24"
#> 
#> $data$games[[1]]$playByPlay[[56]]$yardsToEndzone
#> [1] 24
#> 
#> $data$games[[1]]$playByPlay[[56]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[56]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[57]]
#> $data$games[[1]]$playByPlay[[57]]$playId
#> [1] 127
#> 
#> $data$games[[1]]$playByPlay[[57]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[57]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[57]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[57]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[57]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[57]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the right for 5 yard gain, tackled by [ncaaf.p.405652]"
#> 
#> $data$games[[1]]$playByPlay[[57]]$gamePeriod
#> $data$games[[1]]$playByPlay[[57]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[57]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[57]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[57]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[57]]$playerIds
#> $data$games[[1]]$playByPlay[[57]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[57]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[57]]$playerIds[[3]]
#> [1] "ncaaf.p.405652"
#> 
#> 
#> $data$games[[1]]$playByPlay[[57]]$playInfo
#> $data$games[[1]]$playByPlay[[57]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[57]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[57]]$clock
#> [1] "2:23"
#> 
#> $data$games[[1]]$playByPlay[[57]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[57]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[57]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[57]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[57]]$yardLine
#> [1] "MICH 29"
#> 
#> $data$games[[1]]$playByPlay[[57]]$yardsToEndzone
#> [1] 29
#> 
#> $data$games[[1]]$playByPlay[[57]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[57]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[58]]
#> $data$games[[1]]$playByPlay[[58]]$playId
#> [1] 126
#> 
#> $data$games[[1]]$playByPlay[[58]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[58]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[58]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[58]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[58]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[58]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333433] to the right for 5 yard gain, tackled by [ncaaf.p.405415]"
#> 
#> $data$games[[1]]$playByPlay[[58]]$gamePeriod
#> $data$games[[1]]$playByPlay[[58]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[58]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[58]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[58]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[58]]$playerIds
#> $data$games[[1]]$playByPlay[[58]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[58]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[58]]$playerIds[[3]]
#> [1] "ncaaf.p.405415"
#> 
#> 
#> $data$games[[1]]$playByPlay[[58]]$playInfo
#> $data$games[[1]]$playByPlay[[58]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[58]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[58]]$clock
#> [1] "3:00"
#> 
#> $data$games[[1]]$playByPlay[[58]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[58]]$distance
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[58]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[58]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[58]]$yardLine
#> [1] "MICH 34"
#> 
#> $data$games[[1]]$playByPlay[[58]]$yardsToEndzone
#> [1] 34
#> 
#> $data$games[[1]]$playByPlay[[58]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[58]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[59]]
#> $data$games[[1]]$playByPlay[[59]]$playId
#> [1] 125
#> 
#> $data$games[[1]]$playByPlay[[59]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[59]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[59]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[59]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[59]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[59]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.322801] down the middle for 9 yard gain, tackled by [ncaaf.p.405652]"
#> 
#> $data$games[[1]]$playByPlay[[59]]$gamePeriod
#> $data$games[[1]]$playByPlay[[59]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[59]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[59]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[59]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[59]]$playerIds
#> $data$games[[1]]$playByPlay[[59]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[59]]$playerIds[[2]]
#> [1] "ncaaf.p.322801"
#> 
#> $data$games[[1]]$playByPlay[[59]]$playerIds[[3]]
#> [1] "ncaaf.p.405652"
#> 
#> 
#> $data$games[[1]]$playByPlay[[59]]$playInfo
#> $data$games[[1]]$playByPlay[[59]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[59]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[59]]$clock
#> [1] "3:33"
#> 
#> $data$games[[1]]$playByPlay[[59]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[59]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[59]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[59]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[59]]$yardLine
#> [1] "MICH 43"
#> 
#> $data$games[[1]]$playByPlay[[59]]$yardsToEndzone
#> [1] 43
#> 
#> $data$games[[1]]$playByPlay[[59]]$yards
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[59]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[60]]
#> $data$games[[1]]$playByPlay[[60]]$playId
#> [1] 124
#> 
#> $data$games[[1]]$playByPlay[[60]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[60]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[60]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[60]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[60]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[60]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the left for 18 yard gain, tackled by [ncaaf.p.474366]"
#> 
#> $data$games[[1]]$playByPlay[[60]]$gamePeriod
#> $data$games[[1]]$playByPlay[[60]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[60]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[60]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[60]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[60]]$playerIds
#> $data$games[[1]]$playByPlay[[60]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[60]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[60]]$playerIds[[3]]
#> [1] "ncaaf.p.474366"
#> 
#> 
#> $data$games[[1]]$playByPlay[[60]]$playInfo
#> $data$games[[1]]$playByPlay[[60]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[60]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[60]]$clock
#> [1] "4:28"
#> 
#> $data$games[[1]]$playByPlay[[60]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[60]]$distance
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[60]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[60]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[60]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[60]]$yardsToEndzone
#> [1] 61
#> 
#> $data$games[[1]]$playByPlay[[60]]$yards
#> [1] 18
#> 
#> $data$games[[1]]$playByPlay[[60]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[61]]
#> $data$games[[1]]$playByPlay[[61]]$playId
#> [1] 123
#> 
#> $data$games[[1]]$playByPlay[[61]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[61]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[61]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[61]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[61]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[61]]$text
#> [1] "[ncaaf.p.461405] rushed up the middle for 6 yard gain, tackled by [ncaaf.p.474366]"
#> 
#> $data$games[[1]]$playByPlay[[61]]$gamePeriod
#> $data$games[[1]]$playByPlay[[61]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[61]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[61]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[61]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[61]]$playerIds
#> $data$games[[1]]$playByPlay[[61]]$playerIds[[1]]
#> [1] "ncaaf.p.461405"
#> 
#> $data$games[[1]]$playByPlay[[61]]$playerIds[[2]]
#> [1] "ncaaf.p.474366"
#> 
#> 
#> $data$games[[1]]$playByPlay[[61]]$playInfo
#> $data$games[[1]]$playByPlay[[61]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[61]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[61]]$clock
#> [1] "4:48"
#> 
#> $data$games[[1]]$playByPlay[[61]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[61]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[61]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[61]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[61]]$yardLine
#> [1] "NEB 33"
#> 
#> $data$games[[1]]$playByPlay[[61]]$yardsToEndzone
#> [1] 67
#> 
#> $data$games[[1]]$playByPlay[[61]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[61]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[62]]
#> $data$games[[1]]$playByPlay[[62]]$playId
#> [1] 122
#> 
#> $data$games[[1]]$playByPlay[[62]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[62]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[62]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[62]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[62]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[62]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the left for 3 yard loss, tackled by [ncaaf.p.457602]. Michigan committed 15 yard penalty (Unsportsmanlike Conduct)"
#> 
#> $data$games[[1]]$playByPlay[[62]]$gamePeriod
#> $data$games[[1]]$playByPlay[[62]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[62]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[62]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[62]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[62]]$playerIds
#> $data$games[[1]]$playByPlay[[62]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[62]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[62]]$playerIds[[3]]
#> [1] "ncaaf.p.457602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[62]]$playInfo
#> $data$games[[1]]$playByPlay[[62]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[62]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[62]]$clock
#> [1] "4:48"
#> 
#> $data$games[[1]]$playByPlay[[62]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[62]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[62]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[62]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[62]]$yardLine
#> [1] "NEB 21"
#> 
#> $data$games[[1]]$playByPlay[[62]]$yardsToEndzone
#> [1] 79
#> 
#> $data$games[[1]]$playByPlay[[62]]$yards
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[62]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[63]]
#> $data$games[[1]]$playByPlay[[63]]$playId
#> [1] 121
#> 
#> $data$games[[1]]$playByPlay[[63]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[63]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[63]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[63]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[63]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[63]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the right intended for [ncaaf.p.333434]"
#> 
#> $data$games[[1]]$playByPlay[[63]]$gamePeriod
#> $data$games[[1]]$playByPlay[[63]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[63]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[63]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[63]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[63]]$playerIds
#> $data$games[[1]]$playByPlay[[63]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[63]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> 
#> $data$games[[1]]$playByPlay[[63]]$playInfo
#> $data$games[[1]]$playByPlay[[63]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[63]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[63]]$clock
#> [1] "5:05"
#> 
#> $data$games[[1]]$playByPlay[[63]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[63]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[63]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[63]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[63]]$yardLine
#> [1] "NEB 21"
#> 
#> $data$games[[1]]$playByPlay[[63]]$yardsToEndzone
#> [1] 79
#> 
#> $data$games[[1]]$playByPlay[[63]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[63]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[64]]
#> $data$games[[1]]$playByPlay[[64]]$playId
#> [1] 120
#> 
#> $data$games[[1]]$playByPlay[[64]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[64]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[64]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[64]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[64]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[64]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.461405] to the left for 4 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[64]]$gamePeriod
#> $data$games[[1]]$playByPlay[[64]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[64]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[64]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[64]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[64]]$playerIds
#> $data$games[[1]]$playByPlay[[64]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[64]]$playerIds[[2]]
#> [1] "ncaaf.p.461405"
#> 
#> 
#> $data$games[[1]]$playByPlay[[64]]$playInfo
#> $data$games[[1]]$playByPlay[[64]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[64]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[64]]$clock
#> [1] "5:40"
#> 
#> $data$games[[1]]$playByPlay[[64]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[64]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[64]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[64]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[64]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[64]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[64]]$yards
#> [1] -4
#> 
#> $data$games[[1]]$playByPlay[[64]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[65]]
#> $data$games[[1]]$playByPlay[[65]]$playId
#> [1] 119
#> 
#> $data$games[[1]]$playByPlay[[65]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[65]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[65]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[65]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[65]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[65]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[65]]$gamePeriod
#> $data$games[[1]]$playByPlay[[65]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[65]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[65]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[65]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[65]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[65]]$playInfo
#> $data$games[[1]]$playByPlay[[65]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[65]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[65]]$clock
#> [1] "5:40"
#> 
#> $data$games[[1]]$playByPlay[[65]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[65]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[65]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[65]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[65]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[65]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[65]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[65]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[66]]
#> $data$games[[1]]$playByPlay[[66]]$playId
#> [1] 118
#> 
#> $data$games[[1]]$playByPlay[[66]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[66]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[66]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[66]]$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[66]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[66]]$text
#> [1] "[ncaaf.p.333922] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[66]]$gamePeriod
#> $data$games[[1]]$playByPlay[[66]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[66]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[66]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[66]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[66]]$playerIds
#> $data$games[[1]]$playByPlay[[66]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[66]]$playInfo
#> $data$games[[1]]$playByPlay[[66]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[66]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[66]]$clock
#> [1] "5:40"
#> 
#> $data$games[[1]]$playByPlay[[66]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[66]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[66]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[66]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[66]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[66]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[66]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[66]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[67]]
#> $data$games[[1]]$playByPlay[[67]]$playId
#> [1] 117
#> 
#> $data$games[[1]]$playByPlay[[67]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[67]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[67]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[67]]$awayScore
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[67]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[67]]$text
#> [1] "[ncaaf.p.457591] rushed to the right for 54 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[67]]$gamePeriod
#> $data$games[[1]]$playByPlay[[67]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[67]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[67]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[67]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[67]]$playerIds
#> $data$games[[1]]$playByPlay[[67]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> 
#> $data$games[[1]]$playByPlay[[67]]$playInfo
#> $data$games[[1]]$playByPlay[[67]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[67]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[67]]$clock
#> [1] "5:47"
#> 
#> $data$games[[1]]$playByPlay[[67]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[67]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo$awayScore
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[67]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.457591] rushed to the right for 54 yard touchdown ([ncaaf.p.333922] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[67]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[67]]$yardLine
#> [1] "MICH 46"
#> 
#> $data$games[[1]]$playByPlay[[67]]$yardsToEndzone
#> [1] 54
#> 
#> $data$games[[1]]$playByPlay[[67]]$yards
#> [1] 54
#> 
#> $data$games[[1]]$playByPlay[[67]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[68]]
#> $data$games[[1]]$playByPlay[[68]]$playId
#> [1] 116
#> 
#> $data$games[[1]]$playByPlay[[68]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[68]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[68]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[68]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[68]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[68]]$text
#> [1] "[ncaaf.p.457591] rushed to the right for 8 yard gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[68]]$gamePeriod
#> $data$games[[1]]$playByPlay[[68]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[68]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[68]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[68]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[68]]$playerIds
#> $data$games[[1]]$playByPlay[[68]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$playByPlay[[68]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[68]]$playInfo
#> $data$games[[1]]$playByPlay[[68]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[68]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[68]]$clock
#> [1] "6:12"
#> 
#> $data$games[[1]]$playByPlay[[68]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[68]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[68]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[68]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[68]]$yardLine
#> [1] "MICH 38"
#> 
#> $data$games[[1]]$playByPlay[[68]]$yardsToEndzone
#> [1] 62
#> 
#> $data$games[[1]]$playByPlay[[68]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[68]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[69]]
#> $data$games[[1]]$playByPlay[[69]]$playId
#> [1] 115
#> 
#> $data$games[[1]]$playByPlay[[69]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[69]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[69]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[69]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[69]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[69]]$text
#> [1] "[ncaaf.p.471801] punted for 42 yards. [ncaaf.p.403962] returned punt for 1 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[69]]$gamePeriod
#> $data$games[[1]]$playByPlay[[69]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[69]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[69]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[69]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[69]]$playerIds
#> $data$games[[1]]$playByPlay[[69]]$playerIds[[1]]
#> [1] "ncaaf.p.471801"
#> 
#> $data$games[[1]]$playByPlay[[69]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> 
#> $data$games[[1]]$playByPlay[[69]]$playInfo
#> $data$games[[1]]$playByPlay[[69]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[69]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[69]]$clock
#> [1] "6:21"
#> 
#> $data$games[[1]]$playByPlay[[69]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[69]]$distance
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[69]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[69]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[69]]$yardLine
#> [1] "NEB 19"
#> 
#> $data$games[[1]]$playByPlay[[69]]$yardsToEndzone
#> [1] 81
#> 
#> $data$games[[1]]$playByPlay[[69]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[69]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[70]]
#> $data$games[[1]]$playByPlay[[70]]$playId
#> [1] 114
#> 
#> $data$games[[1]]$playByPlay[[70]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[70]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[70]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[70]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[70]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[70]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the left intended for [ncaaf.p.333433]"
#> 
#> $data$games[[1]]$playByPlay[[70]]$gamePeriod
#> $data$games[[1]]$playByPlay[[70]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[70]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[70]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[70]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[70]]$playerIds
#> $data$games[[1]]$playByPlay[[70]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[70]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> 
#> $data$games[[1]]$playByPlay[[70]]$playInfo
#> $data$games[[1]]$playByPlay[[70]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[70]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[70]]$clock
#> [1] "6:28"
#> 
#> $data$games[[1]]$playByPlay[[70]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[70]]$distance
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[70]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[70]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[70]]$yardLine
#> [1] "NEB 19"
#> 
#> $data$games[[1]]$playByPlay[[70]]$yardsToEndzone
#> [1] 81
#> 
#> $data$games[[1]]$playByPlay[[70]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[70]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[71]]
#> $data$games[[1]]$playByPlay[[71]]$playId
#> [1] 113
#> 
#> $data$games[[1]]$playByPlay[[71]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[71]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[71]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[71]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[71]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[71]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.333423] for 7 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[71]]$gamePeriod
#> $data$games[[1]]$playByPlay[[71]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[71]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[71]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[71]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[71]]$playerIds
#> $data$games[[1]]$playByPlay[[71]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[71]]$playerIds[[2]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[71]]$playInfo
#> $data$games[[1]]$playByPlay[[71]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[71]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[71]]$clock
#> [1] "7:12"
#> 
#> $data$games[[1]]$playByPlay[[71]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[71]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[71]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[71]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[71]]$yardLine
#> [1] "NEB 26"
#> 
#> $data$games[[1]]$playByPlay[[71]]$yardsToEndzone
#> [1] 74
#> 
#> $data$games[[1]]$playByPlay[[71]]$yards
#> [1] -7
#> 
#> $data$games[[1]]$playByPlay[[71]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[72]]
#> $data$games[[1]]$playByPlay[[72]]$playId
#> [1] 112
#> 
#> $data$games[[1]]$playByPlay[[72]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[72]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[72]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[72]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[72]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[72]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 1 yard gain, tackled by [ncaaf.p.404304]"
#> 
#> $data$games[[1]]$playByPlay[[72]]$gamePeriod
#> $data$games[[1]]$playByPlay[[72]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[72]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[72]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[72]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[72]]$playerIds
#> $data$games[[1]]$playByPlay[[72]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[72]]$playerIds[[2]]
#> [1] "ncaaf.p.404304"
#> 
#> 
#> $data$games[[1]]$playByPlay[[72]]$playInfo
#> $data$games[[1]]$playByPlay[[72]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[72]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[72]]$clock
#> [1] "7:43"
#> 
#> $data$games[[1]]$playByPlay[[72]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[72]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[72]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[72]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[72]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[72]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[72]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[72]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[73]]
#> $data$games[[1]]$playByPlay[[73]]$playId
#> [1] 111
#> 
#> $data$games[[1]]$playByPlay[[73]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[73]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[73]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[73]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[73]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[73]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[73]]$gamePeriod
#> $data$games[[1]]$playByPlay[[73]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[73]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[73]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[73]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[73]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[73]]$playInfo
#> $data$games[[1]]$playByPlay[[73]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[73]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[73]]$clock
#> [1] "7:43"
#> 
#> $data$games[[1]]$playByPlay[[73]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[73]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[73]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[73]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[73]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[73]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[73]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[73]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[74]]
#> $data$games[[1]]$playByPlay[[74]]$playId
#> [1] 110
#> 
#> $data$games[[1]]$playByPlay[[74]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[74]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[74]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[74]]$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[74]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[74]]$text
#> [1] "[ncaaf.p.333922] kicked a 56-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[74]]$gamePeriod
#> $data$games[[1]]$playByPlay[[74]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[74]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[74]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[74]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[74]]$playerIds
#> $data$games[[1]]$playByPlay[[74]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[74]]$playInfo
#> $data$games[[1]]$playByPlay[[74]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[74]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[74]]$clock
#> [1] "7:48"
#> 
#> $data$games[[1]]$playByPlay[[74]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[74]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo$awayScore
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo$scoreTypeId
#> [1] "FIELD_GOAL"
#> 
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[74]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.333922] kicked a 56-yard field goal"
#> 
#> 
#> $data$games[[1]]$playByPlay[[74]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[74]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[74]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[74]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[74]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[75]]
#> $data$games[[1]]$playByPlay[[75]]$playId
#> [1] 109
#> 
#> $data$games[[1]]$playByPlay[[75]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[75]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[75]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[75]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[75]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[75]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the left intended for [ncaaf.p.457613]"
#> 
#> $data$games[[1]]$playByPlay[[75]]$gamePeriod
#> $data$games[[1]]$playByPlay[[75]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[75]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[75]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[75]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[75]]$playerIds
#> $data$games[[1]]$playByPlay[[75]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[75]]$playerIds[[2]]
#> [1] "ncaaf.p.457613"
#> 
#> 
#> $data$games[[1]]$playByPlay[[75]]$playInfo
#> $data$games[[1]]$playByPlay[[75]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[75]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[75]]$clock
#> [1] "7:52"
#> 
#> $data$games[[1]]$playByPlay[[75]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[75]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[75]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[75]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[75]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[75]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[75]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[75]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[76]]
#> $data$games[[1]]$playByPlay[[76]]$playId
#> [1] 108
#> 
#> $data$games[[1]]$playByPlay[[76]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[76]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[76]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[76]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[76]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[76]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the right intended for [ncaaf.p.323602]"
#> 
#> $data$games[[1]]$playByPlay[[76]]$gamePeriod
#> $data$games[[1]]$playByPlay[[76]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[76]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[76]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[76]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[76]]$playerIds
#> $data$games[[1]]$playByPlay[[76]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[76]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[76]]$playInfo
#> $data$games[[1]]$playByPlay[[76]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[76]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[76]]$clock
#> [1] "7:55"
#> 
#> $data$games[[1]]$playByPlay[[76]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[76]]$distance
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[76]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[76]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[76]]$yardLine
#> [1] "NEB 38"
#> 
#> $data$games[[1]]$playByPlay[[76]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[76]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[76]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[77]]
#> $data$games[[1]]$playByPlay[[77]]$playId
#> [1] 107
#> 
#> $data$games[[1]]$playByPlay[[77]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[77]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[77]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[77]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[77]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[77]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 4 yard loss, tackled by [ncaaf.p.333347]"
#> 
#> $data$games[[1]]$playByPlay[[77]]$gamePeriod
#> $data$games[[1]]$playByPlay[[77]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[77]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[77]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[77]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[77]]$playerIds
#> $data$games[[1]]$playByPlay[[77]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[77]]$playerIds[[2]]
#> [1] "ncaaf.p.333347"
#> 
#> 
#> $data$games[[1]]$playByPlay[[77]]$playInfo
#> $data$games[[1]]$playByPlay[[77]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[77]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[77]]$clock
#> [1] "8:13"
#> 
#> $data$games[[1]]$playByPlay[[77]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[77]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[77]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[77]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[77]]$yardLine
#> [1] "NEB 34"
#> 
#> $data$games[[1]]$playByPlay[[77]]$yardsToEndzone
#> [1] 34
#> 
#> $data$games[[1]]$playByPlay[[77]]$yards
#> [1] -4
#> 
#> $data$games[[1]]$playByPlay[[77]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[78]]
#> $data$games[[1]]$playByPlay[[78]]$playId
#> [1] 106
#> 
#> $data$games[[1]]$playByPlay[[78]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[78]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[78]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[78]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[78]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[78]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.340496] to the right for 16 yard gain, tackled by [ncaaf.p.457853]"
#> 
#> $data$games[[1]]$playByPlay[[78]]$gamePeriod
#> $data$games[[1]]$playByPlay[[78]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[78]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[78]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[78]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[78]]$playerIds
#> $data$games[[1]]$playByPlay[[78]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[78]]$playerIds[[2]]
#> [1] "ncaaf.p.340496"
#> 
#> $data$games[[1]]$playByPlay[[78]]$playerIds[[3]]
#> [1] "ncaaf.p.457853"
#> 
#> 
#> $data$games[[1]]$playByPlay[[78]]$playInfo
#> $data$games[[1]]$playByPlay[[78]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[78]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[78]]$clock
#> [1] "8:56"
#> 
#> $data$games[[1]]$playByPlay[[78]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[78]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[78]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[78]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[78]]$yardLine
#> [1] "50"
#> 
#> $data$games[[1]]$playByPlay[[78]]$yardsToEndzone
#> [1] 50
#> 
#> $data$games[[1]]$playByPlay[[78]]$yards
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[78]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[79]]
#> $data$games[[1]]$playByPlay[[79]]$playId
#> [1] 105
#> 
#> $data$games[[1]]$playByPlay[[79]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[79]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[79]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[79]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[79]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[79]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 3 yard gain, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[79]]$gamePeriod
#> $data$games[[1]]$playByPlay[[79]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[79]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[79]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[79]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[79]]$playerIds
#> $data$games[[1]]$playByPlay[[79]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[79]]$playerIds[[2]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[79]]$playInfo
#> $data$games[[1]]$playByPlay[[79]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[79]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[79]]$clock
#> [1] "9:27"
#> 
#> $data$games[[1]]$playByPlay[[79]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[79]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[79]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[79]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[79]]$yardLine
#> [1] "MICH 47"
#> 
#> $data$games[[1]]$playByPlay[[79]]$yardsToEndzone
#> [1] 53
#> 
#> $data$games[[1]]$playByPlay[[79]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[79]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[80]]
#> $data$games[[1]]$playByPlay[[80]]$playId
#> [1] 104
#> 
#> $data$games[[1]]$playByPlay[[80]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[80]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[80]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[80]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[80]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[80]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the left intended for [ncaaf.p.403962]"
#> 
#> $data$games[[1]]$playByPlay[[80]]$gamePeriod
#> $data$games[[1]]$playByPlay[[80]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[80]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[80]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[80]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[80]]$playerIds
#> $data$games[[1]]$playByPlay[[80]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[80]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> 
#> $data$games[[1]]$playByPlay[[80]]$playInfo
#> $data$games[[1]]$playByPlay[[80]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[80]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[80]]$clock
#> [1] "9:31"
#> 
#> $data$games[[1]]$playByPlay[[80]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[80]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[80]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[80]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[80]]$yardLine
#> [1] "MICH 47"
#> 
#> $data$games[[1]]$playByPlay[[80]]$yardsToEndzone
#> [1] 53
#> 
#> $data$games[[1]]$playByPlay[[80]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[80]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[81]]
#> $data$games[[1]]$playByPlay[[81]]$playId
#> [1] 103
#> 
#> $data$games[[1]]$playByPlay[[81]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[81]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[81]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[81]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[81]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[81]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 7 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[81]]$gamePeriod
#> $data$games[[1]]$playByPlay[[81]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[81]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[81]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[81]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[81]]$playerIds
#> $data$games[[1]]$playByPlay[[81]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[81]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[81]]$playInfo
#> $data$games[[1]]$playByPlay[[81]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[81]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[81]]$clock
#> [1] "10:15"
#> 
#> $data$games[[1]]$playByPlay[[81]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[81]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[81]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[81]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[81]]$yardLine
#> [1] "MICH 40"
#> 
#> $data$games[[1]]$playByPlay[[81]]$yardsToEndzone
#> [1] 60
#> 
#> $data$games[[1]]$playByPlay[[81]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[81]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[82]]
#> $data$games[[1]]$playByPlay[[82]]$playId
#> [1] 102
#> 
#> $data$games[[1]]$playByPlay[[82]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[82]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[82]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[82]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[82]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[82]]$text
#> [1] "[ncaaf.p.471801] punted for 52 yards, no return"
#> 
#> $data$games[[1]]$playByPlay[[82]]$gamePeriod
#> $data$games[[1]]$playByPlay[[82]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[82]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[82]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[82]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[82]]$playerIds
#> $data$games[[1]]$playByPlay[[82]]$playerIds[[1]]
#> [1] "ncaaf.p.471801"
#> 
#> 
#> $data$games[[1]]$playByPlay[[82]]$playInfo
#> $data$games[[1]]$playByPlay[[82]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[82]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[82]]$clock
#> [1] "10:23"
#> 
#> $data$games[[1]]$playByPlay[[82]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[82]]$distance
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[82]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[82]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[82]]$yardLine
#> [1] "NEB 8"
#> 
#> $data$games[[1]]$playByPlay[[82]]$yardsToEndzone
#> [1] 92
#> 
#> $data$games[[1]]$playByPlay[[82]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[82]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[83]]
#> $data$games[[1]]$playByPlay[[83]]$playId
#> [1] 101
#> 
#> $data$games[[1]]$playByPlay[[83]]$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[83]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[83]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[83]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[83]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[83]]$text
#> [1] "Nebraska committed 4 yard penalty (Delay of Game)"
#> 
#> $data$games[[1]]$playByPlay[[83]]$gamePeriod
#> $data$games[[1]]$playByPlay[[83]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[83]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[83]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[83]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[83]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[83]]$playInfo
#> $data$games[[1]]$playByPlay[[83]]$playInfo$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[83]]$playInfo$displayName
#> [1] "Penalty"
#> 
#> 
#> $data$games[[1]]$playByPlay[[83]]$clock
#> [1] "10:25"
#> 
#> $data$games[[1]]$playByPlay[[83]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[83]]$distance
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[83]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[83]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[83]]$yardLine
#> [1] "NEB 12"
#> 
#> $data$games[[1]]$playByPlay[[83]]$yardsToEndzone
#> [1] 88
#> 
#> $data$games[[1]]$playByPlay[[83]]$yards
#> [1] -4
#> 
#> $data$games[[1]]$playByPlay[[83]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[84]]
#> $data$games[[1]]$playByPlay[[84]]$playId
#> [1] 100
#> 
#> $data$games[[1]]$playByPlay[[84]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[84]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[84]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[84]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[84]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[84]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333286] to the right for 5 yard gain, tackled by [ncaaf.p.474366]"
#> 
#> $data$games[[1]]$playByPlay[[84]]$gamePeriod
#> $data$games[[1]]$playByPlay[[84]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[84]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[84]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[84]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[84]]$playerIds
#> $data$games[[1]]$playByPlay[[84]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[84]]$playerIds[[2]]
#> [1] "ncaaf.p.333286"
#> 
#> $data$games[[1]]$playByPlay[[84]]$playerIds[[3]]
#> [1] "ncaaf.p.474366"
#> 
#> 
#> $data$games[[1]]$playByPlay[[84]]$playInfo
#> $data$games[[1]]$playByPlay[[84]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[84]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[84]]$clock
#> [1] "11:16"
#> 
#> $data$games[[1]]$playByPlay[[84]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[84]]$distance
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[84]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[84]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[84]]$yardLine
#> [1] "NEB 7"
#> 
#> $data$games[[1]]$playByPlay[[84]]$yardsToEndzone
#> [1] 93
#> 
#> $data$games[[1]]$playByPlay[[84]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[84]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[85]]
#> $data$games[[1]]$playByPlay[[85]]$playId
#> [1] 99
#> 
#> $data$games[[1]]$playByPlay[[85]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[85]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[85]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[85]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[85]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[85]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 1 yard gain, tackled by [ncaaf.p.451303]"
#> 
#> $data$games[[1]]$playByPlay[[85]]$gamePeriod
#> $data$games[[1]]$playByPlay[[85]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[85]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[85]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[85]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[85]]$playerIds
#> $data$games[[1]]$playByPlay[[85]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[85]]$playerIds[[2]]
#> [1] "ncaaf.p.451303"
#> 
#> 
#> $data$games[[1]]$playByPlay[[85]]$playInfo
#> $data$games[[1]]$playByPlay[[85]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[85]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[85]]$clock
#> [1] "12:01"
#> 
#> $data$games[[1]]$playByPlay[[85]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[85]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[85]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[85]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[85]]$yardLine
#> [1] "NEB 6"
#> 
#> $data$games[[1]]$playByPlay[[85]]$yardsToEndzone
#> [1] 94
#> 
#> $data$games[[1]]$playByPlay[[85]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[85]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[86]]
#> $data$games[[1]]$playByPlay[[86]]$playId
#> [1] 98
#> 
#> $data$games[[1]]$playByPlay[[86]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[86]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[86]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[86]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[86]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[86]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 3 yard gain, tackled by [ncaaf.p.451303]"
#> 
#> $data$games[[1]]$playByPlay[[86]]$gamePeriod
#> $data$games[[1]]$playByPlay[[86]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[86]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[86]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[86]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[86]]$playerIds
#> $data$games[[1]]$playByPlay[[86]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[86]]$playerIds[[2]]
#> [1] "ncaaf.p.451303"
#> 
#> 
#> $data$games[[1]]$playByPlay[[86]]$playInfo
#> $data$games[[1]]$playByPlay[[86]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[86]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[86]]$clock
#> [1] "12:34"
#> 
#> $data$games[[1]]$playByPlay[[86]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[86]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[86]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[86]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[86]]$yardLine
#> [1] "NEB 3"
#> 
#> $data$games[[1]]$playByPlay[[86]]$yardsToEndzone
#> [1] 97
#> 
#> $data$games[[1]]$playByPlay[[86]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[86]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[87]]
#> $data$games[[1]]$playByPlay[[87]]$playId
#> [1] 97
#> 
#> $data$games[[1]]$playByPlay[[87]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[87]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[87]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[87]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[87]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[87]]$text
#> [1] "[ncaaf.p.338368] punted for 49 yards. [ncaaf.p.457834] returned punt for 1 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[87]]$gamePeriod
#> $data$games[[1]]$playByPlay[[87]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[87]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[87]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[87]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[87]]$playerIds
#> $data$games[[1]]$playByPlay[[87]]$playerIds[[1]]
#> [1] "ncaaf.p.338368"
#> 
#> $data$games[[1]]$playByPlay[[87]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[87]]$playInfo
#> $data$games[[1]]$playByPlay[[87]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[87]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[87]]$clock
#> [1] "12:46"
#> 
#> $data$games[[1]]$playByPlay[[87]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[87]]$distance
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[87]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[87]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[87]]$yardLine
#> [1] "MICH 47"
#> 
#> $data$games[[1]]$playByPlay[[87]]$yardsToEndzone
#> [1] 53
#> 
#> $data$games[[1]]$playByPlay[[87]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[87]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[88]]
#> $data$games[[1]]$playByPlay[[88]]$playId
#> [1] 96
#> 
#> $data$games[[1]]$playByPlay[[88]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[88]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[88]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[88]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[88]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[88]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.404392] to the right for 1 yard loss, tackled by [ncaaf.p.457838]"
#> 
#> $data$games[[1]]$playByPlay[[88]]$gamePeriod
#> $data$games[[1]]$playByPlay[[88]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[88]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[88]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[88]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[88]]$playerIds
#> $data$games[[1]]$playByPlay[[88]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[88]]$playerIds[[2]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[88]]$playerIds[[3]]
#> [1] "ncaaf.p.457838"
#> 
#> 
#> $data$games[[1]]$playByPlay[[88]]$playInfo
#> $data$games[[1]]$playByPlay[[88]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[88]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[88]]$clock
#> [1] "13:25"
#> 
#> $data$games[[1]]$playByPlay[[88]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[88]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[88]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[88]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[88]]$yardLine
#> [1] "MICH 48"
#> 
#> $data$games[[1]]$playByPlay[[88]]$yardsToEndzone
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[88]]$yards
#> [1] -1
#> 
#> $data$games[[1]]$playByPlay[[88]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[89]]
#> $data$games[[1]]$playByPlay[[89]]$playId
#> [1] 95
#> 
#> $data$games[[1]]$playByPlay[[89]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[89]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[89]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[89]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[89]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[89]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.340496] to the left for 5 yard gain, tackled by [ncaaf.p.457853]"
#> 
#> $data$games[[1]]$playByPlay[[89]]$gamePeriod
#> $data$games[[1]]$playByPlay[[89]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[89]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[89]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[89]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[89]]$playerIds
#> $data$games[[1]]$playByPlay[[89]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[89]]$playerIds[[2]]
#> [1] "ncaaf.p.340496"
#> 
#> $data$games[[1]]$playByPlay[[89]]$playerIds[[3]]
#> [1] "ncaaf.p.457853"
#> 
#> 
#> $data$games[[1]]$playByPlay[[89]]$playInfo
#> $data$games[[1]]$playByPlay[[89]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[89]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[89]]$clock
#> [1] "13:55"
#> 
#> $data$games[[1]]$playByPlay[[89]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[89]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[89]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[89]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[89]]$yardLine
#> [1] "MICH 43"
#> 
#> $data$games[[1]]$playByPlay[[89]]$yardsToEndzone
#> [1] 57
#> 
#> $data$games[[1]]$playByPlay[[89]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[89]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[90]]
#> $data$games[[1]]$playByPlay[[90]]$playId
#> [1] 94
#> 
#> $data$games[[1]]$playByPlay[[90]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[90]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[90]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[90]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[90]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[90]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 2 yard gain, tackled by [ncaaf.p.315007]"
#> 
#> $data$games[[1]]$playByPlay[[90]]$gamePeriod
#> $data$games[[1]]$playByPlay[[90]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[90]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[90]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[90]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[90]]$playerIds
#> $data$games[[1]]$playByPlay[[90]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[90]]$playerIds[[2]]
#> [1] "ncaaf.p.315007"
#> 
#> 
#> $data$games[[1]]$playByPlay[[90]]$playInfo
#> $data$games[[1]]$playByPlay[[90]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[90]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[90]]$clock
#> [1] "14:31"
#> 
#> $data$games[[1]]$playByPlay[[90]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[90]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[90]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[90]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[90]]$yardLine
#> [1] "MICH 41"
#> 
#> $data$games[[1]]$playByPlay[[90]]$yardsToEndzone
#> [1] 59
#> 
#> $data$games[[1]]$playByPlay[[90]]$yards
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[90]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[91]]
#> $data$games[[1]]$playByPlay[[91]]$playId
#> [1] 93
#> 
#> $data$games[[1]]$playByPlay[[91]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[91]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[91]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[91]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[91]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[91]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.323602] to the left for 16 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[91]]$gamePeriod
#> $data$games[[1]]$playByPlay[[91]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[91]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[91]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[91]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[91]]$playerIds
#> $data$games[[1]]$playByPlay[[91]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[91]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> $data$games[[1]]$playByPlay[[91]]$playerIds[[3]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[91]]$playInfo
#> $data$games[[1]]$playByPlay[[91]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[91]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[91]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[91]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[91]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[91]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[91]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[91]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$playByPlay[[91]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[91]]$yards
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[91]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[92]]
#> $data$games[[1]]$playByPlay[[92]]$playId
#> [1] 92
#> 
#> $data$games[[1]]$playByPlay[[92]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[92]]$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[92]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[92]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[92]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[92]]$text
#> [1] "Nebraska kicked off for 63 yards, [ncaaf.p.327425] returned kickoff for no gain"
#> 
#> $data$games[[1]]$playByPlay[[92]]$gamePeriod
#> $data$games[[1]]$playByPlay[[92]]$gamePeriod$shortDisplayName
#> [1] "3rd"
#> 
#> $data$games[[1]]$playByPlay[[92]]$gamePeriod$period
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[92]]$gamePeriod$displayName
#> [1] "3rd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[92]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[92]]$playerIds
#> $data$games[[1]]$playByPlay[[92]]$playerIds[[1]]
#> [1] "ncaaf.p.327425"
#> 
#> 
#> $data$games[[1]]$playByPlay[[92]]$playInfo
#> $data$games[[1]]$playByPlay[[92]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[92]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[92]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[92]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[92]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[92]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[92]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[92]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[92]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[92]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[92]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[93]]
#> $data$games[[1]]$playByPlay[[93]]$playId
#> [1] 90
#> 
#> $data$games[[1]]$playByPlay[[93]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[93]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[93]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[93]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[93]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[93]]$text
#> [1] "End of Half"
#> 
#> $data$games[[1]]$playByPlay[[93]]$gamePeriod
#> $data$games[[1]]$playByPlay[[93]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[93]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[93]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[93]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[93]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[93]]$playInfo
#> $data$games[[1]]$playByPlay[[93]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[93]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$playByPlay[[93]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[93]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[93]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[93]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[93]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[93]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[93]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[93]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[93]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[94]]
#> $data$games[[1]]$playByPlay[[94]]$playId
#> [1] 89
#> 
#> $data$games[[1]]$playByPlay[[94]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[94]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[94]]$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[94]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[94]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[94]]$text
#> [1] "[ncaaf.p.451229] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[94]]$gamePeriod
#> $data$games[[1]]$playByPlay[[94]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[94]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[94]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[94]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[94]]$playerIds
#> $data$games[[1]]$playByPlay[[94]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[94]]$playInfo
#> $data$games[[1]]$playByPlay[[94]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[94]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[94]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[94]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[94]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[94]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[94]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[94]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[94]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[94]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[94]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[95]]
#> $data$games[[1]]$playByPlay[[95]]$playId
#> [1] 88
#> 
#> $data$games[[1]]$playByPlay[[95]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[95]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[95]]$homeScore
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[95]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[95]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[95]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the right for 52 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[95]]$gamePeriod
#> $data$games[[1]]$playByPlay[[95]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[95]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[95]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[95]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[95]]$playerIds
#> $data$games[[1]]$playByPlay[[95]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[95]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[95]]$playInfo
#> $data$games[[1]]$playByPlay[[95]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[95]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[95]]$clock
#> [1] "0:01"
#> 
#> $data$games[[1]]$playByPlay[[95]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[95]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo$homeScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[95]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the right for 52 yard touchdown ([ncaaf.p.451229] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[95]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[95]]$yardLine
#> [1] "NEB 48"
#> 
#> $data$games[[1]]$playByPlay[[95]]$yardsToEndzone
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[95]]$yards
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[95]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[96]]
#> $data$games[[1]]$playByPlay[[96]]$playId
#> [1] 87
#> 
#> $data$games[[1]]$playByPlay[[96]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[96]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[96]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[96]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[96]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[96]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[96]]$gamePeriod
#> $data$games[[1]]$playByPlay[[96]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[96]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[96]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[96]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[96]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[96]]$playInfo
#> $data$games[[1]]$playByPlay[[96]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[96]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[96]]$clock
#> [1] "0:01"
#> 
#> $data$games[[1]]$playByPlay[[96]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[96]]$distance
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[96]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[96]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[96]]$yardLine
#> [1] "NEB 48"
#> 
#> $data$games[[1]]$playByPlay[[96]]$yardsToEndzone
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[96]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[96]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[97]]
#> $data$games[[1]]$playByPlay[[97]]$playId
#> [1] 86
#> 
#> $data$games[[1]]$playByPlay[[97]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[97]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[97]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[97]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[97]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[97]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 5 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[97]]$gamePeriod
#> $data$games[[1]]$playByPlay[[97]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[97]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[97]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[97]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[97]]$playerIds
#> $data$games[[1]]$playByPlay[[97]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[97]]$playerIds[[2]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[97]]$playInfo
#> $data$games[[1]]$playByPlay[[97]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[97]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[97]]$clock
#> [1] "0:23"
#> 
#> $data$games[[1]]$playByPlay[[97]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[97]]$distance
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[97]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[97]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[97]]$yardLine
#> [1] "NEB 43"
#> 
#> $data$games[[1]]$playByPlay[[97]]$yardsToEndzone
#> [1] 57
#> 
#> $data$games[[1]]$playByPlay[[97]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[97]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[98]]
#> $data$games[[1]]$playByPlay[[98]]$playId
#> [1] 85
#> 
#> $data$games[[1]]$playByPlay[[98]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[98]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[98]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[98]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[98]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[98]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[98]]$gamePeriod
#> $data$games[[1]]$playByPlay[[98]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[98]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[98]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[98]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[98]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[98]]$playInfo
#> $data$games[[1]]$playByPlay[[98]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[98]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[98]]$clock
#> [1] "0:23"
#> 
#> $data$games[[1]]$playByPlay[[98]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[98]]$distance
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[98]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[98]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[98]]$yardLine
#> [1] "NEB 43"
#> 
#> $data$games[[1]]$playByPlay[[98]]$yardsToEndzone
#> [1] 57
#> 
#> $data$games[[1]]$playByPlay[[98]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[98]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[99]]
#> $data$games[[1]]$playByPlay[[99]]$playId
#> [1] 84
#> 
#> $data$games[[1]]$playByPlay[[99]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[99]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[99]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[99]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[99]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[99]]$text
#> [1] "[ncaaf.p.333433] rushed up the middle for 3 yard gain, tackled by [ncaaf.p.327412]"
#> 
#> $data$games[[1]]$playByPlay[[99]]$gamePeriod
#> $data$games[[1]]$playByPlay[[99]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[99]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[99]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[99]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[99]]$playerIds
#> $data$games[[1]]$playByPlay[[99]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[99]]$playerIds[[2]]
#> [1] "ncaaf.p.327412"
#> 
#> 
#> $data$games[[1]]$playByPlay[[99]]$playInfo
#> $data$games[[1]]$playByPlay[[99]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[99]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[99]]$clock
#> [1] "1:00"
#> 
#> $data$games[[1]]$playByPlay[[99]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[99]]$distance
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[99]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[99]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[99]]$yardLine
#> [1] "NEB 40"
#> 
#> $data$games[[1]]$playByPlay[[99]]$yardsToEndzone
#> [1] 60
#> 
#> $data$games[[1]]$playByPlay[[99]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[99]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[100]]
#> $data$games[[1]]$playByPlay[[100]]$playId
#> [1] 83
#> 
#> $data$games[[1]]$playByPlay[[100]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[100]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[100]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[100]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[100]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[100]]$text
#> [1] "Nebraska timeout"
#> 
#> $data$games[[1]]$playByPlay[[100]]$gamePeriod
#> $data$games[[1]]$playByPlay[[100]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[100]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[100]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[100]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[100]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[100]]$playInfo
#> $data$games[[1]]$playByPlay[[100]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[100]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[100]]$clock
#> [1] "1:00"
#> 
#> $data$games[[1]]$playByPlay[[100]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[100]]$distance
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[100]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[100]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[100]]$yardLine
#> [1] "NEB 40"
#> 
#> $data$games[[1]]$playByPlay[[100]]$yardsToEndzone
#> [1] 60
#> 
#> $data$games[[1]]$playByPlay[[100]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[100]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[101]]
#> $data$games[[1]]$playByPlay[[101]]$playId
#> [1] 82
#> 
#> $data$games[[1]]$playByPlay[[101]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[101]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[101]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[101]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[101]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[101]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.340505] for 9 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[101]]$gamePeriod
#> $data$games[[1]]$playByPlay[[101]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[101]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[101]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[101]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[101]]$playerIds
#> $data$games[[1]]$playByPlay[[101]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[101]]$playerIds[[2]]
#> [1] "ncaaf.p.340505"
#> 
#> 
#> $data$games[[1]]$playByPlay[[101]]$playInfo
#> $data$games[[1]]$playByPlay[[101]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[101]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[101]]$clock
#> [1] "1:10"
#> 
#> $data$games[[1]]$playByPlay[[101]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[101]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[101]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[101]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[101]]$yardLine
#> [1] "NEB 49"
#> 
#> $data$games[[1]]$playByPlay[[101]]$yardsToEndzone
#> [1] 51
#> 
#> $data$games[[1]]$playByPlay[[101]]$yards
#> [1] -9
#> 
#> $data$games[[1]]$playByPlay[[101]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[102]]
#> $data$games[[1]]$playByPlay[[102]]$playId
#> [1] 81
#> 
#> $data$games[[1]]$playByPlay[[102]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[102]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[102]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[102]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[102]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[102]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457875] to the left for 14 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[102]]$gamePeriod
#> $data$games[[1]]$playByPlay[[102]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[102]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[102]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[102]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[102]]$playerIds
#> $data$games[[1]]$playByPlay[[102]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[102]]$playerIds[[2]]
#> [1] "ncaaf.p.457875"
#> 
#> $data$games[[1]]$playByPlay[[102]]$playerIds[[3]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[102]]$playInfo
#> $data$games[[1]]$playByPlay[[102]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[102]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[102]]$clock
#> [1] "1:29"
#> 
#> $data$games[[1]]$playByPlay[[102]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[102]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[102]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[102]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[102]]$yardLine
#> [1] "NEB 35"
#> 
#> $data$games[[1]]$playByPlay[[102]]$yardsToEndzone
#> [1] 65
#> 
#> $data$games[[1]]$playByPlay[[102]]$yards
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[102]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[103]]
#> $data$games[[1]]$playByPlay[[103]]$playId
#> [1] 80
#> 
#> $data$games[[1]]$playByPlay[[103]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[103]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[103]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[103]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[103]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[103]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333286] to the right for 10 yard gain"
#> 
#> $data$games[[1]]$playByPlay[[103]]$gamePeriod
#> $data$games[[1]]$playByPlay[[103]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[103]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[103]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[103]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[103]]$playerIds
#> $data$games[[1]]$playByPlay[[103]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[103]]$playerIds[[2]]
#> [1] "ncaaf.p.333286"
#> 
#> 
#> $data$games[[1]]$playByPlay[[103]]$playInfo
#> $data$games[[1]]$playByPlay[[103]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[103]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[103]]$clock
#> [1] "1:46"
#> 
#> $data$games[[1]]$playByPlay[[103]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[103]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[103]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[103]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[103]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[103]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[103]]$yards
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[103]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[104]]
#> $data$games[[1]]$playByPlay[[104]]$playId
#> [1] 79
#> 
#> $data$games[[1]]$playByPlay[[104]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[104]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[104]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[104]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[104]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[104]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the left intended for [ncaaf.p.404124]"
#> 
#> $data$games[[1]]$playByPlay[[104]]$gamePeriod
#> $data$games[[1]]$playByPlay[[104]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[104]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[104]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[104]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[104]]$playerIds
#> $data$games[[1]]$playByPlay[[104]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[104]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> 
#> $data$games[[1]]$playByPlay[[104]]$playInfo
#> $data$games[[1]]$playByPlay[[104]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[104]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[104]]$clock
#> [1] "1:51"
#> 
#> $data$games[[1]]$playByPlay[[104]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[104]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[104]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[104]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[104]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[104]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[104]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[104]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[105]]
#> $data$games[[1]]$playByPlay[[105]]$playId
#> [1] 78
#> 
#> $data$games[[1]]$playByPlay[[105]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[105]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[105]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[105]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[105]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[105]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[105]]$gamePeriod
#> $data$games[[1]]$playByPlay[[105]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[105]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[105]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[105]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[105]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[105]]$playInfo
#> $data$games[[1]]$playByPlay[[105]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[105]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[105]]$clock
#> [1] "1:51"
#> 
#> $data$games[[1]]$playByPlay[[105]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[105]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[105]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[105]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[105]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[105]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[105]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[105]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[106]]
#> $data$games[[1]]$playByPlay[[106]]$playId
#> [1] 77
#> 
#> $data$games[[1]]$playByPlay[[106]]$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[106]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[106]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[106]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[106]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[106]]$text
#> [1] "Two-minute warning"
#> 
#> $data$games[[1]]$playByPlay[[106]]$gamePeriod
#> $data$games[[1]]$playByPlay[[106]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[106]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[106]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[106]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[106]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[106]]$playInfo
#> $data$games[[1]]$playByPlay[[106]]$playInfo$playTypeId
#> [1] "TIMEOUT"
#> 
#> $data$games[[1]]$playByPlay[[106]]$playInfo$displayName
#> [1] "Timeout"
#> 
#> 
#> $data$games[[1]]$playByPlay[[106]]$clock
#> [1] "1:51"
#> 
#> $data$games[[1]]$playByPlay[[106]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[106]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[106]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[106]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[106]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[106]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[106]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[106]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[107]]
#> $data$games[[1]]$playByPlay[[107]]$playId
#> [1] 76
#> 
#> $data$games[[1]]$playByPlay[[107]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[107]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[107]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[107]]$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[107]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[107]]$text
#> [1] "[ncaaf.p.333922] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[107]]$gamePeriod
#> $data$games[[1]]$playByPlay[[107]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[107]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[107]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[107]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[107]]$playerIds
#> $data$games[[1]]$playByPlay[[107]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[107]]$playInfo
#> $data$games[[1]]$playByPlay[[107]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[107]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[107]]$clock
#> [1] "1:51"
#> 
#> $data$games[[1]]$playByPlay[[107]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[107]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[107]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[107]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[107]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[107]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[107]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[107]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[108]]
#> $data$games[[1]]$playByPlay[[108]]$playId
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[108]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[108]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[108]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[108]]$awayScore
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[108]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[108]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 75 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[108]]$gamePeriod
#> $data$games[[1]]$playByPlay[[108]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[108]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[108]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[108]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[108]]$playerIds
#> $data$games[[1]]$playByPlay[[108]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> 
#> $data$games[[1]]$playByPlay[[108]]$playInfo
#> $data$games[[1]]$playByPlay[[108]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[108]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[108]]$clock
#> [1] "2:01"
#> 
#> $data$games[[1]]$playByPlay[[108]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[108]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo$awayScore
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[108]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.404392] rushed to the left for 75 yard touchdown ([ncaaf.p.333922] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[108]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[108]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$playByPlay[[108]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[108]]$yards
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[108]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[109]]
#> $data$games[[1]]$playByPlay[[109]]$playId
#> [1] 74
#> 
#> $data$games[[1]]$playByPlay[[109]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[109]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[109]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[109]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[109]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[109]]$text
#> [1] "Nebraska kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[109]]$gamePeriod
#> $data$games[[1]]$playByPlay[[109]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[109]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[109]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[109]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[109]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[109]]$playInfo
#> $data$games[[1]]$playByPlay[[109]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[109]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[109]]$clock
#> [1] "2:01"
#> 
#> $data$games[[1]]$playByPlay[[109]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[109]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[109]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[109]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[109]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[109]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[109]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[109]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[110]]
#> $data$games[[1]]$playByPlay[[110]]$playId
#> [1] 73
#> 
#> $data$games[[1]]$playByPlay[[110]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[110]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[110]]$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[110]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[110]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[110]]$text
#> [1] "[ncaaf.p.451229] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[110]]$gamePeriod
#> $data$games[[1]]$playByPlay[[110]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[110]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[110]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[110]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[110]]$playerIds
#> $data$games[[1]]$playByPlay[[110]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[110]]$playInfo
#> $data$games[[1]]$playByPlay[[110]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[110]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[110]]$clock
#> [1] "2:01"
#> 
#> $data$games[[1]]$playByPlay[[110]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[110]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[110]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[110]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[110]]$yardLine
#> [1] "MICH 1"
#> 
#> $data$games[[1]]$playByPlay[[110]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[110]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[110]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[111]]
#> $data$games[[1]]$playByPlay[[111]]$playId
#> [1] 72
#> 
#> $data$games[[1]]$playByPlay[[111]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[111]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[111]]$homeScore
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[111]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[111]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[111]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] down the middle for 26 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[111]]$gamePeriod
#> $data$games[[1]]$playByPlay[[111]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[111]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[111]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[111]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[111]]$playerIds
#> $data$games[[1]]$playByPlay[[111]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[111]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[111]]$playInfo
#> $data$games[[1]]$playByPlay[[111]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[111]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[111]]$clock
#> [1] "2:07"
#> 
#> $data$games[[1]]$playByPlay[[111]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[111]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo$homeScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[111]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] down the middle for 26 yard touchdown ([ncaaf.p.451229] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[111]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[111]]$yardLine
#> [1] "MICH 26"
#> 
#> $data$games[[1]]$playByPlay[[111]]$yardsToEndzone
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[111]]$yards
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[111]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[112]]
#> $data$games[[1]]$playByPlay[[112]]$playId
#> [1] 71
#> 
#> $data$games[[1]]$playByPlay[[112]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[112]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[112]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[112]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[112]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[112]]$text
#> [1] "[ncaaf.p.333433] rushed to the right for 1 yard gain, tackled by [ncaaf.p.457602]"
#> 
#> $data$games[[1]]$playByPlay[[112]]$gamePeriod
#> $data$games[[1]]$playByPlay[[112]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[112]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[112]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[112]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[112]]$playerIds
#> $data$games[[1]]$playByPlay[[112]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[112]]$playerIds[[2]]
#> [1] "ncaaf.p.457602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[112]]$playInfo
#> $data$games[[1]]$playByPlay[[112]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[112]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[112]]$clock
#> [1] "2:52"
#> 
#> $data$games[[1]]$playByPlay[[112]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[112]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[112]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[112]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[112]]$yardLine
#> [1] "MICH 27"
#> 
#> $data$games[[1]]$playByPlay[[112]]$yardsToEndzone
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[112]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[112]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[113]]
#> $data$games[[1]]$playByPlay[[113]]$playId
#> [1] 70
#> 
#> $data$games[[1]]$playByPlay[[113]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[113]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[113]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[113]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[113]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[113]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 1 yard gain, tackled by [ncaaf.p.333324]"
#> 
#> $data$games[[1]]$playByPlay[[113]]$gamePeriod
#> $data$games[[1]]$playByPlay[[113]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[113]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[113]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[113]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[113]]$playerIds
#> $data$games[[1]]$playByPlay[[113]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[113]]$playerIds[[2]]
#> [1] "ncaaf.p.333324"
#> 
#> 
#> $data$games[[1]]$playByPlay[[113]]$playInfo
#> $data$games[[1]]$playByPlay[[113]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[113]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[113]]$clock
#> [1] "3:35"
#> 
#> $data$games[[1]]$playByPlay[[113]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[113]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[113]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[113]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[113]]$yardLine
#> [1] "MICH 28"
#> 
#> $data$games[[1]]$playByPlay[[113]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[113]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[113]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[114]]
#> $data$games[[1]]$playByPlay[[114]]$playId
#> [1] 69
#> 
#> $data$games[[1]]$playByPlay[[114]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[114]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[114]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[114]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[114]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[114]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the right for 12 yard gain, tackled by [ncaaf.p.457597]"
#> 
#> $data$games[[1]]$playByPlay[[114]]$gamePeriod
#> $data$games[[1]]$playByPlay[[114]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[114]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[114]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[114]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[114]]$playerIds
#> $data$games[[1]]$playByPlay[[114]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[114]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[114]]$playerIds[[3]]
#> [1] "ncaaf.p.457597"
#> 
#> 
#> $data$games[[1]]$playByPlay[[114]]$playInfo
#> $data$games[[1]]$playByPlay[[114]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[114]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[114]]$clock
#> [1] "4:09"
#> 
#> $data$games[[1]]$playByPlay[[114]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[114]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[114]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[114]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[114]]$yardLine
#> [1] "MICH 40"
#> 
#> $data$games[[1]]$playByPlay[[114]]$yardsToEndzone
#> [1] 40
#> 
#> $data$games[[1]]$playByPlay[[114]]$yards
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[114]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[115]]
#> $data$games[[1]]$playByPlay[[115]]$playId
#> [1] 68
#> 
#> $data$games[[1]]$playByPlay[[115]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[115]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[115]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[115]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[115]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[115]]$text
#> [1] "[ncaaf.p.333433] rushed to the right for 7 yard gain, tackled by [ncaaf.p.405652]"
#> 
#> $data$games[[1]]$playByPlay[[115]]$gamePeriod
#> $data$games[[1]]$playByPlay[[115]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[115]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[115]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[115]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[115]]$playerIds
#> $data$games[[1]]$playByPlay[[115]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[115]]$playerIds[[2]]
#> [1] "ncaaf.p.405652"
#> 
#> 
#> $data$games[[1]]$playByPlay[[115]]$playInfo
#> $data$games[[1]]$playByPlay[[115]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[115]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[115]]$clock
#> [1] "4:52"
#> 
#> $data$games[[1]]$playByPlay[[115]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[115]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[115]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[115]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[115]]$yardLine
#> [1] "MICH 47"
#> 
#> $data$games[[1]]$playByPlay[[115]]$yardsToEndzone
#> [1] 47
#> 
#> $data$games[[1]]$playByPlay[[115]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[115]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[116]]
#> $data$games[[1]]$playByPlay[[116]]$playId
#> [1] 67
#> 
#> $data$games[[1]]$playByPlay[[116]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[116]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[116]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[116]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[116]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[116]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the left for 11 yard gain, tackled by [ncaaf.p.333312]"
#> 
#> $data$games[[1]]$playByPlay[[116]]$gamePeriod
#> $data$games[[1]]$playByPlay[[116]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[116]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[116]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[116]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[116]]$playerIds
#> $data$games[[1]]$playByPlay[[116]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[116]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$playByPlay[[116]]$playerIds[[3]]
#> [1] "ncaaf.p.333312"
#> 
#> 
#> $data$games[[1]]$playByPlay[[116]]$playInfo
#> $data$games[[1]]$playByPlay[[116]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[116]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[116]]$clock
#> [1] "5:29"
#> 
#> $data$games[[1]]$playByPlay[[116]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[116]]$distance
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[116]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[116]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[116]]$yardLine
#> [1] "NEB 42"
#> 
#> $data$games[[1]]$playByPlay[[116]]$yardsToEndzone
#> [1] 58
#> 
#> $data$games[[1]]$playByPlay[[116]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[116]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[117]]
#> $data$games[[1]]$playByPlay[[117]]$playId
#> [1] 66
#> 
#> $data$games[[1]]$playByPlay[[117]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[117]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[117]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[117]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[117]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[117]]$text
#> [1] "[ncaaf.p.333433] rushed to the right for 5 yard gain, tackled by [ncaaf.p.451303]"
#> 
#> $data$games[[1]]$playByPlay[[117]]$gamePeriod
#> $data$games[[1]]$playByPlay[[117]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[117]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[117]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[117]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[117]]$playerIds
#> $data$games[[1]]$playByPlay[[117]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[117]]$playerIds[[2]]
#> [1] "ncaaf.p.451303"
#> 
#> 
#> $data$games[[1]]$playByPlay[[117]]$playInfo
#> $data$games[[1]]$playByPlay[[117]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[117]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[117]]$clock
#> [1] "5:58"
#> 
#> $data$games[[1]]$playByPlay[[117]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[117]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[117]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[117]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[117]]$yardLine
#> [1] "NEB 37"
#> 
#> $data$games[[1]]$playByPlay[[117]]$yardsToEndzone
#> [1] 63
#> 
#> $data$games[[1]]$playByPlay[[117]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[117]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[118]]
#> $data$games[[1]]$playByPlay[[118]]$playId
#> [1] 65
#> 
#> $data$games[[1]]$playByPlay[[118]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[118]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[118]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[118]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[118]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[118]]$text
#> [1] "[ncaaf.p.338368] punted for 49 yards. [ncaaf.p.457834] returned punt for 20 yards"
#> 
#> $data$games[[1]]$playByPlay[[118]]$gamePeriod
#> $data$games[[1]]$playByPlay[[118]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[118]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[118]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[118]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[118]]$playerIds
#> $data$games[[1]]$playByPlay[[118]]$playerIds[[1]]
#> [1] "ncaaf.p.338368"
#> 
#> $data$games[[1]]$playByPlay[[118]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[118]]$playInfo
#> $data$games[[1]]$playByPlay[[118]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[118]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[118]]$clock
#> [1] "6:16"
#> 
#> $data$games[[1]]$playByPlay[[118]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[118]]$distance
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[118]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[118]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[118]]$yardLine
#> [1] "MICH 34"
#> 
#> $data$games[[1]]$playByPlay[[118]]$yardsToEndzone
#> [1] 66
#> 
#> $data$games[[1]]$playByPlay[[118]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[118]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[119]]
#> $data$games[[1]]$playByPlay[[119]]$playId
#> [1] 64
#> 
#> $data$games[[1]]$playByPlay[[119]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[119]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[119]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[119]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[119]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[119]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 7 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[119]]$gamePeriod
#> $data$games[[1]]$playByPlay[[119]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[119]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[119]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[119]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[119]]$playerIds
#> $data$games[[1]]$playByPlay[[119]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[119]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[119]]$playInfo
#> $data$games[[1]]$playByPlay[[119]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[119]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[119]]$clock
#> [1] "6:55"
#> 
#> $data$games[[1]]$playByPlay[[119]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[119]]$distance
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[119]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[119]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[119]]$yardLine
#> [1] "MICH 27"
#> 
#> $data$games[[1]]$playByPlay[[119]]$yardsToEndzone
#> [1] 73
#> 
#> $data$games[[1]]$playByPlay[[119]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[119]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[120]]
#> $data$games[[1]]$playByPlay[[120]]$playId
#> [1] 63
#> 
#> $data$games[[1]]$playByPlay[[120]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[120]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[120]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[120]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[120]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[120]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.404392] to the right for 3 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[120]]$gamePeriod
#> $data$games[[1]]$playByPlay[[120]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[120]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[120]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[120]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[120]]$playerIds
#> $data$games[[1]]$playByPlay[[120]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[120]]$playerIds[[2]]
#> [1] "ncaaf.p.404392"
#> 
#> 
#> $data$games[[1]]$playByPlay[[120]]$playInfo
#> $data$games[[1]]$playByPlay[[120]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[120]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[120]]$clock
#> [1] "7:37"
#> 
#> $data$games[[1]]$playByPlay[[120]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[120]]$distance
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[120]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[120]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[120]]$yardLine
#> [1] "MICH 30"
#> 
#> $data$games[[1]]$playByPlay[[120]]$yardsToEndzone
#> [1] 70
#> 
#> $data$games[[1]]$playByPlay[[120]]$yards
#> [1] -3
#> 
#> $data$games[[1]]$playByPlay[[120]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[121]]
#> $data$games[[1]]$playByPlay[[121]]$playId
#> [1] 62
#> 
#> $data$games[[1]]$playByPlay[[121]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[121]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[121]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[121]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[121]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[121]]$text
#> [1] "[ncaaf.p.469436] sacked by [ncaaf.p.333347] for 6 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[121]]$gamePeriod
#> $data$games[[1]]$playByPlay[[121]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[121]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[121]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[121]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[121]]$playerIds
#> $data$games[[1]]$playByPlay[[121]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[121]]$playerIds[[2]]
#> [1] "ncaaf.p.333347"
#> 
#> 
#> $data$games[[1]]$playByPlay[[121]]$playInfo
#> $data$games[[1]]$playByPlay[[121]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[121]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[121]]$clock
#> [1] "8:21"
#> 
#> $data$games[[1]]$playByPlay[[121]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[121]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[121]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[121]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[121]]$yardLine
#> [1] "MICH 36"
#> 
#> $data$games[[1]]$playByPlay[[121]]$yardsToEndzone
#> [1] 64
#> 
#> $data$games[[1]]$playByPlay[[121]]$yards
#> [1] -6
#> 
#> $data$games[[1]]$playByPlay[[121]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[122]]
#> $data$games[[1]]$playByPlay[[122]]$playId
#> [1] 61
#> 
#> $data$games[[1]]$playByPlay[[122]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[122]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[122]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[122]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[122]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[122]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 11 yard gain, tackled by [ncaaf.p.322802]"
#> 
#> $data$games[[1]]$playByPlay[[122]]$gamePeriod
#> $data$games[[1]]$playByPlay[[122]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[122]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[122]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[122]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[122]]$playerIds
#> $data$games[[1]]$playByPlay[[122]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[122]]$playerIds[[2]]
#> [1] "ncaaf.p.322802"
#> 
#> 
#> $data$games[[1]]$playByPlay[[122]]$playInfo
#> $data$games[[1]]$playByPlay[[122]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[122]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[122]]$clock
#> [1] "8:58"
#> 
#> $data$games[[1]]$playByPlay[[122]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[122]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[122]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[122]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[122]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$playByPlay[[122]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[122]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[122]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[123]]
#> $data$games[[1]]$playByPlay[[123]]$playId
#> [1] 60
#> 
#> $data$games[[1]]$playByPlay[[123]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[123]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[123]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[123]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[123]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[123]]$text
#> [1] "Nebraska kicked off for 54 yards, [ncaaf.p.327425] returned kickoff for no gain"
#> 
#> $data$games[[1]]$playByPlay[[123]]$gamePeriod
#> $data$games[[1]]$playByPlay[[123]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[123]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[123]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[123]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[123]]$playerIds
#> $data$games[[1]]$playByPlay[[123]]$playerIds[[1]]
#> [1] "ncaaf.p.327425"
#> 
#> 
#> $data$games[[1]]$playByPlay[[123]]$playInfo
#> $data$games[[1]]$playByPlay[[123]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[123]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[123]]$clock
#> [1] "8:58"
#> 
#> $data$games[[1]]$playByPlay[[123]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[123]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[123]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[123]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[123]]$yardLine
#> [1] "MICH 21"
#> 
#> $data$games[[1]]$playByPlay[[123]]$yardsToEndzone
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[123]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[123]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[124]]
#> $data$games[[1]]$playByPlay[[124]]$playId
#> [1] 59
#> 
#> $data$games[[1]]$playByPlay[[124]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[124]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[124]]$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[124]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[124]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[124]]$text
#> [1] "[ncaaf.p.451229] kicked a 39-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[124]]$gamePeriod
#> $data$games[[1]]$playByPlay[[124]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[124]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[124]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[124]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[124]]$playerIds
#> $data$games[[1]]$playByPlay[[124]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[124]]$playInfo
#> $data$games[[1]]$playByPlay[[124]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[124]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[124]]$clock
#> [1] "9:05"
#> 
#> $data$games[[1]]$playByPlay[[124]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[124]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo$homeScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo$scoreTypeId
#> [1] "FIELD_GOAL"
#> 
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[124]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.451229] kicked a 39-yard field goal"
#> 
#> 
#> $data$games[[1]]$playByPlay[[124]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[124]]$yardLine
#> [1] "MICH 21"
#> 
#> $data$games[[1]]$playByPlay[[124]]$yardsToEndzone
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[124]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[124]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[125]]
#> $data$games[[1]]$playByPlay[[125]]$playId
#> [1] 58
#> 
#> $data$games[[1]]$playByPlay[[125]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[125]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[125]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[125]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[125]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[125]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.327406] and [ncaaf.p.404304] for 7 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[125]]$gamePeriod
#> $data$games[[1]]$playByPlay[[125]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[125]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[125]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[125]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[125]]$playerIds
#> $data$games[[1]]$playByPlay[[125]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[125]]$playerIds[[2]]
#> [1] "ncaaf.p.327406"
#> 
#> $data$games[[1]]$playByPlay[[125]]$playerIds[[3]]
#> [1] "ncaaf.p.404304"
#> 
#> 
#> $data$games[[1]]$playByPlay[[125]]$playInfo
#> $data$games[[1]]$playByPlay[[125]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[125]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[125]]$clock
#> [1] "9:46"
#> 
#> $data$games[[1]]$playByPlay[[125]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[125]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[125]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[125]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[125]]$yardLine
#> [1] "MICH 14"
#> 
#> $data$games[[1]]$playByPlay[[125]]$yardsToEndzone
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[125]]$yards
#> [1] -7
#> 
#> $data$games[[1]]$playByPlay[[125]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[126]]
#> $data$games[[1]]$playByPlay[[126]]$playId
#> [1] 57
#> 
#> $data$games[[1]]$playByPlay[[126]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[126]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[126]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[126]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[126]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[126]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the left for 4 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[126]]$gamePeriod
#> $data$games[[1]]$playByPlay[[126]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[126]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[126]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[126]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[126]]$playerIds
#> $data$games[[1]]$playByPlay[[126]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[126]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[126]]$playerIds[[3]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[126]]$playInfo
#> $data$games[[1]]$playByPlay[[126]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[126]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[126]]$clock
#> [1] "10:24"
#> 
#> $data$games[[1]]$playByPlay[[126]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[126]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[126]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[126]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[126]]$yardLine
#> [1] "MICH 18"
#> 
#> $data$games[[1]]$playByPlay[[126]]$yardsToEndzone
#> [1] 18
#> 
#> $data$games[[1]]$playByPlay[[126]]$yards
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[126]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[127]]
#> $data$games[[1]]$playByPlay[[127]]$playId
#> [1] 56
#> 
#> $data$games[[1]]$playByPlay[[127]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[127]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[127]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[127]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[127]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[127]]$text
#> [1] "[ncaaf.p.333433] rushed up the middle for 3 yard gain, tackled by [ncaaf.p.405415]"
#> 
#> $data$games[[1]]$playByPlay[[127]]$gamePeriod
#> $data$games[[1]]$playByPlay[[127]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[127]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[127]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[127]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[127]]$playerIds
#> $data$games[[1]]$playByPlay[[127]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[127]]$playerIds[[2]]
#> [1] "ncaaf.p.405415"
#> 
#> 
#> $data$games[[1]]$playByPlay[[127]]$playInfo
#> $data$games[[1]]$playByPlay[[127]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[127]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[127]]$clock
#> [1] "11:12"
#> 
#> $data$games[[1]]$playByPlay[[127]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[127]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[127]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[127]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[127]]$yardLine
#> [1] "MICH 21"
#> 
#> $data$games[[1]]$playByPlay[[127]]$yardsToEndzone
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[127]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[127]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[128]]
#> $data$games[[1]]$playByPlay[[128]]$playId
#> [1] 55
#> 
#> $data$games[[1]]$playByPlay[[128]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[128]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[128]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[128]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[128]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[128]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333286] to the left for 21 yard gain, tackled by [ncaaf.p.457602]"
#> 
#> $data$games[[1]]$playByPlay[[128]]$gamePeriod
#> $data$games[[1]]$playByPlay[[128]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[128]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[128]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[128]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[128]]$playerIds
#> $data$games[[1]]$playByPlay[[128]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[128]]$playerIds[[2]]
#> [1] "ncaaf.p.333286"
#> 
#> $data$games[[1]]$playByPlay[[128]]$playerIds[[3]]
#> [1] "ncaaf.p.457602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[128]]$playInfo
#> $data$games[[1]]$playByPlay[[128]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[128]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[128]]$clock
#> [1] "11:50"
#> 
#> $data$games[[1]]$playByPlay[[128]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[128]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[128]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[128]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[128]]$yardLine
#> [1] "MICH 42"
#> 
#> $data$games[[1]]$playByPlay[[128]]$yardsToEndzone
#> [1] 42
#> 
#> $data$games[[1]]$playByPlay[[128]]$yards
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[128]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[129]]
#> $data$games[[1]]$playByPlay[[129]]$playId
#> [1] 54
#> 
#> $data$games[[1]]$playByPlay[[129]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[129]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[129]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[129]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[129]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[129]]$text
#> [1] "[ncaaf.p.461405] rushed to the left for 2 yard gain, tackled by [ncaaf.p.333324]"
#> 
#> $data$games[[1]]$playByPlay[[129]]$gamePeriod
#> $data$games[[1]]$playByPlay[[129]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[129]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[129]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[129]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[129]]$playerIds
#> $data$games[[1]]$playByPlay[[129]]$playerIds[[1]]
#> [1] "ncaaf.p.461405"
#> 
#> $data$games[[1]]$playByPlay[[129]]$playerIds[[2]]
#> [1] "ncaaf.p.333324"
#> 
#> 
#> $data$games[[1]]$playByPlay[[129]]$playInfo
#> $data$games[[1]]$playByPlay[[129]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[129]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[129]]$clock
#> [1] "12:26"
#> 
#> $data$games[[1]]$playByPlay[[129]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[129]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[129]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[129]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[129]]$yardLine
#> [1] "MICH 44"
#> 
#> $data$games[[1]]$playByPlay[[129]]$yardsToEndzone
#> [1] 44
#> 
#> $data$games[[1]]$playByPlay[[129]]$yards
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[129]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[130]]
#> $data$games[[1]]$playByPlay[[130]]$playId
#> [1] 53
#> 
#> $data$games[[1]]$playByPlay[[130]]$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[130]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[130]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[130]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[130]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[130]]$text
#> [1] "Michigan committed 4 yard penalty (Pass Interference)"
#> 
#> $data$games[[1]]$playByPlay[[130]]$gamePeriod
#> $data$games[[1]]$playByPlay[[130]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[130]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[130]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[130]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[130]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[130]]$playInfo
#> $data$games[[1]]$playByPlay[[130]]$playInfo$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[130]]$playInfo$displayName
#> [1] "Penalty"
#> 
#> 
#> $data$games[[1]]$playByPlay[[130]]$clock
#> [1] "12:30"
#> 
#> $data$games[[1]]$playByPlay[[130]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[130]]$distance
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[130]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[130]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[130]]$yardLine
#> [1] "MICH 48"
#> 
#> $data$games[[1]]$playByPlay[[130]]$yardsToEndzone
#> [1] 48
#> 
#> $data$games[[1]]$playByPlay[[130]]$yards
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[130]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[131]]
#> $data$games[[1]]$playByPlay[[131]]$playId
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[131]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[131]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[131]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[131]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[131]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[131]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 4 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[131]]$gamePeriod
#> $data$games[[1]]$playByPlay[[131]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[131]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[131]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[131]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[131]]$playerIds
#> $data$games[[1]]$playByPlay[[131]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[131]]$playerIds[[2]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[131]]$playInfo
#> $data$games[[1]]$playByPlay[[131]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[131]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[131]]$clock
#> [1] "13:08"
#> 
#> $data$games[[1]]$playByPlay[[131]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[131]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[131]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[131]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[131]]$yardLine
#> [1] "NEB 48"
#> 
#> $data$games[[1]]$playByPlay[[131]]$yardsToEndzone
#> [1] 52
#> 
#> $data$games[[1]]$playByPlay[[131]]$yards
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[131]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[132]]
#> $data$games[[1]]$playByPlay[[132]]$playId
#> [1] 51
#> 
#> $data$games[[1]]$playByPlay[[132]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[132]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[132]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[132]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[132]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[132]]$text
#> [1] "[ncaaf.p.469436] rushed for 8 yard gain. [ncaaf.p.469436] fumbled. [ncaaf.p.334637] recovered fumble for no gain"
#> 
#> $data$games[[1]]$playByPlay[[132]]$gamePeriod
#> $data$games[[1]]$playByPlay[[132]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[132]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[132]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[132]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[132]]$playerIds
#> $data$games[[1]]$playByPlay[[132]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[132]]$playerIds[[2]]
#> [1] "ncaaf.p.334637"
#> 
#> 
#> $data$games[[1]]$playByPlay[[132]]$playInfo
#> $data$games[[1]]$playByPlay[[132]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[132]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[132]]$clock
#> [1] "13:19"
#> 
#> $data$games[[1]]$playByPlay[[132]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[132]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[132]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[132]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[132]]$yardLine
#> [1] "MICH 44"
#> 
#> $data$games[[1]]$playByPlay[[132]]$yardsToEndzone
#> [1] 56
#> 
#> $data$games[[1]]$playByPlay[[132]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[132]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[133]]
#> $data$games[[1]]$playByPlay[[133]]$playId
#> [1] 50
#> 
#> $data$games[[1]]$playByPlay[[133]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[133]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[133]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[133]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[133]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[133]]$text
#> [1] "[ncaaf.p.457591] rushed up the middle for 7 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[133]]$gamePeriod
#> $data$games[[1]]$playByPlay[[133]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[133]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[133]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[133]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[133]]$playerIds
#> $data$games[[1]]$playByPlay[[133]]$playerIds[[1]]
#> [1] "ncaaf.p.457591"
#> 
#> $data$games[[1]]$playByPlay[[133]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[133]]$playInfo
#> $data$games[[1]]$playByPlay[[133]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[133]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[133]]$clock
#> [1] "14:00"
#> 
#> $data$games[[1]]$playByPlay[[133]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[133]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[133]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[133]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[133]]$yardLine
#> [1] "MICH 37"
#> 
#> $data$games[[1]]$playByPlay[[133]]$yardsToEndzone
#> [1] 63
#> 
#> $data$games[[1]]$playByPlay[[133]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[133]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[134]]
#> $data$games[[1]]$playByPlay[[134]]$playId
#> [1] 49
#> 
#> $data$games[[1]]$playByPlay[[134]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[134]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[134]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[134]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[134]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[134]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the right intended for [ncaaf.p.323602]"
#> 
#> $data$games[[1]]$playByPlay[[134]]$gamePeriod
#> $data$games[[1]]$playByPlay[[134]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[134]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[134]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[134]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[134]]$playerIds
#> $data$games[[1]]$playByPlay[[134]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[134]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[134]]$playInfo
#> $data$games[[1]]$playByPlay[[134]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[134]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[134]]$clock
#> [1] "14:06"
#> 
#> $data$games[[1]]$playByPlay[[134]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[134]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[134]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[134]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[134]]$yardLine
#> [1] "MICH 37"
#> 
#> $data$games[[1]]$playByPlay[[134]]$yardsToEndzone
#> [1] 63
#> 
#> $data$games[[1]]$playByPlay[[134]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[134]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[135]]
#> $data$games[[1]]$playByPlay[[135]]$playId
#> [1] 48
#> 
#> $data$games[[1]]$playByPlay[[135]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[135]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[135]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[135]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[135]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[135]]$text
#> [1] "[ncaaf.p.471801] punted for 47 yards. [ncaaf.p.403962] returned punt for no gain"
#> 
#> $data$games[[1]]$playByPlay[[135]]$gamePeriod
#> $data$games[[1]]$playByPlay[[135]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[135]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[135]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[135]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[135]]$playerIds
#> $data$games[[1]]$playByPlay[[135]]$playerIds[[1]]
#> [1] "ncaaf.p.471801"
#> 
#> $data$games[[1]]$playByPlay[[135]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> 
#> $data$games[[1]]$playByPlay[[135]]$playInfo
#> $data$games[[1]]$playByPlay[[135]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[135]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[135]]$clock
#> [1] "14:15"
#> 
#> $data$games[[1]]$playByPlay[[135]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[135]]$distance
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[135]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[135]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[135]]$yardLine
#> [1] "NEB 16"
#> 
#> $data$games[[1]]$playByPlay[[135]]$yardsToEndzone
#> [1] 84
#> 
#> $data$games[[1]]$playByPlay[[135]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[135]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[136]]
#> $data$games[[1]]$playByPlay[[136]]$playId
#> [1] 47
#> 
#> $data$games[[1]]$playByPlay[[136]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[136]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[136]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[136]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[136]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[136]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.327406] for 11 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[136]]$gamePeriod
#> $data$games[[1]]$playByPlay[[136]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[136]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[136]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[136]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[136]]$playerIds
#> $data$games[[1]]$playByPlay[[136]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[136]]$playerIds[[2]]
#> [1] "ncaaf.p.327406"
#> 
#> 
#> $data$games[[1]]$playByPlay[[136]]$playInfo
#> $data$games[[1]]$playByPlay[[136]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[136]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[136]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[136]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[136]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[136]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[136]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[136]]$yardLine
#> [1] "NEB 27"
#> 
#> $data$games[[1]]$playByPlay[[136]]$yardsToEndzone
#> [1] 73
#> 
#> $data$games[[1]]$playByPlay[[136]]$yards
#> [1] -11
#> 
#> $data$games[[1]]$playByPlay[[136]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[137]]
#> $data$games[[1]]$playByPlay[[137]]$playId
#> [1] 46
#> 
#> $data$games[[1]]$playByPlay[[137]]$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[137]]$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[137]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[137]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[137]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[137]]$text
#> [1] "Nebraska committed 5 yard penalty (False Start)"
#> 
#> $data$games[[1]]$playByPlay[[137]]$gamePeriod
#> $data$games[[1]]$playByPlay[[137]]$gamePeriod$shortDisplayName
#> [1] "2nd"
#> 
#> $data$games[[1]]$playByPlay[[137]]$gamePeriod$period
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[137]]$gamePeriod$displayName
#> [1] "2nd Quarter"
#> 
#> $data$games[[1]]$playByPlay[[137]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[137]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[137]]$playInfo
#> $data$games[[1]]$playByPlay[[137]]$playInfo$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[137]]$playInfo$displayName
#> [1] "Penalty"
#> 
#> 
#> $data$games[[1]]$playByPlay[[137]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[137]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[137]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[137]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[137]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[137]]$yardLine
#> [1] "NEB 32"
#> 
#> $data$games[[1]]$playByPlay[[137]]$yardsToEndzone
#> [1] 68
#> 
#> $data$games[[1]]$playByPlay[[137]]$yards
#> [1] -5
#> 
#> $data$games[[1]]$playByPlay[[137]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[138]]
#> $data$games[[1]]$playByPlay[[138]]$playId
#> [1] 44
#> 
#> $data$games[[1]]$playByPlay[[138]]$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[138]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[138]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[138]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[138]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[138]]$text
#> [1] "End of 1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[138]]$gamePeriod
#> $data$games[[1]]$playByPlay[[138]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[138]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[138]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[138]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[138]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[138]]$playInfo
#> $data$games[[1]]$playByPlay[[138]]$playInfo$playTypeId
#> [1] "END_OF_PERIOD"
#> 
#> $data$games[[1]]$playByPlay[[138]]$playInfo$displayName
#> [1] "End of Period"
#> 
#> 
#> $data$games[[1]]$playByPlay[[138]]$clock
#> [1] "0:00"
#> 
#> $data$games[[1]]$playByPlay[[138]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[138]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[138]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[138]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[138]]$yardLine
#> [1] "NEB 32"
#> 
#> $data$games[[1]]$playByPlay[[138]]$yardsToEndzone
#> [1] 68
#> 
#> $data$games[[1]]$playByPlay[[138]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[138]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[139]]
#> $data$games[[1]]$playByPlay[[139]]$playId
#> [1] 43
#> 
#> $data$games[[1]]$playByPlay[[139]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[139]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[139]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[139]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[139]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[139]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.457834] to the right for 7 yard gain, tackled by [ncaaf.p.327421]"
#> 
#> $data$games[[1]]$playByPlay[[139]]$gamePeriod
#> $data$games[[1]]$playByPlay[[139]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[139]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[139]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[139]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[139]]$playerIds
#> $data$games[[1]]$playByPlay[[139]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[139]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$playByPlay[[139]]$playerIds[[3]]
#> [1] "ncaaf.p.327421"
#> 
#> 
#> $data$games[[1]]$playByPlay[[139]]$playInfo
#> $data$games[[1]]$playByPlay[[139]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[139]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[139]]$clock
#> [1] "0:07"
#> 
#> $data$games[[1]]$playByPlay[[139]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[139]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[139]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[139]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[139]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[139]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[139]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[139]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[140]]
#> $data$games[[1]]$playByPlay[[140]]$playId
#> [1] 42
#> 
#> $data$games[[1]]$playByPlay[[140]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[140]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[140]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[140]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[140]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[140]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the right intended for [ncaaf.p.333434]"
#> 
#> $data$games[[1]]$playByPlay[[140]]$gamePeriod
#> $data$games[[1]]$playByPlay[[140]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[140]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[140]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[140]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[140]]$playerIds
#> $data$games[[1]]$playByPlay[[140]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[140]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> 
#> $data$games[[1]]$playByPlay[[140]]$playInfo
#> $data$games[[1]]$playByPlay[[140]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[140]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[140]]$clock
#> [1] "0:11"
#> 
#> $data$games[[1]]$playByPlay[[140]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[140]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[140]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[140]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[140]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[140]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[140]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[140]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[141]]
#> $data$games[[1]]$playByPlay[[141]]$playId
#> [1] 41
#> 
#> $data$games[[1]]$playByPlay[[141]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[141]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[141]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[141]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[141]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[141]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[141]]$gamePeriod
#> $data$games[[1]]$playByPlay[[141]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[141]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[141]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[141]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[141]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[141]]$playInfo
#> $data$games[[1]]$playByPlay[[141]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[141]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[141]]$clock
#> [1] "0:11"
#> 
#> $data$games[[1]]$playByPlay[[141]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[141]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[141]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[141]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[141]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[141]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[141]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[141]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[142]]
#> $data$games[[1]]$playByPlay[[142]]$playId
#> [1] 40
#> 
#> $data$games[[1]]$playByPlay[[142]]$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[142]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[142]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[142]]$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[142]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[142]]$text
#> [1] "[ncaaf.p.333922] made PAT"
#> 
#> $data$games[[1]]$playByPlay[[142]]$gamePeriod
#> $data$games[[1]]$playByPlay[[142]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[142]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[142]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[142]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[142]]$playerIds
#> $data$games[[1]]$playByPlay[[142]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[142]]$playInfo
#> $data$games[[1]]$playByPlay[[142]]$playInfo$playTypeId
#> [1] "EXTRA_POINT_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[142]]$playInfo$displayName
#> [1] "Extra Point Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[142]]$clock
#> [1] "0:11"
#> 
#> $data$games[[1]]$playByPlay[[142]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[142]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[142]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[142]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[142]]$yardLine
#> [1] "NEB 1"
#> 
#> $data$games[[1]]$playByPlay[[142]]$yardsToEndzone
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[142]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[142]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[143]]
#> $data$games[[1]]$playByPlay[[143]]$playId
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[143]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[143]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[143]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[143]]$awayScore
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[143]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[143]]$text
#> [1] "[ncaaf.p.469436] rushed up the middle for 37 yard touchdown"
#> 
#> $data$games[[1]]$playByPlay[[143]]$gamePeriod
#> $data$games[[1]]$playByPlay[[143]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[143]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[143]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[143]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[143]]$playerIds
#> $data$games[[1]]$playByPlay[[143]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> 
#> $data$games[[1]]$playByPlay[[143]]$playInfo
#> $data$games[[1]]$playByPlay[[143]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[143]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[143]]$clock
#> [1] "0:17"
#> 
#> $data$games[[1]]$playByPlay[[143]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[143]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo$awayScore
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo$scoreTypeId
#> [1] "TOUCHDOWN"
#> 
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[143]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.469436] rushed up the middle for 37 yard touchdown ([ncaaf.p.333922] made PAT)"
#> 
#> 
#> $data$games[[1]]$playByPlay[[143]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[143]]$yardLine
#> [1] "NEB 37"
#> 
#> $data$games[[1]]$playByPlay[[143]]$yardsToEndzone
#> [1] 37
#> 
#> $data$games[[1]]$playByPlay[[143]]$yards
#> [1] 37
#> 
#> $data$games[[1]]$playByPlay[[143]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[144]]
#> $data$games[[1]]$playByPlay[[144]]$playId
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[144]]$playTypeId
#> [1] "PASS_INTERCEPTED"
#> 
#> $data$games[[1]]$playByPlay[[144]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[144]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[144]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[144]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[144]]$text
#> [1] "[ncaaf.p.457863] pass intercepted to the right. [ncaaf.p.457602] intercepted [ncaaf.p.457863] for no gain"
#> 
#> $data$games[[1]]$playByPlay[[144]]$gamePeriod
#> $data$games[[1]]$playByPlay[[144]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[144]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[144]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[144]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[144]]$playerIds
#> $data$games[[1]]$playByPlay[[144]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[144]]$playerIds[[2]]
#> [1] "ncaaf.p.457602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[144]]$playInfo
#> $data$games[[1]]$playByPlay[[144]]$playInfo$playTypeId
#> [1] "PASS_INTERCEPTED"
#> 
#> $data$games[[1]]$playByPlay[[144]]$playInfo$displayName
#> [1] "Intercepted Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[144]]$clock
#> [1] "0:24"
#> 
#> $data$games[[1]]$playByPlay[[144]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[144]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[144]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[144]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[144]]$yardLine
#> [1] "NEB 34"
#> 
#> $data$games[[1]]$playByPlay[[144]]$yardsToEndzone
#> [1] 66
#> 
#> $data$games[[1]]$playByPlay[[144]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[144]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[145]]
#> $data$games[[1]]$playByPlay[[145]]$playId
#> [1] 37
#> 
#> $data$games[[1]]$playByPlay[[145]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[145]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[145]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[145]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[145]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[145]]$text
#> [1] "[ncaaf.p.333433] rushed up the middle for 3 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[145]]$gamePeriod
#> $data$games[[1]]$playByPlay[[145]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[145]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[145]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[145]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[145]]$playerIds
#> $data$games[[1]]$playByPlay[[145]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[145]]$playerIds[[2]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[145]]$playInfo
#> $data$games[[1]]$playByPlay[[145]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[145]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[145]]$clock
#> [1] "1:00"
#> 
#> $data$games[[1]]$playByPlay[[145]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[145]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[145]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[145]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[145]]$yardLine
#> [1] "NEB 31"
#> 
#> $data$games[[1]]$playByPlay[[145]]$yardsToEndzone
#> [1] 69
#> 
#> $data$games[[1]]$playByPlay[[145]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[145]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[146]]
#> $data$games[[1]]$playByPlay[[146]]$playId
#> [1] 36
#> 
#> $data$games[[1]]$playByPlay[[146]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[146]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[146]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[146]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[146]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[146]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333433] to the right for 8 yard gain, tackled by [ncaaf.p.327412]"
#> 
#> $data$games[[1]]$playByPlay[[146]]$gamePeriod
#> $data$games[[1]]$playByPlay[[146]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[146]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[146]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[146]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[146]]$playerIds
#> $data$games[[1]]$playByPlay[[146]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[146]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[146]]$playerIds[[3]]
#> [1] "ncaaf.p.327412"
#> 
#> 
#> $data$games[[1]]$playByPlay[[146]]$playInfo
#> $data$games[[1]]$playByPlay[[146]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[146]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[146]]$clock
#> [1] "1:33"
#> 
#> $data$games[[1]]$playByPlay[[146]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[146]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[146]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[146]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[146]]$yardLine
#> [1] "NEB 23"
#> 
#> $data$games[[1]]$playByPlay[[146]]$yardsToEndzone
#> [1] 77
#> 
#> $data$games[[1]]$playByPlay[[146]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[146]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[147]]
#> $data$games[[1]]$playByPlay[[147]]$playId
#> [1] 35
#> 
#> $data$games[[1]]$playByPlay[[147]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[147]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[147]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[147]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[147]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[147]]$text
#> [1] "Michigan kicked off for 65 yards, [ncaaf.p.469568] returned kickoff for 23 yards"
#> 
#> $data$games[[1]]$playByPlay[[147]]$gamePeriod
#> $data$games[[1]]$playByPlay[[147]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[147]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[147]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[147]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[147]]$playerIds
#> $data$games[[1]]$playByPlay[[147]]$playerIds[[1]]
#> [1] "ncaaf.p.469568"
#> 
#> 
#> $data$games[[1]]$playByPlay[[147]]$playInfo
#> $data$games[[1]]$playByPlay[[147]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[147]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[147]]$clock
#> [1] "1:38"
#> 
#> $data$games[[1]]$playByPlay[[147]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[147]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[147]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[147]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[147]]$yardLine
#> [1] "NEB 28"
#> 
#> $data$games[[1]]$playByPlay[[147]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[147]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[147]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[148]]
#> $data$games[[1]]$playByPlay[[148]]$playId
#> [1] 34
#> 
#> $data$games[[1]]$playByPlay[[148]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[148]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[148]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[148]]$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[148]]$isScoring
#> [1] TRUE
#> 
#> $data$games[[1]]$playByPlay[[148]]$text
#> [1] "[ncaaf.p.333922] kicked a 46-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[148]]$gamePeriod
#> $data$games[[1]]$playByPlay[[148]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[148]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[148]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[148]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[148]]$playerIds
#> $data$games[[1]]$playByPlay[[148]]$playerIds[[1]]
#> [1] "ncaaf.p.333922"
#> 
#> 
#> $data$games[[1]]$playByPlay[[148]]$playInfo
#> $data$games[[1]]$playByPlay[[148]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[148]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[148]]$clock
#> [1] "1:42"
#> 
#> $data$games[[1]]$playByPlay[[148]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[148]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo$awayScore
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo$scoreTypeId
#> [1] "FIELD_GOAL"
#> 
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo$scoringTeamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[148]]$scoringPlayInfo$text
#> [1] "[ncaaf.p.333922] kicked a 46-yard field goal"
#> 
#> 
#> $data$games[[1]]$playByPlay[[148]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[148]]$yardLine
#> [1] "NEB 28"
#> 
#> $data$games[[1]]$playByPlay[[148]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[148]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[148]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[149]]
#> $data$games[[1]]$playByPlay[[149]]$playId
#> [1] 33
#> 
#> $data$games[[1]]$playByPlay[[149]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[149]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[149]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[149]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[149]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[149]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the right intended for [ncaaf.p.457613]"
#> 
#> $data$games[[1]]$playByPlay[[149]]$gamePeriod
#> $data$games[[1]]$playByPlay[[149]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[149]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[149]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[149]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[149]]$playerIds
#> $data$games[[1]]$playByPlay[[149]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[149]]$playerIds[[2]]
#> [1] "ncaaf.p.457613"
#> 
#> 
#> $data$games[[1]]$playByPlay[[149]]$playInfo
#> $data$games[[1]]$playByPlay[[149]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[149]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[149]]$clock
#> [1] "1:48"
#> 
#> $data$games[[1]]$playByPlay[[149]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[149]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[149]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[149]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[149]]$yardLine
#> [1] "NEB 28"
#> 
#> $data$games[[1]]$playByPlay[[149]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[149]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[149]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[150]]
#> $data$games[[1]]$playByPlay[[150]]$playId
#> [1] 32
#> 
#> $data$games[[1]]$playByPlay[[150]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[150]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[150]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[150]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[150]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[150]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for no gain, tackled by [ncaaf.p.322308]"
#> 
#> $data$games[[1]]$playByPlay[[150]]$gamePeriod
#> $data$games[[1]]$playByPlay[[150]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[150]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[150]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[150]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[150]]$playerIds
#> $data$games[[1]]$playByPlay[[150]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[150]]$playerIds[[2]]
#> [1] "ncaaf.p.322308"
#> 
#> 
#> $data$games[[1]]$playByPlay[[150]]$playInfo
#> $data$games[[1]]$playByPlay[[150]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[150]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[150]]$clock
#> [1] "2:24"
#> 
#> $data$games[[1]]$playByPlay[[150]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[150]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[150]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[150]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[150]]$yardLine
#> [1] "NEB 28"
#> 
#> $data$games[[1]]$playByPlay[[150]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[150]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[150]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[151]]
#> $data$games[[1]]$playByPlay[[151]]$playId
#> [1] 31
#> 
#> $data$games[[1]]$playByPlay[[151]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[151]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[151]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[151]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[151]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[151]]$text
#> [1] "[ncaaf.p.403962] incomplete pass to the right intended for [ncaaf.p.323602]"
#> 
#> $data$games[[1]]$playByPlay[[151]]$gamePeriod
#> $data$games[[1]]$playByPlay[[151]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[151]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[151]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[151]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[151]]$playerIds
#> $data$games[[1]]$playByPlay[[151]]$playerIds[[1]]
#> [1] "ncaaf.p.403962"
#> 
#> $data$games[[1]]$playByPlay[[151]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[151]]$playInfo
#> $data$games[[1]]$playByPlay[[151]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[151]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[151]]$clock
#> [1] "2:32"
#> 
#> $data$games[[1]]$playByPlay[[151]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[151]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[151]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[151]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[151]]$yardLine
#> [1] "NEB 28"
#> 
#> $data$games[[1]]$playByPlay[[151]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[151]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[151]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[152]]
#> $data$games[[1]]$playByPlay[[152]]$playId
#> [1] 30
#> 
#> $data$games[[1]]$playByPlay[[152]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[152]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[152]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[152]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[152]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[152]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.323602] to the left for 11 yard gain, tackled by [ncaaf.p.334637]"
#> 
#> $data$games[[1]]$playByPlay[[152]]$gamePeriod
#> $data$games[[1]]$playByPlay[[152]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[152]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[152]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[152]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[152]]$playerIds
#> $data$games[[1]]$playByPlay[[152]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[152]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> $data$games[[1]]$playByPlay[[152]]$playerIds[[3]]
#> [1] "ncaaf.p.334637"
#> 
#> 
#> $data$games[[1]]$playByPlay[[152]]$playInfo
#> $data$games[[1]]$playByPlay[[152]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[152]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[152]]$clock
#> [1] "2:57"
#> 
#> $data$games[[1]]$playByPlay[[152]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[152]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[152]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[152]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[152]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[152]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[152]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[152]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[153]]
#> $data$games[[1]]$playByPlay[[153]]$playId
#> [1] 29
#> 
#> $data$games[[1]]$playByPlay[[153]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[153]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[153]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[153]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[153]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[153]]$text
#> [1] "[ncaaf.p.469436] incomplete pass to the left intended for [ncaaf.p.457613]"
#> 
#> $data$games[[1]]$playByPlay[[153]]$gamePeriod
#> $data$games[[1]]$playByPlay[[153]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[153]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[153]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[153]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[153]]$playerIds
#> $data$games[[1]]$playByPlay[[153]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[153]]$playerIds[[2]]
#> [1] "ncaaf.p.457613"
#> 
#> 
#> $data$games[[1]]$playByPlay[[153]]$playInfo
#> $data$games[[1]]$playByPlay[[153]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[153]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[153]]$clock
#> [1] "3:08"
#> 
#> $data$games[[1]]$playByPlay[[153]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[153]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[153]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[153]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[153]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[153]]$yardsToEndzone
#> [1] 39
#> 
#> $data$games[[1]]$playByPlay[[153]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[153]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[154]]
#> $data$games[[1]]$playByPlay[[154]]$playId
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[154]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[154]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[154]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[154]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[154]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[154]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.403962] to the right for 16 yard gain, tackled by [ncaaf.p.406379]"
#> 
#> $data$games[[1]]$playByPlay[[154]]$gamePeriod
#> $data$games[[1]]$playByPlay[[154]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[154]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[154]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[154]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[154]]$playerIds
#> $data$games[[1]]$playByPlay[[154]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[154]]$playerIds[[2]]
#> [1] "ncaaf.p.403962"
#> 
#> $data$games[[1]]$playByPlay[[154]]$playerIds[[3]]
#> [1] "ncaaf.p.406379"
#> 
#> 
#> $data$games[[1]]$playByPlay[[154]]$playInfo
#> $data$games[[1]]$playByPlay[[154]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[154]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[154]]$clock
#> [1] "3:37"
#> 
#> $data$games[[1]]$playByPlay[[154]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[154]]$distance
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[154]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[154]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[154]]$yardLine
#> [1] "MICH 45"
#> 
#> $data$games[[1]]$playByPlay[[154]]$yardsToEndzone
#> [1] 55
#> 
#> $data$games[[1]]$playByPlay[[154]]$yards
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[154]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[155]]
#> $data$games[[1]]$playByPlay[[155]]$playId
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[155]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[155]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[155]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[155]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[155]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[155]]$text
#> [1] "[ncaaf.p.404392] rushed to the left for 4 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[155]]$gamePeriod
#> $data$games[[1]]$playByPlay[[155]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[155]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[155]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[155]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[155]]$playerIds
#> $data$games[[1]]$playByPlay[[155]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[155]]$playerIds[[2]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[155]]$playInfo
#> $data$games[[1]]$playByPlay[[155]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[155]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[155]]$clock
#> [1] "4:06"
#> 
#> $data$games[[1]]$playByPlay[[155]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[155]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[155]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[155]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[155]]$yardLine
#> [1] "MICH 41"
#> 
#> $data$games[[1]]$playByPlay[[155]]$yardsToEndzone
#> [1] 59
#> 
#> $data$games[[1]]$playByPlay[[155]]$yards
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[155]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[156]]
#> $data$games[[1]]$playByPlay[[156]]$playId
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[156]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[156]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[156]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[156]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[156]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[156]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.323602] to the left for 12 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[156]]$gamePeriod
#> $data$games[[1]]$playByPlay[[156]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[156]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[156]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[156]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[156]]$playerIds
#> $data$games[[1]]$playByPlay[[156]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[156]]$playerIds[[2]]
#> [1] "ncaaf.p.323602"
#> 
#> $data$games[[1]]$playByPlay[[156]]$playerIds[[3]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[156]]$playInfo
#> $data$games[[1]]$playByPlay[[156]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[156]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[156]]$clock
#> [1] "4:29"
#> 
#> $data$games[[1]]$playByPlay[[156]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[156]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[156]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[156]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[156]]$yardLine
#> [1] "MICH 29"
#> 
#> $data$games[[1]]$playByPlay[[156]]$yardsToEndzone
#> [1] 71
#> 
#> $data$games[[1]]$playByPlay[[156]]$yards
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[156]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[157]]
#> $data$games[[1]]$playByPlay[[157]]$playId
#> [1] 25
#> 
#> $data$games[[1]]$playByPlay[[157]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[157]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[157]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[157]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[157]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[157]]$text
#> [1] "[ncaaf.p.404392] rushed to the right for 3 yard gain, tackled by [ncaaf.p.457880]"
#> 
#> $data$games[[1]]$playByPlay[[157]]$gamePeriod
#> $data$games[[1]]$playByPlay[[157]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[157]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[157]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[157]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[157]]$playerIds
#> $data$games[[1]]$playByPlay[[157]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[157]]$playerIds[[2]]
#> [1] "ncaaf.p.457880"
#> 
#> 
#> $data$games[[1]]$playByPlay[[157]]$playInfo
#> $data$games[[1]]$playByPlay[[157]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[157]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[157]]$clock
#> [1] "5:00"
#> 
#> $data$games[[1]]$playByPlay[[157]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[157]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[157]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[157]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[157]]$yardLine
#> [1] "MICH 26"
#> 
#> $data$games[[1]]$playByPlay[[157]]$yardsToEndzone
#> [1] 74
#> 
#> $data$games[[1]]$playByPlay[[157]]$yards
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[157]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[158]]
#> $data$games[[1]]$playByPlay[[158]]$playId
#> [1] 24
#> 
#> $data$games[[1]]$playByPlay[[158]]$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[158]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[158]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[158]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[158]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[158]]$text
#> [1] "[ncaaf.p.451229] missed a 44-yard field goal"
#> 
#> $data$games[[1]]$playByPlay[[158]]$gamePeriod
#> $data$games[[1]]$playByPlay[[158]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[158]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[158]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[158]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[158]]$playerIds
#> $data$games[[1]]$playByPlay[[158]]$playerIds[[1]]
#> [1] "ncaaf.p.451229"
#> 
#> 
#> $data$games[[1]]$playByPlay[[158]]$playInfo
#> $data$games[[1]]$playByPlay[[158]]$playInfo$playTypeId
#> [1] "FIELD_GOAL_ATTEMPT"
#> 
#> $data$games[[1]]$playByPlay[[158]]$playInfo$displayName
#> [1] "Field Goal Attempt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[158]]$clock
#> [1] "5:09"
#> 
#> $data$games[[1]]$playByPlay[[158]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[158]]$distance
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[158]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[158]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[158]]$yardLine
#> [1] "MICH 26"
#> 
#> $data$games[[1]]$playByPlay[[158]]$yardsToEndzone
#> [1] 26
#> 
#> $data$games[[1]]$playByPlay[[158]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[158]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[159]]
#> $data$games[[1]]$playByPlay[[159]]$playId
#> [1] 23
#> 
#> $data$games[[1]]$playByPlay[[159]]$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[159]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[159]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[159]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[159]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[159]]$text
#> [1] "[ncaaf.p.457863] sacked by [ncaaf.p.333324] for 5 yard loss"
#> 
#> $data$games[[1]]$playByPlay[[159]]$gamePeriod
#> $data$games[[1]]$playByPlay[[159]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[159]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[159]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[159]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[159]]$playerIds
#> $data$games[[1]]$playByPlay[[159]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[159]]$playerIds[[2]]
#> [1] "ncaaf.p.333324"
#> 
#> 
#> $data$games[[1]]$playByPlay[[159]]$playInfo
#> $data$games[[1]]$playByPlay[[159]]$playInfo$playTypeId
#> [1] "SACK"
#> 
#> $data$games[[1]]$playByPlay[[159]]$playInfo$displayName
#> [1] "Sack"
#> 
#> 
#> $data$games[[1]]$playByPlay[[159]]$clock
#> [1] "5:49"
#> 
#> $data$games[[1]]$playByPlay[[159]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[159]]$distance
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[159]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[159]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[159]]$yardLine
#> [1] "MICH 21"
#> 
#> $data$games[[1]]$playByPlay[[159]]$yardsToEndzone
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[159]]$yards
#> [1] -5
#> 
#> $data$games[[1]]$playByPlay[[159]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[160]]
#> $data$games[[1]]$playByPlay[[160]]$playId
#> [1] 22
#> 
#> $data$games[[1]]$playByPlay[[160]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[160]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[160]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[160]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[160]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[160]]$text
#> [1] "[ncaaf.p.333433] rushed up the middle for 2 yard gain, tackled by [ncaaf.p.457602]"
#> 
#> $data$games[[1]]$playByPlay[[160]]$gamePeriod
#> $data$games[[1]]$playByPlay[[160]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[160]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[160]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[160]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[160]]$playerIds
#> $data$games[[1]]$playByPlay[[160]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[160]]$playerIds[[2]]
#> [1] "ncaaf.p.457602"
#> 
#> 
#> $data$games[[1]]$playByPlay[[160]]$playInfo
#> $data$games[[1]]$playByPlay[[160]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[160]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[160]]$clock
#> [1] "6:29"
#> 
#> $data$games[[1]]$playByPlay[[160]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[160]]$distance
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[160]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[160]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[160]]$yardLine
#> [1] "MICH 23"
#> 
#> $data$games[[1]]$playByPlay[[160]]$yardsToEndzone
#> [1] 23
#> 
#> $data$games[[1]]$playByPlay[[160]]$yards
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[160]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[161]]
#> $data$games[[1]]$playByPlay[[161]]$playId
#> [1] 21
#> 
#> $data$games[[1]]$playByPlay[[161]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[161]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[161]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[161]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[161]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[161]]$text
#> [1] "[ncaaf.p.469568] rushed to the left for 1 yard gain, tackled by [ncaaf.p.405415]"
#> 
#> $data$games[[1]]$playByPlay[[161]]$gamePeriod
#> $data$games[[1]]$playByPlay[[161]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[161]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[161]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[161]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[161]]$playerIds
#> $data$games[[1]]$playByPlay[[161]]$playerIds[[1]]
#> [1] "ncaaf.p.469568"
#> 
#> $data$games[[1]]$playByPlay[[161]]$playerIds[[2]]
#> [1] "ncaaf.p.405415"
#> 
#> 
#> $data$games[[1]]$playByPlay[[161]]$playInfo
#> $data$games[[1]]$playByPlay[[161]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[161]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[161]]$clock
#> [1] "7:06"
#> 
#> $data$games[[1]]$playByPlay[[161]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[161]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[161]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[161]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[161]]$yardLine
#> [1] "MICH 24"
#> 
#> $data$games[[1]]$playByPlay[[161]]$yardsToEndzone
#> [1] 24
#> 
#> $data$games[[1]]$playByPlay[[161]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[161]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[162]]
#> $data$games[[1]]$playByPlay[[162]]$playId
#> [1] 20
#> 
#> $data$games[[1]]$playByPlay[[162]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[162]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[162]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[162]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[162]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[162]]$text
#> [1] "[ncaaf.p.333433] rushed to the right for 4 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[162]]$gamePeriod
#> $data$games[[1]]$playByPlay[[162]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[162]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[162]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[162]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[162]]$playerIds
#> $data$games[[1]]$playByPlay[[162]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[162]]$playerIds[[2]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[162]]$playInfo
#> $data$games[[1]]$playByPlay[[162]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[162]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[162]]$clock
#> [1] "7:39"
#> 
#> $data$games[[1]]$playByPlay[[162]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[162]]$distance
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[162]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[162]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[162]]$yardLine
#> [1] "MICH 28"
#> 
#> $data$games[[1]]$playByPlay[[162]]$yardsToEndzone
#> [1] 28
#> 
#> $data$games[[1]]$playByPlay[[162]]$yards
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[162]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[163]]
#> $data$games[[1]]$playByPlay[[163]]$playId
#> [1] 19
#> 
#> $data$games[[1]]$playByPlay[[163]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[163]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[163]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[163]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[163]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[163]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 1 yard gain, tackled by [ncaaf.p.451303]"
#> 
#> $data$games[[1]]$playByPlay[[163]]$gamePeriod
#> $data$games[[1]]$playByPlay[[163]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[163]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[163]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[163]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[163]]$playerIds
#> $data$games[[1]]$playByPlay[[163]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[163]]$playerIds[[2]]
#> [1] "ncaaf.p.451303"
#> 
#> 
#> $data$games[[1]]$playByPlay[[163]]$playInfo
#> $data$games[[1]]$playByPlay[[163]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[163]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[163]]$clock
#> [1] "8:13"
#> 
#> $data$games[[1]]$playByPlay[[163]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[163]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[163]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[163]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[163]]$yardLine
#> [1] "MICH 29"
#> 
#> $data$games[[1]]$playByPlay[[163]]$yardsToEndzone
#> [1] 29
#> 
#> $data$games[[1]]$playByPlay[[163]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[163]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[164]]
#> $data$games[[1]]$playByPlay[[164]]$playId
#> [1] 18
#> 
#> $data$games[[1]]$playByPlay[[164]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[164]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[164]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[164]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[164]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[164]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333433] to the right for 8 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[164]]$gamePeriod
#> $data$games[[1]]$playByPlay[[164]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[164]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[164]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[164]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[164]]$playerIds
#> $data$games[[1]]$playByPlay[[164]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[164]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[164]]$playerIds[[3]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[164]]$playInfo
#> $data$games[[1]]$playByPlay[[164]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[164]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[164]]$clock
#> [1] "8:44"
#> 
#> $data$games[[1]]$playByPlay[[164]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[164]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[164]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[164]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[164]]$yardLine
#> [1] "MICH 37"
#> 
#> $data$games[[1]]$playByPlay[[164]]$yardsToEndzone
#> [1] 37
#> 
#> $data$games[[1]]$playByPlay[[164]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[164]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[165]]
#> $data$games[[1]]$playByPlay[[165]]$playId
#> [1] 17
#> 
#> $data$games[[1]]$playByPlay[[165]]$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[165]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[165]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[165]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[165]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[165]]$text
#> [1] "[ncaaf.p.338368] punted for 24 yards, no return"
#> 
#> $data$games[[1]]$playByPlay[[165]]$gamePeriod
#> $data$games[[1]]$playByPlay[[165]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[165]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[165]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[165]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[165]]$playerIds
#> $data$games[[1]]$playByPlay[[165]]$playerIds[[1]]
#> [1] "ncaaf.p.338368"
#> 
#> 
#> $data$games[[1]]$playByPlay[[165]]$playInfo
#> $data$games[[1]]$playByPlay[[165]]$playInfo$playTypeId
#> [1] "PUNT"
#> 
#> $data$games[[1]]$playByPlay[[165]]$playInfo$displayName
#> [1] "Punt"
#> 
#> 
#> $data$games[[1]]$playByPlay[[165]]$clock
#> [1] "8:55"
#> 
#> $data$games[[1]]$playByPlay[[165]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[165]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[165]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[165]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[165]]$yardLine
#> [1] "MICH 13"
#> 
#> $data$games[[1]]$playByPlay[[165]]$yardsToEndzone
#> [1] 87
#> 
#> $data$games[[1]]$playByPlay[[165]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[165]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[166]]
#> $data$games[[1]]$playByPlay[[166]]$playId
#> [1] 16
#> 
#> $data$games[[1]]$playByPlay[[166]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[166]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[166]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[166]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[166]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[166]]$text
#> [1] "[ncaaf.p.469436] rushed up the middle for 6 yard gain, tackled by [ncaaf.p.322802]"
#> 
#> $data$games[[1]]$playByPlay[[166]]$gamePeriod
#> $data$games[[1]]$playByPlay[[166]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[166]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[166]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[166]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[166]]$playerIds
#> $data$games[[1]]$playByPlay[[166]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[166]]$playerIds[[2]]
#> [1] "ncaaf.p.322802"
#> 
#> 
#> $data$games[[1]]$playByPlay[[166]]$playInfo
#> $data$games[[1]]$playByPlay[[166]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[166]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[166]]$clock
#> [1] "9:35"
#> 
#> $data$games[[1]]$playByPlay[[166]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[166]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[166]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[166]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[166]]$yardLine
#> [1] "MICH 7"
#> 
#> $data$games[[1]]$playByPlay[[166]]$yardsToEndzone
#> [1] 93
#> 
#> $data$games[[1]]$playByPlay[[166]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[166]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[167]]
#> $data$games[[1]]$playByPlay[[167]]$playId
#> [1] 15
#> 
#> $data$games[[1]]$playByPlay[[167]]$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[167]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[167]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[167]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[167]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[167]]$text
#> [1] "Michigan committed 5 yard penalty (False Start)"
#> 
#> $data$games[[1]]$playByPlay[[167]]$gamePeriod
#> $data$games[[1]]$playByPlay[[167]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[167]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[167]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[167]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[167]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[167]]$playInfo
#> $data$games[[1]]$playByPlay[[167]]$playInfo$playTypeId
#> [1] "PENALTY"
#> 
#> $data$games[[1]]$playByPlay[[167]]$playInfo$displayName
#> [1] "Penalty"
#> 
#> 
#> $data$games[[1]]$playByPlay[[167]]$clock
#> [1] "9:49"
#> 
#> $data$games[[1]]$playByPlay[[167]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[167]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[167]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[167]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[167]]$yardLine
#> [1] "MICH 12"
#> 
#> $data$games[[1]]$playByPlay[[167]]$yardsToEndzone
#> [1] 88
#> 
#> $data$games[[1]]$playByPlay[[167]]$yards
#> [1] -5
#> 
#> $data$games[[1]]$playByPlay[[167]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[168]]
#> $data$games[[1]]$playByPlay[[168]]$playId
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[168]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[168]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[168]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[168]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[168]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[168]]$text
#> [1] "[ncaaf.p.469436] passed to [ncaaf.p.457613] to the left for 5 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[168]]$gamePeriod
#> $data$games[[1]]$playByPlay[[168]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[168]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[168]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[168]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[168]]$playerIds
#> $data$games[[1]]$playByPlay[[168]]$playerIds[[1]]
#> [1] "ncaaf.p.469436"
#> 
#> $data$games[[1]]$playByPlay[[168]]$playerIds[[2]]
#> [1] "ncaaf.p.457613"
#> 
#> $data$games[[1]]$playByPlay[[168]]$playerIds[[3]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[168]]$playInfo
#> $data$games[[1]]$playByPlay[[168]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[168]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[168]]$clock
#> [1] "10:37"
#> 
#> $data$games[[1]]$playByPlay[[168]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[168]]$distance
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[168]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[168]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[168]]$yardLine
#> [1] "MICH 7"
#> 
#> $data$games[[1]]$playByPlay[[168]]$yardsToEndzone
#> [1] 93
#> 
#> $data$games[[1]]$playByPlay[[168]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[168]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[169]]
#> $data$games[[1]]$playByPlay[[169]]$playId
#> [1] 13
#> 
#> $data$games[[1]]$playByPlay[[169]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[169]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[169]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[169]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[169]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[169]]$text
#> [1] "[ncaaf.p.404392] rushed up the middle for 2 yard gain, tackled by [ncaaf.p.299700]"
#> 
#> $data$games[[1]]$playByPlay[[169]]$gamePeriod
#> $data$games[[1]]$playByPlay[[169]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[169]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[169]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[169]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[169]]$playerIds
#> $data$games[[1]]$playByPlay[[169]]$playerIds[[1]]
#> [1] "ncaaf.p.404392"
#> 
#> $data$games[[1]]$playByPlay[[169]]$playerIds[[2]]
#> [1] "ncaaf.p.299700"
#> 
#> 
#> $data$games[[1]]$playByPlay[[169]]$playInfo
#> $data$games[[1]]$playByPlay[[169]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[169]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[169]]$clock
#> [1] "11:10"
#> 
#> $data$games[[1]]$playByPlay[[169]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[169]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[169]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[169]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[169]]$yardLine
#> [1] "MICH 5"
#> 
#> $data$games[[1]]$playByPlay[[169]]$yardsToEndzone
#> [1] 95
#> 
#> $data$games[[1]]$playByPlay[[169]]$yards
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[169]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[170]]
#> $data$games[[1]]$playByPlay[[170]]$playId
#> [1] 12
#> 
#> $data$games[[1]]$playByPlay[[170]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[170]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[170]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[170]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[170]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[170]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] down the middle for 1 yard gain, tackled by [ncaaf.p.451303]"
#> 
#> $data$games[[1]]$playByPlay[[170]]$gamePeriod
#> $data$games[[1]]$playByPlay[[170]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[170]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[170]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[170]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[170]]$playerIds
#> $data$games[[1]]$playByPlay[[170]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[170]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[170]]$playerIds[[3]]
#> [1] "ncaaf.p.451303"
#> 
#> 
#> $data$games[[1]]$playByPlay[[170]]$playInfo
#> $data$games[[1]]$playByPlay[[170]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[170]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[170]]$clock
#> [1] "11:16"
#> 
#> $data$games[[1]]$playByPlay[[170]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[170]]$distance
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[170]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[170]]$down
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[170]]$yardLine
#> [1] "MICH 6"
#> 
#> $data$games[[1]]$playByPlay[[170]]$yardsToEndzone
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[170]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[170]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[171]]
#> $data$games[[1]]$playByPlay[[171]]$playId
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[171]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[171]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[171]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[171]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[171]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[171]]$text
#> [1] "[ncaaf.p.333433] rushed up the middle for 1 yard gain, tackled by [ncaaf.p.327406]"
#> 
#> $data$games[[1]]$playByPlay[[171]]$gamePeriod
#> $data$games[[1]]$playByPlay[[171]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[171]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[171]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[171]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[171]]$playerIds
#> $data$games[[1]]$playByPlay[[171]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[171]]$playerIds[[2]]
#> [1] "ncaaf.p.327406"
#> 
#> 
#> $data$games[[1]]$playByPlay[[171]]$playInfo
#> $data$games[[1]]$playByPlay[[171]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[171]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[171]]$clock
#> [1] "11:55"
#> 
#> $data$games[[1]]$playByPlay[[171]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[171]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[171]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[171]]$down
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[171]]$yardLine
#> [1] "MICH 7"
#> 
#> $data$games[[1]]$playByPlay[[171]]$yardsToEndzone
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[171]]$yards
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[171]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[172]]
#> $data$games[[1]]$playByPlay[[172]]$playId
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[172]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[172]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[172]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[172]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[172]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[172]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the right intended for [ncaaf.p.457834]"
#> 
#> $data$games[[1]]$playByPlay[[172]]$gamePeriod
#> $data$games[[1]]$playByPlay[[172]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[172]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[172]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[172]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[172]]$playerIds
#> $data$games[[1]]$playByPlay[[172]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[172]]$playerIds[[2]]
#> [1] "ncaaf.p.457834"
#> 
#> 
#> $data$games[[1]]$playByPlay[[172]]$playInfo
#> $data$games[[1]]$playByPlay[[172]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[172]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[172]]$clock
#> [1] "12:00"
#> 
#> $data$games[[1]]$playByPlay[[172]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[172]]$distance
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[172]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[172]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[172]]$yardLine
#> [1] "MICH 7"
#> 
#> $data$games[[1]]$playByPlay[[172]]$yardsToEndzone
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[172]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[172]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[173]]
#> $data$games[[1]]$playByPlay[[173]]$playId
#> [1] 9
#> 
#> $data$games[[1]]$playByPlay[[173]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[173]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[173]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[173]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[173]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[173]]$text
#> [1] "[ncaaf.p.457834] rushed to the left for 7 yard gain, tackled by [ncaaf.p.474363]"
#> 
#> $data$games[[1]]$playByPlay[[173]]$gamePeriod
#> $data$games[[1]]$playByPlay[[173]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[173]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[173]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[173]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[173]]$playerIds
#> $data$games[[1]]$playByPlay[[173]]$playerIds[[1]]
#> [1] "ncaaf.p.457834"
#> 
#> $data$games[[1]]$playByPlay[[173]]$playerIds[[2]]
#> [1] "ncaaf.p.474363"
#> 
#> 
#> $data$games[[1]]$playByPlay[[173]]$playInfo
#> $data$games[[1]]$playByPlay[[173]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[173]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[173]]$clock
#> [1] "12:33"
#> 
#> $data$games[[1]]$playByPlay[[173]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[173]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[173]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[173]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[173]]$yardLine
#> [1] "MICH 14"
#> 
#> $data$games[[1]]$playByPlay[[173]]$yardsToEndzone
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[173]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[173]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[174]]
#> $data$games[[1]]$playByPlay[[174]]$playId
#> [1] 8
#> 
#> $data$games[[1]]$playByPlay[[174]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[174]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[174]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[174]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[174]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[174]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.404124] to the left for 13 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[174]]$gamePeriod
#> $data$games[[1]]$playByPlay[[174]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[174]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[174]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[174]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[174]]$playerIds
#> $data$games[[1]]$playByPlay[[174]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[174]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> $data$games[[1]]$playByPlay[[174]]$playerIds[[3]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[174]]$playInfo
#> $data$games[[1]]$playByPlay[[174]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[174]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[174]]$clock
#> [1] "13:06"
#> 
#> $data$games[[1]]$playByPlay[[174]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[174]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[174]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[174]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[174]]$yardLine
#> [1] "MICH 27"
#> 
#> $data$games[[1]]$playByPlay[[174]]$yardsToEndzone
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[174]]$yards
#> [1] 13
#> 
#> $data$games[[1]]$playByPlay[[174]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[175]]
#> $data$games[[1]]$playByPlay[[175]]$playId
#> [1] 7
#> 
#> $data$games[[1]]$playByPlay[[175]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[175]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[175]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[175]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[175]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[175]]$text
#> [1] "[ncaaf.p.457863] incomplete pass down the middle intended for [ncaaf.p.404124]"
#> 
#> $data$games[[1]]$playByPlay[[175]]$gamePeriod
#> $data$games[[1]]$playByPlay[[175]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[175]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[175]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[175]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[175]]$playerIds
#> $data$games[[1]]$playByPlay[[175]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[175]]$playerIds[[2]]
#> [1] "ncaaf.p.404124"
#> 
#> 
#> $data$games[[1]]$playByPlay[[175]]$playInfo
#> $data$games[[1]]$playByPlay[[175]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[175]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[175]]$clock
#> [1] "13:25"
#> 
#> $data$games[[1]]$playByPlay[[175]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[175]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[175]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[175]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[175]]$yardLine
#> [1] "MICH 27"
#> 
#> $data$games[[1]]$playByPlay[[175]]$yardsToEndzone
#> [1] 27
#> 
#> $data$games[[1]]$playByPlay[[175]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[175]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[176]]
#> $data$games[[1]]$playByPlay[[176]]$playId
#> [1] 6
#> 
#> $data$games[[1]]$playByPlay[[176]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[176]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[176]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[176]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[176]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[176]]$text
#> [1] "[ncaaf.p.461405] rushed to the right for 11 yard gain, tackled by [ncaaf.p.403634]"
#> 
#> $data$games[[1]]$playByPlay[[176]]$gamePeriod
#> $data$games[[1]]$playByPlay[[176]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[176]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[176]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[176]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[176]]$playerIds
#> $data$games[[1]]$playByPlay[[176]]$playerIds[[1]]
#> [1] "ncaaf.p.461405"
#> 
#> $data$games[[1]]$playByPlay[[176]]$playerIds[[2]]
#> [1] "ncaaf.p.403634"
#> 
#> 
#> $data$games[[1]]$playByPlay[[176]]$playInfo
#> $data$games[[1]]$playByPlay[[176]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[176]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[176]]$clock
#> [1] "13:37"
#> 
#> $data$games[[1]]$playByPlay[[176]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[176]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[176]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[176]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[176]]$yardLine
#> [1] "MICH 38"
#> 
#> $data$games[[1]]$playByPlay[[176]]$yardsToEndzone
#> [1] 38
#> 
#> $data$games[[1]]$playByPlay[[176]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$playByPlay[[176]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[177]]
#> $data$games[[1]]$playByPlay[[177]]$playId
#> [1] 5
#> 
#> $data$games[[1]]$playByPlay[[177]]$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[177]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[177]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[177]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[177]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[177]]$text
#> [1] "[ncaaf.p.457863] passed to [ncaaf.p.333434] to the right for 23 yard gain, tackled by [ncaaf.p.333839]"
#> 
#> $data$games[[1]]$playByPlay[[177]]$gamePeriod
#> $data$games[[1]]$playByPlay[[177]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[177]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[177]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[177]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[177]]$playerIds
#> $data$games[[1]]$playByPlay[[177]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[177]]$playerIds[[2]]
#> [1] "ncaaf.p.333434"
#> 
#> $data$games[[1]]$playByPlay[[177]]$playerIds[[3]]
#> [1] "ncaaf.p.333839"
#> 
#> 
#> $data$games[[1]]$playByPlay[[177]]$playInfo
#> $data$games[[1]]$playByPlay[[177]]$playInfo$playTypeId
#> [1] "PASS"
#> 
#> $data$games[[1]]$playByPlay[[177]]$playInfo$displayName
#> [1] "Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[177]]$clock
#> [1] "14:25"
#> 
#> $data$games[[1]]$playByPlay[[177]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[177]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[177]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[177]]$down
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[177]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[177]]$yardsToEndzone
#> [1] 61
#> 
#> $data$games[[1]]$playByPlay[[177]]$yards
#> [1] 23
#> 
#> $data$games[[1]]$playByPlay[[177]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[178]]
#> $data$games[[1]]$playByPlay[[178]]$playId
#> [1] 4
#> 
#> $data$games[[1]]$playByPlay[[178]]$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[178]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[178]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[178]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[178]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[178]]$text
#> [1] "[ncaaf.p.457863] incomplete pass to the left intended for [ncaaf.p.333433]"
#> 
#> $data$games[[1]]$playByPlay[[178]]$gamePeriod
#> $data$games[[1]]$playByPlay[[178]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[178]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[178]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[178]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[178]]$playerIds
#> $data$games[[1]]$playByPlay[[178]]$playerIds[[1]]
#> [1] "ncaaf.p.457863"
#> 
#> $data$games[[1]]$playByPlay[[178]]$playerIds[[2]]
#> [1] "ncaaf.p.333433"
#> 
#> 
#> $data$games[[1]]$playByPlay[[178]]$playInfo
#> $data$games[[1]]$playByPlay[[178]]$playInfo$playTypeId
#> [1] "PASS_INCOMPLETE"
#> 
#> $data$games[[1]]$playByPlay[[178]]$playInfo$displayName
#> [1] "Incomplete Pass"
#> 
#> 
#> $data$games[[1]]$playByPlay[[178]]$clock
#> [1] "14:33"
#> 
#> $data$games[[1]]$playByPlay[[178]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[178]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[178]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[178]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[178]]$yardLine
#> [1] "NEB 39"
#> 
#> $data$games[[1]]$playByPlay[[178]]$yardsToEndzone
#> [1] 61
#> 
#> $data$games[[1]]$playByPlay[[178]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[178]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[179]]
#> $data$games[[1]]$playByPlay[[179]]$playId
#> [1] 3
#> 
#> $data$games[[1]]$playByPlay[[179]]$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[179]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[179]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[179]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[179]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[179]]$text
#> [1] "[ncaaf.p.333433] rushed to the left for 14 yard gain, tackled by [ncaaf.p.333423]"
#> 
#> $data$games[[1]]$playByPlay[[179]]$gamePeriod
#> $data$games[[1]]$playByPlay[[179]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[179]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[179]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[179]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[179]]$playerIds
#> $data$games[[1]]$playByPlay[[179]]$playerIds[[1]]
#> [1] "ncaaf.p.333433"
#> 
#> $data$games[[1]]$playByPlay[[179]]$playerIds[[2]]
#> [1] "ncaaf.p.333423"
#> 
#> 
#> $data$games[[1]]$playByPlay[[179]]$playInfo
#> $data$games[[1]]$playByPlay[[179]]$playInfo$playTypeId
#> [1] "RUSH"
#> 
#> $data$games[[1]]$playByPlay[[179]]$playInfo$displayName
#> [1] "Rush"
#> 
#> 
#> $data$games[[1]]$playByPlay[[179]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[179]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$playByPlay[[179]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[179]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[179]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[179]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$playByPlay[[179]]$yardsToEndzone
#> [1] 75
#> 
#> $data$games[[1]]$playByPlay[[179]]$yards
#> [1] 14
#> 
#> $data$games[[1]]$playByPlay[[179]]$subPlays
#> list()
#> 
#> 
#> $data$games[[1]]$playByPlay[[180]]
#> $data$games[[1]]$playByPlay[[180]]$playId
#> [1] 2
#> 
#> $data$games[[1]]$playByPlay[[180]]$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[180]]$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[180]]$homeScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[180]]$awayScore
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[180]]$isScoring
#> [1] FALSE
#> 
#> $data$games[[1]]$playByPlay[[180]]$text
#> [1] "Michigan kicked off, touchback"
#> 
#> $data$games[[1]]$playByPlay[[180]]$gamePeriod
#> $data$games[[1]]$playByPlay[[180]]$gamePeriod$shortDisplayName
#> [1] "1st"
#> 
#> $data$games[[1]]$playByPlay[[180]]$gamePeriod$period
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[180]]$gamePeriod$displayName
#> [1] "1st Quarter"
#> 
#> $data$games[[1]]$playByPlay[[180]]$gamePeriod$overtime
#> [1] FALSE
#> 
#> 
#> $data$games[[1]]$playByPlay[[180]]$playerIds
#> list()
#> 
#> $data$games[[1]]$playByPlay[[180]]$playInfo
#> $data$games[[1]]$playByPlay[[180]]$playInfo$playTypeId
#> [1] "KICKOFF"
#> 
#> $data$games[[1]]$playByPlay[[180]]$playInfo$displayName
#> [1] "Kickoff"
#> 
#> 
#> $data$games[[1]]$playByPlay[[180]]$clock
#> [1] "15:00"
#> 
#> $data$games[[1]]$playByPlay[[180]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$playByPlay[[180]]$distance
#> [1] 10
#> 
#> $data$games[[1]]$playByPlay[[180]]$scoringPlayInfo
#> NULL
#> 
#> $data$games[[1]]$playByPlay[[180]]$down
#> [1] 1
#> 
#> $data$games[[1]]$playByPlay[[180]]$yardLine
#> [1] "MICH 35"
#> 
#> $data$games[[1]]$playByPlay[[180]]$yardsToEndzone
#> [1] 65
#> 
#> $data$games[[1]]$playByPlay[[180]]$yards
#> [1] 0
#> 
#> $data$games[[1]]$playByPlay[[180]]$subPlays
#> list()
#> 
#> 
#> 
#> $data$games[[1]]$drives
#> $data$games[[1]]$drives[[1]]
#> $data$games[[1]]$drives[[1]]$driveId
#> [1] 1
#> 
#> $data$games[[1]]$drives[[1]]$numPlays
#> [1] 10
#> 
#> $data$games[[1]]$drives[[1]]$yards
#> [1] 70
#> 
#> $data$games[[1]]$drives[[1]]$duration
#> [1] "3:50"
#> 
#> $data$games[[1]]$drives[[1]]$result
#> [1] "Downs"
#> 
#> $data$games[[1]]$drives[[1]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[1]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[1]]$playList
#> $data$games[[1]]$drives[[1]]$playList[[1]]
#> [1] 2
#> 
#> $data$games[[1]]$drives[[1]]$playList[[2]]
#> [1] 3
#> 
#> $data$games[[1]]$drives[[1]]$playList[[3]]
#> [1] 4
#> 
#> $data$games[[1]]$drives[[1]]$playList[[4]]
#> [1] 5
#> 
#> $data$games[[1]]$drives[[1]]$playList[[5]]
#> [1] 6
#> 
#> $data$games[[1]]$drives[[1]]$playList[[6]]
#> [1] 7
#> 
#> $data$games[[1]]$drives[[1]]$playList[[7]]
#> [1] 8
#> 
#> $data$games[[1]]$drives[[1]]$playList[[8]]
#> [1] 9
#> 
#> $data$games[[1]]$drives[[1]]$playList[[9]]
#> [1] 10
#> 
#> $data$games[[1]]$drives[[1]]$playList[[10]]
#> [1] 11
#> 
#> $data$games[[1]]$drives[[1]]$playList[[11]]
#> [1] 12
#> 
#> 
#> 
#> $data$games[[1]]$drives[[2]]
#> $data$games[[1]]$drives[[2]]$driveId
#> [1] 2
#> 
#> $data$games[[1]]$drives[[2]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[2]]$yards
#> [1] 8
#> 
#> $data$games[[1]]$drives[[2]]$duration
#> [1] "2:26"
#> 
#> $data$games[[1]]$drives[[2]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[2]]$yardLine
#> [1] "MICH 5"
#> 
#> $data$games[[1]]$drives[[2]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[2]]$playList
#> $data$games[[1]]$drives[[2]]$playList[[1]]
#> [1] 13
#> 
#> $data$games[[1]]$drives[[2]]$playList[[2]]
#> [1] 14
#> 
#> $data$games[[1]]$drives[[2]]$playList[[3]]
#> [1] 15
#> 
#> $data$games[[1]]$drives[[2]]$playList[[4]]
#> [1] 16
#> 
#> $data$games[[1]]$drives[[2]]$playList[[5]]
#> [1] 17
#> 
#> 
#> 
#> $data$games[[1]]$drives[[3]]
#> $data$games[[1]]$drives[[3]]$driveId
#> [1] 3
#> 
#> $data$games[[1]]$drives[[3]]$numPlays
#> [1] 7
#> 
#> $data$games[[1]]$drives[[3]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$drives[[3]]$duration
#> [1] "3:44"
#> 
#> $data$games[[1]]$drives[[3]]$result
#> [1] "FG Miss"
#> 
#> $data$games[[1]]$drives[[3]]$yardLine
#> [1] "MICH 37"
#> 
#> $data$games[[1]]$drives[[3]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[3]]$playList
#> $data$games[[1]]$drives[[3]]$playList[[1]]
#> [1] 18
#> 
#> $data$games[[1]]$drives[[3]]$playList[[2]]
#> [1] 19
#> 
#> $data$games[[1]]$drives[[3]]$playList[[3]]
#> [1] 20
#> 
#> $data$games[[1]]$drives[[3]]$playList[[4]]
#> [1] 21
#> 
#> $data$games[[1]]$drives[[3]]$playList[[5]]
#> [1] 22
#> 
#> $data$games[[1]]$drives[[3]]$playList[[6]]
#> [1] 23
#> 
#> $data$games[[1]]$drives[[3]]$playList[[7]]
#> [1] 24
#> 
#> 
#> 
#> $data$games[[1]]$drives[[4]]
#> $data$games[[1]]$drives[[4]]$driveId
#> [1] 4
#> 
#> $data$games[[1]]$drives[[4]]$numPlays
#> [1] 10
#> 
#> $data$games[[1]]$drives[[4]]$yards
#> [1] 46
#> 
#> $data$games[[1]]$drives[[4]]$duration
#> [1] "3:27"
#> 
#> $data$games[[1]]$drives[[4]]$result
#> [1] "FG"
#> 
#> $data$games[[1]]$drives[[4]]$yardLine
#> [1] "MICH 26"
#> 
#> $data$games[[1]]$drives[[4]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[4]]$playList
#> $data$games[[1]]$drives[[4]]$playList[[1]]
#> [1] 25
#> 
#> $data$games[[1]]$drives[[4]]$playList[[2]]
#> [1] 26
#> 
#> $data$games[[1]]$drives[[4]]$playList[[3]]
#> [1] 27
#> 
#> $data$games[[1]]$drives[[4]]$playList[[4]]
#> [1] 28
#> 
#> $data$games[[1]]$drives[[4]]$playList[[5]]
#> [1] 29
#> 
#> $data$games[[1]]$drives[[4]]$playList[[6]]
#> [1] 30
#> 
#> $data$games[[1]]$drives[[4]]$playList[[7]]
#> [1] 31
#> 
#> $data$games[[1]]$drives[[4]]$playList[[8]]
#> [1] 32
#> 
#> $data$games[[1]]$drives[[4]]$playList[[9]]
#> [1] 33
#> 
#> $data$games[[1]]$drives[[4]]$playList[[10]]
#> [1] 34
#> 
#> 
#> 
#> $data$games[[1]]$drives[[5]]
#> $data$games[[1]]$drives[[5]]$driveId
#> [1] 5
#> 
#> $data$games[[1]]$drives[[5]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[5]]$yards
#> [1] 11
#> 
#> $data$games[[1]]$drives[[5]]$duration
#> [1] "1:16"
#> 
#> $data$games[[1]]$drives[[5]]$result
#> [1] "Int"
#> 
#> $data$games[[1]]$drives[[5]]$yardLine
#> [1] "NEB 23"
#> 
#> $data$games[[1]]$drives[[5]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[5]]$playList
#> $data$games[[1]]$drives[[5]]$playList[[1]]
#> [1] 35
#> 
#> $data$games[[1]]$drives[[5]]$playList[[2]]
#> [1] 36
#> 
#> $data$games[[1]]$drives[[5]]$playList[[3]]
#> [1] 37
#> 
#> $data$games[[1]]$drives[[5]]$playList[[4]]
#> [1] 38
#> 
#> 
#> 
#> $data$games[[1]]$drives[[6]]
#> $data$games[[1]]$drives[[6]]$driveId
#> [1] 6
#> 
#> $data$games[[1]]$drives[[6]]$numPlays
#> [1] 1
#> 
#> $data$games[[1]]$drives[[6]]$yards
#> [1] 37
#> 
#> $data$games[[1]]$drives[[6]]$duration
#> [1] "0:06"
#> 
#> $data$games[[1]]$drives[[6]]$result
#> [1] "TD"
#> 
#> $data$games[[1]]$drives[[6]]$yardLine
#> [1] "NEB 37"
#> 
#> $data$games[[1]]$drives[[6]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[6]]$playList
#> $data$games[[1]]$drives[[6]]$playList[[1]]
#> [1] 39
#> 
#> $data$games[[1]]$drives[[6]]$playList[[2]]
#> [1] 40
#> 
#> 
#> 
#> $data$games[[1]]$drives[[7]]
#> $data$games[[1]]$drives[[7]]$driveId
#> [1] 7
#> 
#> $data$games[[1]]$drives[[7]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[7]]$yards
#> [1] -9
#> 
#> $data$games[[1]]$drives[[7]]$duration
#> [1] "1:05"
#> 
#> $data$games[[1]]$drives[[7]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[7]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[7]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[7]]$playList
#> $data$games[[1]]$drives[[7]]$playList[[1]]
#> [1] 41
#> 
#> $data$games[[1]]$drives[[7]]$playList[[2]]
#> [1] 42
#> 
#> $data$games[[1]]$drives[[7]]$playList[[3]]
#> [1] 43
#> 
#> $data$games[[1]]$drives[[7]]$playList[[4]]
#> [1] 44
#> 
#> $data$games[[1]]$drives[[7]]$playList[[5]]
#> [1] 46
#> 
#> $data$games[[1]]$drives[[7]]$playList[[6]]
#> [1] 47
#> 
#> $data$games[[1]]$drives[[7]]$playList[[7]]
#> [1] 48
#> 
#> 
#> 
#> $data$games[[1]]$drives[[8]]
#> $data$games[[1]]$drives[[8]]$driveId
#> [1] 8
#> 
#> $data$games[[1]]$drives[[8]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[8]]$yards
#> [1] 15
#> 
#> $data$games[[1]]$drives[[8]]$duration
#> [1] "0:58"
#> 
#> $data$games[[1]]$drives[[8]]$result
#> [1] "Fumble"
#> 
#> $data$games[[1]]$drives[[8]]$yardLine
#> [1] "MICH 37"
#> 
#> $data$games[[1]]$drives[[8]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[8]]$playList
#> $data$games[[1]]$drives[[8]]$playList[[1]]
#> [1] 49
#> 
#> $data$games[[1]]$drives[[8]]$playList[[2]]
#> [1] 50
#> 
#> $data$games[[1]]$drives[[8]]$playList[[3]]
#> [1] 51
#> 
#> 
#> 
#> $data$games[[1]]$drives[[9]]
#> $data$games[[1]]$drives[[9]]$driveId
#> [1] 9
#> 
#> $data$games[[1]]$drives[[9]]$numPlays
#> [1] 7
#> 
#> $data$games[[1]]$drives[[9]]$yards
#> [1] 31
#> 
#> $data$games[[1]]$drives[[9]]$duration
#> [1] "4:10"
#> 
#> $data$games[[1]]$drives[[9]]$result
#> [1] "FG"
#> 
#> $data$games[[1]]$drives[[9]]$yardLine
#> [1] "NEB 48"
#> 
#> $data$games[[1]]$drives[[9]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[9]]$playList
#> $data$games[[1]]$drives[[9]]$playList[[1]]
#> [1] 52
#> 
#> $data$games[[1]]$drives[[9]]$playList[[2]]
#> [1] 53
#> 
#> $data$games[[1]]$drives[[9]]$playList[[3]]
#> [1] 54
#> 
#> $data$games[[1]]$drives[[9]]$playList[[4]]
#> [1] 55
#> 
#> $data$games[[1]]$drives[[9]]$playList[[5]]
#> [1] 56
#> 
#> $data$games[[1]]$drives[[9]]$playList[[6]]
#> [1] 57
#> 
#> $data$games[[1]]$drives[[9]]$playList[[7]]
#> [1] 58
#> 
#> $data$games[[1]]$drives[[9]]$playList[[8]]
#> [1] 59
#> 
#> 
#> 
#> $data$games[[1]]$drives[[10]]
#> $data$games[[1]]$drives[[10]]$driveId
#> [1] 10
#> 
#> $data$games[[1]]$drives[[10]]$numPlays
#> [1] 4
#> 
#> $data$games[[1]]$drives[[10]]$yards
#> [1] 9
#> 
#> $data$games[[1]]$drives[[10]]$duration
#> [1] "3:00"
#> 
#> $data$games[[1]]$drives[[10]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[10]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$drives[[10]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[10]]$playList
#> $data$games[[1]]$drives[[10]]$playList[[1]]
#> [1] 60
#> 
#> $data$games[[1]]$drives[[10]]$playList[[2]]
#> [1] 61
#> 
#> $data$games[[1]]$drives[[10]]$playList[[3]]
#> [1] 62
#> 
#> $data$games[[1]]$drives[[10]]$playList[[4]]
#> [1] 63
#> 
#> $data$games[[1]]$drives[[10]]$playList[[5]]
#> [1] 64
#> 
#> $data$games[[1]]$drives[[10]]$playList[[6]]
#> [1] 65
#> 
#> 
#> 
#> $data$games[[1]]$drives[[11]]
#> $data$games[[1]]$drives[[11]]$driveId
#> [1] 11
#> 
#> $data$games[[1]]$drives[[11]]$numPlays
#> [1] 7
#> 
#> $data$games[[1]]$drives[[11]]$yards
#> [1] 63
#> 
#> $data$games[[1]]$drives[[11]]$duration
#> [1] "3:57"
#> 
#> $data$games[[1]]$drives[[11]]$result
#> [1] "TD"
#> 
#> $data$games[[1]]$drives[[11]]$yardLine
#> [1] "NEB 37"
#> 
#> $data$games[[1]]$drives[[11]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[11]]$playList
#> $data$games[[1]]$drives[[11]]$playList[[1]]
#> [1] 66
#> 
#> $data$games[[1]]$drives[[11]]$playList[[2]]
#> [1] 67
#> 
#> $data$games[[1]]$drives[[11]]$playList[[3]]
#> [1] 68
#> 
#> $data$games[[1]]$drives[[11]]$playList[[4]]
#> [1] 69
#> 
#> $data$games[[1]]$drives[[11]]$playList[[5]]
#> [1] 70
#> 
#> $data$games[[1]]$drives[[11]]$playList[[6]]
#> [1] 71
#> 
#> $data$games[[1]]$drives[[11]]$playList[[7]]
#> [1] 72
#> 
#> $data$games[[1]]$drives[[11]]$playList[[8]]
#> [1] 73
#> 
#> 
#> 
#> $data$games[[1]]$drives[[12]]
#> $data$games[[1]]$drives[[12]]$driveId
#> [1] 12
#> 
#> $data$games[[1]]$drives[[12]]$numPlays
#> [1] 1
#> 
#> $data$games[[1]]$drives[[12]]$yards
#> [1] 75
#> 
#> $data$games[[1]]$drives[[12]]$duration
#> [1] "0:10"
#> 
#> $data$games[[1]]$drives[[12]]$result
#> [1] "TD"
#> 
#> $data$games[[1]]$drives[[12]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$drives[[12]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[12]]$playList
#> $data$games[[1]]$drives[[12]]$playList[[1]]
#> [1] 74
#> 
#> $data$games[[1]]$drives[[12]]$playList[[2]]
#> [1] 75
#> 
#> $data$games[[1]]$drives[[12]]$playList[[3]]
#> [1] 76
#> 
#> $data$games[[1]]$drives[[12]]$playList[[4]]
#> [1] 77
#> 
#> 
#> 
#> $data$games[[1]]$drives[[13]]
#> $data$games[[1]]$drives[[13]]$driveId
#> [1] 13
#> 
#> $data$games[[1]]$drives[[13]]$numPlays
#> [1] 7
#> 
#> $data$games[[1]]$drives[[13]]$yards
#> [1] 75
#> 
#> $data$games[[1]]$drives[[13]]$duration
#> [1] "1:51"
#> 
#> $data$games[[1]]$drives[[13]]$result
#> [1] "End Half"
#> 
#> $data$games[[1]]$drives[[13]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[13]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[13]]$playList
#> $data$games[[1]]$drives[[13]]$playList[[1]]
#> [1] 78
#> 
#> $data$games[[1]]$drives[[13]]$playList[[2]]
#> [1] 79
#> 
#> $data$games[[1]]$drives[[13]]$playList[[3]]
#> [1] 80
#> 
#> $data$games[[1]]$drives[[13]]$playList[[4]]
#> [1] 81
#> 
#> $data$games[[1]]$drives[[13]]$playList[[5]]
#> [1] 82
#> 
#> $data$games[[1]]$drives[[13]]$playList[[6]]
#> [1] 83
#> 
#> $data$games[[1]]$drives[[13]]$playList[[7]]
#> [1] 84
#> 
#> $data$games[[1]]$drives[[13]]$playList[[8]]
#> [1] 85
#> 
#> $data$games[[1]]$drives[[13]]$playList[[9]]
#> [1] 86
#> 
#> $data$games[[1]]$drives[[13]]$playList[[10]]
#> [1] 87
#> 
#> $data$games[[1]]$drives[[13]]$playList[[11]]
#> [1] 88
#> 
#> $data$games[[1]]$drives[[13]]$playList[[12]]
#> [1] 89
#> 
#> $data$games[[1]]$drives[[13]]$playList[[13]]
#> [1] 90
#> 
#> 
#> 
#> $data$games[[1]]$drives[[14]]
#> $data$games[[1]]$drives[[14]]$driveId
#> [1] 14
#> 
#> $data$games[[1]]$drives[[14]]$numPlays
#> [1] 4
#> 
#> $data$games[[1]]$drives[[14]]$yards
#> [1] 22
#> 
#> $data$games[[1]]$drives[[14]]$duration
#> [1] "2:26"
#> 
#> $data$games[[1]]$drives[[14]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[14]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$drives[[14]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[14]]$playList
#> $data$games[[1]]$drives[[14]]$playList[[1]]
#> [1] 92
#> 
#> $data$games[[1]]$drives[[14]]$playList[[2]]
#> [1] 93
#> 
#> $data$games[[1]]$drives[[14]]$playList[[3]]
#> [1] 94
#> 
#> $data$games[[1]]$drives[[14]]$playList[[4]]
#> [1] 95
#> 
#> $data$games[[1]]$drives[[14]]$playList[[5]]
#> [1] 96
#> 
#> $data$games[[1]]$drives[[14]]$playList[[6]]
#> [1] 97
#> 
#> 
#> 
#> $data$games[[1]]$drives[[15]]
#> $data$games[[1]]$drives[[15]]$driveId
#> [1] 15
#> 
#> $data$games[[1]]$drives[[15]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[15]]$yards
#> [1] 5
#> 
#> $data$games[[1]]$drives[[15]]$duration
#> [1] "2:19"
#> 
#> $data$games[[1]]$drives[[15]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[15]]$yardLine
#> [1] "NEB 3"
#> 
#> $data$games[[1]]$drives[[15]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[15]]$playList
#> $data$games[[1]]$drives[[15]]$playList[[1]]
#> [1] 98
#> 
#> $data$games[[1]]$drives[[15]]$playList[[2]]
#> [1] 99
#> 
#> $data$games[[1]]$drives[[15]]$playList[[3]]
#> [1] 100
#> 
#> $data$games[[1]]$drives[[15]]$playList[[4]]
#> [1] 101
#> 
#> $data$games[[1]]$drives[[15]]$playList[[5]]
#> [1] 102
#> 
#> 
#> 
#> $data$games[[1]]$drives[[16]]
#> $data$games[[1]]$drives[[16]]$driveId
#> [1] 16
#> 
#> $data$games[[1]]$drives[[16]]$numPlays
#> [1] 8
#> 
#> $data$games[[1]]$drives[[16]]$yards
#> [1] 22
#> 
#> $data$games[[1]]$drives[[16]]$duration
#> [1] "2:32"
#> 
#> $data$games[[1]]$drives[[16]]$result
#> [1] "FG"
#> 
#> $data$games[[1]]$drives[[16]]$yardLine
#> [1] "MICH 40"
#> 
#> $data$games[[1]]$drives[[16]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[16]]$playList
#> $data$games[[1]]$drives[[16]]$playList[[1]]
#> [1] 103
#> 
#> $data$games[[1]]$drives[[16]]$playList[[2]]
#> [1] 104
#> 
#> $data$games[[1]]$drives[[16]]$playList[[3]]
#> [1] 105
#> 
#> $data$games[[1]]$drives[[16]]$playList[[4]]
#> [1] 106
#> 
#> $data$games[[1]]$drives[[16]]$playList[[5]]
#> [1] 107
#> 
#> $data$games[[1]]$drives[[16]]$playList[[6]]
#> [1] 108
#> 
#> $data$games[[1]]$drives[[16]]$playList[[7]]
#> [1] 109
#> 
#> $data$games[[1]]$drives[[16]]$playList[[8]]
#> [1] 110
#> 
#> 
#> 
#> $data$games[[1]]$drives[[17]]
#> $data$games[[1]]$drives[[17]]$driveId
#> [1] 17
#> 
#> $data$games[[1]]$drives[[17]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[17]]$yards
#> [1] -6
#> 
#> $data$games[[1]]$drives[[17]]$duration
#> [1] "1:31"
#> 
#> $data$games[[1]]$drives[[17]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[17]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[17]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[17]]$playList
#> $data$games[[1]]$drives[[17]]$playList[[1]]
#> [1] 111
#> 
#> $data$games[[1]]$drives[[17]]$playList[[2]]
#> [1] 112
#> 
#> $data$games[[1]]$drives[[17]]$playList[[3]]
#> [1] 113
#> 
#> $data$games[[1]]$drives[[17]]$playList[[4]]
#> [1] 114
#> 
#> $data$games[[1]]$drives[[17]]$playList[[5]]
#> [1] 115
#> 
#> 
#> 
#> $data$games[[1]]$drives[[18]]
#> $data$games[[1]]$drives[[18]]$driveId
#> [1] 18
#> 
#> $data$games[[1]]$drives[[18]]$numPlays
#> [1] 2
#> 
#> $data$games[[1]]$drives[[18]]$yards
#> [1] 62
#> 
#> $data$games[[1]]$drives[[18]]$duration
#> [1] "0:32"
#> 
#> $data$games[[1]]$drives[[18]]$result
#> [1] "TD"
#> 
#> $data$games[[1]]$drives[[18]]$yardLine
#> [1] "MICH 38"
#> 
#> $data$games[[1]]$drives[[18]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[18]]$playList
#> $data$games[[1]]$drives[[18]]$playList[[1]]
#> [1] 116
#> 
#> $data$games[[1]]$drives[[18]]$playList[[2]]
#> [1] 117
#> 
#> $data$games[[1]]$drives[[18]]$playList[[3]]
#> [1] 118
#> 
#> 
#> 
#> $data$games[[1]]$drives[[19]]
#> $data$games[[1]]$drives[[19]]$driveId
#> [1] 19
#> 
#> $data$games[[1]]$drives[[19]]$numPlays
#> [1] 13
#> 
#> $data$games[[1]]$drives[[19]]$yards
#> [1] 75
#> 
#> $data$games[[1]]$drives[[19]]$duration
#> [1] "5:44"
#> 
#> $data$games[[1]]$drives[[19]]$result
#> [1] "FG"
#> 
#> $data$games[[1]]$drives[[19]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[19]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[19]]$playList
#> $data$games[[1]]$drives[[19]]$playList[[1]]
#> [1] 119
#> 
#> $data$games[[1]]$drives[[19]]$playList[[2]]
#> [1] 120
#> 
#> $data$games[[1]]$drives[[19]]$playList[[3]]
#> [1] 121
#> 
#> $data$games[[1]]$drives[[19]]$playList[[4]]
#> [1] 122
#> 
#> $data$games[[1]]$drives[[19]]$playList[[5]]
#> [1] 123
#> 
#> $data$games[[1]]$drives[[19]]$playList[[6]]
#> [1] 124
#> 
#> $data$games[[1]]$drives[[19]]$playList[[7]]
#> [1] 125
#> 
#> $data$games[[1]]$drives[[19]]$playList[[8]]
#> [1] 126
#> 
#> $data$games[[1]]$drives[[19]]$playList[[9]]
#> [1] 127
#> 
#> $data$games[[1]]$drives[[19]]$playList[[10]]
#> [1] 128
#> 
#> $data$games[[1]]$drives[[19]]$playList[[11]]
#> [1] 129
#> 
#> $data$games[[1]]$drives[[19]]$playList[[12]]
#> [1] 130
#> 
#> $data$games[[1]]$drives[[19]]$playList[[13]]
#> [1] 131
#> 
#> $data$games[[1]]$drives[[19]]$playList[[14]]
#> [1] 132
#> 
#> $data$games[[1]]$drives[[19]]$playList[[15]]
#> [1] 134
#> 
#> 
#> 
#> $data$games[[1]]$drives[[20]]
#> $data$games[[1]]$drives[[20]]$driveId
#> [1] 20
#> 
#> $data$games[[1]]$drives[[20]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[20]]$yards
#> [1] 6
#> 
#> $data$games[[1]]$drives[[20]]$duration
#> [1] "0:51"
#> 
#> $data$games[[1]]$drives[[20]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[20]]$yardLine
#> [1] "MICH 25"
#> 
#> $data$games[[1]]$drives[[20]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[20]]$playList
#> $data$games[[1]]$drives[[20]]$playList[[1]]
#> [1] 135
#> 
#> $data$games[[1]]$drives[[20]]$playList[[2]]
#> [1] 136
#> 
#> $data$games[[1]]$drives[[20]]$playList[[3]]
#> [1] 137
#> 
#> $data$games[[1]]$drives[[20]]$playList[[4]]
#> [1] 138
#> 
#> $data$games[[1]]$drives[[20]]$playList[[5]]
#> [1] 139
#> 
#> 
#> 
#> $data$games[[1]]$drives[[21]]
#> $data$games[[1]]$drives[[21]]$driveId
#> [1] 21
#> 
#> $data$games[[1]]$drives[[21]]$numPlays
#> [1] 3
#> 
#> $data$games[[1]]$drives[[21]]$yards
#> [1] -5
#> 
#> $data$games[[1]]$drives[[21]]$duration
#> [1] "1:25"
#> 
#> $data$games[[1]]$drives[[21]]$result
#> [1] "Punt"
#> 
#> $data$games[[1]]$drives[[21]]$yardLine
#> [1] "NEB 29"
#> 
#> $data$games[[1]]$drives[[21]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[21]]$playList
#> $data$games[[1]]$drives[[21]]$playList[[1]]
#> [1] 140
#> 
#> $data$games[[1]]$drives[[21]]$playList[[2]]
#> [1] 141
#> 
#> $data$games[[1]]$drives[[21]]$playList[[3]]
#> [1] 142
#> 
#> $data$games[[1]]$drives[[21]]$playList[[4]]
#> [1] 143
#> 
#> 
#> 
#> $data$games[[1]]$drives[[22]]
#> $data$games[[1]]$drives[[22]]$driveId
#> [1] 22
#> 
#> $data$games[[1]]$drives[[22]]$numPlays
#> [1] 16
#> 
#> $data$games[[1]]$drives[[22]]$yards
#> [1] 77
#> 
#> $data$games[[1]]$drives[[22]]$duration
#> [1] "8:46"
#> 
#> $data$games[[1]]$drives[[22]]$result
#> [1] "FG"
#> 
#> $data$games[[1]]$drives[[22]]$yardLine
#> [1] "MICH 20"
#> 
#> $data$games[[1]]$drives[[22]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[22]]$playList
#> $data$games[[1]]$drives[[22]]$playList[[1]]
#> [1] 144
#> 
#> $data$games[[1]]$drives[[22]]$playList[[2]]
#> [1] 145
#> 
#> $data$games[[1]]$drives[[22]]$playList[[3]]
#> [1] 146
#> 
#> $data$games[[1]]$drives[[22]]$playList[[4]]
#> [1] 147
#> 
#> $data$games[[1]]$drives[[22]]$playList[[5]]
#> [1] 148
#> 
#> $data$games[[1]]$drives[[22]]$playList[[6]]
#> [1] 149
#> 
#> $data$games[[1]]$drives[[22]]$playList[[7]]
#> [1] 150
#> 
#> $data$games[[1]]$drives[[22]]$playList[[8]]
#> [1] 151
#> 
#> $data$games[[1]]$drives[[22]]$playList[[9]]
#> [1] 152
#> 
#> $data$games[[1]]$drives[[22]]$playList[[10]]
#> [1] 153
#> 
#> $data$games[[1]]$drives[[22]]$playList[[11]]
#> [1] 154
#> 
#> $data$games[[1]]$drives[[22]]$playList[[12]]
#> [1] 155
#> 
#> $data$games[[1]]$drives[[22]]$playList[[13]]
#> [1] 156
#> 
#> $data$games[[1]]$drives[[22]]$playList[[14]]
#> [1] 157
#> 
#> $data$games[[1]]$drives[[22]]$playList[[15]]
#> [1] 158
#> 
#> $data$games[[1]]$drives[[22]]$playList[[16]]
#> [1] 159
#> 
#> $data$games[[1]]$drives[[22]]$playList[[17]]
#> [1] 160
#> 
#> 
#> 
#> $data$games[[1]]$drives[[23]]
#> $data$games[[1]]$drives[[23]]$driveId
#> [1] 23
#> 
#> $data$games[[1]]$drives[[23]]$numPlays
#> [1] 10
#> 
#> $data$games[[1]]$drives[[23]]$yards
#> [1] 75
#> 
#> $data$games[[1]]$drives[[23]]$duration
#> [1] "2:21"
#> 
#> $data$games[[1]]$drives[[23]]$result
#> [1] "TD"
#> 
#> $data$games[[1]]$drives[[23]]$yardLine
#> [1] "NEB 25"
#> 
#> $data$games[[1]]$drives[[23]]$teamId
#> [1] "ncaaf.t.23"
#> 
#> $data$games[[1]]$drives[[23]]$playList
#> $data$games[[1]]$drives[[23]]$playList[[1]]
#> [1] 161
#> 
#> $data$games[[1]]$drives[[23]]$playList[[2]]
#> [1] 162
#> 
#> $data$games[[1]]$drives[[23]]$playList[[3]]
#> [1] 163
#> 
#> $data$games[[1]]$drives[[23]]$playList[[4]]
#> [1] 164
#> 
#> $data$games[[1]]$drives[[23]]$playList[[5]]
#> [1] 165
#> 
#> $data$games[[1]]$drives[[23]]$playList[[6]]
#> [1] 166
#> 
#> $data$games[[1]]$drives[[23]]$playList[[7]]
#> [1] 167
#> 
#> $data$games[[1]]$drives[[23]]$playList[[8]]
#> [1] 168
#> 
#> $data$games[[1]]$drives[[23]]$playList[[9]]
#> [1] 169
#> 
#> $data$games[[1]]$drives[[23]]$playList[[10]]
#> [1] 170
#> 
#> $data$games[[1]]$drives[[23]]$playList[[11]]
#> [1] 171
#> 
#> $data$games[[1]]$drives[[23]]$playList[[12]]
#> [1] 172
#> 
#> $data$games[[1]]$drives[[23]]$playList[[13]]
#> [1] 173
#> 
#> $data$games[[1]]$drives[[23]]$playList[[14]]
#> [1] 174
#> 
#> $data$games[[1]]$drives[[23]]$playList[[15]]
#> [1] 175
#> 
#> 
#> 
#> $data$games[[1]]$drives[[24]]
#> $data$games[[1]]$drives[[24]]$driveId
#> [1] 24
#> 
#> $data$games[[1]]$drives[[24]]$numPlays
#> [1] 4
#> 
#> $data$games[[1]]$drives[[24]]$yards
#> [1] 7
#> 
#> $data$games[[1]]$drives[[24]]$duration
#> [1] "1:33"
#> 
#> $data$games[[1]]$drives[[24]]$result
#> [1] "End Reg"
#> 
#> $data$games[[1]]$drives[[24]]$yardLine
#> [1] "NEB 45"
#> 
#> $data$games[[1]]$drives[[24]]$teamId
#> [1] "ncaaf.t.29"
#> 
#> $data$games[[1]]$drives[[24]]$playList
#> $data$games[[1]]$drives[[24]]$playList[[1]]
#> [1] 176
#> 
#> $data$games[[1]]$drives[[24]]$playList[[2]]
#> [1] 177
#> 
#> $data$games[[1]]$drives[[24]]$playList[[3]]
#> [1] 178
#> 
#> $data$games[[1]]$drives[[24]]$playList[[4]]
#> [1] 179
#> 
#> $data$games[[1]]$drives[[24]]$playList[[5]]
#> [1] 180
#> 
#> $data$games[[1]]$drives[[24]]$playList[[6]]
#> [1] 181
#> 
#> $data$games[[1]]$drives[[24]]$playList[[7]]
#> [1] 182
#> 
#> $data$games[[1]]$drives[[24]]$playList[[8]]
#> [1] 183
#> 
#> $data$games[[1]]$drives[[24]]$playList[[9]]
#> [1] 184
#> 
#> 
#> 
#> 
#> 
#> 
#> 
#> $extensions
#> named list()
#> 
# }
```

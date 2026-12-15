# **Load ESPN college football player tackles from the SportsDataverse data repo**

Loads season-level tackles, one row per defender and team: solo tackles,
assists, tackle points and the player's share of the defense's scrimmage
tackle points. Needs ESPN play participants (tackler and assist ids), so
the files start in 2014; `position_group` is null when no participant
carried a position. Published to the `espn_cfb_usage_tackles` release
tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_tackles(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2014 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2014)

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
| season | integer | Season the rows were summed over, keyed by the season's starting calendar year – the same season stamp the released play-by-play carries. |
| def_pos_team_id | integer | ESPN team id of the tackler's own team (his game-roster team, else the play's defense); joins to the ESPN teams dataset on team_id. |
| def_pos_team | character | Display name of the tackler's own team – the team the game roster lists him under (a punt-coverage tackle or a tackle after a turnover belongs to the play's offense), else the play's defense. |
| player_id | integer | ESPN athlete id of the player; null when the play-by-play named the player without an id (the row is then keyed on the name). |
| player_name | character | Player display name, as carried on the play-by-play participants; the season row carries the most frequent non-null name over his games, so a renamed player with a player_id keeps one row per team (a row with no player_id is keyed on its name, so a rename there splits it). |
| position_group | character | Position group of the player (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...) resolved from the play participants' ESPN position ids; null when no participant row carried a position for the player; the season row carries his most frequent non-null group, so a game with no group does not split his season. |
| tackles | integer | Solo tackles credited to the player in the play participants (tackler_player_ids). |
| assists | integer | Assisted tackles credited to the player in the play participants (assisted_by_player_ids). |
| scrimmage_tackle_points | double | tackle_points (tackles plus 0.5 times assists) earned on the defense's own standing scrimmage snaps only – kickoff, punt and field-goal coverage, plays a penalty wiped out and tackles after a turnover are excluded; tackle_share's numerator. |
| tackle_points | double | tackles plus 0.5 times assists. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| team_tackle_points | double | tackle_points summed over every player on the team for the season, special-teams and post-turnover tackles included; tackle_share's denominator is the scrimmage-only total. |
| team_scrimmage_tackle_points | double | scrimmage_tackle_points summed over every player credited to the defense for the season; tackle_share's denominator. |
| tackle_share | double | scrimmage_tackle_points / team_scrimmage_tackle_points: the player's share of the defense's tackle points on its own standing scrimmage snaps – kickoff, punt and field-goal coverage, plays a penalty wiped out and the offense's tackles after a turnover are left out; null when the defense has none. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_tackles(2024))
#> ── ESPN college football player tackles from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-15 16:21:45 UTC
#> # A tibble: 8,254 × 14
#>    season def_pos_team_id def_pos_team      player_id player_name position_group
#>     <int>           <int> <chr>                 <int> <chr>       <chr>         
#>  1   2024              48 Delaware Blue He…   4427461 Tyron Herr… DB            
#>  2   2024              48 Delaware Blue He…   4431151 Keyshawn H… DL            
#>  3   2024              48 Delaware Blue He…   4431371 Jason Scott DB            
#>  4   2024              48 Delaware Blue He…   4571936 Ethan Saun… DL            
#>  5   2024              48 Delaware Blue He…   4600389 Nate Evans  DB            
#>  6   2024              48 Delaware Blue He…   4694312 Dillon Tra… LB            
#>  7   2024              48 Delaware Blue He…   4694325 Jack Hall   DL            
#>  8   2024              48 Delaware Blue He…   4698346 Alex Villas DB            
#>  9   2024              48 Delaware Blue He…   4838688 Blake Matt… LB            
#> 10   2024              48 Delaware Blue He…   4921274 Kion Wright DL            
#> # ℹ 8,244 more rows
#> # ℹ 8 more variables: tackles <int>, assists <int>,
#> #   scrimmage_tackle_points <dbl>, tackle_points <dbl>, games <int>,
#> #   team_tackle_points <dbl>, team_scrimmage_tackle_points <dbl>,
#> #   tackle_share <dbl>
# }
```

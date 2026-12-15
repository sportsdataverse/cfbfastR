# **Load ESPN college football position group tackles from the SportsDataverse data repo**

Loads season-level tackles, one row per defensive position group and
team, the group totals of
[`load_cfb_usage_tackles()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_tackles.md).
Needs ESPN play participants with player positions, so the files start
in 2014. Published to the `espn_cfb_usage_position_group_tackles`
release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_usage_position_group_tackles(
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
| position_group | character | Position group the row sums (QB, RB, WR, TE, OL, DL, LB, DB, K, P, ...), resolved from the play participants' ESPN position ids; null collects the players whose participant rows carried no position. |
| tackles | integer | Solo tackles credited to the position group in the play participants (tackler_player_ids). |
| assists | integer | Assisted tackles credited to the position group in the play participants (assisted_by_player_ids). |
| scrimmage_tackle_points | double | tackle_points (tackles plus 0.5 times assists) earned by the position group on the defense's own standing scrimmage snaps only – kickoff, punt and field-goal coverage, plays a penalty wiped out and tackles after a turnover are excluded; tackle_share's numerator. |
| tackle_points | double | tackles plus 0.5 times assists. |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| team_tackle_points | double | tackle_points summed over every player on the team for the season, special-teams and post-turnover tackles included; tackle_share's denominator is the scrimmage-only total. |
| team_scrimmage_tackle_points | double | scrimmage_tackle_points summed over every position group credited to the defense for the season; tackle_share's denominator. |
| tackle_share | double | scrimmage_tackle_points / team_scrimmage_tackle_points: the position group's share of the defense's tackle points on its own standing scrimmage snaps – kickoff, punt and field-goal coverage, plays a penalty wiped out and the offense's tackles after a turnover are left out; null when the defense has none. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_position_group_tackles(2024))
#> ── ESPN college football position group tackles from the SportsDataverse data re
#> ℹ Data updated: 2026-12-15 10:46:37 UTC
#> # A tibble: 1,420 × 12
#>    season def_pos_team_id def_pos_team       position_group tackles assists
#>     <int>           <int> <chr>              <chr>            <int>   <int>
#>  1   2024              48 Delaware Blue Hens DB                 136     126
#>  2   2024              48 Delaware Blue Hens DL                  47      84
#>  3   2024              48 Delaware Blue Hens LB                  86     128
#>  4   2024            2803 Bryant Bulldogs    DB                  19      20
#>  5   2024            2803 Bryant Bulldogs    DL                   4       8
#>  6   2024            2803 Bryant Bulldogs    LB                   9       8
#>  7   2024            2803 Bryant Bulldogs    RB                   1       0
#>  8   2024            2803 Bryant Bulldogs    ST                   1       0
#>  9   2024             149 Montana Grizzlies  DB                   1       6
#> 10   2024             149 Montana Grizzlies  DL                   2       9
#> # ℹ 1,410 more rows
#> # ℹ 6 more variables: scrimmage_tackle_points <dbl>, tackle_points <dbl>,
#> #   games <int>, team_tackle_points <dbl>, team_scrimmage_tackle_points <dbl>,
#> #   tackle_share <dbl>
# }
```

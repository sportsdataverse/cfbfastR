# **Load ESPN college football drive scripting from the SportsDataverse data repo**

Loads season-level offense split by drive script, two rows per team: the
scripted drives (the offense's first two drives of each half) and every
other drive, with plays, EPA and success rates on each. Published to the
`espn_cfb_usage_drive_scripting` release tag on the sportsdataverse-data
repo.

## Usage

``` r
load_cfb_usage_drive_scripting(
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

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season the rows were summed over, keyed by the season's starting calendar year – the same season stamp the released play-by-play carries. |
| pos_team_id | integer | ESPN team id of the possession team (offense); joins to the ESPN teams and schedule datasets on team_id. |
| pos_team | character | Display name of the possession team (offense), as carried on the released play-by-play (e.g. "Kansas City Chiefs", "Georgia Bulldogs"). |
| script | character | "scripted" for the offense's first two drives of each half, "non_scripted" for every other drive. |
| drives | integer | Drives of this script type (distinct drive.id values with at least one standing scrimmage play). |
| plays | integer | Standing scrimmage plays on those drives. |
| epa | double | Play EPA summed over those drives. |
| successes | integer | Plays flagged EPA_success on those drives. |
| yards | double | statYardage summed over the plays on those drives. |
| points | double | Drive points (touchdown 7, field goal 3, from drive.result) summed over those drives. |
| touchdowns | integer | Drives that included an offensive touchdown play. |
| scoring_opps | integer | Drives that reached scoring-opportunity territory (a play snapped 40 or fewer yards from the end zone). |
| games | integer | Per-game rows summed into this season row – the games in which this key appeared in the section – so it counts games with activity, not games played. |
| epa_per_play | double | epa / plays; null with no plays. |
| success_rate | double | successes / plays; null with no plays. |
| yards_per_play | double | yards / plays; null with no plays. |
| points_per_drive | double | points / drives; null with no drives. |
| touchdown_rate | double | touchdowns / drives: the share of drives that scored a touchdown; null with no drives. |
| scoring_opp_rate | double | scoring_opps / drives: the share of drives that reached the opponent's 40; null with no drives. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_usage_drive_scripting(2024))
#> ── ESPN college football drive scripting from the SportsDataverse data repo ────
#> ℹ Data updated: 2026-12-15 11:41:34 UTC
#> # A tibble: 470 × 19
#>    season pos_team_id pos_team       script drives plays     epa successes yards
#>     <int>       <int> <chr>          <chr>   <int> <int>   <dbl>     <int> <dbl>
#>  1   2024          48 Delaware Blue… non_s…     73   423  41.2         193  2744
#>  2   2024          48 Delaware Blue… scrip…     44   345  59.5         171  2273
#>  3   2024        2803 Bryant Bulldo… non_s…      8    43   1.17         19   280
#>  4   2024        2803 Bryant Bulldo… scrip…      4    19  -6.44          7    67
#>  5   2024         149 Montana Grizz… non_s…      6    41  10.1          21   279
#>  6   2024         149 Montana Grizz… scrip…      4    17  -0.718         6   137
#>  7   2024        2623 Missouri Stat… non_s…     90   494  57.8         235  3222
#>  8   2024        2623 Missouri Stat… scrip…     48   251  49.7         115  1875
#>  9   2024        2449 North Dakota … non_s…     96   609 111.          297  3865
#> 10   2024        2449 North Dakota … scrip…     64   417 109.          228  2821
#> # ℹ 460 more rows
#> # ℹ 10 more variables: points <dbl>, touchdowns <int>, scoring_opps <int>,
#> #   games <int>, epa_per_play <dbl>, success_rate <dbl>, yards_per_play <dbl>,
#> #   points_per_drive <dbl>, touchdown_rate <dbl>, scoring_opp_rate <dbl>
# }
```

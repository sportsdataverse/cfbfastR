# **Load college football player wins above replacement (WAR) from the SportsDataverse data repo**

Loads wins above replacement for the offensive players of FBS teams, one
row per season and rated player, regular season only. The method is
nflWAR's (Yurko, Ventura and Horowitz, 2019): multilevel models of win
probability added (WPA) per play, compared with replacement-level
players, with intervals from resampled drives. Each season is fit on its
own.

`model_set` says what a season holds: quarterbacks only in 2004-2013,
all four positions with one pass model in 2014-2025, and air yards and
yards after catch split from 2026. Published to the `cfb_player_war`
release tag on the sportsdataverse-data repo.

## Usage

``` r
load_cfb_player_war(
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
| season | integer | CFB season the WAR was fit on (FBS regular season only; each season is fit on its own). |
| player_id | integer | ESPN athlete id of the rated player. |
| player_name | character | The name the play-by-play gives the player most often that season. |
| position | character | "QB", `RB` (RB and FB), `WR` or `TE`, from the roster; "QB" for every rated player in a QB-only season (2004-2013). |
| team | character | Team the player made the most model plays for that season. |
| team_id | integer | ESPN team id of `team`. |
| model_set | character | Pass models the season was fit with: `split` (air/YAC, 2026), `pass` (one pass model, 2014-2025) or `qb` (QBs only, 2004-2013). |
| n_teams | integer | FBS offenses in the season, the base of the replacement depths. |
| pass_attempts | integer | Passes in the QB pass model, sacks excluded (QBs; 0 for others). |
| sacks | integer | Sacks taken, rated as rushes (QBs; 0 for others). |
| rush_attempts | integer | Rushes in the rush models, scrambles included, sacks excluded. |
| targets | integer | Targets in the receiver pass models (RB, WR, TE; 0 for QBs). |
| replacement_passer | logical | QB pooled into the replacement level (under 10% of every team's QB plays); NA for others. |
| replacement_receiver | logical | Receiver past the position's per-season FBS depth by targets; NA for QBs. |
| replacement_rusher | logical | Non-QB rusher past the per-season FBS depth by rushes of their rushing pool (RBs alone; WRs and TEs ranked together); NA for QBs. |
| air_ipa | double | Air-yards WPA added per target: the model intercept (receivers in `split`; NA otherwise). |
| yac_ipa | double | Yards-after-catch WPA added per target (receivers in `split`; NA otherwise). |
| pass_ipa | double | Whole-play WPA added per pass or target from the one pass model (QBs in every season, receivers in `pass`; NA for receivers in `split`). |
| rush_ipa | double | WPA added per rush (QBs: rushes and sacks). |
| air_war | double | Air wins above replacement: plays times (`air_ipa` - replacement level's); receivers in `split`, NA otherwise. |
| yac_war | double | Yards-after-catch wins above replacement (receivers in `split`; NA otherwise). |
| pass_war | double | Passing or receiving wins above replacement; `air_war + yac_war` for receivers in `split`. |
| rush_war | double | Rushing wins above replacement. |
| war | double | Total wins above replacement, `pass_war + rush_war`. |
| war_sd | double | Standard deviation of `war` over the drive resamples. |
| war_lower | double | 2.5th percentile of `war` over the drive resamples. |
| war_upper | double | 97.5th percentile of `war` over the drive resamples. |
| n_boot | integer | Drive resamples behind the interval (a resample too thin to fit is not counted). |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_player_war(2024))
#> ── College football player WAR from the SportsDataverse data repo ──────────────
#> ℹ Data updated: 2027-01-01 03:26:27 UTC
#> # A tibble: 2,665 × 28
#>    season player_id player_name       position team    team_id model_set n_teams
#>     <int>     <int> <chr>             <chr>    <chr>     <int> <chr>       <int>
#>  1   2024   5105849 Devon Dampier     QB       New Me…     167 pass          134
#>  2   2024   4570242 Nick Nash         WR       San Jo…      23 pass          134
#>  3   2024   4433901 Corey Rucker      WR       Arkans…    2032 pass          134
#>  4   2024   4890973 Ashton Jeanty     RB       Boise …      68 pass          134
#>  5   2024   4877706 Jayden Higgins    WR       Iowa S…      66 pass          134
#>  6   2024   4600981 Pat Bryant        WR       Illino…     356 pass          134
#>  7   2024   4574356 Tyler Huff        QB       Jackso…      55 pass          134
#>  8   2024   5220680 Ted Hurst III     WR       Georgi…    2247 pass          134
#>  9   2024   4879928 Bryson Daily      QB       Army B…     349 pass          134
#> 10   2024   4685278 Luther Burden III WR       Missou…     142 pass          134
#> # ℹ 2,655 more rows
#> # ℹ 20 more variables: pass_attempts <int>, sacks <int>, rush_attempts <int>,
#> #   targets <int>, replacement_passer <lgl>, replacement_receiver <lgl>,
#> #   replacement_rusher <lgl>, air_ipa <dbl>, yac_ipa <dbl>, pass_ipa <dbl>,
#> #   rush_ipa <dbl>, air_war <dbl>, yac_war <dbl>, pass_war <dbl>,
#> #   rush_war <dbl>, war <dbl>, war_sd <dbl>, war_lower <dbl>, war_upper <dbl>,
#> #   n_boot <int>
# }
```

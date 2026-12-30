# Score the fourth-down decision: go for it, kick a field goal or punt

Scores each fourth down in `df` with the same fourth-down decision
surface the play-by-play builders append
(`cfbd_pbp_data(epa_wpa = TRUE)`): the win probability of going for it,
of attempting a field goal and of punting, and the option with the
highest one. This is the surface the cfb4th package reads.

## Usage

``` r
cfb_fourth_down_decisions(df, season)
```

## Arguments

- df:

  A data frame of plays, one row per play, with the columns
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  returns that the surface reads: `pos_team`, `home`, `spread` (the home
  team's pre-game spread, negative when it is favored), `over_under`,
  `period`, `TimeSecsRem`, `adj_TimeSecsRem`, `down`, `distance`,
  `yards_to_goal`, `pos_score_diff_start`,
  `pos_team_receives_2H_kickoff`, `pos_team_timeouts_rem_before` and
  `def_pos_team_timeouts_rem_before`. `pos_team` and `home` are
  required: they orient the spread. An `is_home` column, when present,
  sets the home flag the win-probability and team-total features read.

- season:

  The season of the plays, one year (e.g. `2024`). It sets the rule-era
  features of the fourth-down and field-goal models, so score one season
  at a time.

## Value

`df` with these columns appended (replaced if already present):

|  |  |  |
|----|----|----|
| col_name | types | description |
| go_wp | double | Win probability for the team in possession if it goes for it on fourth down (proportion 0-1). |
| first_down_prob | double | Modeled probability that going for it converts (first down or score). |
| wp_succeed | double | Win probability if the fourth-down attempt converts; NA when that outcome has no probability. |
| wp_fail | double | Win probability if the fourth-down attempt fails; NA when that outcome has no probability. |
| fourth_down_fg_make_prob | double | Probability of making a field goal from the current spot, set to 0 beyond 42 yards to goal and scaled by 0.9 from 35 to 42. |
| make_fg_wp | double | Win probability for the kicking team if the field goal is made. |
| miss_fg_wp | double | Win probability for the kicking team if the field goal is missed. |
| fg_wp | double | Expected win probability of attempting the field goal: `make_fg_wp` and `miss_fg_wp` weighted by `fourth_down_fg_make_prob`. |
| punt_wp | double | Expected win probability of punting; NA when `yards_to_goal` is under 31, where the punt distribution has no data. |
| go_boost | double | Win probability gained by going for it over the better of the field goal and the punt, in percentage points. |
| go_wp_diff | double | `go_wp` minus the win probability of the recommended option (0 when going for it is recommended). |
| fg_wp_diff | double | `fg_wp` minus the win probability of the recommended option (0 when the field goal is recommended). |
| punt_wp_diff | double | `punt_wp` minus the win probability of the recommended option (0 when the punt is recommended). |
| fourth_down_recommendation | character | Option with the highest win probability: `go`, `field_goal` or `punt`; NA on rows that are not scored. |

## Details

Only real fourth downs are scored: `down == 4` in periods 1-4, with
`yards_to_goal` between 1 and 99, a `distance`, a `TimeSecsRem`, and
more than 30 seconds left in the game (`adj_TimeSecsRem > 30`). Every
other row gets `NA`, and so does every row of a frame with no `pos_team`
or `home` column, no `spread` column, no non-missing `spread` at all, or
no second-half kickoff flag. Within a frame that has lines, a row with a
missing `spread` or `over_under` is still scored, with that input
treated as missing.

A model that cannot be loaded does not raise. The fourth-down,
field-goal or punt model leaves the columns it feeds `NA`, and the
recommendation is then chosen among the options still scored (without
the fourth-down model, never `"go"`). The expected-points model is
different: without its booster (a failed download, or the retired
fallback model, which cannot score these states) every win probability
is computed with that feature missing and is not reliable, so the
function warns when there are fourth downs to score and xgboost is
installed. Without xgboost 3.1.0 or newer no option is scored and every
column is `NA`; an older xgboost also warns, since it misreads the
boosters.

The models (the shared SportsDataverse fourth-down, field-goal,
expected-points and win probability boosters, and the punt distribution)
are downloaded from a GitHub release on first use and cached; see
[`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md).
They need the xgboost and arrow packages.

## See also

[`calculate_fourth_down()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
for the conversion probability and expected yards of one fourth-down
model alone.

Other CFB Model Calculators:
[`calculate_cfb_models`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md),
[`cfb_model_card()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md)

## Examples

``` r
# Downloads a season of play-by-play and the models on first use.
try({
  pbp <- load_cfb_pbp(2024)
  fourth <- pbp[which(pbp$down == 4 & pbp$game_id == pbp$game_id[1]), ]
  cfb_fourth_down_decisions(fourth, season = 2024)
})
#> ── PBP from data repo and CollegeFootballData.com ──────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-30 17:36:43 UTC
#> # A tibble: 20 × 376
#>     year  week id_play              game_id game_play_number half_play_number
#>    <int> <int> <chr>                  <int>            <dbl>            <dbl>
#>  1  2024     1 401628319101874901 401628319                7                7
#>  2  2024     1 401628319101887901 401628319               11               11
#>  3  2024     1 401628319101965301 401628319               32               32
#>  4  2024     1 401628319101986001 401628319               41               41
#>  5  2024     1 401628319102866001 401628319               48               48
#>  6  2024     1 401628319102894401 401628319               55               55
#>  7  2024     1 401628319102917601 401628319               62               62
#>  8  2024     1 401628319102966601 401628319               71               71
#>  9  2024     1 401628319102967301 401628319               72               72
#> 10  2024     1 401628319102984501 401628319               78               78
#> 11  2024     1 401628319102985401 401628319               79               79
#> 12  2024     1 401628319103867901 401628319               89                4
#> 13  2024     1 401628319103868601 401628319               90                5
#> 14  2024     1 401628319103895901 401628319               95               10
#> 15  2024     1 401628319103946101 401628319              109               24
#> 16  2024     1 401628319103986001 401628319              120               35
#> 17  2024     1 401628319103995401 401628319              124               39
#> 18  2024     1 401628319104859701 401628319              128               43
#> 19  2024     1 401628319104916001 401628319              143               58
#> 20  2024     1 401628319104987701 401628319              155               70
#> # ℹ 370 more variables: drive_play_number <dbl>, pos_team <chr>,
#> #   def_pos_team <chr>, pos_team_score <int>, def_pos_team_score <int>,
#> #   half <dbl>, period <int>, clock_minutes <int>, clock_seconds <int>,
#> #   play_type <chr>, play_text <chr>, down <dbl>, distance <dbl>,
#> #   yards_to_goal <dbl>, yards_gained <dbl>, EPA <dbl>, ep_before <dbl>,
#> #   ep_after <dbl>, wpa <dbl>, wp_before <dbl>, wp_after <dbl>,
#> #   def_wp_before <dbl>, def_wp_after <dbl>, penalty_detail <chr>, …
```

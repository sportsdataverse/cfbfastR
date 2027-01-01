## Release summary

This is a minor release (3.0.0 -> 3.1.0). It:

* Reads through timeout rows for drive boundaries, possession, EPA and WPA.
* Moves the expected points, win probability and decision models to XGBoost
  boosters published in one shared release asset bundle (`cfb_model_artifacts`),
  scored identically by this package and its Python counterpart. EPA and WPA
  values therefore change from 3.0.0. `xgboost` is in Suggests; without it the
  package falls back to the previous models.
* Scores the win probability boosters on the second-half kickoff flag they were
  trained on, so `wp_before`, `wp_after`, `wpa`, `vegas_wp` and the decision
  surfaces' win probabilities also change from 3.0.0 (they now match the Python
  counterpart on real games). The published `pos_team_receives_2H_kickoff`
  column is unchanged.
* Brings the play-by-play engine's timeout counting and 2018+ fair-catch
  kickoff touchbacks in line with the Python counterpart, puts plays ESPN files
  out of order in their place as it does, and brings its text parsing
  closer to it, so some
  player names and ids, timeouts remaining and kickoff columns change from
  3.0.0, and with them EPA on fair-caught kickoffs and win probability.
  Reading older rush descriptions restores runner names and changes
  `yds_rushed` on both engines. `create_qbr()` now includes more quarterback
  runs in 2004-13, which changes those QBR results. ESPN's 2025+ rush descriptions
  also recover runner names, especially in the legacy engine.
  `yds_punted` now reads a punt for a loss as negative yards on both engines.
* Reads the recovering team of a fumble from the text's school spellings and the
  box score, types recovered fumbles accordingly, and corrects EPA on returned,
  blocked and recovered punts and on touchdowns nullified by a penalty.
* Reports in `score_pts` what the play scored, instead of any jump of the source
  feed's score.
* Fixes the release loaders: model play-by-play is read as published, play ids
  stay exact, and every published season is accepted.
* Exports `cfb_fourth_down_decisions()`, which scores fourth downs with the
  decision surface the play-by-play builders append (go, field goal and punt
  win probabilities and the recommendation); the cfb4th package calls it. Punts
  are scored with a new punt table from the same release, which changes about
  1% of recommendations.
* Adds ten `calculate_*()` functions that score a data frame with those models,
  validated against each model's published card, and `cfb_model_card()`,
  `cfb_card_features()`, `cfb_card_era_contract()` and `cfb_card_reset_cache()`
  to read those cards.
* `cfbd_team_roster()` (and `load_cfb_rosters()`) returns `year` as the
  player's class year (`NA` where CFBD filled it with the season), with the
  roster year in a new `season` column.
* CFBD requests retry HTTP 502 and 504 as well as 429 and 503, up to 6 times
  within 120 seconds. `cfbd_ratings_sp()` now checks for an API key before
  sending a request, like every other `cfbd_*()` function.
* Adds ten `cfbd_*()` wrappers for the CollegeFootballData passing and rushing
  endpoints, plus schedule, preview and team-overview endpoints.
* Adds five `cfbd_punting_*()` wrappers for the CollegeFootballData punting
  endpoints, so the package now wraps all 93 endpoints in the current CFBD
  specification.
* Adds loaders for season-by-season conference and division membership, and
  `load_cfb_players_crosswalk()`, which maps ESPN athlete ids to CBS Sports,
  Fox Sports and Yahoo Sports player ids.
* Adds `load_cfb_injuries()`, which reads ESPN's daily college football injury
  list, and eleven `load_cfb_usage_*()` loaders for the season usage
  leaderboards (players, position groups, tackles, teams, drive scripting and
  special teams).
* Adds six more release loaders: `load_cfb_schedules_release()`,
  `load_cfb_player_war()`, `load_espn_cfb_adv_player_usage()`,
  `load_espn_cfb_adv_team_usage()`, `load_cfb_matchup_line()` and
  `load_cfb_team_portal()`.
* A release loader writing to a database (`dbConnection` and `tablename`) now
  stops before writing anything when a requested season's file cannot be read,
  instead of appending the seasons it did read. A default load skips the
  current season, with a message, until its file is published. A 404 is
  recognized in any session language and is no longer retried.
* No longer downloads anything when the package is loaded: the models are fetched
  the first time a function scores a play.
* Raises the httr2 floor to 1.1.0 and the purrr floor to 1.0.0 (the versions that
  provide functions the package imports), declares `stats` and `utils` in
  Imports, and drops the unused Rcpp and RcppParallel imports. This fixes the
  r-devel NOTE on the 3.0.0 check page about `stats` being imported but only
  suggested.
* Raises the `xgboost` (Suggests) floor to 3.1.0. Older versions read the
  boosters' vector `base_score` as 0.5 and scored them wrong without an error;
  with an older `xgboost` installed the package treats it as missing.
* Adds `cfb_clear_model_cache()` and documents where the downloaded models are
  cached.
* Gives each model download its own temporary file, so R sessions that download the
  same model at the same time no longer damage each other's copy.
* Adds `cfb_game_story()`, which explains how the winner won a game from the
  ESPN play-by-play: its edges in expected points, the play with the
  largest win-probability swing, the score by quarter, the longest runs and
  the top performers.
* Surfaces warnings and error causes in the `cfbd_*()` and `espn_cfb_*()`
  wrappers. A warning while parsing used to stop the parse silently and return
  an empty or half-built table; it is now re-raised as a classed
  `cfbfastR_warning` that names the function, and the function keeps and
  returns its rows. Error messages now end with the underlying cause (for
  example an HTTP status) instead of only "no data available".
* Moves `yahoo_cfb_scoreboard()` and `yahoo_cfb_boxscore()` to Yahoo's
  shangrila queries: Yahoo retired the editorial feed they wrapped on
  2026-11-20. The scoreboard's columns change (`game_id`, `home_team`,
  `home_score`, `away_team`, `away_score`, `status`, `venue`, ...) and its
  `count` argument is ignored; the box score now returns the raw
  `playbookBoxscore` list. `yahoo_cfb_player_season_stats()` stops with an
  error before any request unless `qualified = FALSE` (the default): Yahoo
  answers 400 to `qualified = TRUE` for every season.
* Shrinks the installed help: the 67 ESPN functions link to one family index
  page instead of listing each other under "See also", and closely related
  functions share a help page.

## Test environments

**Stale: the play-by-play engine and several help pages changed after these
checks (2026-12-14 to 2026-12-26). `R CMD check --as-cran --run-donttest` on
Linux with R 4.5.3 (no manual) gave 0 errors, 0 warnings and the URL note of a
machine GitHub refuses on 2026-12-26; re-run them all on the submitted commit.**

All but the offline check are on commit 95345bb9.

* local Windows 10 x64 (build 19045), R 4.6.0 ucrt, 2026-12-11 (US Eastern):
  `R CMD check --as-cran --run-donttest --timings` on the `R CMD build`
  tarball, with the PDF manual, `_R_CHECK_CRAN_INCOMING_REMOTE_=true`, and no
  CollegeFootballData API key set (`R_ENVIRON_USER` set to an empty
  value). `Status: OK`; testthat `[ FAIL 0 | WARN 0 | SKIP 436 | PASS 1971 ]`.
* R-hub v2 (run
  https://github.com/sportsdataverse/cfbfastR/actions/runs/48926919845,
  2026-12-11 (US Eastern)): linux and windows, both R-devel, both
  `Status: OK`, testthat `[ FAIL 0 | WARN 0 | SKIP 423 | PASS 1988 ]` on
  each. Its macOS job hung in R setup for over an hour before the check
  started and was canceled; macOS is covered by GitHub Actions (next item).
* GitHub Actions R-CMD-check (`--as-cran --no-manual`), ubuntu-latest and
  macos-latest (R release), passed on the pull request that became 95345bb9
  (its head e03aca8f8 has the same tree).
* The offline check (`R CMD check --run-donttest --no-tests --no-manual` with
  the network blocked and no API key, `Status: OK`) was last run on
  2026-11-09 and not re-run since. Of the three help pages with examples
  added since, `cfb_game_story()` and `cfb_fourth_down_decisions()` run
  their examples only in an interactive session, and
  `load_cfb_players_crosswalk()` wraps its download in `try()` inside
  `\donttest`.
* win-builder was not used (unreachable since 2026-11-24).

## R CMD check results

0 errors | 0 warnings | 0 notes

`--run-donttest` runs the `\donttest` code inside the timed examples step; the
examples outside `\donttest` are all offline. Every example took under 5 s of
CPU and under 5 s elapsed. The slowest, `load_ncaa_mfb_pbp`, took 2.74 s CPU
and 3.69 s elapsed; the most CPU, 2.86 s, went to `espn_cfb_powerindex`. All
250 help pages with examples took 98 s elapsed (39 s CPU) in total with no API
key, where the CollegeFootballData examples stop with an informative error
before sending a request.

An earlier check of this release listed three examples over 5 s. Two now
parse faster: name cleaning in the ESPN participant and Yahoo stat parsers is
memoized, with identical output. Whole-season downloads and examples that make
one request per row now run only in an interactive session (listed below).
Timed in that check (before) and in the check above (after):

```
                               before (CPU / elapsed)   after (CPU / elapsed)
espn_cfb_game_pbp                     5.61 / 9.54          0.99 / 1.34
load_espn_cfb_pbp                     2.39 / 5.16          interactive only
yahoo_cfb_player_season_stats         3.43 / 4.02 (*)      1.12 / 1.36
```

(*) timed on its own; inside checks it went over 5 s. The participant-column
call of `espn_cfb_game_pbp` (now interactive only) fetched ESPN's position
catalog, one request per position. The examples of `espn_cfb_player()`,
`espn_cfb_game_team_roster()` and `espn_cfb_game_player_statistics()` now pass
`position_detail = FALSE`, so no example run under `R CMD check` fetches that
catalog.

Elapsed time on these examples is mostly network wait, and it varies from run
to run. Checks run while other jobs loaded this machine listed a few
low-CPU examples over 5 s elapsed (for example `espn_cfb_franchises`, 0.20 s
CPU); each took under 5 s when re-timed on its own with
`system.time(example(fn, package = "cfbfastR", run.donttest = TRUE))`.

Examples that would take much longer run only in an interactive session
(`@examplesIf interactive()`):

* `load_cfb_pbp()`, `update_cfb_db()`, `load_espn_cfb_pbp()` and
  `load_ncaa_mfb_pbp_cfbfastr()` download whole seasons of play-by-play, as
  do the examples of `cfb_game_story()`, which needs a season to pick a
  game from, and `cfb_fourth_down_decisions()`, which scores one.
* `espn_cfb_seasons()`, `espn_cfb_coaches()`, `espn_cfb_team_roster()`,
  `espn_cfb_game_player_box()`, `espn_cfb_groups()`, `espn_cfb_awards()` and
  `espn_cfb_positions()` make one request per row (season, coach, player,
  conference or division, award, position), as does the second
  `espn_cfb_game_pbp()` call, which adds participant columns.
* `espn_cfb_pbp()` and `espn_cfb_pbp_v2()` spend several seconds of CPU
  parsing a game.
* Eight `calculate_*()` functions (`?calculate_cfb_models`) download a model
  on first use. `calculate_epa()` and `calculate_wpa()` run theirs offline,
  outside `\donttest`.

With the network blocked (2026-11-09 offline check), Status: OK; every
network example run under `R CMD check` fails inside `try()` with an
informative message.

Under `R CMD check` the model bundle that examples download is cached in
`tempdir()`, so the check leaves nothing in the user's file space.

## Tests on CRAN

Tests that need the network (the CollegeFootballData API, which also needs an API
key; ESPN; the GitHub release assets) or the downloaded model bundle call
`skip_on_cran()`. The remaining tests run on CRAN and are offline: they use mocked
HTTP responses and small committed fixtures. In the 2026-12-11 local check of
95345bb9 (`NOT_CRAN` unset, no key): `[ FAIL 0 | WARN 0 | SKIP 436 | PASS 1971 ]`.

## Internet resources

Functions that access internet resources (the CollegeFootballData, ESPN, Fox
Sports and Yahoo Sports APIs, and the pre-built season datasets on GitHub release
assets) fail with an informative message when the resource is unavailable. The
`cfbd_*()`, `espn_*()`, `fox_cfb_*()` and `yahoo_cfb_*()` functions raise a
classed `cfbfastR_error` on a failed request (`cfbfastR_http_error`, carrying
the `status`, for an HTTP error); when the resource answers but has no data
they return an empty table (`yahoo_cfb_boxscore()`, which returns the raw JSON
list, returns `NULL`). `yahoo_cfb_scoreboard()` also raises when Yahoo lists a
week's games but then returns none of them. Every example that touches the
network under `R CMD check` is wrapped in `try()` and in `\donttest{}`; the
rest run only behind `interactive()` (listed above). Every
`cfbd_*()` function needs a CollegeFootballData API key; when no
key is set, its example stops with an informative error before sending any
request.

## Reverse dependencies

None: `tools::package_dependencies("cfbfastR", reverse = TRUE, which =
"most")` against CRAN on 2026-12-12 returns no packages (cfbseedR 0.3.0 no
longer uses cfbfastR). cfb4th 0.3.0, not yet on CRAN, imports
cfbfastR (>= 3.1.0); its `R CMD check --as-cran` against this cfbfastR
gives only the "New submission" NOTE.

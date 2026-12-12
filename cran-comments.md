## Release summary

This is a minor release (3.0.0 -> 3.1.0). It:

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
  kickoff touchbacks in line with the Python counterpart, and its text parsing
  closer to it (fumble player names still differ), so some
  player names and ids, timeouts remaining and kickoff columns change from
  3.0.0, and with them EPA on fair-caught kickoffs and win probability.
  `yds_punted` now reads a punt for a loss as negative yards on both engines.
* Fixes the release loaders: model play-by-play is read as published, play ids
  stay exact, and every published season is accepted.
* Exports `cfb_fourth_down_decisions()`, which scores fourth downs with the
  decision surface the play-by-play builders append (go, field goal and punt
  win probabilities and the recommendation); the cfb4th package calls it.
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
* No longer downloads anything when the package is loaded: the models are fetched
  the first time a function scores a play.
* Raises the httr2 floor to 1.1.0 and the purrr floor to 1.0.0 (the versions that
  provide functions the package imports), declares `stats` and `utils` in
  Imports, and drops the unused Rcpp and RcppParallel imports. This fixes the
  r-devel NOTE on the 3.0.0 check page about `stats` being imported but only
  suggested.
* Adds `cfb_clear_model_cache()` and documents where the downloaded models are
  cached.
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

* GitHub Actions R-CMD-check on main at commit 4db60b4a (run 46320392177,
  2026-11-29): ubuntu-latest (release) and macos-latest (release),
  `--as-cran --no-manual`, both Status: OK. Push runs use only these two jobs.
* GitHub Actions weekly R-CMD-check (run 46070826530, 2026-11-27, at commit
  ba8aa97b, one commit before 4db60b4a): windows-latest (release), macos-latest
  (release) and ubuntu-latest (release) passed. ubuntu-latest (devel), which
  fails on any NOTE, raised no NOTE; it failed on one live ESPN test that is
  skipped on CRAN. R-devel and Windows were checked later, on R-hub (next
  item).
* R-hub v2 (run 46355814912, 2026-11-30, at commit 9fc74cd3, which differs
  from the submitted commit only in this file and in the `skip_on_cran()`
  added to the `cfb_game_story()` tests): linux, macos and windows, all
  R-devel, all `Status: OK`, with testthat
  `[ FAIL 0 | WARN 0 | SKIP 420 | PASS 1813 ]` on each.
* local Windows 10 x64 (build 19045), R 4.6.0 ucrt, 2026-11-09:
  `R CMD check --as-cran --run-donttest --timings` with the PDF manual,
  `_R_CHECK_CRAN_INCOMING_REMOTE_=true`, and no CollegeFootballData API key set
  (`R_ENVIRON_USER` pointing at an empty file); also `R CMD check
  --run-donttest --no-tests --no-manual` with the network blocked (dead proxy)
  and no API key. These predate the `espn_cfb_player_splits()` error message,
  the warning and error handling and `cfb_game_story()`.
* The local `R CMD check --as-cran` (R 4.6.0) will be re-run on the final
  commit at submission.
* win-builder was not used (unreachable since 2026-11-24).

## R CMD check results

0 errors | 0 warnings | 0 notes

`--run-donttest` runs the `\donttest` code inside the timed examples step; the
examples outside `\donttest` are all offline. Every example took under 5 s of
CPU and under 5 s elapsed. The slowest, `espn_cfb_futures`, took 0.75 s CPU and
4.14 s elapsed, nearly all of it network wait; the most CPU, 3.45 s, went to
`espn_cfb_powerindex`. All 247 examples took 103 s elapsed (36 s CPU) in total
with no API key, where the CollegeFootballData examples stop with an
informative error before sending a request. These timings are from the
2026-11-09 local check. The package now has 248 help pages with examples; the
new one, `cfb_game_story()`, runs only in an interactive session. On GitHub
Actions at 4db60b4a (ubuntu-latest, release) the examples step took 31 s and the
`--run-donttest` step 85 s CPU (196 s elapsed).

An earlier check of this release listed three examples over 5 s. Two now
parse faster: name cleaning in the ESPN participant and Yahoo stat parsers is
memoised, with identical output. Whole-season downloads and examples that make
one request per row now run only in an interactive session (listed below).
Timed in that check (before) and in the check above (after):

```
                               before (CPU / elapsed)   after (CPU / elapsed)
espn_cfb_game_pbp                     5.61 / 9.54          0.82 / 1.05
load_espn_cfb_pbp                     2.39 / 5.16          interactive only
yahoo_cfb_player_season_stats         3.43 / 4.02 (*)      0.82 / 1.78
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
  does `cfb_game_story()`'s example, which needs a season to pick a game from.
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

With the network blocked, Status: OK; every network example fails inside
`try()` with an informative message.

Under `R CMD check` the model bundle that examples download is cached in
`tempdir()`, so the check leaves nothing in the user's file space.

## Tests on CRAN

Tests that need the network (the CollegeFootballData API, which also needs an API
key; ESPN; the GitHub release assets) or the downloaded model bundle call
`skip_on_cran()`. The remaining tests run on CRAN and are offline: they use mocked
HTTP responses and small committed fixtures. In the 2026-11-09 local check,
with no key: `[ FAIL 0 | WARN 0 | SKIP 432 | PASS 989 ]`, with 419 tests
skipped on CRAN and 13 skipped because no CollegeFootballData key was set.
Since then, offline tests for the warning and error handling were added, and
tests for `cfb_game_story()` (against committed parquet fixtures), which call
`skip_on_cran()`; the CRAN-mode count will be re-taken in the final local
check. On GitHub Actions at 4db60b4a, with the network and a key
(`NOT_CRAN=true`): `[ FAIL 0 | WARN 0 | SKIP 20 | PASS 3607 ]`.

## Internet resources

Functions that access internet resources (the CollegeFootballData, ESPN, Fox
Sports and Yahoo Sports APIs, and the pre-built season datasets on GitHub release
assets) fail with an informative message when the resource is unavailable. The
`cfbd_*()`, `espn_*()`, `fox_cfb_*()` and `yahoo_cfb_*()` functions raise a
classed `cfbfastR_error` on a failed request (`cfbfastR_http_error`, carrying
the `status`, for an HTTP error); when the resource answers but has no data
they return an empty table (`yahoo_cfb_boxscore()`, which returns the raw JSON
list, returns `NULL`). `yahoo_cfb_scoreboard()` also raises when Yahoo lists a
week's games but then returns none of them. Every example that touches the network is wrapped in
`try()`, and in `\donttest{}` or behind `interactive()` (listed above). Every
`cfbd_*()` function needs a CollegeFootballData API key; when no
key is set, its example stops with an informative error before sending any
request.

## Reverse dependencies

cfbseedR 0.2.0 (Suggests cfbfastR) is the only reverse dependency on CRAN
(`tools::package_dependencies("cfbfastR", reverse = TRUE, which = "most")`,
2026-11-29). Its `R CMD check` against cfbfastR 3.1.0 on 2026-11-06: Status:
OK. That check predates the later code changes listed under Test
environments; it will be re-run against the final commit at submission.

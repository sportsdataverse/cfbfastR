# CLAUDE.md — cfbfastR

`cfbfastR` is the R package for clean, tidy college-football play-by-play, schedule,
roster, ratings, betting, recruiting, and box-score data. It wraps **CollegeFootballData
(CFBD)**, **ESPN** college-football endpoints, plus **Fox Sports** and **Yahoo**.
Companions: `sportsdataverse`/`sportsdataverse-py` (Python CFB surface), and the
`cfbfastR-cfb-raw` (scraper) + `cfbfastR-cfb-data` (modeling/release) pipeline repos.
Released on CRAN + r-universe. Docs: <https://cfbfastR.sportsdataverse.org>.

- **Version:** see `DESCRIPTION` · **License:** MIT · **R:** >= 4.1.0 (native pipe `|>`)
- **Branch:** `main` is default + release branch.
- **Maintainer:** Saiem Gilani.

When this guide differs from the repo, treat `CONTRIBUTING.md` and the current
`tests/testthat/` suite as authoritative.

## Commands

```r
devtools::document()                                   # roxygen2 docs + NAMESPACE (never hand-edit man/ or NAMESPACE)
devtools::test()                                       # full testthat suite
testthat::test_file("tests/testthat/test-cfbd_game_info.R") # one file
devtools::check()                                      # R CMD check
devtools::install()                                    # local install
pkgdown::build_site()                                  # build docs site locally
devtools::build_readme()                               # re-render README.md from README.Rmd (never hand-edit README.md)
```

CI (`.github/workflows/`): `R-CMD-check.yaml` (macOS + ubuntu release on push/PR;
the weekly cron and manual dispatch add windows release + ubuntu r-devel failing on NOTEs; sets `CFBD_API_KEY` secret), `test-coverage.yaml` (covr → Codecov),
`url-check.yaml` (urlchecker, weekly), `pkgdown.yaml` (push to main + release), `rhub.yaml`
(manual dispatch), `api-sync.yaml` (daily diff of the live CFBD spec against the
wrappers), `star-history.yml` (README star chart). The doctoc TOCs in
`CONTRIBUTING.md`, `.github/copilot-instructions.md` and `.github/pull_request_template.md`
are regenerated with `npx doctoc --maxlevel 2 <files>`; `NEWS.md` and this file have none.
After DESCRIPTION edits run `usethis::use_tidy_description()`.

## Architecture (data sources + function families)

Five source-prefixed families; `R/` is grouped by prefix:

| Prefix | Source | Auth | Notes |
|---|---|---|---|
| `cfbd_*` | collegefootballdata.com | **`CFBD_API_KEY` bearer token** | games/plays/drives/teams/players/stats/ratings/recruiting/draft/betting/venues/coaches/conferences/metrics/passing/rushing/punting |
| `espn_cfb_*` / `espn_metrics_*` / `espn_ratings_*` | ESPN (`site.api.espn.com` + `sports.core.api.espn.com`) | none | ~75 wrappers (3.0.0 expanded ESPN from 8 → 73); core-v2 `$ref`-heavy payloads |
| `fox_cfb_*` | `api.foxsports.com/bifrost/v1/cfb` | public web key | 8 wrappers (pbp/boxscore/odds/roster/stats/gamelog/standings/leaders); key overridable via `options(cfbfastR.fox_key=)` |
| `yahoo_cfb_*` | Yahoo Sports | none | scoreboard/boxscore/player+team season stats |
| `load_cfb_*` / `load_espn_cfb_*` / `load_ncaa_mfb_*` | release artifacts | none | 77 loaders: `load_cfb_*` 38 (pbp, schedules/rosters/teams, 12 datasets, 4 groups, 2 aliases, 12 injuries/usage, 4 more releases), `load_espn_cfb_*` 29, `load_ncaa_mfb_*` 10. `load_cfb_schedules/rosters/teams()` call CFBD instead and need its key |

**Model calculators (`R/model_calculators.R`, `R/model_cards.R`):** ten
`calculate_*()` functions score a frame with the shipped models. They validate
against each model's **published card** (`<model>.card.json` in the
`cfb_model_artifacts` bundle) rather than a feature list restated here, and read
era cutpoints from the card's `era_contract` — never restate `ERA_BOUNDS`, that
duplication caused cfbfastR-cfb-data#70. `.cfb_model_file()` fetches cards as
well as boosters, and the card cache is keyed on the booster's mtime so a TTL
refresh cannot pair a new model with a stale contract.

Three traps the surface encodes, all found the hard way:
- `df[["season"]]`, never `df$season` — `$` partial-matches, so a pbp frame
  carrying `season_type` returns "regular" and the era comparison runs on a
  season TYPE.
- CP's `score_diff` is fed from `pos_score_diff_start`; a pbp frame's own
  `score_diff` is a different quantity and yields wrong-but-plausible values.
- `calculate_expected_points()` must go through `.ep_predict()`. R's class order
  (`.EP_LEV`) is NOT Python's, and the bundle ships a permutation `.ep_predict()`
  applies; reimplementing the reshape mis-assigns every value.

**Game story (`R/cfb_game_story.R`):** `cfb_game_story()` turns an ESPN pbp
frame into six tibbles (`summary`, `edges`, `moment`, `periods`, `runs`,
`performers`) that explain how the winner won in expected points. It is pure
computation: no network call and no model load. `bit64` (Suggests) sits behind
`rlang::check_installed()`. Parity with sdv-py is tested offline in
`test-parity_game_story.R` against `tests/testthat/fixtures/parity/game_story_*`
(oracle script `data-raw/parity_game_story_oracle.py`).

**CFBD endpoint coverage:** **93 of the 93** paths in the CFBD spec (v5.33.2) are
wrapped (the five `/punting/*` paths landed for api-sync issues #192/#195). To
re-audit, the spec is NOT at `/swagger/v1/swagger.json` (that serves the Swagger UI
shell) — it is embedded in `https://api.collegefootballdata.com/swagger/swagger-ui-init.js`
as `options.swaggerDoc`. When diffing coverage, match ALL THREE URL shapes: nearly
every wrapper uses a full `https://api.collegefootballdata.com/...` literal, but
`cfbd_metrics_fg_ep()` builds from `endpoint_path <- "metrics/fg/ep"` and the two
`cfbd_game_preview*()` wrappers `paste0()` the game id into `/games/{gameId}/preview`,
so a grep for the literal alone reports them as false gaps.

**Passing / rushing families (`R/cfbd_passing.R`, `R/cfbd_rushing.R`):** ten
wrappers, **2025 onward only** — earlier seasons answer HTTP 200 with `[]`, so
each guards the empty parse and returns a 0-row frame rather than letting
`janitor::clean_names()` abort on absent dimnames. (Every `cfbd_*()` wrapper also
calls `.cfbd_check_empty(res)` after `check_status(res)`, which turns `[]`/`{}`
into a `cfbfastR_no_data` condition.) The frames are wide by construction: a 28-column passing production
block plus a 23-column form of it for each of 7 pass locations, doubled
`offense_`/`defense_` on the team endpoints (381 columns season, 385 games); rushing repeats a 24/26-column block across 4 run
directions. `?cfbd_passing` / `?cfbd_rushing` document the block and the naming
scheme once instead of listing every column. `*_available` columns are
denominators for the means, not statistics.

**Punting family (`R/cfbd_punting.R`):** five wrappers sharing one request tail,
`.cfbd_punting_fetch()`, with the same empty-array guard. Coverage starts in
**2015**, not 2025. Player frames carry a 15-column `punting_*` and a 10-column
`returning_*` block; team frames carry one 24-column block twice, `punting_*` for
the team's own punts and `returning_*` for the punts it received. `?cfbd_punting`
documents the blocks.

**CFBD API key:** `?register_cfbd` (a help page, not a function) explains saving `CFBD_API_KEY`; `cfbd_key()` / `has_cfbd_key()` /
`cfbd_api_key_info()` inspect it. Register at <https://collegefootballdata.com/key>.

**Loaders:** `load_cfb_pbp(seasons)` pulls per-season `.rds` from the
`sportsdataverse-data` release tag `cfbfastR_cfb_pbp` (**floor 2014**, default
`most_recent_cfb_season()`); `load_cfb.R` has `load_cfb_rosters/_schedules/_teams`.
`update_cfb_db()` builds/refreshes a local SQLite copy. Progress via `progressr`
(optional Suggest) — there is no `furrr`/`future` parallelism.

**Release-dataset loaders (3.0.0+):** six generated-then-hand-maintained files
follow the wehoop `load_ncaa_wbb.R` shape (seasons vector or `TRUE`, progressr,
`rbindlist`, `dbConnection`/`tablename` write-through with dots forwarded to
`dbWriteTable`): `R/load_espn_cfb.R` (27 `load_espn_cfb_*` ESPN-derived
datasets, mostly 2004+), `R/load_cfb_datasets.R` (12 ratings / talent /
recruiting / crosswalk datasets), `R/load_ncaa_mfb.R` (10 stats.ncaa.org
datasets, 2013+, incl. FCS), `R/load_cfb_groups.R` (4 conference/division
membership loaders, 1869+, and 2 provider team/player alias loaders, all on the
`cfb_groups` tag), `R/load_cfb_usage.R` (12 injury and season-usage loaders) and
`R/load_cfb_releases.R` (6: schedules, player WAR, player/team usage by game,
matchup line, team portal). The last two share `.load_cfb_espn_release()` and
type each column from a documented list (`.cfb_espn_cols` / `.cfb_release_cols`),
so a column a file stores with no type binds across seasons. One loader per release tag; stem == asset file
prefix. Parquet-only tags go through `parquet_from_url()` (`utils.R`, arrow is
Suggests → guarded by `rlang::check_installed`). PBP delineation:
`load_cfb_pbp` = classic cfbfastR EPA pbp (2014+); `load_espn_cfb_pbp` =
ESPN-derived ~500-col pbp (2004+); `load_ncaa_mfb_pbp` = native stats.ncaa.org
parse; `load_ncaa_mfb_pbp_cfbfastr` = same plays on cfbfastR column
conventions. When a new tag appears on sportsdataverse-data, add a loader to
the matching file following the neighboring function's shape.

**Modular PBP/EPA/WPA engine** (`R/pbp_*.R`, landed in 3.0.0): legacy entry points
`cfbd_pbp_data()` + `espn_cfb_pbp(epa_wpa=)` and **v2** orchestrators `cfbd_pbp_data_v2()`
+ `espn_cfb_pbp_v2()` both feed one shared `.run_epa_wpa()` engine
(`pbp_epa_wpa_engine.R`). Flow: `.cfbd_to_epa_input()` / `.espn_to_epa_input()` adapters
(`pbp_adapters.R`) → engine → play taxonomy centralized in `pbp_taxonomy.R` (single source
of truth, replaced 4 drifted copies) → `.pbp_apply_output_schema(df, output=)` applies
`.pbp_output_order` column order + the **`"default"`/`"lean"`/`"full"` tier** selectors
(`pbp_output_schema.R`). Models are mgcv/nnet/xgboost EP/FG/WP. ESPN team/venue/coach
metadata the bare payload omits is resolved by `.espn_pbp_game_meta()`.

## Conventions

- **Native pipe `|>` only** — `%>%`/`magrittr` swept out; not in Imports. `|>` rejects `[[`
  as RHS (use `purrr::pluck()`) and has no `.` placeholder (use `\(x)`; the `_` placeholder needs R 4.2 and the floor is 4.1).
- **Initialize every `tryCatch` return variable BEFORE the block** (e.g. `plays_df <- data.frame()`).
  On API error the handler runs, the var never binds, and `return(var)` throws
  `object not found` instead of the intended `cli_alert_danger()` + empty fallback. Applies
  to all return names; init `list()`/`NULL`/`data.frame()` as appropriate.
- **No `warning =` handler on a wrapper's `tryCatch`.** It stops `expr` at the first warning and
  returns the empty fallback silently (80 sites had an empty one until 3.1.0). Write
  `expr = .cfb_with_warnings("<fn>", { ... })` (`R/utils.R`): each warning is re-raised as a
  classed `cfbfastR_warning` naming the function, and the body finishes. `cfbd_*()`, `espn_*()`, `fox_*()` and `yahoo_*()` wrappers use
  `error = function(e) .cfb_handle_error("<fn>", e)` (`R/utils.R`): `cfbfastR_no_data` (HTTP 204 or
  an empty body, an ESPN core-v2 empty page; the six ESPN game wrappers add a not-started game via
  `.espn_pre_game_guard()`, never the shared handler) informs and returns the
  empty fallback, anything else re-raises as
  `cfbfastR_error` with `parent = e` (`check_status()` raises `cfbfastR_http_error` with `status` on
  any status but 200 and 204; an `httr2_http_<code>` from httr2's default error-on-4xx/5xx (ESPN, Fox,
  Yahoo) is classed the same way; the outer error keeps that class and `status`). Every CFBD and ESPN
  wrapper calls `.cfbd_check_empty(res)` after `check_status(res)`, and `.fox_cfb_get()` /
  `.yahoo_get()` call it before parsing; signal other no-data cases with
  `.cfbd_abort_no_data("...")` -- never `return()` from inside the `tryCatch` body.
  ESPN enrichment helpers (team/position/athlete lookups, rosters for names) keep a warn-and-fallback
  handler on purpose, around a memoised `*_fetch()` that raises (memoise caches only returned
  values, so a failure is retried, not cached). A `_fetch()` also raises on an empty result (empty
  catalog, empty roster), and caches only what it fetched itself: derived joins such as position
  detail onto the participant roster happen in the un-memoised outer helper, so a failed position
  lookup leaves that call's positions NA without being cached into the roster. Every other block-bodied `error =` handler includes `{conditionMessage(e)}`; `test-handler_causes.R` mocks `httr2::req_perform()` to
  fail and checks every such function passes the cause on.
- **Scalar-default args, not `c(...)` + `match.arg()`.** Default `output = "default"`,
  document choices in `@param`, validate with `cli::cli_abort()`. The c-vector form silently
  picks the first element on a vector arg.
- **`cli` for all messaging:** `cli_alert_danger/warning/info/success` inside handlers;
  `cli_abort/cli_warn` for raised conditions. Pass `{conditionMessage(e)}`, never raw `{e}`
  (glue coerces the condition).
- **Pipeline tail:** `... |> janitor::clean_names() |> make_cfbfastR_data("<desc>", Sys.time())`
  sets class `c("cfbfastR_data","tbl_df","tbl","data.frame")` + timestamp/type
  attrs. Apply it **after** the final dplyr verb (dplyr strips the class).
- **Column-drift resilience:** drop with `dplyr::select(-dplyr::any_of("col"))`, rename with
  `rename(any_of(c(new = "old")))` — both APIs add/rename columns over time.
- **Null safety:** `%||%` (re-exported from rlang via `@importFrom`; don't redefine).
- **ESPN self-describing returns:** catalog wrappers call `.attach_query_meta_auto()`
  (`utils_attach_query_meta.R`), which introspects caller formals and lifts query args
  (`season`/`week`/`team_id`/...) onto the frame as leading columns (`year`→`season`); add a
  conventionally-named arg and it auto-flows. Response columns win on name collision.
- **Proxy:** `get_req()` resolves `proxy=` arg → `getOption("cfbfastR.proxy")` →
  `http(s)_proxy` env. Thread `proxy = NULL`/`...` through new wrappers for per-call override.

## Caching

ESPN catalog calls are memoised (`cachem` + `memoise`, wired in `zzz.R` `.onLoad`):
`options(cfbfastR.cache = "memory"|"filesystem"|"off")` (default `memory`),
`options(cfbfastR.cache_duration = 86400)` (TTL seconds). `espn_cfb_clear_cache()` forgets
all cached endpoints; filesystem backend persists under `tools::R_user_dir("cfbfastR","cache")`.
**CFBD endpoints are NOT cached** (pagination/date variation would return wrong rows).
Exception: `cfbd_pbp_data()`'s per-season id lookups (`.cfbd_team_catalog`,
`.cfbd_roster_year`, keyed on `year` alone) are memoised on the same cache, so a
season sweep makes one `/teams` and one `/roster` request, not one per call.

## Testing

- Tests gate network calls with `skip_on_cran()` + `skip_on_ci()` (and a few `skip_if()`).
  `setup-cfbd-throttle.R` hot-swaps `get_req()` to `Sys.sleep()` between CFBD calls (avoids
  429 storms); tune with `options(cfbfastR.test_request_delay=)`. The same wrapper calls
  `testthat::skip()` on a 429, a 5xx, or a connection failure on a direct request to the real CFBD
  host (a wrong host or a broken proxy still fails): failed requests raise `cfbfastR_error`
  now, so the per-test empty-result skips can't catch an outage. A skip is class
  `c("skip", "condition")`, so it passes through the wrappers' `tryCatch(error = )`. 401/403
  still fail the test. `setup-espn-outage-skip.R` does the same for the ESPN, Fox and Yahoo hosts by wrapping
  `httr2::req_perform()`: a 403 (Akamai), 429, 5xx or a direct connection failure skips; ESPN live
  tests run in CI (`NOT_CRAN: true`). `Config/testthat/edition: 3`.
- **Column assertions use the subset direction:** `expect_in(sort(expected), sort(colnames(x)))`
  (expected ⊆ actual) so a new upstream column doesn't fail the run. Add a skip-if-empty guard
  right after every API call (`if (nrow(x)==0) skip(...)`) for transient 500s/429s.
- **`test-pbp_equivalence.R`** asserts v2 reproduces legacy `cfbd_pbp_data()`/`espn_cfb_pbp()`
  column-for-column, with an explicit allow-list of intentional deltas (character `id_play`,
  logical `scoring_play`, total-seconds `clock_seconds`, short-name `*_player_name`), plus three
  row-level deltas: on timeouts, period markers and the play before a marker the after-play
  columns (EPA/ep_after/wpa/wp_after) are not compared (v2 books period boundaries as sdv-py);
  the WP columns are not compared on a row whose timeouts left, or the next row's, differ (v2
  charges Timeout rows as sdv-py; the legacy matcher charges about one in ten); and on a snap
  ruled NO PLAY but typed as a play, or a Penalty-typed completion that stood, only the ids are
  compared (v2 erases the one and books the other a pass, as sdv-py).
  The legacy side must pin `engine = "legacy"`. Any other diff is a regression. Tier-monotonicity tests verify `lean ⊆ default ⊆ full`.

## Gotchas

- **`refactor/pbp-epa-wpa-modular` is merged** — the modular engine + ESPN catalog expansion
  shipped in 3.0.0 on `main`. Don't look for a separate dev branch.
- **CFBD rate limits:** free tier caps per-minute; `build_req()` retries 429/502/503/504 for up
  to 120 s, then the wrapper raises a `cfbfastR_http_error` (status 429) — `Sys.sleep()` and
  re-run the range.
- **ESPN `$ref` payloads:** core API returns `{"$ref": "..."}` placeholders instead of inlined
  team/athlete/venue records. Route team-metadata consumers through `.espn_pbp_game_meta()`
  (falls back to cached `.espn_cfb_team_lookup()`), not raw field reads.
- **`season` convention:** calendar year of the fall season (Jan-2024 Rose Bowl is `season=2023`);
  OT possessions model as drives with `period >= 5`.
- **`_pkgdown.yml`** groups exports with per-family selectors (`starts_with("cfbd_game")`,
  `starts_with("load_cfb_")`, `starts_with("calculate_")`, ...); an export no selector matches
  needs a manual `reference:` entry (`pkgdown::check_pkgdown()` flags it). Keep `NEWS.md` /
  `cran-comments.md` / `_pkgdown.yml` in sync on any API-surface change. New `NEWS.md` bullets
  go under the top version heading (the release in progress), inside a `## ` section — don't
  open a new version section before release.
- Never hand-edit `NAMESPACE` or `man/` — regenerate with `devtools::document()`.
- **ESPN CFB family uses `@concept`, not `@family`.** `@family` puts every member on every
  member's "See also" (n^2 links; ~300 KB of help for 67 pages). A new `espn_cfb_*` wrapper
  carries `#' @concept ESPN CFB Functions` plus `#' @seealso [family_espn_cfb] lists every
  function in this family.`; `R/families.R` builds `?family_espn_cfb` from the tags. Small
  families stay on `@family`.
- **Never add AI co-author trailers (Claude/Copilot/etc.) to commits.** Conventional Commits
  (`feat:`/`fix:`/`docs:`/`test:`/`refactor:`/`chore:`/`ci:`), scope when useful (`fix(pbp): ...`).
```

## Cheat sheet

There is a printable one-page reference for this package at
<https://sportsdataverse.org/cheatsheets/cfbfastR.pdf>, one of [a set covering every SportsDataverse package](https://sportsdataverse.org/cheatsheets).
Keep it in mind when adding or renaming an exported function: the sheet is a
hand-built canvas, so a surface change means the sheet needs a revision too.

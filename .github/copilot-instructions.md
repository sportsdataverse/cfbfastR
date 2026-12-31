<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**  *generated with [DocToc](https://github.com/thlorenz/doctoc)*

- [cfbfastR Copilot Instructions](#cfbfastr-copilot-instructions)
  - [Project Context](#project-context)
  - [Repository Workflow](#repository-workflow)
  - [Build & Development Commands](#build--development-commands)
  - [Function Naming](#function-naming)
  - [Code Style](#code-style)
  - [Return-Value Initialization (CRITICAL)](#return-value-initialization-critical)
  - [Messaging Layer (cli)](#messaging-layer-cli)
  - [Data Processing Pipeline](#data-processing-pipeline)
  - [Column Drift Resilience](#column-drift-resilience)
  - [Scalar Defaults + `cli::cli_abort` Validation](#scalar-defaults--clicli_abort-validation)
  - [Self-Describing Returns](#self-describing-returns)
  - [HTTP Layer](#http-layer)
  - [Testing](#testing)
  - [Documentation Maintenance](#documentation-maintenance)
  - [Conventional Commits](#conventional-commits)
  - [Common Pitfalls](#common-pitfalls)
  - [Cheat sheet](#cheat-sheet)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# cfbfastR Copilot Instructions

## Project Context

cfbfastR is an R package (version in `DESCRIPTION`) that provides clean, tidy college football play-by-play, schedule, roster, ratings, and box-score data. It wraps the CollegeFootballData API (CFBD), ESPN, Fox Sports and Yahoo Sports college football endpoints, exporting 290+ functions. The main prefixes are `cfbd_*()` (97), `espn_cfb_*()` (73, plus `espn_metrics_wp()` and `espn_ratings_fpi()`), `fox_cfb_*()` (8), `yahoo_cfb_*()` (6) and the `calculate_*()` model scorers (10). Full-season parquet/RDS releases load through `load_cfb_*()`, `load_espn_cfb_*()` and `load_ncaa_mfb_*()` (77 loaders). The package uses roxygen2 for documentation, testthat for testing, and pkgdown for the documentation site (https://cfbfastr.sportsdataverse.org/).

When this file conflicts with the repository's developer docs, follow `CLAUDE.md`, `CONTRIBUTING.md`, and the current test implementations under `tests/testthat/` as the source of truth.

**If a section here is incomplete, see `CLAUDE.md` for the full development guide.**

## Repository Workflow

- Use feature branches for changes.
- `main` is the default branch and release branch.
- Development happens on `main` — the modular PBP/EPA/WPA engine, the ESPN catalog refactor, the equivalence harness, and the release-dataset loaders (all shipped in 3.0.0) live there.
- For any change to exported functions, update tests and documentation in the same PR.

## Build & Development Commands

```r
# Regenerate roxygen documentation + NAMESPACE
devtools::document()

# Run all tests
devtools::test()

# Run a specific test file
testthat::test_file("tests/testthat/test-pbp_equivalence.R")

# Full R CMD check
devtools::check()

# Build pkgdown site locally
pkgdown::build_site()
```

## Function Naming

| Data Source                            | Prefix             | Example                                            |
| -------------------------------------- | ------------------ | -------------------------------------------------- |
| CollegeFootballData API                | `cfbd_`            | `cfbd_pbp_data()`, `cfbd_stats_game_havoc()`, `cfbd_passing_plays()` |
| ESPN College Football catalog          | `espn_cfb_`        | `espn_cfb_pbp()`, `espn_cfb_team()`                |
| ESPN win-probability metrics           | `espn_metrics_`    | `espn_metrics_wp()`                                |
| ESPN ratings                           | `espn_ratings_`    | `espn_ratings_fpi()`                               |
| Full-season data loaders               | `load_cfb_`        | `load_cfb_pbp()`, `load_cfb_ratings()`             |
| ESPN-derived release datasets          | `load_espn_cfb_`   | `load_espn_cfb_pbp()`, `load_espn_cfb_team_box()`  |
| stats.ncaa.org release datasets        | `load_ncaa_mfb_`   | `load_ncaa_mfb_pbp()`, `load_ncaa_mfb_schedule()`  |

Loader delineation: `load_cfb_pbp()` is the classic cfbfastR EPA/WPA pbp
(2014+); `load_espn_cfb_pbp()` is the ESPN-derived ~500-column pbp (2004+);
`load_ncaa_mfb_pbp()` is the native stats.ncaa.org parse (2013+, incl. FCS)
and `load_ncaa_mfb_pbp_cfbfastr()` reshapes it onto cfbfastR pbp columns.
One loader per sportsdataverse-data release tag; new loaders go in
`R/load_espn_cfb.R`, `R/load_cfb_datasets.R`, `R/load_cfb_releases.R`, or
`R/load_ncaa_mfb.R` following the neighboring function's shape (parquet-only tags use
`parquet_from_url()`).

The CFBD API requires a bearer token. Set the `CFBD_API_KEY` environment variable; users can request one at <https://collegefootballdata.com/key> (the `?register_cfbd` help page shows how to save it with `Sys.setenv()` or `~/.Renviron`) and confirm with `cfbd_api_key_info()` / `has_cfbd_key()`.

## Code Style

- Follow tidyverse style: snake_case for variables/functions, 2-space indentation.
- cfbfastR targets R `>= 4.1.0` and uses the **native pipe `|>` exclusively**. `%>%` has been swept out of `R/`, `tests/`, and `vignettes/`, and `magrittr` is no longer in `Imports`. Two patterns that don't port cleanly to `|>`: `|> `[[`("name")` errors under R 4.1 (use `|> purrr::pluck("name")` instead), and `|> tibble::tibble(col = .data$.)` is a magrittr quirk that creates a duplicate column (use `tibble::tibble(col = <lhs>)` directly).
- Use `%||%` (re-exported from rlang) for null-safe defaults: `value <- obj$field %||% NA_character_`. Do not redefine it locally; import via `@importFrom rlang %||%`.
- All returned data frames must pass through `janitor::clean_names()` then `make_cfbfastR_data()`.
- Internal/non-exported helpers are prefixed with `.` (e.g., `.run_epa_wpa()`, `.espn_pbp_game_meta()`, `.attach_query_meta_auto()`).
- Keep imports minimal and explicit; remove unused imports.

## Return-Value Initialization (CRITICAL)

Every wrapper that returns a variable assigned inside a `tryCatch` must initialize that variable **before** the `tryCatch` block. Otherwise, when the API errors (CFBD rate limits, ESPN 500s, HTTP/2 stream errors, connection resets) the `error` handler runs, the return variable is never bound, and `return(<var>)` throws `object '<var>' not found` instead of the intended `cli::cli_alert_danger()` + empty fallback.

```r
cfbd_func <- function(year, ...) {
  base_url <- "https://api.collegefootballdata.com/games"
  params   <- list(year = year, ...)

  df_list <- list()   # <-- MANDATORY. Initialize before tryCatch.

  tryCatch(
    expr = .cfb_with_warnings("cfbd_func", {
      resp    <- .cfbd_request(url = base_url, query = params)
      df_list <- resp |>
        data.frame(stringsAsFactors = FALSE) |>
        dplyr::as_tibble() |>
        janitor::clean_names() |>
        make_cfbfastR_data("CFBD games", Sys.time())
    }),
    error = function(e) {
      cli::cli_alert_danger("{Sys.time()}: No data for {.val {year}}!")
      cli::cli_alert_danger("Error: {conditionMessage(e)}")
    },
    finally = {}
  )
  return(df_list)
}
```

Do not give that `tryCatch` a `warning =` handler. Any handler there, even one that only reports, stops `expr` at the first warning and returns the empty or half-built frame. Wrap the body in `.cfb_with_warnings("<function name>", { ... })` (`R/utils.R`) instead. It re-raises each warning as a classed `cfbfastR_warning` that names the function, and lets the body finish.

This rule applies to **every return variable name**, not just `df_list`: `plays_df`, `pbp`, `standings`, `teams`, `recruits`, `coaches`, `ratings`, etc. Initialize to the appropriate empty value -- `list()` for named-list returns, `NULL` for single-object returns, `data.frame()` for tibble returns.

## Messaging Layer (cli)

All user-facing messages use `cli`:

- `cli::cli_alert_danger()` for errors inside `tryCatch` handlers
- `cli::cli_alert_warning()` for a degraded-but-continuing result (never from a `tryCatch(warning =)` handler)
- `cli::cli_alert_info()` / `cli::cli_alert_success()` for progress and success
- `cli::cli_warn()` / `cli::cli_abort()` for **raised** conditions (e.g., argument validation, mis-set API key)

**Do not pass raw condition objects to glue-interpolated `cli_*` calls.** An unparenthesized `{e}` will try to coerce the condition to character. Always extract the message first:

```r
# WRONG -- glue tries to interpolate the condition itself
cli::cli_alert_danger("Error: {e}")

# RIGHT -- pass the message string
cli::cli_alert_danger("Error: {conditionMessage(e)}")
```

## Data Processing Pipeline

```r
raw_data |>
  data.frame(stringsAsFactors = FALSE) |>
  dplyr::as_tibble() |>
  janitor::clean_names() |>
  make_cfbfastR_data("Description of payload", Sys.time())
```

`make_cfbfastR_data()` sets the class to `c("cfbfastR_data", "tbl_df", "tbl", "data.frame")` and attaches `cfbfastR_timestamp` and `cfbfastR_type` attributes. `dplyr` verbs strip class by default, so apply `make_cfbfastR_data()` **after** the final transformation.

## Column Drift Resilience

Both CFBD and ESPN add columns over time without removing old ones, and occasionally rename or drop columns. Two guardrails apply:

1. **Inside functions** -- when dropping a known-transient column, use `dplyr::select(-dplyr::any_of("colname"))` instead of `dplyr::select(-"colname")`. The bare form errors the moment upstream drops that column; `any_of()` no-ops silently.
2. **Inside pipelines that rename** -- use `dplyr::rename(dplyr::any_of(c(new = "old")))` so a schema drift that removes `old` is survivable.

## Scalar Defaults + `cli::cli_abort` Validation

Function default arguments must be a **single chosen value**, not a `c(...)` vector. Document allowed choices in `@param` and validate inside the body with `cli::cli_abort()`. Do **not** rely on `match.arg(c(...))` -- it conflates "default" with "allowed set", and any caller passing a value at the front of the vector silently gets the first element.

**Before (anti-pattern):**

```r
cfbd_pbp_data_v2 <- function(year, week = NULL,
                             output = c("default", "lean", "full"), ...) {
  output <- match.arg(output)
  # ...
}
```

**After (cfbfastR convention):**

```r
#' @param output Column tier to return. One of `"default"` (recommended baseline),
#'   `"lean"` (compact dashboard set), or `"full"` (every modeled column).
cfbd_pbp_data_v2 <- function(year, week = NULL,
                             output = "default", ...) {
  if (!is.character(output) || length(output) != 1L ||
      !output %in% c("default", "lean", "full")) {
    cli::cli_abort(c(
      "{.arg output} must be one of {.val default}, {.val lean}, or {.val full}.",
      "i" = "Got {.val {output}}."
    ))
  }
  # ...
}
```

This pattern is enforced across the catalog and v2 PBP entry points.

## Self-Describing Returns

Every ESPN catalog wrapper returns a `cfbfastR_data` tibble whose leading columns echo the query arguments that produced it (`season`, `season_type`, `week`, `team_id`, `athlete_id`, `coach_id`, `game_id`, ...). This is implemented by a single helper in `R/utils_attach_query_meta.R`:

```r
df <- df |>
  janitor::clean_names() |>
  make_cfbfastR_data("ESPN CFB scoreboard", Sys.time()) |>
  .attach_query_meta_auto()
```

`.attach_query_meta_auto()` introspects the caller's formals via `sys.function(-1L)` + `parent.frame()` and lifts conventionally-named query args onto the response frame as the **leading** columns. `year` is canonicalised to `season`. Response columns win on name collision -- ESPN is authoritative for any field that already exists in the payload.

Adding a new query arg to a catalog wrapper's signature (e.g., `group_id`) auto-flows through to the response without further edits, as long as the new arg uses one of the conventional names.

## HTTP Layer

- **CFBD** -- base URL `https://api.collegefootballdata.com/`. Auth is a bearer token in the `Authorization: Bearer ...` header, read from `Sys.getenv("CFBD_API_KEY")`. The `?register_cfbd` help page shows how to save it with `Sys.setenv()` or `~/.Renviron`. CFBD endpoints are **not** cached.
- **ESPN catalog** -- two base hosts: `site.api.espn.com` (rich JSON for scoreboards, teams, athletes) and `sports.core.api.espn.com` (the `$ref`-heavy "core" API). No auth required. ESPN catalog calls are cached through `cachem` + `memoise`, controlled by `options(cfbfastR.cache = "memory" | "filesystem" | "off")` and `options(cfbfastR.cache_duration = 86400)`. Use `espn_cfb_clear_cache()` after upstream schema changes.

## Testing

- Use `skip_on_cran()` for every live API test. CI runs the live CFBD and ESPN tests (it sets `CFBD_API_KEY`), so they do not call `skip_on_ci()`; only a few Fox, Yahoo and play-by-play engine tests do.
- Add a source-specific guard immediately after `skip_on_cran()`:
  - `skip_if_not(has_cfbd_key(), "CFBD_API_KEY not set")` for `test-cfbd_*.R` (requires `CFBD_API_KEY`)
  - for new `test-espn_cfb_*.R` tests, `skip_if_offline("site.api.espn.com")` (or the `sports.core.api.espn.com` host the test calls); ESPN needs no key
- **Column assertions must always use the subset direction** -- expected ⊆ actual:
  `expect_in(sort(expected_cols), sort(colnames(x)))`. Both CFBD and ESPN add columns without removing old ones, so strict `expect_equal(sort(colnames(x)), sort(cols))` will flag on any new column. The subset direction is the only pattern that survives upstream drift.
- **Always add a skip-if-empty guard immediately after the API call**, before any assertion that touches `x`:

  ```r
  x <- cfbd_game_info(year = 2023, week = 1)
  if (is.null(x) || !is.data.frame(x) || nrow(x) == 0) {
    skip("No rows returned from endpoint at test time")
  }
  ```

  This handles transient 500s, CFBD rate-limit hiccups, and empty responses without polluting the failure report.
- For dynamic columns, `expect_true(all(core_cols %in% colnames(x)))` is equivalent to the subset-direction `expect_in()`.

### Equivalence Harness

`tests/testthat/test-pbp_equivalence.R` asserts that v2 modular PBP (`cfbd_pbp_data_v2()` / `espn_cfb_pbp_v2()`) reproduces the legacy outputs **column-for-column**, with an explicit allow-list of intentional representation deltas (character `id_play`, logical `scoring_play`, total `clock_seconds`, v2 short-name `passer_player_name` / `rusher_player_name` / `receiver_player_name`). Any other column-level drift is a regression.

### Environment Variables

| Variable           | Description                       | Test guard              |
|--------------------|-----------------------------------|-------------------------|
| `CFBD_API_KEY`     | Bearer token for CFBD endpoints   | `has_cfbd_key()`        |

## Documentation Maintenance

Two regeneration steps are part of the commit workflow whenever the relevant sources change. Both are mechanical -- never edit the generated regions by hand.

- **Markdown TOCs.** `CONTRIBUTING.md`, `.github/copilot-instructions.md`, and `.github/pull_request_template.md` carry a doctoc-generated TOC inside marker comments. (`NEWS.md`, `CLAUDE.md` and `cran-comments.md` have none.) After changing a heading in any of them, run (needs Node.js):

  ```sh
  npx doctoc --maxlevel 2 \
    CONTRIBUTING.md .github/copilot-instructions.md .github/pull_request_template.md
  ```

  Use `--maxlevel 2` (level-3 sub-entries crowd the nav).

- **README.md.** Rendered from `README.Rmd`. After editing the Rmd, run `devtools::build_readme()` and commit `README.Rmd` + `README.md` together. Never hand-edit `README.md`.

- **DESCRIPTION.** After editing `DESCRIPTION`, run `usethis::use_tidy_description()` to normalize field order, alphabetize `Imports`/`Suggests`, and reflow long lines.

- **Release notes triad -- `NEWS.md` / `cran-comments.md` / `_pkgdown.yml`.** Whenever you add a `NEWS.md` bullet, check the other two:
  - `NEWS.md` -- all new bullets go under the **top** version heading, the release in progress, inside a `## ` section. Do NOT create a new version section ahead of release.
  - `cran-comments.md` -- every user-visible / behavioral change should be reflected before submission. Internal-only changes can be omitted.
  - `_pkgdown.yml` -- new exports go in the right `reference:` section. `starts_with("cfbd_")` / `starts_with("espn_cfb_")` / `starts_with("load_cfb_")` selectors auto-pick up matching prefixes; explicitly-listed functions need a manual entry.

**Never edit `NAMESPACE` or files under `man/` by hand**; regenerate with `devtools::document()`.

## Conventional Commits

Use the format: `type: description`

Types: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `style`, `perf`, `ci`

- Optional scope is encouraged (e.g., `feat(pbp): ...`, `docs(catalog): ...`).
- Use `type!:` or a `BREAKING CHANGE:` footer for breaking changes.
- Keep commits logically grouped so each commit is easy to review and revert.

**Important**: Never include AI agents or assistants (e.g., Claude, Copilot) as co-authors on commits. Omit all `Co-Authored-By` trailers referencing AI tools.

## Common Pitfalls

- **Return-value initialization is mandatory**: every wrapper that `return(X)` where `X` is assigned only inside `tryCatch(expr = {...})` must initialize `X` *before* the `tryCatch`. Otherwise, when the API errors, `return(X)` throws `object 'X' not found` instead of the intended empty-frame fallback.
- **CFBD rate limits**: free-tier callers hit a per-minute cap quickly. The wrappers surface a `cli::cli_alert_danger()` on 429, but do not retry in a hot loop -- add a `Sys.sleep()` and re-run the failing range.
- **ESPN `$ref` payloads**: ESPN's "core" API often returns `{"$ref": "https://..."}` placeholders instead of inlined team / athlete / venue metadata. Route new ESPN wrappers that consume team metadata through `.espn_pbp_game_meta()` (which falls back to `.espn_cfb_team_lookup()`) rather than reading team fields directly.
- **`output = c(...)` default**: do **not** declare `output = c("default", "lean", "full")` and call `match.arg()`. Use a single-value default (`output = "default"`) and validate with `cli::cli_abort()`. The c-vector form silently picks the first element when the caller passes a vector.
- **Native pipe + `magrittr` placeholder**: `|>` does **not** support the `.` placeholder. Use `_` (R 4.2+) or wrap in an explicit lambda `\(x) ...`. Mixing `.` after `|>` will silently no-op.
- **`%||%` is rlang-imported**: do not redefine it locally; import via `@importFrom rlang %||%`.
- **`make_cfbfastR_data()` class order**: the class vector is `c("cfbfastR_data", "tbl_df", "tbl", "data.frame")`. Apply `make_cfbfastR_data()` **after** the final dplyr transformation, since `dplyr` verbs strip class.
- **Column drift**: ESPN and CFBD add columns over time -- use subset-direction column assertions (`expect_in(expected, actual)`) and `dplyr::any_of()` for transient-column drops/renames.
- **Local dev artifacts**: `.vscode`, `.claude`, `.positai`, `.remember`, `tools/` can surface as `R CMD check` notes. Keep `.Rbuildignore` patterns for each.
- **Empty CFBD responses**: an out-of-coverage season returns HTTP 200 with `[]`, which parses to a zero-length list; `janitor::clean_names()` then aborts on the absent dimnames and the caller sees a parse error instead of "no rows". Guard with `if (is.data.frame(parsed) && nrow(parsed) > 0)` before cleaning -- the `cfbd_passing_*` / `cfbd_rushing_*` wrappers do, because they only cover 2025 onward so the empty path is the common case, not an edge. (`cfbd_metrics_wepa_*` still has the unguarded behavior.)
- **Auditing CFBD endpoint coverage**: the OpenAPI document is embedded in `https://api.collegefootballdata.com/swagger/swagger-ui-init.js` as `options.swaggerDoc`; `/swagger/v1/swagger.json` serves the Swagger UI shell, not the spec. Diff against BOTH URL shapes used in `R/` -- a full `https://api.collegefootballdata.com/...` literal (nearly every wrapper) and `endpoint_path <- "..."` (only `cfbd_metrics_fg_ep()`), or the latter reports as a false gap.
- **Wide passing/rushing frames**: these are wide by construction (a production block repeated per pass location or run direction, doubled `offense_`/`defense_` on team endpoints -- up to 385 columns). Document the block and naming scheme once in the family topic rather than emitting a 385-row returns table, and remember `*_available` columns are the denominators for the means, not statistics.
- **Model cards are the feature contract**: `calculate_*()` validates against `<model>.card.json` from the `cfb_model_artifacts` bundle, never a restated list, and reads era cutpoints from `era_contract`. Restating them is what caused cfbfastR-cfb-data#70. `.cfb_model_file()` fetches cards as well as boosters.
- **`df[["season"]]`, never `df$season`**: `$` partial-matches on data frames, so a pbp frame carrying `season_type` but no `season` returns `"regular"` and the era comparison silently runs against a season *type*.
- **EP scoring goes through `.ep_predict()`**: R's class order (`.EP_LEV`: `No_Score, FG, Opp_FG, ...`) is not sportsdataverse-py's, and the bundle ships a permutation `.ep_predict()` applies. Reimplementing the reshape leaves every column present and every value mis-assigned.
- **Never hand-edit `NAMESPACE` or files under `man/`**; regenerate with `devtools::document()`.

## Cheat sheet

There is a printable one-page reference for this package at
<https://sportsdataverse.org/cheatsheets/cfbfastR.pdf>, one of [a set covering every SportsDataverse package](https://sportsdataverse.org/cheatsheets).
Keep it in mind when adding or renaming an exported function: the sheet is a
hand-built canvas, so a surface change means the sheet needs a revision too.



# **cfbfastR** <a href='https://cfbfastR.sportsdataverse.org/'><img alt="cfbfastR hex logo" src='https://raw.githubusercontent.com/sportsdataverse/cfbfastR/main/logo.png' align="right" width="20%" min-width="100px"/></a>

<!-- badges: start -->

[![CRAN version](https://img.shields.io/badge/dynamic/json?style=for-the-badge&color=success&label=CRAN%20version&prefix=v&query=%24.Version&url=https%3A%2F%2Fcrandb.r-pkg.org%2FcfbfastR)](https://CRAN.R-project.org/package=cfbfastR)
[![CRAN downloads](https://img.shields.io/badge/dynamic/json?style=for-the-badge&color=success&label=Downloads&query=%24%5B0%5D.downloads&url=https%3A%2F%2Fcranlogs.r-pkg.org%2Fdownloads%2Ftotal%2F2021-10-26%3Alast-day%2FcfbfastR)](https://CRAN.R-project.org/package=cfbfastR)
[![R-universe](https://img.shields.io/badge/dynamic/json?style=for-the-badge&color=success&label=r-universe&prefix=v&query=%24.Version&url=https%3A%2F%2Fsportsdataverse.r-universe.dev%2Fapi%2Fpackages%2FcfbfastR)](https://sportsdataverse.r-universe.dev/cfbfastR)
[![Version-Number](https://img.shields.io/github/r-package/v/sportsdataverse/cfbfastR?label=cfbfastR&logo=R&style=for-the-badge)](https://github.com/sportsdataverse/cfbfastR/)
[![R-CMD-check](https://img.shields.io/github/actions/workflow/status/sportsdataverse/cfbfastR/R-CMD-check.yaml?branch=main&label=R-CMD-Check&logo=R&logoColor=white&style=for-the-badge)](https://github.com/sportsdataverse/cfbfastR/actions/workflows/R-CMD-check.yaml)
[![Codecov](https://img.shields.io/codecov/c/github/sportsdataverse/cfbfastR?logo=codecov&style=for-the-badge)](https://app.codecov.io/gh/sportsdataverse/cfbfastR)
[![pkgdown](https://img.shields.io/github/actions/workflow/status/sportsdataverse/cfbfastR/pkgdown.yaml?branch=main&label=pkgdown&logo=github&style=for-the-badge)](https://github.com/sportsdataverse/cfbfastR/actions/workflows/pkgdown.yaml)
[![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg?style=for-the-badge&logo=github)](https://lifecycle.r-lib.org/articles/stages.html#stable)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](https://github.com/sportsdataverse/cfbfastR/blob/main/LICENSE.md)
[![Contributors](https://img.shields.io/github/contributors/sportsdataverse/cfbfastR?style=for-the-badge)](https://github.com/sportsdataverse/cfbfastR/graphs/contributors)
[![GitHub stars](https://img.shields.io/github/stars/sportsdataverse/cfbfastR?style=for-the-badge&logo=github)](https://github.com/sportsdataverse/cfbfastR)
[![X Follow](https://img.shields.io/twitter/follow/cfbfastR?color=blue&label=%40cfbfastR&logo=x&style=for-the-badge)](https://x.com/cfbfastR)
[![X Follow](https://img.shields.io/twitter/follow/SportsDataverse?color=blue&label=%40SportsDataverse&logo=x&style=for-the-badge)](https://x.com/SportsDataverse)

<!-- badges: end -->

The goal of [**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) is
to provide the community with an R package for working with CFB data. It
is an R API wrapper around <https://collegefootballdata.com/>. Beyond
data aggregation and tidying ease, one of the multitude of services that
[**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) provides is for
benchmarking open-source expected points and win probability metrics.

## **Data status**

The release-backed `load_*()` functions read assets on
[sportsdataverse-data](https://github.com/sportsdataverse/sportsdataverse-data/releases)
(`load_cfb_schedules()`, `load_cfb_rosters()` and `load_cfb_teams()`
call the CFBD API instead). The badges below are rebuilt nightly from
each producer’s latest workflow run and newest release files; idle means
the sport is out of season. Full detail:
[sportsdataverse.org/status](https://sportsdataverse.org/status).

| Dataset                                                                                                 | Data updated                                                                                                                                                                                                                                                                         | Through                                                                                                                                                                                                                                                                                | Pipeline                                                                                                                                                                                                                                                                       | Update workflows                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| :------------------------------------------------------------------------------------------------------ | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [College football (ESPN)](https://github.com/sportsdataverse/cfbfastR-cfb-data)                         | [![cfbfastR-cfb-data data updated](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fupdated.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)           | [![cfbfastR-cfb-data through season](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fthrough.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)           | [![cfbfastR-cfb-data pipeline state](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fstatus.json)](https://sportsdataverse.org/status#cfbfastR-cfb-data)                | [![cfbfastR-cfb-data daily\_cfb](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-daily_cfb.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/daily_cfb.yml) [![cfbfastR-cfb-data cfb\_ratings\_cron](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-cfb_ratings_cron.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/cfb_ratings_cron.yml) [![cfbfastR-cfb-data cfb\_fpi\_weekly](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-cfb_fpi_weekly.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/cfb_fpi_weekly.yml) [![cfbfastR-cfb-data cfb\_recruiting\_proj\_cron](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-cfb_recruiting_proj_cron.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/cfb_recruiting_proj_cron.yml) [![cfbfastR-cfb-data cfb\_model\_pipeline](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-cfb_model_pipeline.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/cfb_model_pipeline.yml) [![cfbfastR-cfb-data espn\_daily\_snapshots](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-cfb-data%2Fwf-espn_daily_snapshots.json)](https://github.com/sportsdataverse/cfbfastR-cfb-data/actions/workflows/espn_daily_snapshots.yml) |
| [College football play-by-play (CollegeFootballData)](https://github.com/sportsdataverse/cfbfastR-data) | [![cfbfastR-data data updated](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-data%2Fupdated.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)                   | [![cfbfastR-data through season](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-data%2Fthrough.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)                   | [![cfbfastR-data pipeline state](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-data%2Fstatus.json)](https://sportsdataverse.org/status#cfbfastR-data)                            | [![cfbfastR-data daily\_cfb](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2FcfbfastR-data%2Fwf-daily_cfb.json)](https://github.com/sportsdataverse/cfbfastR-data/actions/workflows/daily_cfb.yml)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| [College football (stats.ncaa.org)](https://github.com/sportsdataverse/ncaa-mfb-football-data)          | [![ncaa-mfb-football-data data updated](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fncaa-mfb-football-data%2Fupdated.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases) | [![ncaa-mfb-football-data through season](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fncaa-mfb-football-data%2Fthrough.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases) | [![ncaa-mfb-football-data pipeline state](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fncaa-mfb-football-data%2Fstatus.json)](https://sportsdataverse.org/status#ncaa-mfb-football-data) | [![ncaa-mfb-football-data daily\_ncaa\_mfb\_data](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fncaa-mfb-football-data%2Fwf-daily_ncaa_mfb_data.json)](https://github.com/sportsdataverse/ncaa-mfb-football-data/actions/workflows/daily_ncaa_mfb_data.yml)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| [Conference, division and ballpark reference](https://github.com/sportsdataverse/sdv-reference-data)    | [![sdv-reference-data data updated](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fsdv-reference-data%2Fupdated.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)         | [![sdv-reference-data through season](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fsdv-reference-data%2Fthrough.json)](https://github.com/sportsdataverse/sportsdataverse-data/releases)         | [![sdv-reference-data pipeline state](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fsportsdataverse%2F.github%2Fmain%2Fstatus%2Fbadges%2Fsdv-reference-data%2Fstatus.json)](https://sportsdataverse.org/status#sdv-reference-data)             | —                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |

## **Installation**

You can install the CRAN version of [**`cfbfastR`**](https://CRAN.R-project.org/package=cfbfastR) with:

```r
install.packages("cfbfastR")
```

You can install the latest build from [R-universe](https://sportsdataverse.r-universe.dev/cfbfastR) with:

```r
install.packages("cfbfastR", repos = c("https://sportsdataverse.r-universe.dev", getOption("repos")))
```

You can install the development version of [**`cfbfastR`**](https://github.com/sportsdataverse/cfbfastR/) from GitHub with:

```r
if (!requireNamespace("pak", quietly = TRUE)) install.packages("pak")
pak::pak("sportsdataverse/cfbfastR")
# or, with remotes:
# if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
# remotes::install_github("sportsdataverse/cfbfastR")
```

## **Quick start**

The release loaders need no API key; the `cfbd_*()` functions need a `CFBD_API_KEY` (see
[College Football Data API Keys](#college-football-data-api-keys) below).

```r
library(cfbfastR)

# play-by-play with EPA/WPA for a season, from the data releases
pbp <- load_cfb_pbp(seasons = 2024)

# today's games from the ESPN scoreboard
espn_cfb_scoreboard()

# week 1 game info from the CollegeFootballData API
cfbd_game_info(year = 2024, week = 1)

# how the winner won one game, in expected points, from ESPN play-by-play
# (load_espn_cfb_pbp() reads parquet, so it needs arrow: install.packages("arrow"))
espn_pbp <- load_espn_cfb_pbp(seasons = 2024)
story <- cfb_game_story(espn_pbp[espn_pbp$game_id == 401628333, ])
story$summary
```

Every loader family is listed under [Full Season Data Loaders](#full-season-data-loaders), and the
[intro vignette](https://cfbfastR.sportsdataverse.org/articles/intro.html) walks through a first analysis.

## **Full Season Data Loaders**

`cfbfastR` ships seven loader families that pull pre-built season
datasets from the [sportsdataverse-data
releases](https://github.com/sportsdataverse/sportsdataverse-data/releases)
— no API key, no scraping, one function call per dataset:

| Family                           | Functions                                                                                                                                                                                                                                                                         | Source / contents                                                                                                                                                                                                                                                | Coverage                     |
| -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------- |
| Classic                          | `load_cfb_pbp()`                                                                                                                                                                                                                                                                  | The original cfbfastR EPA/WPA play-by-play                                                                                                                                                                                                                       | pbp 2014+                    |
| ESPN                             | `load_espn_cfb_*()` (29)                                                                                                                                                                                                                                                          | ESPN-derived datasets: pbp, schedules, team/player box, drives, game rosters, linescores, betting, play participants, FPI power index, percentiles, passing/rushing/receiving EPA splits, team summaries, model pbp, and thirteen `adv_*` advanced-stat datasets | mostly 2004+                 |
| Ratings & recruiting             | `load_cfb_ratings()`, `load_cfb_ratings_weekly()`, `load_cfb_fpi_weekly()`, `load_cfb_team_summaries_weekly()`, `load_cfb_team_talent()`, `load_cfb_recruits()`, `load_cfb_recruiting_proj()`, `load_cfb_returning_production()`, plus the `load_cfb_*_crosswalk()` id crosswalks | Season/weekly power ratings, talent composite, recruiting, ESPN↔Fox↔Yahoo id crosswalks                                                                                                                                                                          | varies (2002+)               |
| Injuries & season usage          | `load_cfb_injuries()`, `load_cfb_usage_*()` (11)                                                                                                                                                                                                                                  | ESPN’s daily injury list and season usage leaderboards: players, position groups, tackles, teams, drive scripting and special teams                                                                                                                              | mostly 2004+; injuries 2026+ |
| Schedules, player WAR & matchups | `load_cfb_schedules_release()`, `load_cfb_player_war()`, `load_cfb_matchup_line()`, `load_cfb_team_portal()`                                                                                                                                                                      | Season schedules with scores and playoff details, player wins above replacement, one row per FBS matchup with the line and both teams’ form, transfer portal counts by team                                                                                      | varies (2001+)               |
| NCAA (stats.ncaa.org)            | `load_ncaa_mfb_*()` (10)                                                                                                                                                                                                                                                          | pbp (native + cfbfastR-shaped), drives, linescore, officials, player/team stats, rosters, schedule, teams — includes FCS and lower divisions ESPN misses                                                                                                         | 2013+                        |
| Conference & division membership | `load_cfb_groups()`, `load_cfb_group_seasons()`, `load_cfb_group_aliases()`, `load_cfb_team_group_seasons()`                                                                                                                                                                      | Subdivision, conference and division lineages, each group’s name, parent and member count by season, ESPN/CFBD id aliases, and every team’s groups per season                                                                                                    | 1869+                        |

**Which play-by-play do I want?**

  - `load_cfb_pbp()` — the classic cfbfastR pbp with the full EPA/WPA
    model columns; 2014+, FBS games plus FCS games from 2022 (filter on
    `home_team_division` / `away_team_division`). Existing code keeps
    working unchanged.
  - `load_espn_cfb_pbp()` — the ESPN-derived pbp (about 500 columns
    incl. EPA/WPA and participant ids) with deeper history, 2004+. This is the
    release sportsdataverse-py's `load_cfb_pbp()` reads, so use it when R
    and Python must agree on rows and columns (R keeps the play `id` as
    character, Python as an integer); the two `load_cfb_pbp()`s read
    different releases.
  - `load_ncaa_mfb_pbp()` — stats.ncaa.org pbp incl. FCS and lower
    divisions, 2013+; `load_ncaa_mfb_pbp_cfbfastr()` is the same data
    reshaped onto cfbfastR pbp column conventions for cross-source
    binds.

These release loaders accept a vector of seasons (or `seasons = TRUE`
for everything published) and an optional `dbConnection` + `tablename`
to write straight into a database instead of returning a tibble.

`load_cfb_schedules()`, `load_cfb_rosters()` and `load_cfb_teams()` are
not release loaders: they call the CollegeFootballData API (through
`cfbd_game_info()`, `cfbd_team_roster()` and `cfbd_team_info()`), so
they need a `CFBD_API_KEY` and take no `dbConnection` or `tablename`.
`load_cfb_teams()` takes `fbs_only` instead of `seasons`.
`load_cfb_schedules_release()` reads schedules from the release instead, with
no key.

## **CollegeFootballData API coverage**

The `cfbd_*()` wrappers cover **93 of the 93 endpoints** in the current
CFBD specification (v5.33.2). The most recent additions are the punting,
passing and rushing families, which carry charting detail the older
`cfbd_stats_*()` and `cfbd_metrics_*()` functions do not:

``` r
# season passing production, split across seven pass locations
cfbd_passing_players_season(year = 2025, team = "Texas")

# every pass with air yards, YAC, target id and location
cfbd_passing_plays(year = 2025, week = 5, outcome = "interception")

# rushing production split across four run directions, offense and defense
cfbd_rushing_teams_season(year = 2025, team = "Texas")

# every punt with gross, net and return yards and where the kick ended
cfbd_punting_plays(year = 2025, week = 1, team = "Texas")
```

The passing and rushing endpoints begin in **2025** and the punting
endpoints in **2015**; earlier seasons return an empty data frame rather
than an error. See `?cfbd_passing`, `?cfbd_rushing` and `?cfbd_punting`
— the frames are wide (up to 385 columns) because one production block
repeats per location or direction, so the family topics document the
block and the naming scheme once instead of listing every column.

## **Proxy support**

If you run `cfbfastR` from behind a corporate proxy, set it once per
session and every `cfbd_*()` call routes through it (the `espn_cfb_*()` functions don't read this option):

``` r
options(cfbfastR.proxy = "http://proxy.host.example:8080")
# or, for an authenticated proxy:
options(cfbfastR.proxy = list(
  url = "http://proxy.host.example", port = 8080,
  username = "me", password = "pw", auth = "basic"
))
```

The resolution order is: explicit `proxy =` argument -\>
`getOption("cfbfastR.proxy")` -\> `http_proxy` / `https_proxy` env vars.
See the [intro
vignette](https://cfbfastR.sportsdataverse.org/articles/intro.html) for
full detail.

## **Model cache**

The EPA, win probability and other models behind `calculate_*()`,
`cfbd_pbp_data(epa_wpa = TRUE)` and `espn_cfb_pbp(epa_wpa = TRUE)` are
downloaded from GitHub the first time they are needed. They are cached
in `file.path(tools::R_user_dir("cfbfastR", "cache"), "models")` and
refreshed once a day (change it in seconds,
e.g. `options(cfbfastR.cache_duration = 7 * 86400)` for a week). A
model is kept in memory for the rest of the R session once it is loaded,
so the daily refresh does not reach a session that already uses it:
restarting R drops the loaded models but not the cache, so a new session
still reads the cached copy until it expires. An expired copy only
triggers a download attempt: if the download fails, the expired copy is
used and stays loaded for the session. To pick up a new model at once,
run `cfb_clear_model_cache()`, which deletes the cache and the loaded
models; do that with a working connection, since it also removes the
offline fallback.

If a 3.1.0 build installed from R-universe or GitHub since 2026-11-04 stops
with "non-conformable arguments" on a game that reaches overtime, update the
package and restart R: the bundle's 2026-12-15 overtime card has a column that
builds from before [#248](https://github.com/sportsdataverse/cfbfastR/issues/248)
cannot read. CRAN 3.0.0 is not affected.

## **Documentation**

- [Package site](https://cfbfastR.sportsdataverse.org/)
- [Function reference](https://cfbfastR.sportsdataverse.org/reference/index.html)
- Articles:
  - [Getting Started with cfbfastR: College Football Analytics in R](https://cfbfastR.sportsdataverse.org/articles/intro.html)
  - [ESPN College Football Cookbook](https://cfbfastR.sportsdataverse.org/articles/cfbfastR-espn-cookbook.html)
  - [CFB Data Betting Lines Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_betting.html)
  - [CFB Data Games Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_games.html)
  - [CFB Data Plays Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_plays.html)
  - [CFB Data Recruiting Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_recruiting.html)
  - [CFB Data Stats Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_stats.html)
  - [CFB Data Teams Examples](https://cfbfastR.sportsdataverse.org/articles/cfbd_teams.html)
  - [Expected Points in College Football: How the Model Works (Part I)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-i.html)
  - [How the Expected Points Model Is Built (Part II)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-ii.html)
  - [A History of Expected Points Models in Football (Part III)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iii.html)
  - [What Is EPA in College Football? Expected Points Added Explained (Part IV)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iv.html)
  - [Win Probability in College Football: wp, WPA and vegas_wp (Part V)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-v.html)
  - [CPOE, xpass, Field Goals and Fourth Downs: The Derived Models (Part VI)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-vi.html)
  - [College Football Team Ratings: Opponent-Adjusted EPA, Week by Week](https://cfbfastR.sportsdataverse.org/articles/college-football-team-ratings-model.html)
  - [Simulating a College Football Season with cfbseedR](https://cfbfastR.sportsdataverse.org/articles/cfbseedR-season-simulation.html)
  - [Making Animated Win Probability Charts with cfbfastR](https://cfbfastR.sportsdataverse.org/articles/animated-wp-plotting.html)
  - [Creating Fourth Down Tendency Plots Using cfbfastR](https://cfbfastR.sportsdataverse.org/articles/fourth-down-plot-tutorial.html)
  - [Rolling EPA Graph](https://cfbfastR.sportsdataverse.org/articles/rolling-epa-graph.html)
  - [Intro to Visualizing Recruiting Geography](https://cfbfastR.sportsdataverse.org/articles/map-tutorial.html)
  - [Visualizing Team Talent from Player Recruiting Rankings](https://cfbfastR.sportsdataverse.org/articles/nth-rated-recruit.html)
- [NEWS / changelog](https://cfbfastR.sportsdataverse.org/news/index.html)

## **Breaking Changes**

[**Full News on
Releases**](https://cfbfastR.sportsdataverse.org/news/index.html)

#### **College Football Data API Keys**

The [CollegeFootballData API](https://collegefootballdata.com/) now
requires an API key, here’s a quick run-down:

  - To get an API key, follow the directions here: [College Football
    Data Key Registration.](https://collegefootballdata.com/key)

  - Using the key: You can save the key for consistent usage by adding
    `CFBD_API_KEY=YOUR-API-KEY-HERE` to your .Renviron file (easily
    accessed via
    [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html)).
    Run
    [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html),
    a new script will pop open named `.Renviron`, **THEN** paste the
    following in the new script that pops up (with**out** quotations)

<!-- end list -->

``` r
CFBD_API_KEY = YOUR-API-KEY-HERE
```

Save the script and restart your RStudio session, by clicking `Session`
(in between `Plots` and `Build`) and click `Restart R` (there also
exists the shortcut `Ctrl + Shift + F10` to restart your session). If
set correctly, from then on you should be able to use any of the `cfbd_`
functions without any other changes.

  - For less consistent usage: At the beginning of every session or
    within an R environment, save your API key as the environment
    variable `CFBD_API_KEY` (with quotations) using a command like the
    following.

<!-- end list -->

``` r
Sys.setenv(CFBD_API_KEY = "YOUR-API-KEY-HERE")
```

## **Companion packages**

Other SportsDataverse packages work directly on `cfbfastR` data:

  - [**`cfbseedR`**](https://cfbseedR.sportsdataverse.org/) — simulate
    college football seasons: conference standings with each
    conference’s tiebreakers and the 12-team College Football Playoff.
    CRAN: `install.packages("cfbseedR")`.
  - [**`cfb4th`**](https://cfb4th.sportsdataverse.org/) — fourth-down
    decision tables (go, field goal or punt) on `cfbfastR` play-by-play.
    r-universe only.
  - [**`sdvplotR`**](https://sdvplotR.sportsdataverse.org/) — team
    logos, colors, headshots and `gt` tables for every SportsDataverse
    league, `league = "cfb"` included. CRAN:
    `install.packages("sdvplotR")`.
  - [**`sportyR`**](https://sportyR.sportsdataverse.org/) — regulation
    playing surfaces for `ggplot2`, including the college football field
    (`geom_football("ncaa")`). CRAN: `install.packages("sportyR")`.
  - [**`cfbplotR`**](https://cfbplotR.sportsdataverse.org/) — college
    football logos and colors for `ggplot2` and `gt`. r-universe only.

The r-universe packages install with:

``` r
install.packages(
  c("cfb4th", "cfbplotR"),
  repos = c("https://sportsdataverse.r-universe.dev", getOption("repos"))
)
```

## **The SportsDataverse**

[**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) is part of the [SportsDataverse](https://sportsdataverse.org/), a set of
open-source packages for sports data.

| Package | Sport / Scope |
|---|---|
| [**cfbfastR**](https://cfbfastR.sportsdataverse.org/) | College football |
| [**hoopR**](https://hoopR.sportsdataverse.org/) | Men's basketball (NBA and NCAA) |
| [**wehoop**](https://wehoop.sportsdataverse.org/) | Women's basketball (WNBA and NCAA) |
| [**fastRhockey**](https://fastRhockey.sportsdataverse.org/) | Hockey (NHL and PWHL) |
| [**baseballr**](https://billpetti.github.io/baseballr/) | Baseball (MLB, MiLB, NCAA) |
| [**softballR**](https://github.com/sportsdataverse/softballR) | College softball |
| [**oddsapiR**](https://oddsapiR.sportsdataverse.org/) | Sports betting odds |
| [**recruitR**](https://recruitR.sportsdataverse.org/) | College football recruiting |
| [**usfootballR**](https://usfootballR.sportsdataverse.org/) | US soccer |
| [**cfbseedR**](https://cfbseedR.sportsdataverse.org/) · [**cfb4th**](https://cfb4th.sportsdataverse.org/) | CFB playoff simulation · fourth-down decisions |
| [**cfbplotR**](https://cfbplotR.sportsdataverse.org/) · [**sdvplotR**](https://sdvplotR.sportsdataverse.org/) · [**sportyR**](https://sportyR.sportsdataverse.org/) | Logos, colors, tables · playing surfaces |
| [**sportsdataverse-R**](https://r.sportsdataverse.org/) | Umbrella R metapackage |
| [**sportsdataverse-py**](https://py.sportsdataverse.org/) · [**sportsdataverse.js**](https://js.sportsdataverse.org/) | Python and Node.js |

See the full ecosystem at [sportsdataverse.org](https://sportsdataverse.org/).

## **Follow [cfbfastR](https://x.com/cfbfastR) and the [SportsDataverse](https://x.com/SportsDataverse) on X and star this repo**

[![X (formerly Twitter)
Follow](https://img.shields.io/twitter/follow/cfbfastR?style=for-the-badge&logo=x&label=%40cfbfastR&color=eee&link=https%3A%2F%2Fx.com%2FcfbfastR)](https://x.com/cfbfastR)
[![Twitter
Follow](https://img.shields.io/twitter/follow/SportsDataverse?color=blue&label=%40SportsDataverse&logo=x&style=for-the-badge)](https://x.com/SportsDataverse)

[![GitHub
stars](https://img.shields.io/github/stars/sportsdataverse/cfbfastR.svg?color=eee&logo=github&style=for-the-badge&label=Star%20cfbfastR&maxAge=2592000)](https://github.com/sportsdataverse/cfbfastR)

<a href="https://www.star-history.com/#sportsdataverse/cfbfastR&amp;Date">
<picture>
<source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/sportsdataverse/cfbfastR/star-history/star-history-dark.svg">
<img alt="Star history of sportsdataverse/cfbfastR" src="https://raw.githubusercontent.com/sportsdataverse/cfbfastR/star-history/star-history.png" width="600">
</picture> </a>

## **Our Authors**

  - [Saiem Gilani](https://x.com/saiemgilani)
    <a href="https://x.com/saiemgilani" target="blank"><img src="https://img.shields.io/twitter/follow/saiemgilani?color=blue&label=%40saiemgilani&logo=x&style=for-the-badge" alt="@saiemgilani" /></a>
    <a href="https://github.com/saiemgilani" target="blank"><img src="https://img.shields.io/github/followers/saiemgilani?color=eee&logo=Github&style=for-the-badge" alt="@saiemgilani" /></a>

  - [Akshay Easwaran](https://x.com/akeaswaran)
    <a href="https://x.com/akeaswaran" target="blank"><img src="https://img.shields.io/twitter/follow/akeaswaran?color=blue&label=%40akeaswaran&logo=x&style=for-the-badge" alt="@akeaswaran" /></a>
    <a href="https://github.com/akeaswaran" target="blank"><img src="https://img.shields.io/github/followers/akeaswaran?color=eee&logo=Github&style=for-the-badge" alt="@akeaswaran" /></a>

  - Jared Lee </br>
    <a href="https://github.com/Kazink36" target="blank"><img src="https://img.shields.io/github/followers/Kazink36?color=eee&logo=Github&style=for-the-badge" alt="@Kazink36" /></a>

  - [Eric Hess](https://x.com/arbitanalytics) </br>
    <a href="https://x.com/arbitanalytics" target="blank"><img src="https://img.shields.io/twitter/follow/arbitanalytics?color=blue&label=%40arbitanalytics&logo=x&style=for-the-badge" alt="@arbitanalytics" /></a>
    <a href="https://github.com/ehess" target="blank"><img src="https://img.shields.io/github/followers/ehess?color=eee&logo=Github&style=for-the-badge" alt="@ehess" /></a>

## **Our Contributors (they're awesome)**

  - [Nate Manzo](https://x.com/cfbnate)
    <a href="https://x.com/cfbnate" target="blank"><img src="https://img.shields.io/twitter/follow/cfbnate?color=blue&label=%40cfbnate&logo=x&style=for-the-badge" alt="@cfbnate" /></a>
    <a href="https://github.com/natemanzo" target="blank"><img src="https://img.shields.io/github/followers/natemanzo?color=eee&logo=Github&style=for-the-badge" alt="@natemanzo" /></a>

  - [Michael Egle](https://x.com/deceptivespeed_)
    <a href="https://x.com/deceptivespeed_" target="blank"><img src="https://img.shields.io/twitter/follow/deceptivespeed_?color=blue&label=%40deceptivespeed_&logo=x&style=for-the-badge" alt="@deceptivespeed_" /></a>
    <a href="https://github.com/michaelegle" target="blank"><img src="https://img.shields.io/github/followers/michaelegle?color=eee&logo=Github&style=for-the-badge" alt="@michaelegle" /></a>

  - [Jason DeLoach](https://x.com/CFBNumbers)
    <a href="https://x.com/CFBNumbers" target="blank"><img src="https://img.shields.io/twitter/follow/CFBNumbers?color=blue&label=%40CFBNumbers&logo=x&style=for-the-badge" alt="@CFBNumbers" /></a>
    <a href="https://github.com/CFBNumbers" target="blank"><img src="https://img.shields.io/github/followers/CFBNumbers?color=eee&logo=Github&style=for-the-badge" alt="@CFBNumbers" /></a>

  - [Tej Seth](https://x.com/tejfbanalytics)
    <a href="https://x.com/tejfbanalytics" target="blank"><img src="https://img.shields.io/twitter/follow/Tejseth41?color=blue&label=%40Tejseth41&logo=x&style=for-the-badge" alt="@Tejseth41" /></a>
    <a href="https://github.com/tejseth" target="blank"><img src="https://img.shields.io/github/followers/tejseth?color=eee&logo=Github&style=for-the-badge" alt="@tejseth" /></a>

  - [Conor McQuiston](https://x.com/ConorMcQ5)
    <a href="https://x.com/ConorMcQ5" target="blank"><img src="https://img.shields.io/twitter/follow/ConorMcQ5?color=blue&label=%40ConorMcQ5&logo=x&style=for-the-badge" alt="@ConorMcQ5" /></a>
    <a href="https://github.com/mcqconor" target="blank"><img src="https://img.shields.io/github/followers/mcqconor?color=eee&logo=Github&style=for-the-badge" alt="@mcqconor" /></a>

  - [Tan Ho](https://x.com/_TanHo)
    <a href="https://x.com/_TanHo" target="blank"><img src="https://img.shields.io/twitter/follow/_TanHo?color=blue&label=%40_TanHo&logo=x&style=for-the-badge" alt="@_TanHo" /></a>
    <a href="https://github.com/tanho63" target="blank"><img src="https://img.shields.io/github/followers/tanho63?color=eee&logo=Github&style=for-the-badge" alt="@tanho63" /></a>

  - [Keegan Abdoo](https://x.com/KeeganAbdoo)
    <a href="https://x.com/KeeganAbdoo" target="blank"><img src="https://img.shields.io/twitter/follow/KeeganAbdoo?color=blue&label=%40KeeganAbdoo&logo=x&style=for-the-badge" alt="@KeeganAbdoo" /></a>
    <a href="https://github.com/keegan-abdoo" target="blank"><img src="https://img.shields.io/github/followers/keegan-abdoo?color=eee&logo=Github&style=for-the-badge" alt="@keegan-abdoo" /></a>

  - [Matt Spencer](https://x.com/Maatspencer)
    <a href="https://x.com/Maatspencer" target="blank"><img src="https://img.shields.io/twitter/follow/Maatspencer?color=blue&label=%40Maatspencer&logo=x&style=for-the-badge" alt="@Maatspencer" /></a>
    <a href="https://github.com/Maatspencer" target="blank"><img src="https://img.shields.io/github/followers/Maatspencer?color=eee&logo=Github&style=for-the-badge" alt="@Maatspencer" /></a>

  - [Sebastian Carl](https://x.com/mrcaseb)
    <a href="https://x.com/mrcaseb" target="blank"><img src="https://img.shields.io/twitter/follow/mrcaseb?color=blue&label=%40mrcaseb&logo=x&style=for-the-badge" alt="@mrcaseb" /></a>
    <a href="https://github.com/mrcaseb" target="blank"><img src="https://img.shields.io/github/followers/mrcaseb?color=eee&logo=Github&style=for-the-badge" alt="@mrcaseb" /></a>

  - [John Edwards](https://x.com/John_B_Edwards) </br>
    <a href="https://x.com/John_B_Edwards" target="blank"><img src="https://img.shields.io/twitter/follow/John_B_Edwards?color=blue&label=%40John_B_Edwards&logo=x&style=for-the-badge" alt="@John_B_Edwards" /></a>
    <a href="https://github.com/john-b-edwards" target="blank"><img src="https://img.shields.io/github/followers/john-b-edwards?color=eee&logo=Github&style=for-the-badge" alt="@john-b-edwards" /></a>

  - [Brad Hill](https://x.com/bradisblogging)</br>
    <a href="https://x.com/bradisblogging" target="blank"><img src="https://img.shields.io/twitter/follow/bradisblogging?color=blue&label=%40bradisblogging&logo=X&style=for-the-badge" alt="@bradisblogging" /></a>
    <a href="https://github.com/bradisbrad" target="blank"><img src="https://img.shields.io/github/followers/bradisbrad?color=eee&logo=Github&style=for-the-badge" alt="@bradisbrad" /></a>

## **Authors Emeritus - `cfbscrapR`\[archived\]**

  - [Meyappan Subbiah](https://x.com/msubbaiah1)
    <a href="https://x.com/msubbaiah1" target="blank"><img src="https://img.shields.io/twitter/follow/msubbaiah1?color=blue&label=%40msubbaiah1&logo=x&style=for-the-badge" alt="@msubbaiah1" /></a>
    <a href="https://github.com/meysubb" target="blank"><img src="https://img.shields.io/github/followers/meysubb?color=eee&logo=Github&style=for-the-badge" alt="@meysubb" /></a>

  - [Parker Fleming](https://x.com/statsowar)
    <a href="https://x.com/statsowar" target="blank"><img src="https://img.shields.io/twitter/follow/statsowar?color=blue&label=%40statsowar&logo=x&style=for-the-badge" alt="@statsowar" /></a>
    <a href="https://github.com/spfleming" target="blank"><img src="https://img.shields.io/github/followers/spfleming?color=eee&logo=Github&style=for-the-badge" alt="@spfleming" /></a>

## **Special Thanks**

  - [Nick Tice](https://github.com/NickTice)

<!-- cheatsheet-section -->

## **Cheat sheet**

A printable one-page reference for **`cfbfastR`** — the function
families, the loaders, and what each one returns.

📄 **[Download the cfbfastR cheat sheet
(PDF)](https://sportsdataverse.org/cheatsheets/cfbfastR.pdf)**

Free to download, print and hand out; light and dark, US Letter
landscape. Every SportsDataverse package has one — browse them all at
**[sportsdataverse.org/cheatsheets](https://sportsdataverse.org/cheatsheets)**.

## **Code of Conduct**

Please note that the cfbfastR project is released with a [Contributor Code of Conduct](https://cfbfastR.sportsdataverse.org/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.

## **Citations**

To cite the [**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) R
package in publications, use:

BibTeX Citation

``` bibtex

@article{gilani_et_al_2021_cfbfastr,
  author = {Saiem Gilani and Akshay Easwaran and Jared Lee and Eric Hess},
  title = {cfbfastR: Access College Football Play by Play Data},
  url = {https://cfbfastR.sportsdataverse.org/},
  doi = {10.32614/CRAN.package.cfbfastR},
  journal = {CRAN: Contributed Packages},
  publisher = {The R Foundation},
  year = {2026}
}
```

## **License**

[**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) is released under the [MIT License](https://github.com/sportsdataverse/cfbfastR/blob/main/LICENSE.md).

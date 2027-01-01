# Changelog

## **cfbfastR v3.1.0**

3.1.0 ships a new model generation: expected points, win probability and
the decision models are now the XGBoost boosters in the shared
`cfb_model_artifacts` bundle, the same files `sportsdataverse-py` scores
with. EPA and WPA therefore differ from 3.0.0 for the same play. See the
model notes below before mixing outputs from the two releases.

### Plays followed by timeouts

- The play-by-play engine looks past timeouts when assigning possession,
  drive boundaries, EPA and WPA. A timeout between the final snap and
  the closing marker no longer hides the result of the game. The legacy
  ESPN engine also recognizes full team names when charging a timeout.
- From 2024 the automatic timeout at two minutes in the second and
  fourth quarters no longer counts against a team. ESPN lists it as a
  timeout of one of the two teams, so that team had one too few left
  until the half ended, which win probability reads. This is
  sportsdataverse-py’s rule.

### Running scores and touchback spots

- The play-by-play engine takes the feed’s errors out of the running
  score before it reads a margin, as sportsdataverse-py does. ESPN’s
  score is wrong for a row or two in many games (a jump to a later
  score, points booked twice, a drop), and the margins, `pos_score_pts`,
  EPA and WPA followed it: 142 plays of 2025 were worth more than 8
  points.
- A play is worth only what it scored. CFBD’s feed lacks some of the
  plays that scored, and their points fell on the next row (a kickoff
  “worth” 34). Those points are now on the board before the row, so its
  starting margin and WPA are right too, and a score posted a row late
  goes back to the play that scored it. No play of 2025 is worth more
  than 8 points now.
- `score_pts` no longer follows the feed’s wrong scores. It was the move
  of the offense’s margin, so where CFBD shows 0 to 0, or a later score,
  for a stretch of rows the plays at both ends were “worth” up to 67
  points. It is now what the play scored, signed for the offense. Of
  1,140 changed plays of nine seasons that ESPN’s list also has, 93% now
  agree with sportsdataverse-py, sign included, against 2% before.
- A score CFBD posts before the play that scored it now goes to that
  play. Such a touchdown or field goal had 0 points, and the plays in
  between started from a score that was not on the board yet. 1,207
  plays of 2014 to 2026 get their points, in 945 games, and in 752 of
  those games the plays now add up to the final score. The margins of
  the plays in between change with it, and so do their EPA and win
  probability.
- CFBD lists some plays twice in 34 games of 2025, once under a
  provisional ESPN id, and files some in the wrong quarter (199 games of
  2025).
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  drops the second copies and puts the others back in place.
- The fourth-down and two-point decisions kick off to the season’s
  touchback spot: the 20 through 2011 and the 25 from 2012. They used
  the 25 in every season.

### Fumbles, returned punts and wiped-out plays as in sportsdataverse-py

Checked against `sportsdataverse-py` on 412 games of 2014 to 2026
(73,959 plays): who recovered a fumble now agrees on every play (it
differed on 724), and 12 play types differ (100 did).

- A fumble’s recovering team is read from the way the text spells the
  school (“IowSt”, “NC STATE”, “Omar Jacobs (BGSU)”) and from the box
  score, which knows the team of the player who recovered it, rather
  than from ESPN’s abbreviation alone. `recovery_team`, `turnover_team`,
  `is_turnover` and the fumble counts behind them change with it.
- A fumble the offense recovers itself is no longer typed as lost when
  the next play belongs to the other team, and a punt returner’s fumble
  the punting team recovers is a “Punt Team Fumble Recovery”. The next
  down after a fumble the offense keeps starts where ESPN ends the play,
  not at the stated yards.
- Four EPA faults are gone. Returned punts typed “Punt Return” (2025 on)
  had none, recovered punt-return fumbles and blocked punts had the
  wrong sign, and a touchdown a penalty wiped out was still worth seven
  points.
- A timeout ESPN files without a team (2025 on) no longer leaves the
  plays after it without timeouts, EPA or win probability, and a play
  with no text keeps its type.
- Kicks the feed types by the fumble that followed them are kicks again,
  `kickoff_oob`, `punt_oob` and `fg_made` ignore a kick named only in a
  penalty or wiped out by one, and `yds_rushed` reads losses,
  kneel-downs and runs cut back to the spot of a foul.
- The penalized team is right where 2004 texts give only a nickname (“15
  yard penalty on Sooners”), and for more spellings of later seasons.

### Model articles describe the December 2026 models

- Every number in the six “Expected Points Model” articles comes from
  the current model bundle (2026.12.12) again; they still described the
  August one. The field goal, two-point and QBR sections change most.
  New there: how each model did on seasons it was not fitted on,
  completion probability with air yards, and how overtime enters win
  probability.
- Two mistakes are corrected. An interception at the line of scrimmage
  was valued as if the other team got the ball at its own 25, not yours,
  and the feature importance tables showed the average gain per split
  where their code returns the total.
- A new article covers the weekly team ratings
  ([`load_cfb_ratings_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings_weekly.md)),
  with a test on the games of 2023 to 2025.

### Column descriptions for player, team and quarterback tables

- [`espn_cfb_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_stats.md),
  [`espn_cfb_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_stats.md)
  and
  [`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
  now describe all 642 of the columns they list, with a note that ESPN
  returns 0 for statistics it does not track.
- The column table of
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  matches the rebuilt 2004-2026 files: 172 columns are new to it
  (penalty enforcement, tacklers, two-point tries, players’ jerseys and
  positions, series, tempo and more), eight that no file has are gone,
  and the types are the ones R reads. `pos_team` and `def_pos_team` are
  team names, not integers. The table says from which season a column
  has values.
- The tables of 17 more `load_espn_cfb_*()` loaders match their files
  too: 635 columns added, five removed and 26 types corrected.
- [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  returns `sequenceNumber`, `start.team.id` and `end.team.id` as
  integers in every season. Some files hold them as text, so the type
  depended on the seasons loaded. `play_id` is now character, like `id`,
  with every digit kept.

### Fumblers, kickoff spots and overtime timeouts as in sportsdataverse-py

- `fumble_player_name` holds the fumbler’s name rather than the 25
  characters before “fumble”. It reads “ fumbled”, “fumbled by ”
  (“Ivey,Trexler” becomes “Trexler Ivey”) and the ball carrier of “John
  Clay rush for 21 yards, fumbled”, and is `NA` where the text names
  only a team, a yard line, the player who returned or recovered the
  ball, or a fumble a review overturned. ESPN’s own placeholder “TEAM”
  (“TEAM fumbled”) stays as it is.
- A fumbler keeps the particle of a compound surname: “Jayden de Laura
  fumbled” gives “Jayden de Laura”, where it gave “Laura” or no name.
  The same holds for “de la”, “del”, “van” and “von”.
- `fumble_recovered_player_name` stops where ESPN’s text starts to tell
  the pass again (“recovered by NMSU Chris Bellamy PAVIA, Diego pass
  short”), so it reads “Chris Bellamy” and his player id is found. A
  text that names only the school there gives `NA`.
- A kickoff fair-caught beyond the 25 is no longer a touchback: the next
  state starts at the catch, not the 25. A penalty enforced after a
  touchback or a fair catch moves the next state to where it was
  enforced.
- Each overtime allots its timeouts by the overtime drives that hold a
  snap, each counted once, and from 2025 one timeout covers the third
  overtime and every later one (the 2025 rule). A 2025 or later overtime
  is ordered by ESPN’s sequence numbers with the timeouts placed by
  their wall clock, so a snap after a timeout reads it as used.
- Three more repairs of the order ESPN files plays in, so that expected
  points and win probability read the right play before and after:
  - two scores of one quarter filed in the wrong order swap back, each
    with its whole drive (2026, 401862844: Army’s field goal was entered
    after Navy’s tying kick);
  - from 2025, a play filed in a later quarter returns to its own
    (401858206);
  - a block of old plays filed after the end of regulation returns to
    its place at the score of that point, and the rows that repeat a
    play are dropped. In 2025 the games 401757303, 401761635 and
    401762508 ended on such a block. A game still in progress is left as
    ESPN files it.

### Column descriptions for the data loaders

- The help pages of 44 `load_*()` functions now describe every column
  they list. 848 of those columns had a name and a type but no
  description. The text was checked against the 2025 release files, so
  it says, for example, which columns hold ESPN team ids rather than
  names and that `yds_punt_gained` in
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  is ESPN’s yardage for the play, not the net punt.

### Catches that end in a safety

- A completed pass downed in the passer’s own end zone, which ends up
  typed “Safety”, counts as a completion, an attempt and a target, as
  `sportsdataverse-py`’s `clean_cfb_pbp()` counts it. Five plays in the
  2014 to 2026 releases change. A play ruled “NO PLAY” still does not
  count.

### Overtime plays with negative ids

- [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  (on its default engine) and
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  place a play with a negative `id_play` after the game’s other plays.
  CFBD numbered only the overtime of 13 games in 2025 that way, so those
  overtimes came out ahead of the opening kickoff and their final score
  was read as the score at the start of the game. `engine = "legacy"`
  still sorts by `id_play` alone.
- [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md)
  warns when the table stores `id_play` as a number and the downloaded
  seasons hold it as text: the database would round the new ids and
  merge plays. `force_rebuild = TRUE` recreates the table and keeps
  those ids exact; a season whose release file still holds numbers stays
  rounded until that file is rebuilt.

### Overtime win probability on builds from before [\#248](https://github.com/sportsdataverse/cfbfastR/issues/248)

- A 3.1.0 build installed from R-universe or GitHub since 2026-11-04 and
  not updated since
  [\#248](https://github.com/sportsdataverse/cfbfastR/issues/248) stops
  with “non-conformable arguments” on games that reach overtime, once it
  fetches the model bundle’s 2026-12-15 overtime card (it has an eighth
  drive-model column that those builds cannot read). It affects win
  probability in `espn_cfb_pbp(epa_wpa = TRUE)`,
  `espn_cfb_pbp_v2(epa_wpa = TRUE)`,
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md),
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  and
  [`create_wpa_naive()`](https://cfbfastR.sportsdataverse.org/reference/create_wpa.md).
  Update the package and restart R; the updated code reads the new card.
  CRAN 3.0.0 does not use the model bundle and is not affected.

### New: game story

- [`cfb_game_story()`](https://cfbfastR.sportsdataverse.org/reference/cfb_game_story.md)
  explains how the winner won one or many games, from the plays of
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md).
  It returns six tibbles: the summary, the winner’s edges in expected
  points (passing, rushing, special teams and other, which split the
  game’s EPA between them, plus turnovers, explosive plays, success
  rate, red zone and late downs), the play that swung the win
  probability most, the score by quarter, each side’s longest unanswered
  run and each side’s top performer by EPA. The frames match
  sportsdataverse-py’s
  [`cfb_game_story()`](https://cfbfastR.sportsdataverse.org/reference/cfb_game_story.md)
  column for column, which a parity test checks on real games. Play ids
  are character, as in
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md).
  Without win probability the moment is the winner’s first score after
  it was last level or behind, so it leads on every play from there.
  Plays without a `game_id` are dropped with a warning.
- The article “How the Winner Won” reads three 2024 games with it.

### New: clearing the model cache

- [`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md)
  deletes the downloaded models, which are cached in
  `file.path(tools::R_user_dir("cfbfastR", "cache"), "models")`, and
  drops the ones already loaded in the session.
  [`?cfb_clear_model_cache`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md),
  [`?calculate_cfb_models`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  and the README now say where the cache is and how often it refreshes,
  and that a model already loaded stays in memory for the session. A
  restart does not clear the cache, so a new session reads the cached
  copy until it expires;
  [`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md)
  picks up a new model at once.
- R sessions that download the same model at the same moment (a `future`
  or `furrr` run on a new machine, for example) no longer write into one
  temporary file. One session could lose its download or read a damaged
  model, and then scored its plays with the retired model after a
  warning.
- A model download that fails no longer leaks R’s own “cannot open URL”
  warnings, and one that reports a non-zero status is no longer cached.
  A `calculate_*()` call that cannot fetch its model or card says why
  (the download’s own message) and that the models come from GitHub.

### New: fourth-down decisions as an exported function

- `cfb_fourth_down_decisions(df, season)` scores each fourth down of
  regulation with more than 30 seconds left in a frame of plays with the
  decision surface the play-by-play builders append (go, field goal and
  punt win probabilities, `go_boost` and `fourth_down_recommendation`).
  It returns exactly what the play-by-play pipeline adds, so cfb4th can
  call it instead of the internal `.pbp_add_fourth_down()`.
- The punt table behind `punt_wp` is new: it is built from where the
  next drive really started after 50,611 punts of 2019 to 2025, so
  touchbacks come out to the 20 instead of the 25. About 1% of
  fourth-down recommendations change. New R sessions read it once the
  model cache is a day old;
  [`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md)
  gets it at once.

### New: player id crosswalk loader

- [`load_cfb_players_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_players_crosswalk.md)
  reads the per-season ESPN athlete to CBS Sports, Fox Sports and Yahoo
  Sports player id crosswalk (2016 on) from the `cfb_crosswalk` release,
  the same asset as sportsdataverse-py’s
  [`load_cfb_players_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_players_crosswalk.md)
  ([\#234](https://github.com/sportsdataverse/cfbfastR/issues/234)).

### New: ESPN injury and usage loaders

- [`load_cfb_injuries()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_injuries.md)
  reads ESPN’s daily college football injury list (2026 on) and eleven
  `load_cfb_usage_*()` loaders read the season usage leaderboards:
  `players`, `position_groups`, `tackles`, `position_group_tackles`,
  `teams`, `drive_scripting`, and the special-teams `st_kickers`,
  `st_punters`, `st_returners`, `st_blocks` and `st_team`. Each reads
  the same `espn_cfb_injuries` / `espn_cfb_usage_*` release asset as the
  sportsdataverse-py loader of the same name and returns the same
  columns.
  [`load_cfb_usage_players()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_players.md)
  and
  [`load_cfb_usage_position_groups()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_position_groups.md)
  include the rush / target EPA split, depth of target (`adot`, mostly
  from 2025) and red-zone shares, and
  [`load_cfb_usage_teams()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_usage_teams.md)
  the team’s touches. A column a season’s file lacks is `NA`, as are
  four kickoff columns of the 2004 kickers, whom ESPN’s text does not
  name. Seasons start where the files do: 2004, but 2014 for the
  position-group and tackle tables and 2008 for `st_blocks`.

### New: schedule, player WAR, game usage, matchup line and transfer portal loaders

- Six loaders read release tables that sportsdataverse-py already
  loaded, and return the same columns:
  - [`load_cfb_schedules_release()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedules_release.md):
    a season’s schedule with scores, venues and playoff details, 2001
    on. It needs no API key;
    [`load_cfb_schedules()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedules.md)
    still asks CollegeFootballData, with its own columns.
  - [`load_cfb_player_war()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_player_war.md):
    wins above replacement for quarterbacks, and from 2014 for rushers
    and receivers, 2004 on.
  - [`load_espn_cfb_adv_player_usage()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_adv_player_usage.md)
    and
    [`load_espn_cfb_adv_team_usage()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_adv_team_usage.md):
    usage game by game, 2004 on (the `load_cfb_usage_*()` loaders hold
    season totals).
  - [`load_cfb_matchup_line()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_matchup_line.md):
    one row per game between FBS teams with the betting line and both
    teams’ form before kickoff, 2004 on.
  - [`load_cfb_team_portal()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_team_portal.md):
    transfers in and out by team, 2015 on.
- `adot` and `position_group` keep one type in every season of
  [`load_espn_cfb_adv_player_usage()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_adv_player_usage.md),
  though the files of many seasons store them empty and without a type.

### Changed: a release loader writing to a database stops before writing a partial batch

- Every release loader with `dbConnection` and `tablename` arguments
  ([`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md),
  the `load_espn_cfb_*()`, `load_ncaa_mfb_*()` and `load_cfb_*()`
  dataset, group and alias loaders) now stops and writes nothing when a
  file it was asked for cannot be read. Before, it warned and appended
  the seasons that did load, so a retry duplicated their rows. A load of
  the default season, or of `seasons = TRUE`, skips the current season
  while its file is not published yet (the read returns 404) and writes
  the rest, with a message and no warning. Loading into memory is
  unchanged: a failed file warns and the other seasons are returned. The
  injury and usage loaders already worked this way. An empty `seasons`
  vector now reads no file and returns an empty frame, instead of asking
  for a file with no season in its name.
- A release read that fails with a 404 is no longer retried in a
  non-English R session, or in an English UTF-8 session that curls its
  quotes: the check matches the quoted `'404 Not Found'` status,
  straight or curly, which R does not translate, instead of the English
  “HTTP status was” text.

### Changed: CFBD, ESPN, Fox and Yahoo request failures raise an error instead of returning nothing

- A failed `cfbd_*()` request used to print “Invalid arguments or no …
  data available!” and return an empty frame, so a bad API key, a CFBD
  outage, a rate limit that outlasted the retries and a parser bug all
  looked like a query that matched no games. These now raise a classed
  `cfbfastR_error` naming the function, with the original condition as
  its parent. A failed HTTP response (any status but 200 and 204) is
  also a `cfbfastR_http_error` and carries the HTTP `status`, so
  `tryCatch(cfbfastR_http_error = )` can tell an auth error (401/403)
  from an outage (5xx). Code that relied on the empty result should
  catch `cfbfastR_error` explicitly, for example with
  [`purrr::possibly()`](https://purrr.tidyverse.org/reference/possibly.html)
  in a loop over weeks.
- “No data” stays a normal outcome. HTTP 204 and an empty body (`[]`,
  [`{}`](https://rdrr.io/r/base/Paren.html)) print a “(): no data …”
  message (the wording varies: a 204 adds “(HTTP 204)”, and some
  wrappers name what is missing) and return an **empty data frame** (an
  empty list for the functions that return a list of frames), not
  `NULL`.
  [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.md)
  and
  [`cfbd_team_matchup()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_matchup.md)
  used to warn and return `NULL` when CFBD had no games; they now follow
  the same rule, as does
  [`cfbd_team_matchup_records()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_matchup_records.md)
  for two teams that never met (it used to return a bare list).
  [`cfbd_live_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_live_plays.md)
  treats CFBD’s pre-kickoff answer (HTTP 400 “No plays found for game.”)
  as no data; any other 400 raises.
  [`cfbd_info_usage()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_info_usage.md)
  and
  [`cfbd_playoffs_cfp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_playoffs_cfp.md)
  no longer return a one-row all-NA frame for an empty response.
- [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  and
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md):
  a 204 or empty `/plays` response takes the existing empty-result path
  (`NULL` with a bye-week warning from
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  and a bye-week message from
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md),
  as before), and a failed `/plays` request raises a `cfbfastR_error`.
  The drives (and, for
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md),
  the games) lookups are required to build the play-by-play, so a failed
  or empty one now raises instead of producing frames with missing drive
  results or wrong team attribution. The betting-lines, `/teams` and
  roster lookups are enrichment and still warn and continue.
- The `espn_*()` wrappers follow the same rule. A 4xx or 5xx (including
  the Akamai 403 that site.api.espn.com sends some datacenter IPs, and
  the 404 for an unknown game id) raises a `cfbfastR_http_error` with
  its `status`, and a failed per-item request in the catalog wrappers
  (awards, coaches, franchises, positions, venues) raises instead of
  becoming a row parsed from ESPN’s error page. No data is a message and
  an empty frame: HTTP 204, an empty body, the core-v2 empty page
  (`"count":0` with no `items`), a date or week with no games
  ([`espn_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.md),
  [`espn_cfb_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.md)),
  a game without win probability yet
  ([`espn_metrics_wp()`](https://cfbfastR.sportsdataverse.org/reference/espn_metrics.md)),
  a wrapper’s own empty answer (“ESPN has no for game ”, which replaces
  about 90 silent early returns), and season statistics ESPN does not
  have
  ([`espn_cfb_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_stats.md),
  [`espn_cfb_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_stats.md),
  which used to return rows built from the empty answer), and a game
  with no play-by-play yet (`espn_cfb_pbp(engine = "legacy")`).
  [`espn_cfb_game_probabilities()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_probabilities.md)
  reads ESPN’s 400 for a game without probabilities (played or not) as
  no data. The five game wrappers whose per-team request 404s before
  kickoff
  ([`espn_cfb_game_team_statistics()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_statistics.md),
  [`espn_cfb_game_team_leaders()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_leaders.md),
  [`espn_cfb_game_team_records()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_records.md),
  [`espn_cfb_game_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_roster.md),
  [`espn_cfb_game_player_box()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_box.md))
  then read the game’s status once: a game that has not started, or was
  canceled or postponed, is no data; any other game raises the 404.
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md),
  the default engine of
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md),
  raises on a failed feed too. Lookups that only add columns (team,
  position and athlete detail, the roster behind player names) still
  degrade to `NA`; a failed or empty lookup is no longer cached, so the
  next call retries. In
  [`espn_cfb_game_player_box()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_box.md)
  some failed athlete requests warn and all of them failing raises.
- The `fox_cfb_*()` and `yahoo_cfb_*()` wrappers follow the same rule: a
  4xx or 5xx (the 404 for an unknown Fox game or team id) raises a
  `cfbfastR_http_error` with its `status` instead of a message and an
  empty frame. A 204 or an empty body is no data: a message and an empty
  frame (`NULL` from
  [`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md),
  which returns the raw JSON list). A season, page or odds market Yahoo
  or Fox answers with no rows still returns an empty frame.
  [`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md)
  now stops with an error before sending a request unless
  `qualified = FALSE` (the default): Yahoo answers 400 to
  `qualified = TRUE` for every season (its query wants a sort stat that
  no URL parameter supplies), where it used to return an empty frame.
- [`yahoo_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_scoreboard.md)
  and
  [`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md)
  read Yahoo’s shangrila queries, as `sportsdataverse-py` already does:
  Yahoo retired the editorial feed they wrapped on 2026-11-20 (it
  answers 404 for every request). The scoreboard lists the week’s game
  ids with `leagueGameIdsByDate`, then fetches them with
  `scoreboardGame`; its columns are new (`game_id`, `home_team`,
  `home_score`, `away_team`, `away_score`, `status`, `venue`, …),
  `count` is ignored, and a week with no games is a message and an empty
  frame with the same columns. If Yahoo lists the week’s games but
  `scoreboardGame` returns none of a batch of them (an HTTP error, a
  204, an empty body or no games), the call raises a `cfbfastR_error`; a
  batch that returns only some of them warns with the missing ids and
  returns the rest. The box score is the raw `playbookBoxscore` payload:
  each side’s featured players with up to 12 headline stats, plus
  drives, play-by-play and win probability, but no team-stat rows. An
  unknown game id is a message and `NULL`.

### Changed: `cfbd_metrics_ppa_players_games()` returns `game_id`

- The CFBD API began returning each game’s id in December 2026; the
  function now returns it as `game_id` (integer), its first column. The
  help page also lists `season_type`, which it already returned.

### Changed: smaller installed help

- The 67 ESPN CFB functions no longer list each other under “See also”
  on every help page. Each page links to one index page,
  [`?family_espn_cfb`](https://cfbfastR.sportsdataverse.org/reference/family_espn_cfb.md),
  which lists the whole family. The smaller families keep their “See
  also” lists.
- [`load_cfb_team_summaries_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_team_summaries.md)
  is now documented on the
  [`?load_espn_cfb_team_summaries`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_team_summaries.md)
  page. The two loaders return the same 804 columns (the weekly frame
  adds `through_week`), and the table is no longer printed twice.
- [`espn_cfb_game_drive_plays()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  and
  [`espn_cfb_game_play()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  are now documented on the
  [`?espn_cfb_game_pbp`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  page. All three take the same arguments, plus a drive or play id, and
  return the same play columns, which the page now lists once. Their
  examples make one call each.
- The spelling word list, `inst/WORDLIST`, is a development file and is
  no longer installed.

### Changed: examples

- The examples for the Yahoo season stats,
  [`espn_cfb_standings()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_standings.md),
  [`espn_cfb_game_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md),
  [`espn_cfb_qbr()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_qbr.md)
  and
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  ask for one team, conference or page of results instead of a whole
  league, so they run in seconds.
  [`espn_cfb_seasons()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_seasons.md),
  [`espn_cfb_coaches()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_coaches.md)
  and
  [`espn_cfb_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_roster.md)
  make one request per row, so their examples, like those of
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  and
  [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md),
  run only in an interactive session.
- So do the examples of
  [`espn_cfb_game_player_box()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_box.md)
  (one request per player),
  [`espn_cfb_groups()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_groups.md)
  (one per conference and division),
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  and
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  (several seconds of CPU to parse a game), and the `calculate_*()`
  functions that download a model on first use.
  [`espn_cfb_game_drive_plays()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  shows two calls instead of five.
- The
  [`calculate_win_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  example scores a hand-built row; it used to pass a CFBD play-by-play
  frame that lacks the model’s inputs and errored.
- [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md),
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md),
  [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md),
  [`has_cfbd_key()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md),
  [`create_epa()`](https://cfbfastR.sportsdataverse.org/reference/create_epa.md),
  [`create_wpa_naive()`](https://cfbfastR.sportsdataverse.org/reference/create_wpa.md)
  and
  [`add_play_counts()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  have examples (the last three point to the legacy-engine example in
  [`?cfbd_pbp_data`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)).
  [`has_cfbd_key()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md),
  [`calculate_epa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
  [`calculate_wpa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
  [`cfb_card_reset_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md)
  and
  [`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md)
  run theirs offline, outside `\donttest`.
- The examples of
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  and
  [`load_ncaa_mfb_pbp_cfbfastr()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp_cfbfastr.md)
  (a whole season),
  [`espn_cfb_awards()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_awards.md)
  and
  [`espn_cfb_positions()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_positions.md)
  (one request per award or position), and the
  [`espn_cfb_game_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  call with `participants = "wide"` (which fetches the position catalog)
  also run only in an interactive session.
  [`espn_cfb_venues()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_venues.md)
  and
  [`espn_cfb_recruits()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_recruits.md)
  ask for 5 rows instead of 50 and 25, and
  [`espn_cfb_game_player_statistics()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_statistics.md),
  [`espn_cfb_game_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_roster.md)
  and
  [`espn_cfb_player()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player.md)
  show one call, with `position_detail = FALSE`, instead of two or
  three.

### Changed: faster ESPN participant and Yahoo stat parsing

- [`espn_cfb_game_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  and its siblings with participant columns, and the Yahoo season stats,
  clean each participant type or stat name once per session instead of
  once per play or per player. The output is unchanged; a 10-player
  [`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md)
  call takes about 0.6 s of CPU instead of 4.5 s, and the participant
  columns of one game take less than half as long.

### Expected Points model now comes from the shared `cfb_model_artifacts` bundle

The EP model is now the XGBoost artifact published in
[`cfb_model_artifacts`](https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfb_model_artifacts)
— **the same artifact `sportsdataverse-py` scores with**, so both
libraries agree on EPA for a given play and a retrain updates both from
one publish
([\#138](https://github.com/sportsdataverse/cfbfastR/issues/138)).

- **Fixes [\#5](https://github.com/sportsdataverse/cfbfastR/issues/5)**
  — `epa_wpa = TRUE` no longer aborts with
  `predict.nnet(): missing values in 'x'` on mid-era CFBD data (seasons
  ~2006–2013), in either engine.
- EP scoring is consolidated behind one internal helper, so the seven
  next-score probability columns keep their historical names and order
  and no downstream code changed. **The bundle’s class order differs
  from the retired model’s** with no fixed point between them; the
  permutation is read from the bundle’s `MANIFEST.json` and asserted in
  tests, because getting it wrong yields EP that is wrong yet
  plausible-looking.
- Model artifacts are cached under the package cache dir and refreshed
  on the `cfbfastR.cache_duration` TTL (default 24h), so a republished
  model is picked up without a package update. An expired cached copy is
  still used if the release is unreachable.
- `xgboost` (Suggests) is now required to score EP and its floor moved
  to `>= 3.1.0` (see “dependency floors” below). Without it — or offline
  with no cached copy — the retired `nnet` model is loaded as a fallback
  and still works.
- The **Win Probability** model moved to the bundle’s `wp_naive.ubj` on
  the same terms. Eleven of its twelve features already existed on the
  frame; only `is_home` is derived.
- The **Field Goal** model moved to the bundle’s era-aware
  `fg_model.ubj` (`yards_to_goal` + one-hot `era0..era3`). `season` is
  now threaded through `.run_epa_wpa()` and the exported
  [`create_epa()`](https://cfbfastR.sportsdataverse.org/reference/create_epa.md)
  /
  [`epa_fg_probs()`](https://cfbfastR.sportsdataverse.org/reference/create_epa.md)
  gain a `season` argument (defaulting to `NULL`). Scoring the era-aware
  model without a season is an error rather than a silent all-zero
  one-hot.
- **New: completion probability.** `cp` and `cpoe` columns are added on
  pass plays, `cpoe` on the percentage-point scale
  `100 * (completion - cp)`, matching `sportsdataverse-py`. The model
  loads lazily on first use and the stage degrades to `NA` columns
  rather than failing.
- **New: spread-aware win probability.** A `vegas_wp` column is added
  alongside the unchanged naive `wp_before` — the same split nflfastR
  draws between `wp` and `vegas_wp`. It is `NA` wherever the game has no
  pre-game line (the ESPN path, and CFBD before 2013). Sign convention
  verified over 83 games: CFBD’s `spread` is negative when the home team
  is favored, and the model reads positive `spread_time` as the team in
  possession being favored. `vegas_wpa` and `vegas_wp_after` are derived
  alongside it, using the same turnover and half/period-end overlays as
  the naive `wpa`.
- **Fix: `xpass` / `two_pt` scored 2018-2020 in the wrong rule era.**
  The ordinal `era` column was cut at 2006/2013/**2017**, but the
  producer (`cfbfastR-cfb-data`) derives BOTH era encodings from one
  `ERA_BOUNDS = (2006, 2013, 2020)` and has never carried a 2017 cut –
  so those three seasons were scored as era 3 against models that
  trained them as era 2. `era` takes 251 splits and ~1.1% of gain in
  `xpass_model`: across 630 realistic situations the mismatch moved
  `xpass` by a mean of 0.9pp and at most 2.9pp, inherited by `pass_oe`
  as a step at the 2017/2018 boundary. `prob_2pt` was unaffected – that
  model never splits on `era`. The 2017 figure traces to a stale
  docstring on sdv-py’s `cfb_two_point.py::_era`, whose code already
  read the 2020 bounds. `.XPASS_ERA_CUTS` now equals `.FG_ERA_CUTS`; the
  two remain separate constants because the ENCODINGS differ (one
  ordinal column vs four one-hot dummies). See
  [cfbfastR-cfb-data#70](https://github.com/sportsdataverse/cfbfastR-cfb-data/issues/70).
- **New: expected pass rate.** `xpass` and `pass_oe` columns are added
  on scrimmage plays (nflfastR’s `xpass` / `pass_oe`), `pass_oe` on the
  percentage-point scale `100 * (pass - xpass)`. Note this model uses an
  *ordinal* rule-era feature, a different **encoding** from the FG
  model’s one-hot `era0..era3` – but the same cutpoints: both cut at
  2006/2013/2020. (An earlier build of this release cut `xpass` at 2017;
  see the fix above.)
- Existing EPA/WPA values **will change**: this is a different model
  generation. Rebuild rather than mixing old and new outputs in one
  dataset.

### Decision surfaces and QBR from the same bundle

The three remaining `cfb_model_artifacts` artifacts are now used: the
two-point, fourth-down and QBR models
([\#140](https://github.com/sportsdataverse/cfbfastR/issues/140)).
Unlike the model columns above, these are analytic surfaces — they build
the game state that WOULD follow a choice, score it, and compare. They
are ports of [`cfb4th`](https://github.com/sportsdataverse/cfb4th) and
degrade to `NA` columns rather than failing when a model, the punt
table, `arrow`, or a pre-game line is missing.

- **New: the two-point decision.** On offensive touchdowns, `two_pt_wp`
  / `xp_wp` / `two_pt_wp_diff` / `two_pt_recommendation` compare going
  for two against kicking, using the conversion probability `prob_2pt`
  and the opponent’s ensuing-drive win probability for each outcome.
  Verified bit-identical to `sportsdataverse-py` to eight decimals. Read
  `two_pt_wp_diff` rather than the bare recommendation: cfb4th’s rule
  has no margin, and the model published before the refit below is
  optimistic about college conversion rates.
- `prob_2pt` reads the two-point model’s feature list from the booster
  itself. sportsdataverse-py
  [\#457](https://github.com/sportsdataverse/cfbfastR/issues/457) refit
  that model on every two-point try with three features
  (`posteam_spread`, `posteam_total` and the margin after the touchdown)
  and dropped `era`; the old model averaged 0.50 against a 43% real
  conversion rate. With the feature list hardcoded, the refit would have
  left `prob_2pt` `NA` on every row; cfbfastR scores it once the
  `cfb_model_artifacts` release carries it. A booster with a feature
  cfbfastR cannot build is scored `NA`. A parity test scores two real
  games against sportsdataverse-py
  ([\#237](https://github.com/sportsdataverse/cfbfastR/issues/237)).
- Every bundled xgboost scorer that built its matrix from a hard-coded
  list or a model card now takes its columns in the booster’s own
  feature order, by name. That covers expected points, win probability,
  `vegas_wp`, the overtime reach model, the fourth-down and two-point
  decision WP, fourth-down gain, completion probability (both arms),
  expected pass, and the `calculate_*()` calculators.
  [`predict()`](https://rdrr.io/r/stats/predict.html) reads a matrix by
  position, so a list that drifted from the booster’s order would have
  scored silently wrong. A booster that wants a column cfbfastR does not
  build now stops `calculate_*()` and direct EP/WP scoring with an error
  naming both lists. Inside play-by-play the affected column is left
  `NA` instead (`vegas_wp`, `cp`, `xpass`, the fourth-down WPs, decision
  EP/WP), or falls back: a bad air-yards booster leaves the game-state
  `cp`, a bad overtime booster the regulation WP. Today’s bundled
  boosters match, so no value changes.
- **New: the fourth-down decision.** On fourth downs, `go_wp` /
  `punt_wp` / `fg_wp` and the comparison columns `go_boost`,
  `go_wp_diff`, `fg_wp_diff`, `punt_wp_diff` and
  `fourth_down_recommendation`. The go branch expands the fourth-down
  model’s 76-class yards-gained distribution to one state per possible
  outcome; the punt branch joins the empirical end-yardline distribution
  (`NA` inside the 31, where cfb4th’s table is empty); the field-goal
  branch carries cfb4th’s policy clamps (zero beyond 42 yards-to-goal,
  0.9x from 35 out). `first_down_prob`, `wp_succeed`, `wp_fail`,
  `make_fg_wp`, `miss_fg_wp` and `fourth_down_fg_make_prob` are exposed
  alongside. Note the last of those is namespaced: `fg_make_prob`
  already means the make probability of the field goal that was actually
  attempted.
- **New:
  [`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md).**
  Per-quarterback, per-game leverage-weighted EPA components scored
  through the bundled QBR model. It emits its own table rather than
  columns on the play-by-play frame, so it is an entry point you call on
  a modeled frame, not a pipeline stage.
- The fourth-down branches were first ported from the `cfb4th` R source
  and gated behaviorally against known college conversion and field-goal
  rates. Three sign conventions were found inverted in the Python port
  while doing so; each produced a confident wrong recommendation rather
  than an error, and each is pinned by test here. They now also match
  `sportsdataverse-py` on real plays (see the fix below).
- Every decision column is `NA` on the ESPN engine, which carries no
  pre-game spread.

### Changed: loading the package, and dependency floors

- [`library(cfbfastR)`](https://cfbfastR.sportsdataverse.org/) no longer
  downloads anything. The expected points, field goal and win
  probability models are fetched the first time a function scores a
  play, so loading works offline and writes no files. If that fetch
  fails, the next call tries again instead of keeping the failure for
  the session.
- cfbfastR now requires httr2 \>= 1.1.0 and purrr \>= 1.0.0, the
  versions that provide
  [`httr2::url_modify()`](https://httr2.r-lib.org/reference/url_modify.html)
  and
  [`purrr::list_rbind()`](https://purrr.tidyverse.org/reference/list_c.html);
  with older versions
  [`library(cfbfastR)`](https://cfbfastR.sportsdataverse.org/) failed.
  `stats` and `utils` are declared in Imports, and the unused Rcpp and
  RcppParallel imports are gone.
- The `xgboost` floor is now 3.1.0. Every booster in the
  `cfb_model_artifacts` bundle stores its `base_score` as a vector,
  which xgboost 1.7 through 3.0 read as 0.5. Those versions scored every
  bundle model wrong without an error: a two-point probability of 0.53
  instead of 0.46 on one play, and expected-points class probabilities
  off by as much as 0.67. With an older `xgboost` installed, cfbfastR
  now treats it as missing. Play-by-play scoring falls back to the
  retired EP, FG and WP models with a warning that says to update
  `xgboost`, and leaves the other model columns `NA`. The
  `calculate_*()` functions and the bundle EP, FG and WP scorers stop
  with that message
  ([\#239](https://github.com/sportsdataverse/cfbfastR/issues/239)).

### New: user-facing model calculators

Ten `calculate_*()` functions score a data frame with the models
cfbfastR already ships — hand them play-by-play or a row you typed to
ask a hypothetical:

``` r

calculate_expected_points(pbp)
calculate_field_goal_probability(data.frame(season = 2024, yards_to_goal = 25))
calculate_fourth_down(data.frame(season = 2024, down = 4, distance = 2,
  yards_to_goal = 45, posteam_total = 52, posteam_spread = -3))
```

[`calculate_expected_points()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_win_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_epa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_wpa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_field_goal_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_completion_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_xpass()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_two_point_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md),
[`calculate_fourth_down()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
and
[`calculate_qbr()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md).

[`create_epa()`](https://cfbfastR.sportsdataverse.org/reference/create_epa.md)
and
[`create_wpa_naive()`](https://cfbfastR.sportsdataverse.org/reference/create_wpa.md)
remain as the low-level layer these wrap. They stay useful to callers
who already hold booster objects — but they require you to obtain those
objects from an internal loader, which is why an exported function was
still unusable by an ordinary user.

**Every calculator validates against the model’s own published card.**
Each model in the `cfb_model_artifacts` bundle ships a
`<model>.card.json` declaring the ordered features it was trained with,
and where relevant an `era_contract`. Feature lists and era cutpoints
are now read from those cards rather than restated in this package — the
duplication that caused cfbfastR-cfb-data#70, where both cfbfastR and
sportsdataverse-py kept a private copy of the era boundary, both drifted
to a 2017 cut the trainer never used, and 2018-2020 scored an era off
the models trained with them.

[`cfb_model_card()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md),
[`cfb_card_features()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md),
[`cfb_card_era_contract()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md)
and
[`cfb_card_reset_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_model_card.md)
read those cards directly: the parsed card, the features in trained
order, the era encoding, and a reset of the in-session card cache.
([\#152](https://github.com/sportsdataverse/cfbfastR/issues/152))

A missing column names every absent column and the model that wanted it,
rather than failing inside xgboost. Play-by-play column names are
normalized automatically, so a frame carrying `start.TimeSecsRem` is
accepted as-is, and every input column is preserved so chaining two
calculators is lossless.

[`calculate_field_goal_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
returns **`fg_make_prob`**, not `fg_prob`:
[`calculate_expected_points()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
uses `FG` for the probability the *next score* is a field goal, which is
a different quantity from the probability a kick is made.

A committed fixture pins these against `sportsdataverse-py`’s
equivalents across all four rule eras — 20 output columns, agreeing to
1e-5.

### New: CFBD 5.31.1 schedule, preview and team-overview endpoints

- Added
  [`cfbd_game_schedule()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_schedule.md)
  (CFBD `/games/schedule`, upstream v5.31.1).
- Added
  [`cfbd_game_preview()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_preview.md)
  (CFBD `/games/{gameId}/preview`, upstream v5.31.1).
- Added
  [`cfbd_game_preview_adjusted()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_preview_adjusted.md)
  (CFBD `/games/{gameId}/preview/adjusted`, upstream v5.31.1; Patreon
  Tier 1).
- Added
  [`cfbd_team_season_overview()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_season_overview.md)
  (CFBD `/teams/season/overview`, upstream v5.31.1).
- Query keys aligned with CFBD 5.31.1:
  [`cfbd_coaches()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_coaches.md)
  now sends `firstName` / `lastName` (the API silently ignored `first` /
  `last`, so the name filter returned every coach),
  [`cfbd_game_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_player_stats.md)
  and
  [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.md)
  send the game filter as `id` (was `gameId`, which the API ignored, so
  `year` and a week/team were still demanded); `id` must travel alone,
  so `year` is now optional in both and the season filters are omitted
  when `game_id` is supplied.
  [`cfbd_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_plays.md)
  finally sends its `conference` argument. Argument names are unchanged.
- New upstream query params on existing wrappers (upstream v5.31.1):
  `cfbd_game_weather(game_id =)`, `cfbd_ratings_elo(preseason =)`,
  `cfbd_pbp_data(offense =)` and, on
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md),
  `offense`, `defense`, `offense_conference`, `defense_conference`,
  `conference` and `division`.

### Fixed: play-by-play engine parity with sportsdataverse-py

- `rush_direction` reads only the rush clause, as sportsdataverse-py
  [\#1662](https://github.com/sportsdataverse/cfbfastR/issues/1662)
  does: the play text is cut at the first penalty, two-point try or
  lateral, then the direction comes from a gap phrase (“left end”, “up
  the middle”, “rush left”, “left for”). A two-point try’s “rushes right
  guard” or a pass phrase on a run-typed row no longer sets it, and
  “rush middle.” and “rush right, fumbled” now read. On the 2004, 2012,
  2024, 2025 and 2026 `espn_cfb_pbp` releases (284,335 rush rows) it
  agrees with sportsdataverse-py on every row and changes five from the
  old pattern (2012: 3, 2024: 2), all from `NA` to a direction.
- `pass_depth` and `pass_direction` read only ESPN’s charted-pass
  phrase, “pass \[complete\|incomplete\] \[short\|deep\] \[up the\|to
  the\|across the\] left\|middle\|right”, as sportsdataverse-py
  [\#1355](https://github.com/sportsdataverse/cfbfastR/issues/1355)
  does, instead of any whitespace-bounded “short”, “deep”, “left”,
  “middle” or “right” in the text. A replay’s “short of the line to
  gain”, a touchdown note’s “deep end zone” or a scramble’s “scrambles
  right end” no longer sets them, and a phrase that ends the text (“pass
  incomplete short right.”) now reads. On the 2004 `espn_cfb_pbp`
  release, 2,943 “across the middle” incompletions gain a direction. On
  2012, the vendor’s word order (“deep pass complete”, “deep out pass”,
  “middle pass complete”) no longer reads, which drops 444 depths and
  628 directions, as in sportsdataverse-py. On 2025, where ESPN charts
  nearly every pass, one row moves: a sack whose replay note read “rush
  right”.
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  text in the vendor’s word order reads nothing either. `pass_direction`
  feeds the completion probability air-yards model (`pass_is_middle`)
  only on rows that carry `air_yards`. None of the rows that move in
  these three seasons has `air_yards`, so `cp` and `cpoe` do not change
  there.
- The `pass` flag now books two kinds of play as sportsdataverse-py
  does. A completion on a Penalty-typed play that stood (“pass complete
  … for 12 yds … PENALTY … Roughing the Passer 15 yards”) is a pass, a
  completion, an attempt and a target, so it gets `pass_depth`,
  `pass_direction`, receiving yards and `cp`. A snap ESPN ruled NO PLAY
  but typed as a play (“Pass Reception … NO PLAY”) is erased after its
  depth and direction are read: no rush, pass, completion, attempt,
  target, sack or fumble, no yards, and no scrimmage play for QBR or
  turnover attribution. The columns those flags feed follow on both
  kinds of play: `cp` / `cpoe`, `xpass` / `pass_oe`, the pass and rush
  EPA splits, `stuffed_run` and the box-score counts. Player names stay,
  as in sportsdataverse-py. A “no play” that belongs to a reversed
  call’s replay note or to a try after a touchdown does not count. On
  the 2025 `espn_cfb_pbp` release that is 21 completions that gain a
  `cp` (within 0.006 of sportsdataverse-py’s on the games checked) and
  74 erased snaps: 44 pass-typed and 18 rush-typed, which lose their
  attempt or carry and its yards, and 12 kicks, returns and fumble
  recoveries. Every erased pass loses its `cp` (45 rows in the 56 games
  checked), and `EPA` and `wpa` do not change on those games. What does
  change there: QBR leaves the erased snaps out, as sportsdataverse-py’s
  does, which moves `exp_qbr` on 43 of 169 quarterback games (by up to
  11.7 points); `xpass` / `pass_oe` go `NA` on 68 rows; `yds_penalty`
  moves on the 18 Penalty-typed completions with an accepted foul (15
  now match sportsdataverse-py); and the running pass and rush EPA
  totals (`home_EPA_pass`, `total_home_EPA_pass`, …) move from the first
  affected play of a game on.
- Fumble and interception plays get their `pass` and `rush` flags as
  sportsdataverse-py sets them, and so do the completion, attempt,
  target, sack and interception flags that follow. This is the v2
  engine, the default; the pinned legacy engine (`engine = "legacy"`,
  [`clean_pbp_dat()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md))
  is unchanged. Counts are from the 2025 `espn_cfb_pbp` release unless
  noted:
  - ESPN’s 2025+ “Fumble” type (a fumble with no recovery, e.g. out of
    bounds) is a pass or a run by its text: 30 passes and 42 runs of 76
    rows. A completion fumbled out of bounds is a completion, attempt
    and target; a pick whose returner fumbled out of bounds is typed
    “Interception Return”.
  - A fumbled run in ESPN’s 2025+ wording (“rush right for 6 yards gain
    … fumbled”) or the stats crews’ (“rush middle , fumble by”) is a
    rush on every fumble type and on a safety, not only “run for”: 401
    more rows (397 fumble recoveries, 2 fumble-return touchdowns, 2
    safeties; a 402nd is a NO PLAY snap, which is erased). The match is
    case-sensitive, as in sportsdataverse-py, so a defensive score’s
    appended “(X Run for Two-Point Conversion)” is not a run.
  - An interception is a pass on every interception type. ESPN’s summary
    feed types the 2004-2013 picks “Pass Interception” (1,533 in 2010),
    which was no pass here.
  - A strip-sack ESPN’s core-v2 feed types “Fumble Recovery (Opponent)
    Touchdown” is a pass and a sack (6 rows; the summary feed types them
    otherwise).
  - A pick whose returner fumbled, typed a fumble recovery, is an
    interception and an attempt, not a completion (8 rows).
    sportsdataverse-py makes the same change; its 2025 release still
    books them a completion.
  - A row whose text reads as both a run and a pass (a run fumbled, then
    the recovered ball thrown) is the play its text names first, or,
    after a replay review, the play the ruling names, as in
    sportsdataverse-py.
  - A run that fumbles on fourth down is no longer retyped a lost fumble
    (a turnover on downs), and a pick whose returner fumbles is no
    longer retyped a strip-sack, as in sportsdataverse-py.
  - `yds_penalty` on these rows follows the change below.
- `yds_receiving` stops at a lateral after the catch (“lateral to” or
  “lat. to”): “complete to X … for 12 yards to the UTEP37 lateral to Y
  for 3 yards loss” is 12, not -12. sportsdataverse-py read the
  lateral’s yards on 9 rows of the 2025 release (-3 on that one) and
  makes the same change.
- On 51 of the 296 games from 2025 that hold these rows (87 of the 514
  fixture rows, all 9 strip-sack touchdowns), `wpa` and `yds_penalty` do
  not change and `EPA` changes on 2 of 9,372 rows: a fumble now flagged
  a run or pass is retyped a lost fumble because cfbfastR’s
  `change_of_poss` says the ball changed hands and sportsdataverse-py’s
  does not.
- [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  documents that it reads the CFBD-derived release while
  sportsdataverse-py’s
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  reads `espn_cfb_pbp`, which
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  reads; the two differ in rows, columns and types
  ([\#212](https://github.com/sportsdataverse/cfbfastR/issues/212)).
- The “PBP Pull Comparison” article is on the documentation site. It sat
  in `vignettes/tutorials/`, a folder pkgdown skips, so it had never
  been built; it now lives in `vignettes/` and is listed under Cookbooks
  & Guides.
- The v2 engine’s play-text tests for “fumble”, “sacked”, “pass
  complete”, “pass incomplete”, “pass intercepted” and “pass intercepted
  for a TD” ignore case, as sportsdataverse-py’s do. ESPN writes a
  fumble-return touchdown as “N Yd Fumble Return”, so `fumble_vec`
  missed 21-60 of them a season (2014-2025), and with it the fumble
  attribution and the QBR fumble penalty on those plays. The other
  literals change no play ESPN has published; they now agree with
  sportsdataverse-py if one appears. `punt_block_return_player_name` is
  filled on “N Yd Return of Blocked Punt” touchdowns (31-59 a season),
  which it left empty, and the fumbler / forced-by / recovered-by and
  the receiver-is-not-sacked captures read “Fumble” and “SACKED” too
  (“Fumble recovered by CCaro Roderick Holder” now names him). A “N Yd
  Fumble Return” touchdown still has no fumble player: the player it
  names is the returner.
- Captured player names lose a clause the capture ran into before the
  roster join, as sportsdataverse-py’s `__attach_player_ids` does: a “N
  Yd” yardage (“Ale Kaho 0 Yd” -\> “Ale Kaho”), a glued “tackled” /
  “fumble”, a trailing connective (“… for”, “… by”), and a capture that
  starts in a clause (“to the MiaOh 21”) or holds a spot (“WAS30”) is
  dropped. More `*_player_name` values are clean and more `*_player_id`
  values resolve (on the 60 parity games, 22 more ids, e.g. “Trapper
  Pannell 3 Yd Run” now resolves its rusher).
- [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  counts timeouts as sportsdataverse-py does. It charged a Timeout row
  only when the ten characters after “Timeout” equaled the team
  abbreviation, which ESPN’s “Timeout Mississippi State, clock 01:13”
  never does: 8 of 116 Timeout rows in 16 test games, so most teams kept
  3 timeouts all game. A row is now charged to the team whose
  abbreviation, location or name it matches (or the initialism,
  “SOUTHERN CAL” for USC, or the shortened spelling, “WESTRN MICHIGAN”),
  an adjacent repeat counts once, each overtime period allots 1 (in
  feeds that number every overtime 5, the period comes from pairing the
  overtime drives, as in sportsdataverse-py), and no count goes below 0.
  **`pos_team_timeouts_rem_before`, `def_pos_team_timeouts_rem_before`
  and the columns built on them change, and so do `wp_before`,
  `wp_after`, `wpa` and `vegas_wp`** (on 2024’s 401628409, 11 of 175
  plays, by up to 0.019). EP and EPA do not read timeouts. A new oracle
  (`tests/testthat/test-pbp_timeouts.R`) checks the charges and counts
  against sportsdataverse-py on all 4,590 plays of 24 games.
- The v2 engine’s `kickoff_tb` follows the 2018 rule that a fair-caught
  kickoff is a touchback, and treats a bare “X kickoff” row with no
  result as one, as sportsdataverse-py does. A catch beyond the 25 stays
  at its spot. Such rows now have `kickoff_tb = 1`,
  `yds_kickoff_return = 25` (0 before) and the next state at the
  receiver’s 25; earlier seasons are unchanged.
- `yds_punted` reads “punt for a loss of 12 yards” as -12, not +12, on
  both engines, as sportsdataverse-py does: the punt ended behind the
  line of scrimmage, which ESPN’s next snap confirms. 16 punts in a
  2004-2026 sample change sign. The distance is read in any case (“Punt
  for 40 yards” too), as in sportsdataverse-py, and only when a number
  follows “punt for” directly, so “punt for no gain to the BC 20” is 0
  rather than 20, as in sportsdataverse-py. The punt-distance model was
  trained on the unsigned values, so it is a retrain candidate when the
  punt columns are republished.
  ([\#156](https://github.com/sportsdataverse/cfbfastR/issues/156))
- Kick, punt and fumble return yards are read as sportsdataverse-py
  reads them.
  - A loss is negative: “returns for a loss of 9 yards” was +9.
  - “returned by X for 12 yards” (2005-2013) and the 2025+ “#0 B.Inniss
    return 16 yards” are read; both were `NA`.
  - A kick ESPN filed on the wrong side of the field is re-read from its
    lengths and the receiver’s next snap: “kickoff for a loss of 34
    yards returned … for a loss of 79 yards to the Temp 20” is a 64-yard
    kick and a 19-yard return. Without that snap the return is `NA`.
- A pick ESPN typed “Passing Touchdown” (nine in 2005, one in 2012) is
  an interception, not a completion. Its `EPA` changes sign.
- An interception is a `target`, as nflfastR credits the intended
  receiver.
- A run ESPN typed “Penalty” because its foul was enforced (2025+) is a
  `rush` with the yards ESPN’s box credits. A touchdown the penalty took
  back is none.

### Changed: `yds_penalty` is the enforced yards, signed by the fouling side

- `yds_penalty` (and `penalty_yards_signed`, its integer copy) is the
  foul’s enforced yards, signed in the offense’s frame by the side that
  fouled: positive when `penalized_team` is the defense, negative when
  it is the offense. It reads the yards as sportsdataverse-py does: the
  stated yards (“15 yards to the GT6”, “penalty 5 yard false start”,
  “(15 Yards)”), else `yards_gained` less the play’s own gain; 0 when
  every foul on the play is declined or offsetting; `NA` above 25 yards
  (50 before 2014), where the text’s number is not an enforcement. The
  side is `penalized_team`’s, not the observed field-position change
  (sportsdataverse-py measures them agreeing on about 9 of 10 no-play
  rows).
- Before,
  [`add_yardage()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  threw the text’s yards away and kept only the `yards_gained`
  fallbacks, whose sign was the field-position change; its declined /
  offsetting rule zeroed every declined foul, even one followed by an
  enforced foul, and no offsetting one (it tested a “Penalty Offset”
  label that is written “Off-Setting”).
  [`penalty_detection()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  now returns `yds_penalty` as a number (it was a text fragment).
- `penalty_detail` names the foul before “Penalty Declined” /
  “Off-Setting”, and reads “Roughing The Passer” / “Roughing The
  Kicker”, as sportsdataverse-py does; the penalized team is read from
  2004-13’s “HAWAII penalty 15 yard …” as sportsdataverse-py reads it.
  Both feed the penalized-team fallback, which sets the sign.
- Run on the penalty rows of the 2006 / 2014 / 2025 `espn_cfb_pbp`
  release (8,405 / 10,479 / 12,059, with the release’s possession and
  `yards_gained`), `yds_penalty` changes on 7,657 / 720 / 3,743 of them,
  and differs from the release’s value signed by its `penalty_team_id`
  on 0 / 0 / 1 (an interception whose two libraries’ return yards
  differ).
- The box-score team penalty charge, which charges a positive
  `penalty_yards_signed` to the defense, now charges a foul that moved
  yards to the penalized team.
- The v2 engine signs and bounds the yards (in
  `.pbp_add_attribution_cols()`); `engine = "legacy"` reads them from
  the text, as printed and unbounded.
- A new oracle (`tests/testthat/test-parity_yds_penalty.R`, generator
  `data-raw/parity_yds_penalty_oracle.py`) checks all 504 penalty rows
  of 33 sampled 2006, 2014 and 2025 games against sportsdataverse-py’s
  own output.

### Changed: a play that declines one foul and enforces another penalizes the enforced foul’s team

- On a play that declines or offsets one foul and enforces another,
  `penalized_team` / `penalty_team_id` (and so the sign of
  `yds_penalty`) is the team whose foul was enforced, not the first team
  named (“PENALTY WIS Offside declined ORE Personal Foul … 15 yards”
  penalizes Oregon), as sportsdataverse-py reads it. 12 of 663 such rows
  of the 2004-2026 `espn_cfb_pbp` release change team: 2007 4, 2011 1,
  2012 1, 2018 1, 2025 4, 2026 1.
- “TEXASSAN”, the 2012-2016 feed’s UT San Antonio, resolves to UTSA. Its
  fouls fell to the foul-label rule, which charged 91 more release rows
  to the opponent, and its timeouts had no team.
- `.pbp_boxscore_aggregate()` counts accepted fouls only, as ESPN’s box
  does: a declined or offsetting foul no longer counts, and a play that
  declines one foul and enforces another counts the enforced one. It
  charges `penalty_team_id` before the sign of `penalty_yards_signed` (a
  0-yard foul has none), and intentional grounding as 0 penalty yards.
  Over the 60-game fixture, on sportsdataverse-py’s parsed flags, its
  penalties match ESPN’s box in 54.6% of team-games, from 11.1% (penalty
  yards 44.4%, from 9.3%); the parity floors rise to 0.49 and 0.39.
- A truncated offsetting pair (“… penalty 0 yard personal foul off”) and
  a foul declined only inside an overturned call’s note no longer count
  as an enforced foul.
- A new oracle (`tests/testthat/test-parity_enforced_team.R`, generator
  `data-raw/parity_enforced_team_oracle.py`) checks all 663 rows against
  sportsdataverse-py’s own reading.

### Fixed: a play-text name no longer takes a teammate’s player id, and nameless throws get their passer

- A `*_player_id` matched on a surname or a first initial is now `NA`
  when the text’s first name is another player’s. Corey Smith’s kickoffs
  for West Virginia in 2012 had the quarterback’s id, because ESPN’s box
  score and roster for the game (323360277) hold no Corey Smith. Forms
  of one name (“Mike” / “Michael”, “Cam” / “Cameron”) still match, as in
  sportsdataverse-py.
- In `espn_cfb_pbp_v2(epa_wpa = TRUE)` a nickname keeps its id when
  ESPN’s box score counts the plays for that player (“Justin Lewis” for
  Thaddeus Lewis) or ESPN’s participants have him in that role (for a
  fumble, carrying the ball; for its recovery, also sacking the passer
  or forcing it). Where nothing shows it, the id is `NA`.
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  has no box score, so a nickname gets no id there.
- “pass incomplete to Jay Fagnano” names no passer.
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  and
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  gave the word `"incomplete"`, and the `_v2` functions `NA`. All now
  give `"TEAM"`, as sportsdataverse-py does, also for “sacked for a loss
  of 4 yards”. `espn_cfb_pbp_v2(epa_wpa = TRUE)` goes on to name the
  team’s only passer in ESPN’s box score when his official attempts have
  room.
- [`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
  rates those throws as one `"TEAM"` row, as sportsdataverse-py does.
  Filter it out to keep named quarterbacks only.
- `espn_cfb_pbp_v2(epa_wpa = TRUE)` returns the player names and ids it
  resolved where ESPN’s participants list none. They were dropped
  before. A name is never put beside another athlete’s id. A run the
  text credits to the team now has `rusher_player_name` `"TEAM"` (was
  `NA`).
- A fumble after a return is matched on the returning team’s roster, as
  in sportsdataverse-py.
- No new request:
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  already reads the box score (`resolve_names = TRUE`).
- A new oracle (`tests/testthat/test-parity_player_identity.R`,
  generator `data-raw/parity_player_identity_oracle.py`) checks whole
  real games against sportsdataverse-py.

### Fixed: 2004-13 plays get their rusher

- `rusher_player_name`, and so `rusher_player_id`, was `NA` on every run
  of 2004-13: the text says “rushed” or “rush for” there, and only “run”
  was read. ESPN’s and CollegeFootballData’s text are the same. In a
  random sample of 120 ESPN games,
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  now names 8,647 of 8,650 runs (was 0).
- “rush, fumbled”, “scramble for 7 yards” and ESPN’s 2025+ “(14:55) No
  Huddle-Shotgun
  [\#3](https://github.com/sportsdataverse/cfbfastR/issues/3) S.McGowan
  rush right for 2 yards gain” are read too. The last matters most in
  the older engine (`engine = "legacy"`), which does not use ESPN’s
  participants. Its passers still carry the clock and formation on that
  text, so its 2025+ QBR does not change.
- `yds_rushed` is filled for “rushed up the middle for 4 yards” and the
  like (it was `NA`), and “rush for loss of 9 yards” is a loss, not a
  gain.
- [`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
  now counts the runs of everyone who threw a pass in 2004-13, so their
  plays and QBR change. No row is added or dropped.
- Where the 2025+ text credits a run to the school (“Navy rush middle
  for 6 yards loss”), that is the rusher’s name, with no id, as in
  sportsdataverse-py. “Kneel down by
  [\#5](https://github.com/sportsdataverse/cfbfastR/issues/5) J.Glasser”
  is still not read.
- EPA, win probability, play types and turnovers do not change.

### Fixed: release loaders read model pbp, keep play ids exact and accept every published season

- [`load_espn_cfb_model_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_model_pbp.md)
  reads `.parquet`. It asked for `.rds`, which the `espn_cfb_model_pbp`
  release publishes for 2024 only, so every other season (2004-2025 are
  published as parquet) came back empty with a warning.
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- Play ids come back as exact character strings, as
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  already returns them. They are 18-digit integers, more than a double
  holds exactly, and the release `.rds` files store them as doubles:
  2025’s 166,360 pbp ids collapse to 149,864 distinct values, and play
  participants’ 154,815 to 141,272, so joining the two was many-to-many
  on about one play in ten.
  [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  and
  [`load_espn_cfb_play_participants()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_play_participants.md)
  now read the `.parquet` files, which keep the ids as Int64, and return
  `id` / `play_id` as character;
  [`load_ncaa_mfb_pbp_cfbfastr()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp_cfbfastr.md)
  returns `id_play` as character. The pbp, play participants and model
  pbp loaders now need the suggested `arrow` package; the NCAA one needs
  `bit64`. Appending to a database table created by an earlier version,
  whose id column is numeric, fails on strict backends: recreate the
  table.
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- Multi-season parquet loads no longer fail when a column is all-null in
  one season and populated in another (`overUnderAvailable` in the ESPN
  pbp):
  [`parquet_from_url()`](https://cfbfastR.sportsdataverse.org/reference/parquet_from_url.md)
  now reads all-null columns as logical.
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- Season floors now match the published files.
  [`load_espn_cfb_power_index()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_power_index.md)
  accepts 2005-2014 (floor 2015 before),
  [`load_cfb_returning_production()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_returning_production.md)
  accepts 2004, and
  [`load_cfb_schedule_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedule_crosswalk.md)
  /
  [`load_cfb_teams_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_teams_crosswalk.md)
  accept 2004, 2010 and 2013 (floor 2014 before) and reject the seasons
  the release has no file for.
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- [`load_cfb_team_talent()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_team_talent.md)
  accepts 2004 (floor 2005 before), so `seasons = TRUE` returns every
  published season. The 2004 composite runs low: it counts the 2001
  recruiting class, few of whose players 247Sports rated. The help pages
  of
  [`load_cfb_recruiting_proj()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_recruiting_proj.md)
  (published 2016-2025) and
  [`load_espn_cfb_model_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_model_pbp.md)
  (2004 through the current season) now state the seasons that are
  published.
- [`?cfbd_api_key`](https://cfbfastR.sportsdataverse.org/reference/cfbd_api_key.md)
  no longer lists
  [`register_cfbd()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md)
  as a function. It is a help page; the functions are
  [`cfbd_key()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md),
  [`has_cfbd_key()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md)
  and
  [`cfbd_api_key_info()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md).
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- The README no longer says
  [`load_cfb_schedules()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedules.md),
  [`load_cfb_rosters()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_rosters.md)
  and
  [`load_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_teams.md)
  read release files. They call the CFBD API, need `CFBD_API_KEY` and
  take no `dbConnection`;
  [`load_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_teams.md)
  takes `fbs_only`, not `seasons`.
  ([\#197](https://github.com/sportsdataverse/cfbfastR/issues/197))
- [`tail()`](https://rdrr.io/r/utils/head.html) works on the result of
  every loader and every function that returns a `cfbfastR_data` tibble.
  The class vector they set, in the loaders and in
  `make_cfbfastR_data()`, still listed `data.table`, so
  [`tail()`](https://rdrr.io/r/utils/head.html) failed with “Can’t
  subset columns past the end” (the bug fixed in hoopR as
  [hoopR#88](https://github.com/sportsdataverse/hoopR/issues/88)). The
  class is now `cfbfastR_data` / `tbl_df` / `tbl` / `data.frame`.
- A slow release download no longer drops a season from a multi-season
  load: `load_cfb_pbp(2021:2024)` sometimes returned about 690,000 of
  its 946,889 rows when one season hit R’s default 60-second timeout.
  The `.rds` and `.parquet` readers behind every release-backed
  `load_*()` loader raise the download timeout to at least 150 seconds
  (a larger `options(timeout)` is kept, and the option is restored
  afterwards) and retry a failed download twice. A 404 is not retried.
  If a file still fails, the warning names its URL and says the result
  is incomplete; the seasons that loaded are still returned.

### Fixed: win probability scores the 2H-kickoff flag the models were trained on

- The bundled WP boosters (`wp_naive`, behind `wp_before` / `wpa`, and
  `wp_spread`, behind `vegas_wp`) were trained with
  `pos_team_receives_2H_kickoff` equal to `1 - is_home` on every row.
  cfbfastR fed them the true flag, which is the inverse on every
  first-half play of a game where the home team kicked off first. They
  are now fed `1 - is_home`, as sportsdataverse-py does, in the
  play-by-play engine,
  [`calculate_win_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  /
  [`calculate_wpa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  and the fourth-down / two-point decision surfaces. **`wp_before`,
  `wp_after`, `wpa`, `vegas_wp` and the decision-surface WP columns
  change**, most in games where the home team kicked off first (by up to
  0.11 naive WP on 56 real 2004-2025 games; in-sample Brier 0.1352 -\>
  0.1335, and 0.1096 -\> 0.1052 where the home team kicked off first).
  Games where the away team kicked off first, and spread WP overall,
  move slightly the other way (spread Brier 0.1345 -\> 0.1346). The
  `pos_team_receives_2H_kickoff` column itself is unchanged: it is a
  correct descriptive column, only the model input differs. The shim
  goes when the boosters are retrained on the true flag
  ([\#199](https://github.com/sportsdataverse/cfbfastR/issues/199)).
- A cross-language oracle (`tests/testthat/test-parity_epa_wp.R`) now
  checks that cfbfastR’s EP models, the EP_end - EP_start difference and
  naive and spread WP score sportsdataverse-py’s recorded game states
  the same way, on six real games, to 1e-5. It replays the scoring step;
  the EPA possession and scoring rules are not compared.

### Fixed: win probability and the fourth-down decision match the retrained models

- The `cfb_model_artifacts` WP boosters were retrained on 2026-12-01 on
  the true `pos_team_receives_2H_kickoff` (sportsdataverse-py
  [\#1448](https://github.com/sportsdataverse/cfbfastR/issues/1448)), so
  the `1 - is_home` shim above is retired
  ([\#199](https://github.com/sportsdataverse/cfbfastR/issues/199)). The
  boosters now get the flag as sportsdataverse-py publishes it: 1 while
  the second-half kickoff is still ahead and the team with the ball
  receives it, 0 for both teams after halftime. cfbfastR’s own
  `pos_team_receives_2H_kickoff` column is unchanged (it stays 1 after
  halftime); the period cut is applied at the model input, in the
  play-by-play engine,
  [`calculate_win_probability()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  /
  [`calculate_wpa()`](https://cfbfastR.sportsdataverse.org/reference/calculate_cfb_models.md)
  and the decision surfaces. **`wp_before`, `wp_after`, `wpa`,
  `vegas_wp` and the decision-surface WP columns change.**
- The fourth-down go branch toggled the 2H-kickoff flag twice on a
  failed conversion or a touchdown, so the new offense always got 0 in
  the first half. It now toggles once (sportsdataverse-py
  [\#1449](https://github.com/sportsdataverse/cfbfastR/issues/1449)).
- Decision-surface WP now goes through the same overtime correction as
  `wp_before`, and a state with no regulation time left is scored as
  decided (win, loss, or overtime if level), as sportsdataverse-py does.
  The two-point surface now passes the season to that state, so the
  overtime forced two-point rule applies there too.
- `go_wp`, `fg_wp`, `punt_wp`, `go_boost`, `first_down_prob` and
  `fourth_down_recommendation` now match sportsdataverse-py on 293 real
  2023 fourth downs, to 1e-6
  (`tests/testthat/test-parity_fourth_down.R`); before, `go_boost`
  differed by 0.85 points on average and the recommendation agreed on
  242 of 293. A frame without `pos_team_receives_2H_kickoff` now leaves
  the decision columns `NA` instead of scoring a flag derived from
  `is_home`.

### Fixed: CFBD passing CPOE columns, play stat types and gateway retries

- CFBD added completion-over-expected to its passing endpoints. The
  production block in
  [`?cfbd_passing`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing.md)
  now documents `cpoe_attempts_available`, `cpoe_completions`,
  `expected_completions`, `expected_completion_rate` and `cpoe` (28
  columns; the `locations_*` buckets do not carry them), so the player
  frames are 194/198 columns and the team frames 381/385.
  [`cfbd_passing_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_plays.md)
  gains `completion_probability` and `cpoe` (41 columns). A week CFBD
  has not scored, such as 2025 week 5, returns them all `NA`.
- [`cfbd_play_stats_types()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_types.md)
  now documents 31 rows: CFBD added the punt stat types (ids 27-31).
- CFBD requests retry HTTP 502 and 504 as well as 429 and 503. A single
  502 from CFBD’s gateway used to fail the call outright.
- CFBD requests retry up to 6 times within 120 seconds (was 3 tries and
  about 1-9 s of backoff). Sustained 429 throttling used to exhaust the
  budget and surface as “no data available”, so a throttled call looked
  like an empty result.
  ([\#148](https://github.com/sportsdataverse/cfbfastR/issues/148))
- [`cfbd_ratings_sp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_sp.md)
  now stops with the “requires an API key” error when no `CFBD_API_KEY`
  is set, like every other `cfbd_*()` function. It used to send the
  request anyway and return an empty frame after an HTTP 401.

### Fixed: ESPN play-by-play carries the pre-game line

`espn_cfb_pbp(epa_wpa = TRUE)` on the default `v2` engine (and
[`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md))
now attaches the pre-game `spread` (the home team’s line, negative when
the home team is favored, as on the CFBD path) and `over_under`. It
never set them, so `vegas_wp`, `vegas_wpa`, the fourth-down decision
columns (`go_wp`, `fg_wp`, `punt_wp`, `go_boost`, …) and the two-point
columns were `NA` on every ESPN game. The line is ported from
sportsdataverse-py: the game summary’s `pickcenter` when it lists more
than one provider (games before 2024), else ESPN’s core odds collection
(ESPN emptied `pickcenter` for 2024+), preferring ESPN BET. A game with
no line keeps `NA` rather than a default, and a failed request warns. It
costs one request from 2024 on and up to two before, only when
`epa_wpa = TRUE`. Expected points, EPA and the naive win probability are
unchanged, as is the `legacy` engine, which computes no spread-based
column.

### Fixed: QBR scores the retrained model

[`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
now passes the QBR booster the feature columns the booster itself
declares. It used a fixed 10-column list that included `spread`, so the
2026-09 xQBR retrain (9 features, no `spread`) would have made
[`predict()`](https://rdrr.io/r/stats/predict.html) fail and every
`exp_qbr` come back `NA` without an error once the shared
`cfb_model_artifacts` release carries it. Both contracts now score.

### Fixed: QBR averages over scrimmage plays

[`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
took its EPA components over every pass or rush. The QBR model was
trained on components taken over scrimmage plays, as sportsdataverse-py
defines them: no kickoff, punt or field-goal attempt, no kneel-down, and
no timeout, extra point, two-point try or play typed “Penalty”. A
quarterback’s kneel-downs therefore pulled his `qbr_epa` and `rush_epa`
down, and a two-point try or a “Penalty” row counted as a snap.
[`create_qbr()`](https://cfbfastR.sportsdataverse.org/reference/create_qbr.md)
now uses the frame’s `scrimmage_play` flag when it has one, and
otherwise derives it from the play type, text and clock the same way
sportsdataverse-py does; only a quarterback who threw a pass on a
scrimmage play gets a row. A parity test checks the five components
against sportsdataverse-py’s on five real games.

### Fixed: kickoff rules before 2012

- Kickoffs were scored under the 2012 rules in every season. The NCAA
  moved kickoffs to the 35 in 2012, bringing a touchback out to the 25
  (the 20 before) and a kickoff out of bounds to the 35 (the 40 before).
  The kickoff `ep_before`, the kickoff `wp_before` and a touchback’s
  `new_yardline` now use 80 yards to goal through 2011 and 75 from 2012,
  and `yds_kickoff_return` is 20 / 25 for a touchback and 40 / 35 for a
  kickoff out of bounds, in both the v2 and the legacy engine.
  [`add_yardage()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md),
  [`prep_epa_df_after()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  and
  [`create_wpa_naive()`](https://cfbfastR.sportsdataverse.org/reference/create_wpa.md)
  gain an optional scalar `season` argument; with `NULL` they read the
  frame’s `season` column, and with neither they keep the 2012 rules and
  warn once per session. Seasons from 2012 are unchanged. Twin of
  sportsdataverse-py#778.
- [`add_yardage()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  output changes for kickoffs out of bounds: `yds_kickoff_return` was 40
  in every season and is now 35 by default (the 2012 rule). Pass
  `season`, or carry a `season` column, to get 40 for games through
  2011.

### Fixed: ESPN player splits error message

- [`espn_cfb_player_splits()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_splits.md)
  now includes the underlying error in its “no ESPN player splits data”
  message (for example `HTTP 400 Bad Request.`), so a transient ESPN
  failure can be told apart from an athlete with no splits. Its test
  skips when either season comes back empty instead of failing on a
  one-off ESPN error.

### Fixed: warnings and errors now reach you

- 80 [`tryCatch()`](https://rdrr.io/r/base/conditions.html) blocks in
  the `cfbd_*()` and `espn_cfb_*()` wrappers and the play-by-play
  sidecar had an empty `warning = function(w) {}` handler. Any warning
  while parsing (a coercion `NA`, a partial read) stopped the parse and
  returned an empty or half-built frame with no message. The ESPN
  game-metadata lookup did the same but printed “ESPN meta partial”.
  Each warning is now re-raised as a `cfbfastR_warning` that names the
  function, for example
  `espn_cfb_team_schedule(): NAs introduced by coercion`, and the
  function finishes and returns its data. Use
  `suppressWarnings(classes = "cfbfastR_warning")` to quiet them; the
  warning also keeps its original class, so an existing `classes =`
  filter still matches.
- Error messages now carry the cause. 78 wrappers printed only “Invalid
  arguments or no … data available!”, so an HTTP 429, a 403 and a parse
  failure all read like an empty result; the message now ends with the
  underlying error. Seven handlers that printed nothing, among them
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)’s
  betting-line join and the ESPN team, position, roster and athlete
  lookups, now say what failed.

### Fixed: CFBD team rosters

- [`cfbd_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_roster.md)
  (and so
  [`load_cfb_rosters()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_rosters.md))
  returns `year` as the athlete’s class year. CFBD fills that field with
  the season instead for every roster before 2014 and most from
  2014-2019; those values are now `NA`. A new `season` column carries
  the roster year.
  ([\#157](https://github.com/sportsdataverse/cfbfastR/issues/157))

### Fixed: CFBD game box score, team stats and play-by-play

- `cfbd_game_team_stats(team =)` returned both teams of every game.
  Inside
  [`dplyr::filter()`](https://dplyr.tidyverse.org/reference/filter.html)
  the bare `team` resolved to the frame’s own `team` column, so the
  filter compared the column with itself. It now keeps only the
  requested team, matched case-insensitively as CFBD matches `team=`.
- [`cfbd_game_box_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_box_advanced.md)
  gave each team its opponent’s `havoc_*` columns. CFBD lists the
  `havoc` section in the opposite team order to the other sections, and
  the parser paired entries by position. Rows are now matched to teams
  by name, so `havoc_*` is the havoc the row’s own defense created. The
  2025 `passing` / `rushingAdvanced` sections, which added ~550
  unrenamed columns and coercion warnings, are no longer returned; the
  output keeps its documented 69 columns. If a section’s team names
  cannot be matched, it warns instead of silently pairing by position.
- `cfbd_pbp_data(epa_wpa = TRUE)` (the v2 engine) left `pos_team_id`,
  every `*_player_id`, and the turnover, penalty, sack and return
  attribution `NA`, and never counted a lost fumble: CFBD plays name the
  teams but carry no ids, and the engine keys on ids. The plays now get
  `home_team_id`, `away_team_id`, `home_team_abbreviation`,
  `away_team_abbreviation`, `offense_play_id` and `defense_play_id` from
  CFBD `/games` and `/teams` (60 columns with `epa_wpa = FALSE`, 368 by
  default), and player ids resolve against the season’s CFBD roster. On
  four 2025 games these columns now agree with
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  on every play.
- `punt_return_player_name` and `kickoff_return_player_name` were always
  `NA` from both
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  and
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md):
  the player-name stage filled `punt_returner_player_name` /
  `kickoff_returner_player_name`, and the documented names were never
  set from them.
- Kneel-downs (“J. Sayin takes a knee”) now name the rusher on the
  text-parsed paths
  ([`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md),
  `espn_cfb_pbp(engine = "legacy")`); the text has no “run”, so
  `rusher_player_name` and its id were `NA`.
- The CFBD `/teams` and season `/roster` lookups behind those ids are
  cached per season (until the next UTC midnight, on the same cache as
  the ESPN catalogs), so a season sweep spends one request on each
  instead of one per call.
  [`espn_cfb_clear_cache()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_clear_cache.md)
  refetches them.
- Goal-to-go downs that the feed sends with `distance = 0` (ESPN “1st &
  Goal” downs in some games, and occasionally CFBD) are now modeled at
  the yards to the goal line on every engine of
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  and
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md),
  the same rule sdv-py applied to the EP model’s training data. Scored
  at 0 they skewed EPA on those plays and on the play before each: on
  2025 LSU at Clemson the CFBD and ESPN paths now agree on every play’s
  EPA (was 159 of 168). ESPN’s “& 0 at” downs (no “Goal”) are resolved
  from the previous snap’s end state, as sportsdataverse-py
  [\#636](https://github.com/sportsdataverse/cfbfastR/issues/636) does:
  a “Goal” end gives the yards to the goal, a real end distance gives
  that distance, anything else stays 0. Raw (`epa_wpa = FALSE`) output
  keeps the feed’s value.
- ESPN “& 0 at” downs after a snap with no usable end state now stay
  goal-to-go while the series is the same one (same offense and period,
  no possession-ending snap, no down reset), as sportsdataverse-py
  [\#638](https://github.com/sportsdataverse/cfbfastR/issues/638)/#639
  do: “1st & 0 at TULN 15” after a penalty backs “1st & Goal at TULN 10”
  up is modeled at 15. An overtime possession (“1st & 0 at OHIO 25”)
  never inherits the previous goal line.
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2 engine) returns rows in the order EPA and WPA were computed on. It
  used to return them in the ESPN feed’s order, which differs for most
  pre-2014 games (the feed lists plays out of id order), so
  `game_play_number` stepped backwards and a lag over the returned rows
  read the wrong play.
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2) now models plays in sportsdataverse-py’s play order instead of
  ESPN’s id order. Since 2024 the feed files some plays under later ids
  (re-keyed field goals, touchdown drives entered after the fact), so
  every previous/next-play feature – EPA’s end state, drive and play
  counters, WPA – read the wrong neighbor. The engine now repairs the
  order the way sdv-py does: late inserts go back by sequence number, a
  row filed inside a later drive rejoins its own drive, tries filed
  after the kickoff return behind their touchdown, and overtime is
  ordered by sequence or id, whichever steps the score back less. On an
  83-game 2004-2026 sample the engine’s order now equals sdv-py’s in all
  83 games (2024-2026: 12 of 12, was 5); on plays whose previous snap
  changed, the median EPA gap to sdv-py fell from 0.25 to 0.05. A
  separate 130-game check against sdv-py’s full pipeline found one game
  that differed, 401525903: sdv-py first retypes an untyped two-point
  try (that relabel is ported below, and the game now matches).
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  carries none of the fields the repairs read, so it runs in plain id
  order. Its drive and play counters used to run in clock order instead,
  and about 9% of 2024 games get a different previous play for some
  rows. Measured against sdv-py’s order on 270 ESPN games, clock order
  put 685 plays after the wrong neighbor, against 151 for id order.
  `engine = "legacy"` on either function is unchanged.
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2) places a play ESPN filed under an id outside the feed’s numbering
  (a 10-digit `<game_id>0` among 18-digit ids) where sdv-py does: right
  after the last play before it by period, clock and, on a clock tie,
  feed position (sportsdataverse-py#908). The id sort used to make it
  the game’s first play, so it and its neighbors read the wrong previous
  play. It happens in 17 of the 23,024 2004-2026 raw games, and the
  engine’s order now equals sdv-py’s in all 17.
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2) now models plays under the types sdv-py gives them:
  - kicks ESPN scored as a field goal or extra point but left untyped
    (the 2004 feed) take that type;
  - a try the defense returned for two is a “Defensive 2pt Conversion”;
  - an untyped two-point try filed after its kickoff is that try
    (401525903, the last game whose play order differed from sdv-py’s);
  - 2007-13 touchdowns filed as their own extra point become the pass,
    rush or return touchdown they are, snapped from the distance the
    text gives;
  - pre-2014 labels are normalized: the bare “2pt Conversion” is good or
    missed, 2004’s untyped quarter markers and kicks are typed from
    their text, and an onside “Kickoff Return (Defense)” is a kickoff.

  Only the modeled `play_type` (and `yards_to_goal`) change; `type_text`
  and `start_yards_to_endzone` keep ESPN’s values. On a 138-game
  2004-2025 sample, play types that differ from sdv-py’s fell from 426
  to 45 (the rest are sdv-py’s later fumble, return-touchdown and try
  retypes). sdv-py’s four “Extra Point Missed” string rules are not
  followed: they mistyped about 71 blocked field goals, and sdv-py
  removed them in sportsdataverse-py
  [\#642](https://github.com/sportsdataverse/cfbfastR/issues/642); both
  keep ESPN’s type. (The retyped touchdowns’ down and the 2004 start
  spots are rebuilt too; see below.)
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2) drops the plays ESPN files twice, as sdv-py does before it models
  them: a stub echo (the play repeated with no start spot; its play type
  is kept on the play, 401752854), a stale batch of a drive’s plays
  filed at the drive’s start clock ahead of the same plays at their real
  clocks, the same play on both sides of a timeout or period marker, and
  a play the next row repeats (same id, or same text and start state).
  They were modeled as extra snaps. On a 92-game 2004-2026 sample the 19
  copies sdv-py drops are gone, no row sdv-py keeps is lost, and the
  median EPA gap to sdv-py fell from 0.019 to 0.018. The
  `epa_wpa = FALSE` frame drops them too, so the modeled frame still has
  exactly its rows. R still models the end-of-period and end-of-half
  marker rows sdv-py drops before its features (213 in that sample); its
  engine reads them, a separate difference.
- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  (v2) rebuilds the start state sdv-py rebuilds before it models a play:
  - the 2004 feed’s start spot, which ESPN writes as 0 on every play,
    comes from its home-relative yard line. R modeled every 2004 snap as
    if at the goal line: on 242900265 (2004) the median EPA gap to
    sdv-py falls from 1.96 to 0.01 and the yards to goal match on all
    198 plays (7 before);
  - a 2007-13 touchdown ESPN filed as its own extra point keeps the
    try’s down -1 (ESPN’s 2005-13 “no down”, right for kickoffs and
    tries), which R’s EP model could not score: those plays had no EPA.
    The down and distance are now the end state of the play before when
    it ended at the snap’s spot, otherwise 1st and 10 (goal to go inside
    the 10), as sportsdataverse-py
    [\#643](https://github.com/sportsdataverse/cfbfastR/issues/643)
    does.
- The v2 engine books period boundaries as sdv-py does:
  - a timeout’s EPA is 0 (it read the next row’s state; before a period
    marker, the marker’s);
  - the play before a quarter’s end marker takes its next state from the
    play after the marker, as the possession logic already did (a
    kickoff with 0:05 left in the first quarter took its own spot as its
    result);
  - a half ends after the last real play of the first half, of
    regulation in a game that goes to overtime, or of the game; a 0:00
    clock on the next snap no longer marks the play before it
    (400547699’s second-to-last play, and every overtime snap, were
    booked -EP), and a 0:00 snap keeps its EP (it was zeroed in every
    game with a kick);
  - a half- or game-ending play’s `ep_after` is 0, matching its EPA of
    -`ep_before` (the line meant to do this wrote to a frame the join
    never read);
  - an onside kick the kicking team recovers, typed a plain “Kickoff”,
    hands the receiving team the opponent’s next state.

  Together with sportsdataverse-py
  [\#646](https://github.com/sportsdataverse/cfbfastR/issues/646) (a
  play ends at the next play’s clock), v2’s EPA agrees with sdv-py’s to
  a median of 0.000 on a 92-game 2004-2026 sample (was 0.015); timeouts
  off by more than 0.5 fall from 20% to 0%, and the game’s last play
  from 53% to 11%.
- The v2 engine books the scores ESPN marks and drops its copies and
  admin rows, as sportsdataverse-py
  [\#651](https://github.com/sportsdataverse/cfbfastR/issues/651) does:
  - a row ESPN scored that no text rule named is typed from the row: who
    scored is the start team’s margin change, or on a frozen scoreboard
    the play’s family. Pick-sixes on a frozen board, “21 yd fumble
    return.” (2004-07) and fumble returns closed by “(X KICK)” (2014+)
    realized the model’s end state instead of the defense’s touchdown;
  - a kickoff return touchdown is the receiver’s 7. The taxonomy listed
    it as a defensive score too, and that -7 won: every return touchdown
    was booked EPA about -7.7. A game-ending one keeps its score;
  - a textless copy of a play in its drive (2007-15, 2021-22) is
    dropped, and so are untyped rows that are not plays (2004’s quarter
    markers, drive headers, a try alone in parentheses).

### Documentation: CFBD return tables

- Every `cfbd_*` wrapper added or changed in this cycle now documents
  its return value as a column table generated from live output.
- [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md):
  the score columns (`offense_score`, `pos_team_score`, `score_diff`, …)
  were documented as pre-play; they are after the play, and
  `score_diff_start` / `pos_score_diff_start` hold the pre-play values.
- CONTRIBUTING, the issue template, the contributor instructions and a
  source comment on
  [`clean_play_text()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  named functions that do not exist
  ([`cfbd_play()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play.md),
  [`cfbd_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_games.md),
  [`register_cfbd()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md),
  `skip_cfbd_test()`, `skip_espn_test()`). They now name
  [`cfbd_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_plays.md),
  [`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.md),
  the
  [`?register_cfbd`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md)
  help page and the
  [`has_cfbd_key()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.md)
  / `skip_if_offline()` test guards.

### New: CFBD passing and rushing endpoint families

Ten new `cfbd_*()` wrappers close the last gaps against the
CollegeFootballData API (spec **v5.27.1**), taking coverage from 74 of
84 endpoints to **84 of 84**:

| function | endpoint |
|----|----|
| [`cfbd_passing_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_players_season.md) | `/passing/players/season` |
| [`cfbd_passing_players_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_players_games.md) | `/passing/players/games` |
| [`cfbd_passing_teams_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_teams_season.md) | `/passing/teams/season` |
| [`cfbd_passing_teams_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_teams_games.md) | `/passing/teams/games` |
| [`cfbd_passing_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_plays.md) | `/passing/plays` |
| [`cfbd_rushing_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing_players_season.md) | `/rushing/players/season` |
| [`cfbd_rushing_players_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing_players_games.md) | `/rushing/players/games` |
| [`cfbd_rushing_teams_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing_teams_season.md) | `/rushing/teams/season` |
| [`cfbd_rushing_teams_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing_teams_games.md) | `/rushing/teams/games` |
| [`cfbd_rushing_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing_plays.md) | `/rushing/plays` |

These carry the charting detail the older `cfbd_stats_*()` and
`cfbd_metrics_*()` families do not: passing production split across
seven pass locations (short and deep x left/middle/right, plus
`unknown`), rushing production split across four run directions, and
play-level frames with air yards, yards after catch, target ids, run
direction and carrier attribution.

The frames are wide by construction rather than by accident. A 28-column
passing production block sits beside a 23-column form of it per
location, and the team endpoints repeat the whole thing for `offense_`
and `defense_`, so
[`cfbd_passing_teams_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing_teams_season.md)
is 3 + 2 x (28 + 7 x 23) = **381 columns**. Rather than a 381-row
returns table,
[`?cfbd_passing`](https://cfbfastR.sportsdataverse.org/reference/cfbd_passing.md)
documents the production block and the bucket naming scheme once and
every column follows from it;
[`?cfbd_rushing`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rushing.md)
does the same for the 24/26-column rushing block and its four
directions.

Two things worth knowing before using them:

- **They start in 2025.** Earlier seasons are not an error — CFBD
  answers HTTP 200 with an empty array — so these functions return a
  0-row data frame for 2024 and before, silently rather than with a
  parse error.
- **The `*_available` columns are denominators, not statistics.** CFBD
  parses air yards, YAC, location and direction out of play text, so an
  attempt can be counted while those stay unknown. Dividing by
  `attempts` instead of the matching `*_available` column understates
  every mean. Play-level frames expose the same caveat as
  `parse_status`, `location_analysis_eligible` and
  `direction_analysis_eligible`. Check a column before building on it:
  as of this writing CFBD has **not** populated play-level `air_yards`,
  `yards_after_catch`, `pass_depth`/`pass_direction`/`pass_location` or
  `rush_direction` at all — every value is `NA`, so R types them
  `logical` — while `target` is populated (1,976 of 2,003 week-5 2025
  completions) and the *season* aggregates do carry air yards.

### New: CFBD punting endpoint family

Five new `cfbd_*()` wrappers cover the CollegeFootballData punting
endpoints (spec **v5.33.2**), taking coverage from 88 of 93 endpoints to
**93 of 93**
([\#192](https://github.com/sportsdataverse/cfbfastR/issues/192),
[\#195](https://github.com/sportsdataverse/cfbfastR/issues/195)):

| function | endpoint |
|----|----|
| [`cfbd_punting_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_players_season.md) | `/punting/players/season` |
| [`cfbd_punting_players_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_players_games.md) | `/punting/players/games` |
| [`cfbd_punting_teams_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_teams_season.md) | `/punting/teams/season` |
| [`cfbd_punting_teams_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_teams_games.md) | `/punting/teams/games` |
| [`cfbd_punting_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_plays.md) | `/punting/plays` |

The player frames carry a 15-column `punting_*` block and a 10-column
`returning_*` punt return block (30 columns season, 34 games). The team
frames carry one 24-column block twice: `punting_*` for the team’s own
punts and `returning_*` for the punts it received, so in a game frame
one side’s `punting_*` matches its opponent’s `returning_*` (51 columns
season, 55 games).
[`cfbd_punting_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting_plays.md)
returns one row per punt (46 columns) with gross, net and return
yardage, where the kick and the play ended, and touchback, fair catch,
downed, blocked, muffed and return-touchdown flags.
[`?cfbd_punting`](https://cfbfastR.sportsdataverse.org/reference/cfbd_punting.md)
documents the blocks once.

- **They start in 2015**, earlier than the passing and rushing families.
  Earlier seasons answer HTTP 200 with an empty array, and these
  functions return a 0-row data frame for them rather than a parse
  error.
- **The `*_available` columns are denominators.** A punt can be counted
  while its yardage is not parsed from the play text, so divide by
  `punting_punt_yards_available`, not `punting_punts`. Return yardage is
  `NA`, not 0, on a punt with no return.

### New: conference and division group loaders

Four loaders read the new `cfb_groups` release on sportsdataverse-data,
which records conference membership as it was each season rather than
back-applying today’s alignment:

- [`load_cfb_groups()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_groups.md):
  one row per subdivision, conference or division lineage. A lineage
  keeps one `group_id` (`cfb:pac-12`, `cfb:sec`) across renames that
  keep continuity.
- [`load_cfb_group_seasons()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_group_seasons.md):
  each group’s name, abbreviation, parent group and member count as of
  each season.
- [`load_cfb_group_aliases()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_group_aliases.md):
  the names and ids ESPN and CFBD use for each group, with the seasons
  each is valid, for mapping a source’s conference id onto `group_id`.
- `load_cfb_team_group_seasons(seasons)`: one row per team per season,
  with subdivision, conference and division ids, 1869 onward. `team_id`
  is character: the ESPN id where ESPN covers the team, otherwise the
  CFBD id.

Two more read the provider alias tables in the same tag:

- [`load_cfb_team_aliases()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_team_aliases.md):
  the team ids and names Fox, Yahoo, CBS, CFBD, 247Sports and On3 use
  for each ESPN team, with the seasons each holds, for mapping a
  provider’s team id or name onto the ESPN `team_id`.
- [`load_cfb_player_aliases()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_player_aliases.md):
  the player ids NCAA (stats.ncaa.org), CBS, Yahoo, Fox, 247Sports and
  On3 (recruit rows) use for each ESPN athlete, with the ESPN team, the
  seasons, and how each was matched.

The loaders read the tag’s parquet files, not its csv copies, so ids
stay character instead of being parsed as integers.

### Air yards side the catch spot by the game’s own text abbreviations

The 2025+ ESPN vendor text spots the catch with each school’s own
abbreviation (`UHM`, `GSO`, `USC` for South Carolina, `Sac St`, `BC.`),
which is frequently not the payload’s `home_team_abbreviation` /
`away_team_abbreviation`. The helper behind `air_yards`,
`air_yardsToEndzone` and `yards_after_catch` now learns each game’s
abbreviations from its own `"... to the ABC nn"` end spots against
`yards_to_goal_end` (majority vote per abbreviation) before falling back
to the payload abbreviations, reads every observed token shape (`UA 10`,
`BC.41`, `Sac St10`, `NC ST19`) and resolves a spot at the 50 without
one. On 2025 new-template games this lifts in-game air-yards coverage
from 72% to 90% of pass plays; every spot-phrase play now resolves. Same
logic as
[sdv-py](https://github.com/sportsdataverse/sportsdataverse-py/pull/418)
[\#418](https://github.com/sportsdataverse/cfbfastR/issues/418); the
parity oracle was re-captured from sdv-py `9efee9f1` and extended with
five affected 2025/26 games
(`tests/testthat/fixtures/parity/README.md`).

### Fixed: no silent fallback to the retired EP/FG/WP models

When `xgboost` is not installed, or a `cfb_model_artifacts` booster
cannot be downloaded or read, cfbfastR still falls back to the retired
`nnet`/GAM model, but now says so: a `cfbfastR_legacy_model` warning,
once per session and model, names the model in use, why the booster was
not used, and the fix (install `xgboost`, or check the connection).
Those values differ from the current models and from sportsdataverse-py
on every play
([\#210](https://github.com/sportsdataverse/cfbfastR/issues/210)).
`xgboost` stays in Suggests.

### Fixed: overtime win probability and air-yards CP match sportsdataverse-py

- `wp_before` and `vegas_wp` go through the overtime stage sdv-py scores
  its WP with (`cfb_wp_overtime.adjust_wp`), from `wp_ot_reach.ubj` and
  its card in `cfb_model_artifacts`. The regulation boosters were
  trained without overtime games: in regulation the value is now mixed
  with the overtime the state may reach (a tied game late in the fourth
  no longer overrates the team with the ball), and an overtime snap is
  valued by the overtime rules (possession order, the forced two-point
  try from the second overtime since 2021) rather than as the last snap
  of a tied regulation game. sdv-py’s two-point shootout and
  end-of-possession stages are not ported, and the fourth-down and
  two-point decision surfaces still score regulation WP
  ([\#211](https://github.com/sportsdataverse/cfbfastR/issues/211)).
- The overtime stage follows sdv-py’s 2026-12-15 refit of it, whose card
  is in `cfb_model_artifacts` (the `wp_ot_reach.ubj` booster is
  unchanged). The drive model reads the team’s pregame spread, so the
  first overtime snap is closer to the tie value regulation ends on
  (sdv-py: mean gap 0.066 -\> 0.028 over the 397 reprocessed 2014-25
  games tied at the end of regulation). An overtime state the possession
  order can’t produce (anyone ahead at a live snap, the first team not
  level, or the second team level after the first team scored in the
  period) is a feed defect and is worth the tie value, and the overtime
  value is bounded by the card’s fitted `live_bound`. Without this the
  refit card, which has an eighth drive column, stopped the overtime
  stage with a non-conformable matrix error. A model cache filled before
  2026-12-15 still holds the old card (it is padded to the model it was
  fitted as) until it refreshes after 24 hours;
  [`cfb_clear_model_cache()`](https://cfbfastR.sportsdataverse.org/reference/cfb_clear_model_cache.md)
  refreshes it now.
- The first team of an overtime period is the team on its first play
  that has a team and is not a timeout, period marker or penalty,
  whatever its down. ESPN files some periods as scoring rows only, at
  down 0: reading only downs 1-4 named the team that answered a field
  goal with a touchdown as the first team (12 periods 2022-25) and left
  26 more (2019-25) with no first team.
- A Timeout row, in regulation or overtime, takes the `wp_before` (and
  `vegas_wp`) of the next play that is not a Timeout or a period marker,
  restated for its own team, when that play is in the same half of
  regulation or the same overtime period. ESPN files a Timeout with the
  start state of the play before, so the model valued a stale state: in
  the 404 overtime games of 2014-25, 44 of the 3,192 regulation Timeout
  rows with a next snap in the same quarter and 27 of 281 overtime ones
  sat more than 0.10 off that snap. The Timeout’s `wpa` (and
  `vegas_wpa`) is now 0, and the play before it is differenced against
  the next snap. `vegas_wp` still has no kickoff touchback overlay
  (sdv-py’s spread board has one), so a Timeout before a kickoff takes
  the kickoff’s own `vegas_wp`.
- `cp` uses the air-yards CP booster (`cfb_cp_model_air_yards.ubj`)
  wherever `air_yards` is known, as sdv-py does. Two new columns:
  `cp_model` says which booster scored the play (`"air_yards"` or
  `"game_state"`), and `cp_game_state` carries the game-state prediction
  on every pass play – aggregate that one, since the two boosters are
  not on one scale.
- Both are checked against a new sdv-py oracle of two 2025 overtime
  games (`wp_overtime_oracle.csv.gz`, `test-parity_wp_overtime.R`).
- The overtime stage reads a factor `period` or `season` by its labels.
  It used the level codes, so a caller’s factor `period` hid every
  overtime possession. The package’s own frames carry numeric periods.

### Fixed: the games index csv read retries

[`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md)
read the cfbfastR-data games index with `utils::read.csv(url())`, which
failed on the first slow response. It now goes through
`.release_csv_from_url()`, the release-read helper the loaders use (150
s timeout floor, two retries, a warning naming the url, the last error
raised when every try fails), as hoopR and wehoop do.

`update_cfb_db(force_rebuild = TRUE)` could still lose seasons from your
database: it drops the table and rebuilds only the seasons in the games
index, and a partial index read went through with a warning.
`.release_csv_from_url()` now downloads the file with libcurl (which
honours R’s `timeout` and fails on an HTTP error page;
`download.file.method = "curl"` did neither) and reads the local copy.
The rebuild reads the index first and strictly: if the read fails or
`fread()` warns, it stops with an error naming the index url and leaves
the table as it was. A read that `fread()` warns on fails at once
instead of being downloaded and parsed three times; a failed download is
still retried. The rebuild also stops, with the table untouched, when
the index has no seasons from 2014 on, when a full rebuild’s index lacks
a season the table holds, or when a season’s play-by-play file fails to
download: every season is now downloaded before any rows are deleted.
The purge and the write run in one transaction, so a write that fails
puts the purged rows back.

### Fixed: `pos_score_pts` is the points scored on the play

`pos_score_pts` was the move of the possessing team’s running margin, so
a feed whose score fell to 0 for a few rows and came back read values
like -70
([cfbfastR-data#15](https://github.com/sportsdataverse/cfbfastR-data/issues/15)).
It is now each team’s gain in its running-best score on the play, the
possessing team’s minus the other’s (a touchdown is 6, a defensive
touchdown or safety negative), the definition sportsdataverse-py adopts
in
[sportsdataverse-py#1089](https://github.com/sportsdataverse/sportsdataverse-py/issues/1089).

## **cfbfastR v3.0.0**

CRAN release: 2026-08-24

#### New release-dataset loaders (48 functions)

`cfbfastR` now loads every published CFB dataset on the
[sportsdataverse-data](https://github.com/sportsdataverse/sportsdataverse-data/releases)
release repo, closing the gap with `sportsdataverse-py`’s loader
surface. All loaders return `cfbfastR_data`-tagged tibbles, accept
`seasons = TRUE` for the full published range, and support the
`dbConnection`/`tablename` database write-through.

- `load_espn_cfb_*()` — 27 loaders for the ESPN-derived family: `pbp`,
  `schedules`, `team_box`, `player_box`, `drives`, `game_rosters`,
  `linescores`, `betting`, `play_participants`, `power_index`,
  `percentiles`, `passing`, `rushing`, `receiving`, `team_summaries`,
  `model_pbp`, and the eleven `adv_*` advanced-stats datasets.
- [`load_cfb_ratings()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings.md),
  [`load_cfb_ratings_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings_weekly.md),
  [`load_cfb_fpi_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_fpi_weekly.md),
  [`load_cfb_team_summaries_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_team_summaries.md),
  [`load_cfb_team_talent()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_team_talent.md),
  [`load_cfb_recruits()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_recruits.md),
  [`load_cfb_recruiting_proj()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_recruiting_proj.md),
  [`load_cfb_returning_production()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_returning_production.md)
  — season/weekly ratings, talent, and recruiting datasets.
- [`load_cfb_schedule_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedule_crosswalk.md),
  [`load_cfb_teams_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_teams_crosswalk.md),
  [`load_cfb_rosters_crosswalk()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_rosters_crosswalk.md)
  — CFBD/ESPN id crosswalks.
- `load_ncaa_mfb_*()` — 10 loaders for the stats.ncaa.org men’s football
  family (covers FCS and lower divisions): `pbp`, `pbp_cfbfastr` (the
  cfbfastR-schema-shaped variant), `drives`, `linescore`, `officials`,
  `player_stats`, `rosters`, `schedule`, `team_stats`, `teams`.
- New internal
  [`parquet_from_url()`](https://cfbfastR.sportsdataverse.org/reference/parquet_from_url.md)
  helper backs the parquet-only datasets (requires the suggested `arrow`
  package).

**Which play-by-play loader do I want?** Nothing is deprecated — the
classic functions are unchanged; the new families add sources:

- [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  (unchanged) — the classic cfbfastR EPA/WPA play-by-play, FBS 2014+.
- [`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
  (new) — the ESPN-derived play-by-play (469 columns, EPA/WPA +
  participant ids), 2004+.
- [`load_ncaa_mfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp.md)
  (new) — stats.ncaa.org play-by-play incl. FCS and lower divisions,
  2013+;
  [`load_ncaa_mfb_pbp_cfbfastr()`](https://cfbfastR.sportsdataverse.org/reference/load_ncaa_mfb_pbp_cfbfastr.md)
  is the same data reshaped onto cfbfastR pbp column conventions for
  cross-source binds.

This release adds a 65-function ESPN college-football API layer,
expanding `cfbfastR`’s ESPN surface from 8 wrappers to 73. The new
wrappers expose ESPN’s core-v2 endpoints in ESPN’s own ID space —
complementary to the CollegeFootballData (`cfbd_*`) wrappers, and the
natural join partners for
[`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
/
[`espn_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.md).
Every wrapper was verified live against the 2023, 2024, and 2025
seasons.

**Naming alignment with the sportsdataverse convention (this dev cycle,
never on CRAN):** `espn_cfb_player_statistics()` is renamed to
[`espn_cfb_player_career_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_career_stats.md)
(the core-v2 `/athletes/{id}/statistics` career view, matching
hoopR/wehoop/sportsdataverse-py). New
[`espn_cfb_player_stats_v3()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_stats_v3.md)
wraps the comprehensive web-common-v3 `/athletes/{id}/stats` payload
(all categories, long format) — the `_v3` companion to
[`espn_cfb_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_stats.md)
(core-v2 season statistics).

#### New Fox Sports API wrappers (`fox_cfb_*`)

A read-only Fox Sports “Bifrost” college-football layer
(`api.foxsports.com/bifrost/v1/cfb/*`), complementary to the
`espn_cfb_*` and `cfbd_*` families. Eight wrappers flatten Fox’s
layout-oriented JSON (sections → tables → rows → cells) into tidy
`cfbfastR`-tagged tibbles. Verified live against the 2025 season.

- [`fox_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_pbp.md)
  — game play-by-play (quarters → drives → plays), one row per play.
- [`fox_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_boxscore.md)
  — per-team player stat tables, tidy long (one row per player-stat).
- [`fox_cfb_odds()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_odds.md)
  — matchup six-pack (spread / to-win / total) per team.
- [`fox_cfb_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_team_roster.md)
  — roster by position group, one row per player.
- [`fox_cfb_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_team_stats.md)
  — team stat leaders by category.
- [`fox_cfb_team_gamelog()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_team_gamelog.md)
  — per-game team stats, tidy long (game × category × stat), each game
  keyed to its Fox event id.
- [`fox_cfb_standings()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_standings.md)
  — a team’s conference standings table.
- [`fox_cfb_league_leaders()`](https://cfbfastR.sportsdataverse.org/reference/fox_cfb_league_leaders.md)
  — statistical leaderboards by category (`stats-con`).

#### New ESPN wrappers — football-specific metrics

- [`espn_cfb_powerindex()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_powerindex.md)
  — ESPN’s College Football Power Index (FPI): every predictive metric
  and efficiency component, in long format.
- [`espn_cfb_qbr()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_qbr.md)
  — Total Quarterback Rating (QBR) and the full set of clutch-weighted
  EPA components, one row per qualified passer.
- [`espn_cfb_futures()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_futures.md)
  — the season betting-futures board (national championship, conference,
  and award markets) with each sportsbook’s American odds.
- [`espn_cfb_recruits()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_recruits.md)
  — ESPN’s recruiting board for a class, one row per recruit with grade,
  position/state/region rank, committed school, and hometown.

#### New ESPN wrappers — players

- [`espn_cfb_players()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_players.md),
  [`espn_cfb_player()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player.md),
  [`espn_cfb_player_eventlog()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_eventlog.md),
  [`espn_cfb_player_gamelog()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_gamelog.md),
  `espn_cfb_player_statistics()`,
  [`espn_cfb_player_splits()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_splits.md),
  [`espn_cfb_player_overview()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_overview.md),
  and
  [`espn_cfb_player_seasons()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_seasons.md)
  — player index, biographical detail, per-game logs, season statistics,
  and split breakdowns. The season-level wrappers resolve `athlete_id`
  to human-readable name/position columns via an `athlete_detail`
  argument.

#### New ESPN wrappers — teams

- [`espn_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_teams.md),
  [`espn_cfb_team()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team.md),
  [`espn_cfb_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_roster.md),
  [`espn_cfb_team_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_schedule.md),
  [`espn_cfb_team_record()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_record.md),
  and
  [`espn_cfb_team_leaders()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_leaders.md)
  — team index, team-in-season detail, roster, schedule, records, and
  statistical leaders.
- [`espn_cfb_team_ats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_ats.md),
  [`espn_cfb_team_powerindex()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_powerindex.md),
  [`espn_cfb_team_events()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_events.md),
  [`espn_cfb_team_ranks()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_ranks.md),
  [`espn_cfb_team_awards()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_awards.md),
  and
  [`espn_cfb_team_coaches()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_coaches.md)
  — team against-the-spread records, single-team power index, season
  event log, poll-rank history, player awards, and coaching staff.

#### New ESPN wrappers — game detail

- [`espn_cfb_game_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_teams.md),
  [`espn_cfb_game_team_linescores()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_linescores.md),
  [`espn_cfb_game_team_leaders()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_leaders.md),
  [`espn_cfb_game_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_roster.md),
  [`espn_cfb_game_team_statistics()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_statistics.md),
  and
  [`espn_cfb_game_team_records()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_team_records.md)
  — per-game team breakdowns.
- [`espn_cfb_game_odds()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_odds.md),
  [`espn_cfb_game_broadcasts()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_broadcasts.md),
  [`espn_cfb_game_predictor()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_predictor.md),
  [`espn_cfb_game_probabilities()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_probabilities.md),
  [`espn_cfb_game_powerindex()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_powerindex.md),
  and
  [`espn_cfb_game_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md)
  — per-game odds, broadcasts, pre-game predictor, live win-probability,
  matchup power index, and play-by-play.
- [`espn_cfb_game_drives()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_drives.md),
  [`espn_cfb_game_drive_plays()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md),
  [`espn_cfb_game_play()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md),
  [`espn_cfb_game_leaders()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_leaders.md),
  [`espn_cfb_game_situation()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_situation.md),
  [`espn_cfb_game_status()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_status.md),
  [`espn_cfb_game_player_statistics()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_statistics.md),
  and
  [`espn_cfb_game_player_box()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_player_box.md)
  — drive log, drive-scoped plays, single-play detail, game statistical
  leaders, situation, status, and per-player game box lines.
- The play-level wrappers
  ([`espn_cfb_game_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md),
  [`espn_cfb_game_drive_plays()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md),
  [`espn_cfb_game_play()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_pbp.md))
  extract every field ESPN returns for a play and expose its nested
  child collections through opt-in parameters: `participants`
  (`"none"`/`"wide"`/`"long"`) and `participants_list` surface per-play
  athlete involvement (passer, rusher, tackler, …), and
  `team_participants` / `team_participants_list` surface the
  offense/defense team participants — `"wide"` modes pivot to one row
  per play, the `*_list` flags keep the raw detail as a list-column.
- `espn_cfb_game_team_records(detail = TRUE)` unpacks each record’s full
  statistic breakdown; `espn_cfb_game_odds(line_history = TRUE)` returns
  the open/close/current line-movement history. Roster and player-stats
  wrappers join ESPN position-catalog detail when
  `position_detail = TRUE`.
- [`espn_cfb_game_drives()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_drives.md)
  gains a `plays` argument — `"list"` nests each drive’s plays (full
  play-by-play schema, with the participant pass-through options) as a
  list-column, `"expand"` returns the flat one-row-per-play table with
  `drive_*` context columns. The new
  [`espn_cfb_unnest_plays()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_unnest_plays.md)
  performs the same drives-to-play-by-play transform on an
  already-fetched nested frame.
- The game wrappers join human-readable team detail when
  `team_detail = TRUE` (default): every team-id column (`team_id`,
  `home_team_id`, `start_team_id`, `leader_team_id`, …) gains sibling
  `*_name`, `*_abbreviation`, `*_location`, `*_display_name`, `*_color`,
  `*_logo_href`, … columns from the ESPN team catalog.
  `espn_cfb_game_teams(format = "wide")` collapses the two competitor
  rows into a single per-game row with `home_*` / `away_*` columns for
  direct joining onto one-row-per-game tables.
- [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  — a core-v2-sourced successor to
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md):
  assembles play-by-play in one structured request (vs. the legacy
  site-v2 summary parse) and, with `epa_wpa = TRUE`, runs cfbfastR’s
  full EPA/WPA model pipeline — producing EPA/WPA columns identical to
  the legacy modeled feed.

#### New ESPN wrappers — catalogs and season metadata

- [`espn_cfb_seasons()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_seasons.md),
  [`espn_cfb_season_info()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_season_info.md),
  [`espn_cfb_season_types()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_season_types.md),
  [`espn_cfb_season_weeks()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_season_weeks.md),
  [`espn_cfb_groups()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_groups.md),
  and
  [`espn_cfb_standings()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_standings.md)
  — season structure, conferences, and standings.
- [`espn_cfb_coaches()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_coaches.md),
  [`espn_cfb_coach()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_coach.md),
  [`espn_cfb_venues()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_venues.md),
  [`espn_cfb_positions()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_positions.md),
  [`espn_cfb_awards()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_awards.md),
  [`espn_cfb_rankings()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_rankings.md),
  and
  [`espn_cfb_week_rankings()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_week_rankings.md)
  — league catalogs and poll rankings.
- [`espn_cfb_coach_record()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_coach_record.md),
  [`espn_cfb_franchises()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_franchises.md),
  [`espn_cfb_franchise()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_franchise.md),
  [`espn_cfb_venue()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_venue.md),
  [`espn_cfb_position()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_position.md),
  and
  [`espn_cfb_award()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_award.md)
  — coach season win/loss records, the league franchise catalog, and
  single-record venue / position / award detail.

#### New Yahoo Sports wrappers

- Added Yahoo Sports college football wrappers:
  [`yahoo_cfb_player_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats.md),
  [`yahoo_cfb_team_season_stats()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats.md),
  [`yahoo_cfb_player_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_player_season_stats_legacy.md),
  [`yahoo_cfb_team_season_stats_legacy()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_team_season_stats_legacy.md),
  [`yahoo_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_scoreboard.md),
  and
  [`yahoo_cfb_boxscore()`](https://cfbfastR.sportsdataverse.org/reference/yahoo_cfb_boxscore.md)
  (scaffold), wrapping Yahoo’s shangrila stats graph and editorial feed.

#### New CollegeFootballData wrappers

- [`cfbd_betting_ats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_betting_ats.md)
  — season against-the-spread (ATS) summary records by team, wrapping
  the CollegeFootballData `/teams/ats` endpoint.
- [`cfbd_stats_game_havoc()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_game_havoc.md)
  — per-game havoc statistics (total / front-seven / defensive-back
  havoc events and rates, offense and defense), wrapping the
  CollegeFootballData `/stats/game/havoc` endpoint.
- [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  is a new public function: a modular successor to
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  that runs the same EPA/WPA pipeline through a single shared engine
  (`.run_epa_wpa()`) and a canonical play-type taxonomy
  (`.pbp_play_types()`). The legacy
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  is unchanged.
- [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  now sources play-by-play and meta through the shared engine, requests
  `participants = "wide"` and `team_participants = "wide"` from
  [`espn_cfb_game_drives()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_game_drives.md),
  and adds the meta columns `home_team_name`, `home_team_color`,
  `home_team_alternate_color`, `home_team_rank` (and `away_*`) via the
  new `.espn_pbp_game_meta()` bridge. Output is a strict superset of
  legacy
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  on the meta columns.

#### Play-by-play engine — v2 is now the default

- **[`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  and
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  now run the v2 engine by default.** Both gain penalty enforcement
  resolution, ESPN-resolved player names, the `*_player_id` columns and
  the `output` tier selector without a code change. The previous
  behavior is one argument away — `engine = "legacy"` per call, or
  `options(cfbfastR.pbp_engine = "legacy")` for a session — and a
  once-per-session message says so. `engine = "auto"` continues to mean
  “whatever this release considers current”.
  `tests/testthat/test-pbp_equivalence.R` asserts v2 reproduces the
  legacy frames column-for-column, with an explicit allow-list of
  intentional deltas.

- Play-by-play now overwrites the regex-extracted `*_player_name` values
  with ESPN’s own `participants[]` names (2014 onward), so a capture
  that trailed narration (`"Rod Smith 3 Yd"`), abbreviated, or carried a
  team code becomes the real name. Ported from `sportsdataverse`’s
  `CFBPlayProcess.__join_participants` and verified against a 60-game
  offline oracle (5 games from each of 2004, 2006, 2008, 2010, 2013,
  2014, 2017, 2019, 2020, 2021, 2023, 2025, including the postseason):
  1,236 of 9,545 × 11 name cells change, with zero divergence from the
  Python. The stage runs **before** id resolution, so the roster matcher
  gets a clean key rather than narration.

- [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  gains `resolve_names` (default `TRUE`). When `epa_wpa = TRUE` it
  spends one memoized request per game on ESPN’s play-by-play sidecar,
  which supplies (a) full athlete names — `"Jalen Mitchell"` rather than
  the core-v2 roster’s `"J. Mitchell"` — and (b) the per-player box
  score as a second identity source. The box score is the *only*
  identity source on the large share of games where ESPN 404s the roster
  resource; adding it cuts `*_player_id` divergence from sdv-py from
  52/163,656 to 26/166,482 — fewer mismatches over more plays. Set
  `resolve_names = FALSE` for a bulk sweep that would rather have the
  short names than the requests.

- Play-by-play now resolves **which team** each event belongs to, adding
  30 columns cfbfastR could not previously produce: the special-teams
  flip (`kicking_team`, `return_team`, `punt_return_team`,
  `kick_return_team`, `fg_team`, `punt_team`), the event-credit columns
  (`sack_team`, `interception_team`, `pass_breakup_team`,
  `forced_fumble_team`, `fumble_recovery_team`), the fumble/recovery
  chain (`fumble_or_muff`, `fumbling_team`, `recovery_team`,
  `recovery_team_2`), the per-side turnover model (`is_turnover`,
  `turnover_team`, `int_turnover`, `pos_fumble_lost`, `def_fumble_lost`,
  `is_pos_team_turnover`, `is_def_pos_team_turnover`, `is_st_turnover`,
  `is_blocked_punt_turnover`, `is_blocked_fg_turnover`), penalty
  attribution (`penalized_team`, `penalty_team_id`,
  `penalty_yards_signed`) and the id-keyed `pos_team_id` /
  `def_pos_team_id`. Ported from `sportsdataverse`’s
  `CFBPlayProcess.__add_attribution_cols` and verified against the
  60-game offline oracle at zero divergence over 267,260 cells.

  The turnover flags are framed **per side** because one play can lose
  the ball twice — the offense fumbles, the defense recovers and fumbles
  back — and a single boolean cannot say that both teams turned it over.
  Blocked punts and blocked field goals deliberately stay *out* of
  `is_turnover`: ESPN’s official box counts only giveaways, so folding
  them in would break the reconciliation against it. They get their own
  flags instead.

  On the ESPN path, ESPN’s own per-play turnover flag is preserved as
  **`espn_is_turnover`** rather than being silently overwritten. The two
  legitimately differ — ESPN’s also fires on blocked kicks.

- Play-by-play gains `air_yards`, `air_yardsToEndzone` and
  `yards_after_catch`, splitting a completed pass into the yards thrown
  and the yards run after the catch. ESPN states the catch point as
  `"caught at OU35"`; the stated yard line belongs to whichever team
  owns that side of the field, so the abbreviation is sided against the
  possessing and defending teams with the same prefix-tolerant matcher
  the recovery and penalty teams use. `yards_after_catch` is computed
  for completions only. Ported from `sportsdataverse`’s
  `CFBPlayProcess.__add_air_yards_cols`.

  **One deliberate divergence from the Python:** sdv-py’s pattern has no
  article, so it resolves `"caught at OU35"` and silently drops
  `"thrown to the ARK30"`. Both forms occur in ESPN’s text — and
  cfbfastR’s core-v2 feed uses the article form almost exclusively,
  where a verbatim port would have matched nothing at all. This
  implementation accepts both. The parity test is partitioned
  accordingly: exact agreement on the 137 oracle rows sdv-py resolves,
  plus an explicit assertion that the 7 article-form rows it drops are
  recovered here.

- Play-by-play gains `pass_depth`, `pass_direction`, `rush_direction`
  and `qb_hurry`, read from the play text (`"short"`/`"deep"`,
  `"left"`/`"middle"`/`"right"`, and ESPN’s `"QB hurried by"`
  annotation). Null where ESPN omits the phrase — sacks, screens, and
  older seasons that never annotated depth or direction.

- [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  now refuses to run the EPA/WPA models on an obviously malformed feed —
  no plays, or implausibly few or many for a game that has finished —
  and returns the unmodeled frame with a warning instead. A truncated
  game models perfectly cleanly and produces EPA, drive results and a
  box score that all look reasonable and are all wrong, and nothing
  downstream can distinguish that from a real blowout. The count rules
  apply only to completed games so a live feed is never rejected. Ported
  from `CFBPlayProcess.corrupt_pbp_check`.

- A **pbp-to-boxscore parity gate** now guards the test suite. The
  per-play parity tests check a play against itself; this aggregates
  play-by-play by team and compares it against ESPN’s own team box,
  which is the only cheap end-to-end judge of whether parsing put the
  right events on the right *team*. An attribution bug leaves every
  per-play assertion green and shows up here immediately. Ported from
  `sportsdataverse`’s `tools/validation/checks/boxscore_parity`, adapted
  from a per-season harness check to a per-game library gate.

  It encodes three conventions proven against the box, two of which are
  the opposite of the NFL’s: **NCAA charges a sack to rushing** (attempt
  and yardage both), **pass attempts exclude sacks**, and **a penalty
  belongs to the team that committed it** — a positive
  `penalty_yards_signed` means the offense gained, so the defense was
  flagged. Floors are measured from the shipped 60-game corpus, never
  guessed, and are per-stat because parity is strongly era-dependent
  (interceptions reconcile at 97%, 2004-inclusive rushing yardage at
  31%).

#### CFBD API coverage

Audited against the CollegeFootballData OpenAPI spec (5.24.1, 74
endpoints).

**15 endpoints that had no wrapper now have one:**
[`cfbd_playoffs_cfp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_playoffs_cfp.md),
[`cfbd_playoffs_cfp_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_playoffs_cfp_games.md),
[`cfbd_playoffs_cfp_participants()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_playoffs_cfp_participants.md),
[`cfbd_conference_affiliations()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_conference_affiliations.md),
[`cfbd_conference_changes()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_conference_changes.md),
[`cfbd_coaches_profile()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_coaches_profile.md),
[`cfbd_coaches_seasons()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_coaches_seasons.md),
[`cfbd_coaches_tenures()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_coaches_tenures.md),
[`cfbd_ratings_core()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_core.md),
[`cfbd_ratings_srs_expanded()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_srs_expanded.md),
[`cfbd_teams_fbs()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_teams_fbs.md),
[`cfbd_stats_player_success()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_player_success.md),
[`cfbd_stats_player_success_game()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_player_success_game.md),
[`cfbd_player_season_overview()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_season_overview.md)
and
[`cfbd_info_usage()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_info_usage.md).
Every one was exercised against the live API before being committed.

**26 parameters added** to existing wrappers — most importantly
`division` on ten more functions, plus `defense` / `offense_conference`
/ `defense_conference` / `conference` / `division` on
[`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md),
`competition` and `round` on
[`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.md)
(College Football Playoff filtering), `line_provider` on
[`cfbd_betting_lines()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_betting_lines.md),
`conference` on
[`cfbd_play_stats_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_player.md)
and `recruit_type` on
[`cfbd_recruiting_position()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_position.md).
[`cfbd_conferences()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_conferences.md)
previously took **no arguments at all** and now accepts `year` and
`division`.

**New `validate_division()`** covering `fbs` / `fcs` / `ii` / `ii/iii` /
`iii`. This validates locally because CFBD *ignores* an unrecognized
filter value rather than rejecting it — so without it a typo silently
returns every division.

Two spec parameters were deliberately **not** exposed after testing
them: `/rankings` declares `latest` and `final` as booleans, but the API
returns HTTP 400 for every form of both. `poll` is validated to `"cfp"`,
the only value it accepts.

#### Bug fixes

- [`espn_cfb_team_coaches()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_coaches.md)
  — the `year` argument is deprecated. ESPN’s core-v2 coaches endpoint
  returns the **current** coach whatever season is requested, echoing
  the requested year back in the response, so historical calls silently
  returned today’s coach labeled with the old season
  ([\#125](https://github.com/sportsdataverse/cfbfastR/issues/125)).
  `year` now defaults to `most_recent_cfb_season()`; passing any other
  season warns and is coerced, rather than returning misattributed data.
  Existing calls keep working.

- [`espn_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_teams.md)
  returned **zero rows**, because `site.api.espn.com` now answers HTTP
  403 to a spoofed browser `User-Agent`. The failure was silent — the
  wrapper caught it and returned an empty frame — and every consumer
  degraded to `NA`, which took `home`, `away`, `pos_team`,
  `def_pos_team`, `offense_play`, `defense_play` and every team
  abbreviation on the ESPN play-by-play path down with it. Measured
  2026-08-19: the endpoint answers 200 with httr2’s default UA, with
  `curl/8.5.0`, or with `Accept`/`Origin`/`Referer` and no UA at all,
  and 403 with the Chrome string. The `User-Agent` header is dropped.

  Probing every ESPN host the package uses narrowed the blast radius to
  **exactly two callers** —
  [`espn_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_teams.md)
  and
  [`espn_cfb_team_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_schedule.md),
  the only two that combine `site.api.espn.com` with the spoofed header.
  [`espn_cfb_team_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_schedule.md)
  was returning zero rows for the same reason and now returns data. The
  other ~65 occurrences of the header sit on `sports.core.api.espn.com`
  and `site.web.api.espn.com`, which answer 200 either way, so they are
  left alone.

  Worth knowing for anyone adding an ESPN call: `cdn.espn.com` does
  something worse than a 403 under the browser UA — it answers **200
  with a zero-byte body**, so nothing raises and the parse silently
  yields nothing. `tests/testthat/test-espn_http_headers.R` is a
  source-level guard that fails if the header is re-added to a
  `site.api` caller.

- `defense_play` was a copy-paste duplicate of `offense_play` in the
  ESPN adapter — both
  [`case_when()`](https://dplyr.tidyverse.org/reference/case-and-replace-when.html)
  branches returned the home team — so it named the team **with** the
  ball on every ESPN play.

- Play-by-play gains `pos_team_id` / `def_pos_team_id` /
  `offense_play_id` / `defense_play_id`. `pos_team`, `def_pos_team`,
  `offense_play` and `defense_play` are team NAMES resolved through the
  ESPN teams catalog, and when that catalog is unavailable they all go
  NA together — which silently disabled team-aware roster matching,
  dropping every player-id lookup to the global-unique fallback. The ids
  come straight off the play and are always present.
  ([`espn_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_teams.md)
  currently returns zero rows, so this is the live condition, not a
  hypothetical.)

- `.espn_cfb_participant_roster()` is now memoized alongside the ESPN
  catalog helpers.
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  needs one game’s roster twice — once to name participants, once to
  resolve player ids — and a season sweep asked for it once per game;
  both now cost a single request. The memoized-helper list is a single
  constant shared by `.onLoad()` and
  [`espn_cfb_clear_cache()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_clear_cache.md),
  which had been a second hand-maintained copy that could silently drift
  into caching a helper it never cleared.

- `.run_epa_wpa_by_game()` had no roster argument, so
  [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  could never resolve `*_player_id` columns however the roster was
  supplied. It now threads `rosters` and `participants` through, sliced
  per `game_id`.

- [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.md)
  now builds its request URL with the `?event=` query separator
  (previously concatenated as `summaryevent=`, which returned HTTP 404
  for every game) and initializes its return frame before the `tryCatch`
  so an upstream failure no longer throws `object 'plays_df' not found`.

- [`cfbd_pbp_data_v2()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data_v2.md)
  and
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md)
  preserve character `id_play` precision through the EPA/WPA pipeline.
  The legacy shared helper used unquoted numeric literals in two
  `ifelse` calls (a historical `id_play` swap for one game), which
  silently coerced character `id_play` to numeric and then lost
  precision past 2^53 — breaking the play-id join-back in
  [`espn_cfb_pbp_v2()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp_v2.md).
  The modular `.pbp_clean_pbp_dat()` quotes those literals so `id_play`
  stays character; the legacy
  [`clean_pbp_dat()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  is unchanged.

#### Internal changes

- **httr -\> httr2 migration.** cfbfastR’s HTTP layer now uses the
  modern `httr2` package (\>= 1.0.0) instead of the legacy `httr`. End
  users running existing wrapper calls (`cfbd_*`, `espn_cfb_*`) should
  see no behavioral change – the migration is internal. Custom code that
  calls `get_req()` or `check_status()` directly must update from
  `httr::content(res, as = "text")` to `httr2::resp_body_string(res)`
  and from `httr::status_code(res)` to `httr2::resp_status(res)`.
- **Proxy support.** `get_req()` now resolves a proxy in the order:
  explicit `proxy` argument -\> `getOption("cfbfastR.proxy")` -\>
  `http_proxy` / `https_proxy` env vars. The proxy value accepts either
  a URL string or a named list with `url` / `port` / `username` /
  `password` / `auth` for authenticated proxies.
- **Dependency footprint trimmed.** `lubridate`, `progressr`, `memoise`,
  `cachem`, and `magrittr` have moved out of `Imports` (21 -\> 16).
  `lubridate` is gone entirely – its two `ymd_hm() |> with_tz()` calls
  in `espn_cfb_schedule.R` are now base-R
  `as.POSIXct(format = "%Y-%m-%dT%H:%M", tz = "UTC")` +
  `attr(., "tzone")`. `progressr`, `memoise`, and `cachem` moved to
  `Suggests` and the helpers degrade gracefully when missing:
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  /
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  / `pbp_epa_wpa_engine()` run without a progress bar when `progressr`
  is absent; ESPN catalog wrappers run uncached when `memoise` /
  `cachem` are absent
  ([`espn_cfb_clear_cache()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_clear_cache.md)
  becomes a no-op). Drops the `Imports` count below the \>20
  `R CMD check` NOTE threshold.
- **Native pipe migration.** All 1,419 `%>%` chains in `R/`, plus 137
  across `vignettes/` and `tests/`, were converted to the base-R native
  pipe `|>`. `magrittr` is no longer an `Imports`; downstream consumers
  that load `cfbfastR` purely for its functions don’t get `%>%`
  re-exported anymore. User-visible impact is minimal – the public API
  is unchanged and `dplyr` (which is in `Imports`) still re-exports
  `%>%` for users who want to keep writing it. Two non-mechanical fixes
  were needed during the sweep: three `|> [[("url")` chains in
  `cfbd_betting.R` and `cfbd_coaches.R` (rejected as RHS in R 4.1’s
  `|>`) became `|> purrr::pluck("url")`; seven
  `|> tibble::tibble(col = .data$.)` constructs were a magrittr quirk
  that silently duplicated the LHS into both a `.` and the named column
  – rewritten to `tibble::tibble(col = <lhs>)`, which drops the
  redundant `.` column.
- **Test-time CFBD throttle.** A new
  `tests/testthat/setup-cfbd-throttle.R` adds a 1-second sleep before
  every CFBD request made by `devtools::test()` / `R CMD check`. It
  works by monkey-patching `cfbfastR:::get_req()` for the duration of
  the test session (restored via `withr::defer(., teardown_env())`) –
  the package code is unchanged, so interactive and production calls pay
  no penalty. Tunable via `options(cfbfastR.test_request_delay = N)`
  (default 1; set to 0 for unthrottled local runs). Resolves the
  cascading `HTTP 429` skip-if-empty results that were turning
  otherwise-green test runs into “all green, mostly skipped.” `withr`
  joins `Suggests` to declare the test-side dependency cleanly (it was
  already a transitive dep of `testthat`).

## **cfbfastR v2.2.0**

- Fixes a bug in `validate_week()` utility function where some inputs
  were not being handled correctly (i.e. week 16). Fixes trickle down to
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  and other functions.
- Default value for `season_type` parameter in
  [`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.md)
  and
  [`cfbd_play_stats_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_player.md)
  function changed from “regular” to “both” to align with other
  functions in the package.

## **cfbfastR v2.1.0**

- Fixes a bug in
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  where play-by-play data for some games were not as expected.
- Improves
  [`add_yardage()`](https://cfbfastR.sportsdataverse.org/reference/helpers_pbp.md)
  where plays with missing yardage values were not being handled
  correctly.

## **cfbfastR v2.0.0**

CRAN release: 2025-09-09

#### Breaking Changes to Loading Functions

- All `load_cfb_*()` functions now use [`sportsdataverse-data`
  releases](https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfbfastR_cfb_pbp)
  or the [CollegeFootballData.com
  API](https://api.collegefootballdata.com/) as their underlying data
  source to remain in compliance with CFBD API terms and conditions (See
  **Note** below).
- Updated
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.md)
  dataset to include various team- and game-level ID’s and flags that
  were not being included, like `home_team_id`, `away_team_id`,
  `season_type`, `venue_id`, some `drive_*` columns, a half-dozen player
  stat columns, etc. Essentially, all the leg-work users have
  undoubtedly had to do while using these datasets is mostly just
  included now. **The downside:** this means end users need to check
  their pipelines which build off these datasets to ensure behavior is
  as expected and all your joins are doing what is intended.

#### Now upgraded to the CFBD v2 API

*Special thanks are in order for our newest contributor, Brad Hill
([@bradisbrad](https://github.com/bradisbrad)) for providing most of the
v2 upgrade via his first PR to
[cfbfastR](https://cfbfastr.sportsdataverse.org/)!! 🙌🏽 👑 🥇 Your
contributions are most appreciated by the community.*

**Note: The [free-tier API
key](https://collegefootballdata.com/api-tiers) for the CFBD v2 API has
a strict 1k calls/month limit, so plan your workflows accordingly! If
you receive errors mentioning `r Request failed [429]`, you have most
likely run out of API calls for the month in your membership tier.**

- Added all new `cfbd_*()` functions accommodated by the new College
  Football Data API v2. This includes the following functions:

  - Added
    [`cfbd_metrics_fg_ep()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_fg_ep.html)
    function to access the new field goal expected points added metric
    from the API.
  - Added
    [`cfbd_metrics_wepa_team_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_team_season.html)
    function to access the new opponent adjusted team season predicted
    points added metric from the API.
  - Added
    [`cfbd_metrics_wepa_players_passing()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_passing.html)
    function to access the new opponent adjusted players passing
    predicted points added metric from the API.
  - Added
    [`cfbd_metrics_wepa_players_rushing()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_rushing.html)
    function to access the new opponent adjusted players rushing
    predicted points added metric from the API.
  - Added
    [`cfbd_metrics_wepa_players_kicking()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wepa_players_kicking.html)
    function to access the new Points Added Above Replacement (PAAR)
    ratings for kickers from the API.
  - Added
    [`cfbd_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_fpi.html)
    function to access the new FPI ratings from the API.
  - Added
    [`cfbd_live_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_live_scoreboard.html)
    function to access live scoreboard data from the API.
  - Added
    [`cfbd_live_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_live_plays.html)
    function to access live play-by-play data from the API.
  - Added
    [`cfbd_api_key_info()`](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.html)
    function to get information about your API key, including your
    Patreon level and usage limits.

- Minor changes to the existing `cfbd_*()` functions under the hood to
  accommodate the new API v2 structure. Please see below for a list of
  all updated functions:

  - Updated
    [`cfbd_betting_lines()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_betting_lines.html)
    function
  - Updated
    [`cfbd_coaches()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_coaches.html)
    function
  - Updated
    [`cfbd_conferences()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_conferences.html)
    function
  - Updated
    [`cfbd_drives()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_drives.html)
    function
  - Updated
    [`cfbd_calendar()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_calendar.html)
    function
  - Updated
    [`cfbd_game_box_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_box_advanced.html)
    function
  - Updated
    [`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.html)
    function
  - Updated
    [`cfbd_game_media()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_media.html)
    function
  - Updated
    [`cfbd_game_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_player_stats.html)
    function
  - Updated
    [`cfbd_game_records()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_records.html)
    function
  - Updated
    [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.html)
    function
  - Updated
    [`cfbd_metrics_ppa_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_games.html)
    function
  - Updated
    [`cfbd_metrics_ppa_players_games()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_players_games.html)
    function
  - Updated
    [`cfbd_metrics_ppa_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_players_season.html)
    function
  - Updated
    [`cfbd_metrics_ppa_predicted()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_predicted.html)
    function
  - Updated
    [`cfbd_metrics_ppa_teams()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_teams.html)
    function
  - Updated
    [`cfbd_metrics_wp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wp.html)
    function
  - Updated
    [`cfbd_metrics_wp_pregame()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_wp_pregame.html)
    function
  - Updated
    [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.html)
    function
  - Updated
    [`cfbd_play_stats_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_player.html)
    function
  - Updated
    [`cfbd_play_stats_types()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_types.html)
    function
  - Updated
    [`cfbd_play_types()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_types.html)
    function
  - Updated
    [`cfbd_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_plays.html)
    function
  - Updated
    [`cfbd_player_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_info.html)
    function
  - Updated
    [`cfbd_player_returning()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_returning.html)
    function
  - Updated
    [`cfbd_player_usage()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_usage.html)
    function
  - Updated
    [`cfbd_rankings()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_rankings.html)
    function
  - Updated
    [`cfbd_ratings_sp()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_sp.html)
    function
  - Updated
    [`cfbd_ratings_sp_conference()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_sp_conference.html)
    function
  - Updated
    [`cfbd_ratings_srs()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_srs.html)
    function
  - Updated
    [`cfbd_recruiting_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_player.html)
    function
  - Updated
    [`cfbd_recruiting_position()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_position.html)
    function
  - Updated
    [`cfbd_recruiting_team()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_team.html)
    function
  - Updated
    [`cfbd_stats_categories()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_categories.html)
    function
  - Updated
    [`cfbd_stats_game_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_game_advanced.html)
    function
  - Updated
    [`cfbd_stats_season_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_season_advanced.html)
    function
  - Updated
    [`cfbd_stats_season_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_season_player.html)
    function
  - Updated
    [`cfbd_stats_season_team()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_season_team.html)
    function
  - Updated
    [`cfbd_team_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_info.html)
    function
  - Updated
    [`cfbd_team_matchup()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_matchup.html)
    function
  - Updated
    [`cfbd_team_matchup_records()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_matchup_records.html)
    function
  - Updated
    [`cfbd_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_roster.html)
    function
  - Updated
    [`cfbd_team_talent()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_talent.html)
    function
  - Updated
    [`cfbd_venues()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_venues.html)
    function

- Fixed the following functions and/or documentation:

  - Documentation
    [`cfbd_team_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_info.html)
    addressing
    [\#97](https://github.com/sportsdataverse/cfbfastR/issues/97)
  - Ensuring
    [`cfbd_stats_game_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_game_advanced.html)
    returns an empty data frame when there are no results
  - Documentation
    [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.html)
    updated to reflect all parameter requirement scenarios.
  - Fixed `athlete_id` parameter
    [`cfbd_player_usage()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_player_usage.html)
    so that it works as users would expect. There was an API
    query-parameter mismatch
  - Fixed `athlete_id` parameter for
    [`cfbd_play_stats_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play_stats_player.html)
    function and added more thorough documentation.
  - Fixed returned `position` to correct value (instead of NA) from
    [`cfbd_stats_season_player()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_season_player.html)
  - Added more thorough `season_type` parameter documentation across
    many functions
  - Changed behavior of
    [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.html)
    to substitute 3 timeouts per half when the data is missing from the
    API.

## **cfbfastR v1.9.5**

- fixed breaking bug related to `stringi` v1.8 update in
  [`cfbd_play_pbp_data()`](https://cfbfastr.sportsdataverse.org/reference/cfbd_pbp_data.html)
  EPA and WPA processing
- Minor documentation and test updates

## **cfbfastR v1.9.4**

- Improve date parsing for
  [`espn_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.html)
  and
  [`espn_cfb_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_schedule.html)
  functions while adding `lubridate` dependency
- Made a minor tweak to the returns of the
  [`espn_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/espn_ratings_fpi.html)
  function

## **cfbfastR v1.9.3**

- Add division parameter to the following functions:
  - [`cfbd_game_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_info.html)
  - [`cfbd_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_plays.html)
  - [`cfbd_drives()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_drives.html)
  - [`cfbd_game_media()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_media.html)
  - [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.html)

## **cfbfastR v1.9.2**

- [`espn_cfb_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_player_stats.html)
  function added.

## **cfbfastR v1.9.1**

- Improved drive_pts logic in play-by-play data.
- Fixed an issue that occasionally made the
  [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.md)
  function return data in a long format
- Minor documentation and test updates

## **cfbfastR v1.9.0**

CRAN release: 2022-06-13

##### Added functions to access ESPN API:

- [`espn_cfb_calendar()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_calendar.html)
- [`espn_cfb_schedule()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.html)
- Added EPA and WPA processing to
  [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.html)
- [`espn_cfb_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_team_stats.html)

##### Added functions to pull data from the data repo:

- [`load_cfb_rosters()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_rosters.html)

- [`load_cfb_schedules()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_schedules.html)

- [`load_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_teams.html)

- Removes `furrr`, `future` dependencies, adds `Rcpp`, `RcppParallel`,
  and `purrr` dependencies

## **cfbfastR v1.8.0**

- All functions now default to return tibbles.
- Added S3 method to print outputs with data info and retrieval
  timestamps. Thank you to Tan Ho
  ([@tanho36](https://github.com/tanho63)) for the idea.

## **cfbfastR v1.7.1**

- Added
  [`espn_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/espn_ratings_fpi.html)
  to exports.

## **cfbfastR v1.7.0**

- Added
  [`cfbd_recruiting_transfer_portal()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_transfer_portal.html).

## **cfbfastR v1.6.7**

- Fixed bug in
  [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.md)
  with \_allowed columns duplicating team stats instead of showing
  opponent stats.
- Updated tests and documentation for
  [`cfbd_game_team_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_team_stats.md).

## **cfbfastR v1.6.6**

- Updated function
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)
  to account for additional timeout cases (namely, kickoffs/extra point
  attempts).

## **cfbfastR v1.6.5**

- Updated tests and documentation for
  [`cfbd_betting_lines()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_betting_lines.md)
- API call in
  [`espn_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/espn_ratings_fpi.md)
  now requires headers in httr request

## **cfbfastR v1.6.4**

CRAN release: 2021-10-27

- Changed options to revert to old options on exit of function.
- Removed check_github functions.

## **cfbfastR v1.6.3**

- Switched package urls in DESCRIPTION again.

## **cfbfastR v1.6.2**

- Switched package urls in README and DESCRIPTION files to <https://>

## **cfbfastR v1.6.1**

- Removed source urls from many package documentation entries.
- Updated a test to skip on CRAN

## **cfbfastR v1.6.0**

- Added
  [`cfbd_ratings_elo()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_ratings_elo.html)
  function
- Fixed a bug in
  [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md)
  where the function failed when trying to load recent games from the
  data repo.
  ([\#35](https://github.com/sportsdataverse/cfbfastR/issues/35))
- Added the option `cfbfastR.dbdirectory` that allows to set the
  database directory in
  [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.md)
  globally.

## **cfbfastR v1.5.2**

- Remove verbose parameter

## **cfbfastR v1.5.1**

###### **Minor release**

- Removed calculated columns from
  [`cfbd_stats_season_team()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_stats_season_team.md)
  that were not behaving correctly
- Fixed bug where `only_fbs` input in
  [`cfbd_team_info()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_info.md)
  was ignored. It is now possible to get the team info for all the
  colleges in the API instead of only FBS schools.
- Removed default year from `cfbd_metrics_ppa_teams`.
  `cfbd_metrics_ppa_teams` and `cfbd_metrics_ppa_players_season` now
  require one of `team` or `year` to be specified

## **cfbfastR v1.5.0**

#### Added [`espn_cfb_scoreboard()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_scoreboard.html)

#### Added [`espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_pbp.html)

## **cfbfastR v1.4.0**

#### Added [`cfbd_game_weather()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_weather.html)

## **cfbfastR v1.3.3**

#### Hotfix [`cfbd_game_player_stats()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_player_stats.html)

## **cfbfastR v1.3.2**

#### Added ID linking to [`cfbd_recruiting_players()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_recruiting_player.html)

## **cfbfastR v1.3.0-1**

#### Added three [NFL draft](https://cfbfastR.sportsdataverse.org/reference/cfbd_draft.html) functions:

- [`cfbd_draft_teams()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_draft_teams.html) -
  **Get list of NFL teams**
- [`cfbd_draft_positions()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_draft_positions.html) -
  **Get list of NFL positions for mapping to collegiate**
- [`cfbd_draft_picks()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_draft_picks.html) -
  **Get list of NFL Draft picks**

## **cfbfastR v1.2.1**

###### **Minor release**

- Added headshot_url to outputs of
  [`cfbd_team_roster()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_team_roster.html)

- Renamed returns in
  [`cfbd_game_box_advanced()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_game_box_advanced.html):

  - `rushing_line_yd_avg` to plural `rushing_line_yds_avg`
  - `rushing_second_lvl_yd_avg` to plural `rushing_second_lvl_yds_avg`
  - `rushing_open_field_yd_avg` to plural `rushing_open_field_yds_avg`

- Completed documentation for all returns except
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.md)

- Continued work on intro vignette

## **cfbfastR v1.2.0-1**

##### **Add significant documentation to the package**

- Added mini-vignettes pertaining to CFB Data functionality:
  - [`cfbd_betting`](https://cfbfastR.sportsdataverse.org/articles/cfbd_betting.html),
  - [`cfbd_games`](https://cfbfastR.sportsdataverse.org/articles/cfbd_games.html),
  - [`cfbd_plays`](https://cfbfastR.sportsdataverse.org/articles/cfbd_plays.html),
  - [`cfbd_recruiting`](https://cfbfastR.sportsdataverse.org/articles/cfbd_recruiting.html),
  - [`cfbd_stats`](https://cfbfastR.sportsdataverse.org/articles/cfbd_stats.html),
  - [`cfbd_teams`](https://cfbfastR.sportsdataverse.org/articles/cfbd_teams.html)
- [Introductory vignette
  stub](https://cfbfastR.sportsdataverse.org/articles/intro.html) added

##### **ESPN/CFBD metrics function variable return standardization**

- Change `id` variable to `team_id` in
  [`espn_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/espn_ratings_fpi.html)
- Changed `espn_game_id` variable to `game_id` in
  [`espn_metrics_wp()`](https://cfbfastR.sportsdataverse.org/reference/espn_metrics.html),
  corrected the `away_win_percentage` calculation and added
  `tie_percentage` to the returns.
- Change `id` variable to `athlete_id` in
  [`cfbd_metrics_ppa_players_season()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_metrics_ppa_players_season.html)

## **cfbfastR v1.1.0**

##### **Add loading from Data Repository functionality**

- Added
  [`load_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_pbp.html)
  and
  [`update_cfb_db()`](https://cfbfastR.sportsdataverse.org/reference/update_cfb_db.html)
  functions. Pretty much cherry-picking the `nflfastR` methodology of
  loading data from the
  [`cfbfastR-data`](https://github.com/sportsdataverse/cfbfastR-data)
  repository.

##### **Add support for parallel processing and progress updates**

- Added [`furrr`](https://furrr.futureverse.org/index.html),
  [`future`](https://future.futureverse.org/), and
  [`progressr`](https://progressr.futureverse.org/) dependencies to the
  package to allow for parallel processing of the play-by-play data with
  progress updates if desired.

## **cfbfastR v1.0.0**

##### **Function Naming Convention Change**

- All functions sourced from the College Football Data API will start
  with `cfbd_` as opposed to `cfb_` (as in cfbscrapR). One additional
  `cfbd_` function has been added that corresponds to the result when
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.html)
  has the parameter `epa_wpa=FALSE`. It has now been separated into its
  own function for clarity
  [`cfbd_plays()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_play.html).
  The parameter and functionality still exists in
  [`cfbd_pbp_data()`](https://cfbfastR.sportsdataverse.org/reference/cfbd_pbp_data.html)
  but we expect this function will still exist but made obsolete in
  favor of a function more closely matching `nflfastR`’s naming
  conventions.

- Similarly, data and metrics sourced from ESPN will begin with `espn_`
  as opposed to `cfb_`. In particular, the two functions are now
  [`espn_ratings_fpi()`](https://cfbfastR.sportsdataverse.org/reference/espn_ratings_fpi.html)
  and
  [`espn_metrics_wp()`](https://cfbfastR.sportsdataverse.org/reference/espn_metrics.html)

- Data generated from any of the `cfbfastR` methods will use `cfb_`

##### **College Football Data API Keys**

The [CollegeFootballData API](https://collegefootballdata.com/) now
requires an API key, here’s a quick run-down:

- To get an API key, follow the directions here: [College Football Data
  Key Registration.](https://collegefootballdata.com/key)

- Using the key: You can save the key for consistent usage by adding
  `CFBD_API_KEY=XXXX-YOUR-API-KEY-HERE-XXXXX` to your .Renviron file
  (easily accessed via
  [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html)).
  Run
  [**`usethis::edit_r_environ()`**](https://usethis.r-lib.org/reference/edit.html),
  a new script will pop open named `.Renviron`, **THEN** paste the
  following in the new script that pops up (with**out** quotations)

``` r

CFBD_API_KEY = XXXX-YOUR-API-KEY-HERE-XXXXX
```

Save the script and restart your RStudio session, by clicking `Session`
(in between `Plots` and `Build`) and click `Restart R` (n.b. there also
exists the shortcut `Ctrl + Shift + F10` to restart your session). If
set correctly, from then on you should be able to use any of the `cfbd_`
functions without any other changes.

- For less consistent usage: At the beginning of every session or within
  an R environment, save your API key as the environment variable
  `CFBD_API_KEY` (with quotations) using a command like the following.

`{r} Sys.setenv(CFBD_API_KEY = "XXXX-YOUR-API-KEY-HERE-XXXXX")`

- Added [API Key
  methods](https://cfbfastR.sportsdataverse.org/reference/register_cfbd.html).
  If you forget to set your environment variable, functions will give
  you a warning and ask for one.

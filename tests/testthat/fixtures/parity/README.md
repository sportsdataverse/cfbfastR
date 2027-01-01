# Parity oracles

`fixture_games.json` — the 60-game offline corpus most oracles here are drawn from: 5 games from each
of 2004, 2006, 2008, 2010, 2013, 2014, 2017, 2019, 2020, 2021, 2023 and 2025, spread across each
season including the postseason (`game_id`, `week`, `season_type`, `has_participants`). The list
straddles 2014 on purpose: before it ESPN ships no structured `participants[]`, so the early games
exercise the text-only parsing path. Committed 2026-08-19 with cfbfastR #129 (`28d61b99`).

`sdvpy_golden.parquet`, `direction_oracle.parquet`,
`participants_oracle.parquet`, `boxparity_pbp.parquet`, `boxparity_box.parquet`,
`game_rosters.parquet`, `game_boxscores.parquet`, `play_participants.parquet` — committed 2026-08-19
with cfbfastR #129 (`28d61b99`), generated offline from the ESPN summary payloads banked in
cfbfastR-cfb-raw (`cfb/json/raw/`, plus its `cfb/game_rosters/` and `cfb/play_participants/`) for the
`fixture_games.json` games, with zero API calls. **Provenance gap:** the sportsdataverse-py commit
they were captured from and the generator script were not recorded, so unlike the oracles below they
cannot be re-captured as-is; a re-capture needs a new `data-raw/` generator (and should record the
sdv-py commit here). Until then, do not hand-edit them. What each holds (`fixture_game_id` keys the
game; play `id` is the ESPN play id):

- `sdvpy_golden.parquet` — 9,549 plays of the 60 games as sdv-py's `CFBPlayProcess` emitted them
  (114 columns: penalty detection and enforcement, attribution and turnover flags, player names and
  `*_player_id`, air yards, pass / rush direction). Read by `test-parity_penalty_enforcement.R`,
  `test-parity_player_ids.R` and `test-pbp_regex_case.R`.
- `attribution_oracle.parquet` — 15,872 rows (64 columns, 89 game ids): every column sdv-py's
  `__add_attribution_cols` reads, and every column it writes suffixed `__out`, for the 60 games, 30 picked for
  their fumbles and 4 of 2004 whose penalties name the team by nickname. The recovering team is read from the
  text alone here; `fumbles_kicks_oracle.parquet` below covers the box score's part. `test-parity_attribution.R`.
  Captured 2026-12-26 from sportsdataverse-py `99b433a5` with polars 2.2.0 by
  `data-raw/parity_attribution_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the parquet.
- `direction_oracle.parquet` — the same rows: the inputs and `__out` outputs of the depth / direction
  block of `__add_player_cols`. `test-parity_air_yards.R`. Re-captured with sportsdataverse-py #1662's
  `rush_direction` (2026-12-14), its `rush_direction__out` values are unchanged: this corpus does not
  tell the old and new patterns apart. Its `pass_depth__out` and `pass_direction__out` were
  re-captured 2026-12-15 from sportsdataverse-py `ebb9d9fd88c` (which includes #1355's charted-pass
  phrase) by `data-raw/parity_pass_direction_oracle.py`, which rewrites only those two columns with
  sdv-py's patterns applied to the text (so those two are no longer pipeline outputs): 26
  `pass_direction__out` rows moved. 25 are 2004 "pass incomplete across the middle." rows that
  gained a direction; one is a sack that lost a "right" read from the "rush right" of its replay
  note's original play. No `pass_depth__out` row moved.
- `pass_direction_oracle.parquet` — 8,209 rows of the 2004, 2012 and 2025 `espn_cfb_pbp` release
  seasons whose text names short, deep, left, middle or right in any case. Per season it keeps every
  pass row sportsdataverse-py #1355 moves (2004: 2,943 directions gained; 2012: 628 directions and
  444 depths dropped from the vendor's word order: "deep pass complete", "deep out pass", "middle
  pass complete"; 2025: 1 direction), 1,500 unmoved pass rows (all of 2012's 590), 200 non-pass rows, and every pass row with
  no text (2004: 2, 2025: 1). Samples are the rows with the smallest md5 of their play id, so a
  polars upgrade keeps the same rows. 2025, the charted-pass era, is the season where depth reads
  (1,488 rows). `pass_depth__old` / `pass_direction__old` are recomputed from the text with the old
  loose patterns (`\s(short|deep)\s`, `\s(left|middle|right)\s`), so a re-capture after the release
  is rebuilt still finds the moved rows. `__out` applies sdv-py's patterns to the text with polars
  (Rust regex) under the `pass == True` gate: the test pins that R's ICU engine reads them the same
  way. The generator also asserts that each season's release columns, which sdv-py's real pipeline
  wrote, equal the patterns on every pass row and wherever the release set a value, and that no
  moved row has `air_yards`. The release sets a value on 43 rows of 2025 whose final `pass` is FALSE:
  pass-typed snaps ruled NO PLAY (accepted or offsetting fouls). sdv-py reads both columns in
  `__add_play_category_flags` and clears `pass` later, in `_erase_no_play_snap`; the generator pins
  that count per season (0, 0, 43) and that each such row says "NO PLAY", so a release built without
  the gate fails. The test feeds sdv-py's final `pass` to the R helper, so it checks the patterns
  under sdv-py's gate, not cfbfastR's own `pass` flag; `pass_flag_oracle.parquet` covers that. Captured 2026-12-15 from sdv-py `ebb9d9fd88c`
  with polars 2.2.0. `test-parity_air_yards.R`. Re-capture with
  `data-raw/parity_pass_direction_oracle.py` (set `SDV_PY_ROOT` to your sdv-py checkout
  and `CFB_PBP_DIR` to the folder of `play_by_play_<season>.parquet`); do not
  hand-edit the parquet.
- `pass_flag_oracle.parquet` — 834 rows of the 2025 `espn_cfb_pbp` release, with sdv-py's own flags:
  every Penalty-typed row whose text says "pass complete" (`family = "penalty_completion"`, 742
  rows; sdv-py passes the 21 whose penalty did not nullify the play) and every row not typed
  Penalty whose text says "no play" (`family = "no_play_text"`, 92 rows; sdv-py erases 74, and keeps
  the 18 whose marker sits in a reversed call's replay note or a try's tail). Release column names
  `type.text` / `text` / `scoringPlay` are stored as `play_type` / `play_text` / `scoring_play`.
  `test-parity_pass_flag.R` runs cfbfastR's own `penalty_detection()`, `.pbp_penalty_completion()`
  and `.pbp_erase_no_play_snap()` on them. Captured 2026-12-15 (the `play_by_play_2025.parquet` asset
  as published on the release that day; sdv-py `ebb9d9fd88c` is the code these flags follow) with
  polars 2.2.0 by
  `data-raw/parity_pass_flag_oracle.py` (env `CFB_PBP_DIR`), which asserts the four counts; do not
  hand-edit the parquet.
- `pass_rule_leftovers_oracle.parquet` — 1,312 real rows of the 2004-2026 `espn_cfb_pbp` release with sdv-py's
  flags and yards (`sdv_*`): kick, punt and fumble returns (`returns`, 1,011), "Passing Touchdown" rows whose text
  names an interception (`pass_td_pick`, 36), runs typed "Penalty" (`penalty_run`, 109), interceptions (`pick`, 115),
  grounded throws typed "Sack" (`grounding`, 40) and one kneel-down on a NO PLAY snap (`kneel`). The release predates
  the yardage fixes, so `data-raw/parity_pass_rule_leftovers_oracle.py` reads those yards with sdv-py's own helpers
  (branch `fix/cfb-pass-rule-leftovers`) and asserts the counts. Captured 2026-12-16.
- `fumble_pass_oracle.parquet` — 514 rows of the 2025 `espn_cfb_pbp` release, with sdv-py's own
  flags, yards and final play type (`sdv_play_type`) and ESPN's own summary-feed type
  (`orig_play_type`, the test's input): every row ESPN typed "Fumble" (`fumble_type`, 76), every fumble
  recovery, fumble-return touchdown or safety whose text is a run in the 2025+ "rush right for" wording
  (`fumble_run`, 402), every
  strip-sack sdv-py types "Fumble Recovery (Opponent) Touchdown" (`fumble_td_sack`, 9; their ESPN
  core-v2 type, cfbfastR's own input, is stored as `core_v2_play_type`, read from
  `espn_cfb_pbp_v2()` on 2026-12-15), every pass typed a fumble recovery whose text says it was
  intercepted (`fumble_pick`, 8) and every completion with a lateral after the catch, "lateral to" or "lat. to"
  (`lateral_catch`, 19). `test-parity_fumble_pass.R` runs cfbfastR's own `penalty_detection()`,
  `.pbp_clean_pbp_dat()`, `add_yardage()` and NO PLAY erase on them. The release still holds sdv-py's
  old completion / interception flags on the 8 picks and its old receiving yards on 9 rows with a
  lateral after the catch (7 in `lateral_catch`, 2 in `fumble_type`); sdv-py changes both at the
  next reprocess, and the test asserts the corrected values there. Release names `text` /
  `scoringPlay` / `start.down` / `start.distance` / `start.yardsToEndzone` / `statYardage` are stored
  as `play_text` / `scoring_play` / `down` / `distance` / `yards_to_goal` / `yards_gained`. Captured
  2026-12-15 (the `play_by_play_2025.parquet` asset as published on the release that day) with
  polars 2.2.0 by `data-raw/parity_fumble_pass_oracle.py` (env `CFB_PBP_DIR`), which asserts the
  five counts and the nine core-v2 ids; do not hand-edit the parquet.
- `enforced_team_oracle.parquet` — 664 rows: every penalty-flagged row of the 2004-2026 `espn_cfb_pbp` release
  that is declined or offsetting and also enforces a foul (sdv-py's `_penalty_enforced`), with the inputs cfbfastR's
  `penalty_detection()` and `.pbp_add_attribution_cols()` read (release names; `text` stored as `play_text`), the
  release's penalized team (`release_penalty_team_id`, the first team named) and sdv-py's enforced-foul team
  (`expected_penalized_team`: its `_penalty_team_text()` clause resolved by `_parse_penalty_team_side`, else the
  foul-label rule); 15 rows differ. `test-parity_enforced_team.R`. Captured 2026-12-26 from sportsdataverse-py
  `99b433a5` with polars 2.2.0 by `data-raw/parity_enforced_team_oracle.py` (env
  `CFB_PBP_DIR`), which asserts the per-season row and change counts; do not hand-edit the parquet.
- `player_identity_plays.parquet` (5,660 rows, 31 games of 2004-2024), `player_identity_roster.parquet` (3,977 rows)
  and `player_identity_box.parquet` (1,224 rows) — whole games through sportsdataverse-py's `CFBPlayProcess`, offline,
  from the summaries, rosters and participants banked in cfbfastR-cfb-raw (`f52206ed6f`): the names, teams, flags and
  text that went into its player-id match, ESPN's participant ids (`part_*`), and the ids and passer that came out
  (`want_*`). 24 games hold a teammate who had taken an id or a player under two names, 7 hold nameless throws. The
  box file holds each player's official counts. `player_identity_feed.parquet` (173 rows) is 401309839's summary under
  the column names of the core-v2 drives frame, for the offline `espn_cfb_pbp_v2()` test. `test-parity_player_identity.R`. Captured 2026-12-16 from
  sportsdataverse-py branch `fix/cfb-player-ids-and-passers` (`7422227ac21`) with polars 2.2.0 by
  `data-raw/parity_player_identity_oracle.py` (env `CFB_RAW_DIR`); do not hand-edit the parquets.
- `fumble_recoverers.csv` contains eleven ESPN plays from 2014–2023. The first eleven columns come from
  the cfbfastR v2 engine, followed by the candidate's game roster entry and ESPN's participant IDs.
  Use the first nine digits of `id_play` to find the corresponding `cfbfastR-cfb-raw/cfb` game, then
  join `play_participants/json` by play ID and `game_rosters/json` by athlete ID. Nine recoverers
  also carried the ball, forced the fumble or sacked the passer. The final two plays check that
  passing alone cannot establish who recovered the ball. See `test-parity_player_identity.R`.
- `rush_wording_oracle.parquet` — 2,000 rows, 28 games (two random ones with plays from each 2004-2013 season and from
  2014, 2019, 2025 and 2026): every play sportsdataverse-py flags a rush, and every other play whose text has the word
  "rush", with the text and the rusher and rushing yards it reads (`want_*`). `play_type` is sdv-py's.
  `test-parity_rush_wording.R`. Captured 2026-12-16 from sportsdataverse-py branch `fix/cfb-player-ids-and-passers`
  (`b860131c0a8`) by `data-raw/parity_rush_wording_oracle.py` (env `CFB_RAW_DIR`); do not hand-edit the parquet.
- `yds_penalty_oracle.parquet` — 503 rows: every penalty-flagged row of 2006, 2014 and 2025 games
  (per season the first four `espn_cfb_pbp` release games by id with a banked payload, plus the first two holding a row of
  each `family`: `over_cap`, `declined_enforced`, `offsetting`, `declined`, `text_negative`,
  `penalty_typed_pass`, `offense`, `defense`, `other`), as sportsdataverse-py's `CFBPlayProcess`
  wrote them from the ESPN summary payloads banked in cfbfastR-cfb-raw (`cfb/json/raw/`), offline:
  its signed `yds_penalty` (positive when `penalized_team` is the defense, negative when it is the
  offense), `penalty_yards_signed`, `penalized_team`, `pos_team`, `def_pos_team`, the release's
  value (`release_yds_penalty`, unsigned or as printed) and the inputs cfbfastR reads (release names;
  `text` is stored as `play_text`). `test-parity_yds_penalty.R` runs cfbfastR's own
  `penalty_detection()`, `.pbp_clean_pbp_dat()`, `add_yardage()` and `.pbp_add_attribution_cols()` on
  them. Captured 2026-12-26 from sportsdataverse-py `99b433a5` (the games
  listed in the script) with polars 2.2.0 by `data-raw/parity_yds_penalty_oracle.py` (env
  `CFB_PBP_DIR`, `CFB_RAW_JSON_DIR`), which asserts that sdv-py's magnitudes equal the release's, the
  sign rule, and the family counts; do not hand-edit the parquet.
- `rush_direction_oracle.parquet` — 5,053 rows: every rush-typed row of the 2012 and 2024
  `espn_cfb_pbp` release seasons whose text names left / middle / right in any case, with the
  pre-#1662 value (`rush_direction__old`) and sdv-py's clause-anchored one
  (`rush_direction__out`, captured 2026-12-14 from sportsdataverse-py `76420aa4935`, which includes
  #1662). The generator recomputes `rush_direction__old` from the text with the old loose pattern
  (`\s(left|middle|right)\s`) rather than reading the release column, which it equals on all 284,335
  rush rows of the 2004/2012/2024/2025/2026 releases; so a re-capture after the release is rebuilt
  still finds the five rows #1662 changed, and the test's game-id pin holds. The oracle pins the gap-phrase pattern and its word boundaries; no
  release rush row's answer depends on the clause cut, which only the hand-written cases pin.
  `test-parity_air_yards.R`. Re-capture with the same script (env `SDV_PY_ROOT`,
  `CFB_PBP_DIR`); do not hand-edit the parquet.
- `participants_oracle.parquet` — the same rows: the eleven `*_player_name` columns immediately before
  (`__before`) and after (`__after`) sdv-py's `__join_participants`. `test-parity_join_participants.R`.
- `play_participants.parquet` — 5,384 rows (34 games): ESPN `participants[]` names per play, the
  stage's other input. `test-parity_join_participants.R`.
- `game_rosters.parquet` (8,829 rows, 56 games) and `game_boxscores.parquet` (2,018 rows, 57 games) —
  the roster and box-score athlete records (`athlete_id`, display name, `team_id`) sdv-py's
  `__attach_player_ids` resolves against. `test-parity_player_ids.R`.
- `boxparity_pbp.parquet` (9,549 plays) and `boxparity_box.parquet` (120 team-games) — sdv-py's
  per-play flags and yardage, and ESPN's official team box, for the pbp-to-box-score gate ported
  from sdv-py `tools/validation/checks/boxscore_parity`. `test-pbp_boxscore_parity.R`, which takes the play text,
  `penalty_declined`, `penalty_offset` and `penalty_team_id` from `sdvpy_golden.parquet` (same plays, same order).

`airyards_oracle.parquet` — captured 2026-09-01 from sportsdataverse-py `9efee9f1`
(`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`, `join_participants = False`). One row per play; every column
`__add_air_yards_cols` reads is an input, every column it writes is suffixed `__out`;
`fixture_game_id` groups rows per game (the R helper learns each game's text abbreviations from
its own end spots, so it must be replayed per game).

Games: the 56 offline fixture games in `fixture_games.json` (2004-2025) plus five 2025/2026 games
whose vendor text abbreviation differs from ESPN's (`TA&M-SC` 401752772, `UNLV-HAW` 401760418,
`CCU-GAST` 401761645, `LIB-DEL` 401757293, `NDSU-JVST` 401864577) — the case sdv-py #418 fixed.

Re-capture: `python data-raw/parity_airyards_oracle.py` (set `SDV_PY_ROOT` to your sdv-py checkout
and `CFB_RAW_JSON` to the folder of raw game JSON); do not hand-edit the parquet.

`amp0_oracle.csv` — captured 2026-09-30 from sportsdataverse-py `71a8f0863` (#636, #638, #639), same offline
pipeline as above, for eight games (401752671, 400559176, 400548315, 400787459, 400869264,
400763571, 400548134, 400547673). One row per ESPN play whose raw `start.distance` is 0 with a
"& 0 at" down-and-distance text (no "Goal") that sdv-py's processing gives a non-zero distance:
`game_id`, `id_play`, `start_down_distance_text`, `sdvpy_distance`. Re-capture: `python data-raw/parity_amp0_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not
hand-edit the csv. (It writes only the csv.)

`play_order_oracle.csv.gz` — captured 2026-09-30 from sportsdataverse-py `71a8f0863` by replaying
the final `_sort_plays_ot_aware()` call (id sort, `_reorder_late_inserts`, `_reunite_drive_rows`,
`_place_tries_filed_after_the_kickoff`, overtime order) on each game's raw ESPN plays, offline, for
45 games picked so that each repair and guard decides at least one game (late inserts, drive
reunite, the 323080276 try carry, the five tries-after-kickoff games, overtime by sequence and by id
with a backstep tie, duplicate/variable-length ids, one untouched 2004 game). One row per raw play:
the inputs `.espn_play_order()` reads (`row` = feed position, 0-based) and `sdvpy_rank`, the row's
0-based position in sdv-py's order. `type` is the raw feed value; the rank comes from sdv-py's final
sort (`__add_downs_data`), which sees a typeless play as "Unknown". The `(id, clock)` tiebreak of
the id sort changes no game in the 20,719-game raw corpus, so no fixture game exercises it. sdv-py
also retypes a few untyped try rows before that final sort (401525903's "two-point conversion
rushing attempt failed" becomes Two-Point Conversion Missed, the only such row 2004-26); the game is
left out here: its order depends on that relabel, which `.espn_retype_plays()` ports
(`retype_oracle.csv.gz`). Re-captured 2026-10-19 from sportsdataverse-py `5a36d43fb5`
(`devel-cfb`, after #908) on cfbfastR-cfb-raw `19865a79e3`, adding the 17 games where
`_place_out_of_scheme_plays` fires: a play filed under a 10-digit `<game_id>0` id among 18-digit
ids, every such game in the 23,024-game 2004-26 raw corpus (`test-pbp_play_order_out_of_scheme.R`).
The first 45 games' rows are byte-identical to the 2026-09-30 capture. Re-captured 2026-12-25 from
sportsdataverse-py `4311f0c2ab`, adding the `wallclock` column and eight 2025+ overtime games
(sportsdataverse-py #1655, `.merge_ot_sequence()`); of the earlier games only 401762495's two
overtime timeouts changed place. Re-captured later that day from `45b3be718`, adding what sdv-py's later
repairs read (`scoring`, the drive's start and end period, `text`, `down`, the header's final score)
and eight games: four with crossed scoring drives (`_restore_crossed_scoring_drives`), 401858206
(`_restore_late_quarter_rows`), and 401757303, 401761635 and 401762508, which file old plays after
"End of 4th quarter" (`_flag_stale_post_final`). `sdvpy_rank` is empty for the four rows that sort
drops as repeats, and `text` is kept only in the games that have one. Of the earlier games only
401757286 changed: it ends on two second-quarter passes filed after its overtime. The replay passes no scoring
summary, so `_restore_detached_ot_scores` (one game, 401404065) does not run here and is not ported.
On 98,741 plays of 503 games (every raw summary among sportsdataverse-py's own test games, 2004-26)
the R order equals sdv-py's. Re-capture:
`python data-raw/parity_play_order_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not
hand-edit the file.

`retype_oracle.csv.gz` — captured 2026-10-01 from sportsdataverse-py `88acd48d2` (#642, #643): every
play of 22 games as it leaves `__helper_cfb_pbp_features()` (same offline pipeline, in that stage's
order), with the inputs `.espn_retype_plays()` reads, the type before the relabel block at its end
(`orig_play_type`), after it (`sdvpy_type`, `sdvpy_start_ytg`) and after the later pre-2014 label
normalization in `__add_new_play_types()` (`sdvpy_type_normalized`, recorded for the rows carrying
the three labels it acts on); `start_ytg` is the feed's start spot. For the start state it also
records the feed's start down, distance, yard line and team, the end state the stage holds (what
sdv-py's previous-play lookup reads), sdv-py's resulting start down and distance
(`sdvpy_start_down`, `sdvpy_start_distance`: a 2007-13 touchdown filed as its own kick takes the
snap's down, sportsdataverse-py #643), and the home team (`.espn_fill_spots()`: the 2004 feed's 0
start spots). Games: 2004 kicks typed only by `scoringType` (243250238, 243582132) and an untyped
defensive try (243392572); 2007-13 touchdown + kick rows (292832449, 303102638 from goal to go past
the 10, 312462638, 332782638, 302602440) and two a single team started and ended (273000264,
322660194); defensive try returns (312530264, 272650152); kick-typed misfiles (303100030,
303170158); the untyped two-point try 401525903 and the overtime copies that stay "Unknown"
(401426542); a failed bare "2pt Conversion" (292542649) and an onside "Kickoff Return (Defense)"
(242480152); two games with nothing to relabel; and blocked field goals sdv-py mistyped until #642
(400547866, 400547865), now ESPN's type on both sides. Five conditions change no row in the
20,719-game raw corpus and so decide no fixture row: the untyped try's period <= 4 and same-clock
checks, the return touchdown's no-play check, and the normalization's untyped "field goal / extra
point is good" rules (`scoringType` already types those rows). Re-capture: `python
data-raw/parity_retype_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the file.

`copies_oracle.csv.gz` — re-captured 2026-10-01 from sportsdataverse-py `1f7ad730b` (#651, first
captured 2026-09-30 at `71a8f0863`): the frame sdv-py
hands `_drop_espn_play_copies()` (after its first play sort, in that order; `row` is the position)
for 20 games, with the inputs `.espn_play_copies()` reads, whether sdv-py drops the row there or in
the adjacent-copy rule after it (`sdvpy_drop`), the type a stub echo leaves on the play it repeats
(`sdvpy_type`), and the fields `.espn_play_order()` reads (`sequence`, `start_text`, `end_text`,
`home_score`, `away_score`) so the Core-v2 wrapper can be replayed in sdv-py's order. Games: stub
echoes, stale drive batches and copies across a marker (401752854 carries all three, and the only
stub echo in the corpus whose type differs from its play's), 272512348, 282640084, 283330145,
312810077, 313232005, 401287947, 401525890; adjacent copies and same-id live repeats (401411109,
302750249, 401645383, 401754601); guard cases found by running each mutant over 487 captured games
(a batch with one exact twin 400548311, a spotless pair 242620052, the same play across a marker at
another clock 292552084); textless echoes, before the play at the previous play's clock (401403886)
and ahead of their plays in another order (292760096), and textless FCS rushes that are real plays
(401540473); two games with nothing to drop. sdv-py drops untyped admin rows before this frame
(`_UNTYPED_ADMIN_RE`), so they are not in it; `.espn_drop_play_copies()` drops them first (see
`admin_oracle.csv.gz`). The textless rule's marker guard, its `ytg != 0` guard, and `type` / `drive`
in its key are not decided by any of these games either. No game in those 487 or in the 20,719-game
raw corpus decides four conditions: the stub rule's marker check, the twin key reading a
stub-corrected type, the no-spot exclusion from the twin and echo rules, and the adjacent rule's
same-id arm (a same-id pair always matches on text and start state too). Re-capture: `python
data-raw/parity_copies_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the file.

`scored_oracle.csv.gz` — captured 2026-10-01 from sportsdataverse-py `1f7ad730b` (#651): every row
`_type_espn_scored_rows()` decides (ESPN scored it and its type after sdv-py's relabels is not
already a score) in the 716 games of `data-raw/parity_scored_games.txt` -- every game of the 2004-26
finals with such a row -- and five hand-picked ones: the type, the text (`text_null` where sdv-py's is
null rather than empty), the start team's margin change sdv-py derives (`delta`), whether ESPN's
`scoringType` is a touchdown (`espn_td`), and the type it returns (`sdvpy_type`). Re-capture: `python
data-raw/parity_scored_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the file.

`scored_grid_oracle.csv.gz` — generated 2026-10-01 by sportsdataverse-py `1f7ad730b` (#651)'s own
`_type_espn_scored_rows()`, a pure function, on 18,496 synthetic rows: 17 types x 17 texts (null
included) x 16 margin changes x ESPN's touchdown flag x the scoring flag. The real-corpus oracle above
leaves branches no 2004-26 game decides (the frozen-board offence, punt-team and missed-field-goal
returns, the margin window's edges, the negation); the expected types still come from sdv-py, not a
re-implementation. Re-capture: `python data-raw/parity_scored_grid_oracle.py`; do not hand-edit.

`score_delta_oracle.csv.gz` — captured 2026-10-01 from sportsdataverse-py `1f7ad730b` (#651): every
row sdv-py keeps after its copy rules in 18 games, with the feed's type, team ids and scores, the type
after its relabels (for the period markers), the header's final score, and the start team's margin
change sdv-py derives (`end.pos_score_diff - start.pos_score_diff`; empty on the markers it drops) --
which `.espn_score_delta()` reproduces. Games: boards kept reversed all game (262590245, 400876038,
400876049, 401135269), score glitches (401762835, 401752684, 401301042, 401628428), a touchdown snap
filed for the other team (243110264, 322590228), scored rows (400756970, 300020151, 283130309,
282640084, 272512655), kickoffs and fumble returns (400548343, 401234617, 272650194). Re-capture:
`python data-raw/parity_score_delta_oracle.py`; do not hand-edit the file.

`admin_oracle.csv.gz` — captured 2026-10-01 from sportsdataverse-py `1f7ad730b` (#651): every feed
play of six games with sdv-py's untyped-admin filter applied (`type.text` null and the text matching
`_UNTYPED_ADMIN_RE`): 2004's untyped markers (243042579) and "Begin Drive" (242462628), an OT drive
header (262522509), empty rows (272870068), a lone kick (401752914), lone two-point tries in OT
(401426542). Re-capture: `python data-raw/parity_admin_oracle.py`; do not hand-edit the file.

`odds_oracle.csv` + `odds_pickcenter.json` — captured 2026-10-12 LIVE from sportsdataverse-py `f552e15dc`
(`CFBPlayProcess.run_processing_pipeline()`; the pre-game line comes from `__helper_cfb_pickcenter`). Eight
games: 401112080, 401121960 (2019) and 401416632, 401416633 (2022) resolve from the summary `pickcenter`;
401762862, 401762864, 401752912, 401752776 (2025) from ESPN's core odds API, `pickcenter` being empty for 2024+.
`spread` is the home line cfbfastR emits (negative = home favoured); every spread and total equals one CFBD
provider's line for the same game. `odds_pickcenter.json` holds the raw `pickcenter` arrays, so that path is
tested offline. Re-capture: `python data-raw/parity_odds_oracle.py` (env `SDV_PY_ROOT`; needs network); do not
hand-edit the files.

`epa_wp_oracle.csv.gz` — captured 2026-12-03 from sportsdataverse-py `v0.1.4-1303-g3dcf687b6e`
(`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`, `join_participants = False`). One row per play of six games with
a real pre-game line (333302459, 400547719, 401110831, 401282116, 401520401, 401752665; 2013-2025, three where the home team kicked
off first), keyed by `game_id` + `id_play` (character). Inputs: the start state sdv-py scored the
WP and EP boosters on, under cfbfastR's names (`pos_team_receives_2H_kickoff` is the TRUE published
flag; `ep_down` / `ep_end_down` are the downs EP was scored on, from sdv-py's one-hots), and the end
state. Outputs: sdv-py's published `EP_start`, `EP_end`, `EPA`, `wp_before_naive` (cfbfastR's
`wp_before`) and `wp_before` (spread model, cfbfastR's `vegas_wp`), and `wp_naive_raw` /
`wp_spread_raw`, the boosters' output on that start state through sdv-py's own scoring path
(the booster on the published flag) without the overtime stage (`cfb_wp_overtime.adjust_wp`);
`ep_start_raw` / `ep_end_raw`, sdv-py's EP model on the start / end
state (the published `EP_start` / `EP_end` are that value after the pipeline's possession-flip and
scoring rules). `pos_team_won` is for calibration metrics. Re-capture: `python
data-raw/parity_epa_wp_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the file. `test-parity_epa_wp.R` pins the SHA-256 of the three boosters the oracle was scored with (`oracle_booster_sha256`: `ep_model.ubj`, `wp_naive.ubj`, `wp_spread.ubj`). The generator does not update them: after a re-capture against new boosters, set them by hand to each asset's `digest` on the `cfb_model_artifacts` release, without its `sha256:` prefix (the test compares the bare hex) (`gh api repos/sportsdataverse/sportsdataverse-data/releases/tags/cfb_model_artifacts`). The `wp_*_raw` columns are the generator's own booster calls on sdv-py's states, not values read from sdv-py's pipeline, so the WP check confirms R scores those states the same way. Decision-surface WP is compared against `sdvpy_fourth_down_2023_slice.csv` in `test-parity_fourth_down.R`.

`wp_overtime_oracle.csv.gz` — re-captured 2026-12-15 from sportsdataverse-py `7ec42e9e685`
(branch `fix/cfb-ot-first-team`: the 2026-12-15 overtime WP refit card, the first-team rule that
reads a period's first play whatever its down, and Timeout rows on the next snap's board in
regulation too; the 2026-12-01 boosters, scored on the published 2H-kickoff flag;
`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`, `join_participants = False`). Every 2023-2025 game that reached
overtime (`period >= 5` in the published play-by-play: 117 games, 3,168 rows): per game every
overtime row (1,039), every regulation Timeout row (1,084) and the next row that is not a Timeout.
Keyed by `game_id` + `id_play` (character), in sdv-py's final order (`play_order`, the position in
the game's full frame). Inputs: the WP start state (as `epa_wp_oracle.csv.gz`, plus `play_type` =
`type.text` and `half`), sdv-py's per-row `ot_second` (`_ot_second`), `ot_first_scored`
(`_ot_first_scored`: has the period's first team scored on an earlier row) and `ot_forced`
(`_ot_forced`), and the CP inputs (`pass`, `rush`, `completion`, `passing_down`, `air_yards`,
`pass_direction`, `qb_hurry`). Outputs: `wp_naive_raw` / `wp_spread_raw` (the boosters on the start
state, as in `epa_wp_oracle.csv.gz`), `wp_naive_adj` / `wp_spread_adj` (those through
`cfb_wp_overtime.adjust_wp` with `second`, `forced` and `first_scored`, exactly as sdv-py's
`_wp_predict`), sdv-py's published `cp`, `cp_model` and `cp_game_state`, and its published
`wp_before_naive` / `wp_before` (its Timeout, shootout and end-state stages on top; the Timeout
test reads them as the boards a Timeout row takes). `test-parity_wp_overtime.R`. Re-capture:
`python data-raw/parity_wp_overtime_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`, `CFB_PBP_ROOT`);
do not hand-edit the file.

`sdvpy_fourth_down_2023_slice.csv` — re-captured 2026-12-30 from sportsdataverse-py `78ab0238`
(#2297: the punt table fit on where the next drive started, `punt_distribution.parquet` sha256
`beb26279e283fa75a7dcc4da7a8856f12b5dff48804b1f75ff7f2099d28148af`). `sdvpy_punt_wp`, `sdvpy_go_boost`
and two of the 302 recommendations moved; every other column moved by less than 1e-8. Before that,
re-captured 2026-12-12 from sportsdataverse-py
`2772fbcb828`, which ships the 2026-12-12 FG refit. That commit is on the branch of
sportsdataverse-py #1646, one commit behind its head `e5580355f41` (which adds only
`tests/cfb/test_cfb_fourth_down.py`); the PR was squash-merged as `c0db1914e23`, with the same
bundled models. Only `sdvpy_fg_make_prob`, `sdvpy_fg_wp` and `sdvpy_go_boost` moved. It was first
captured 2026-12-03 from `v0.1.4-1305-g5842a446ecd` (main, with sportsdataverse-py #1468's float64
field-goal make probability). Both captures ran `cfb_fourth_down.get_4th_down_probs()` with its
bundled models (`fd_model.ubj` sha256
`12b55633a46d956bd3aa5495c4015e81db06b767e8741d5a2358e40823035e88`; `fg_model.ubj` sha256
`77518927703aafba116390e08ca79a5b436bfdf775730461082118fbff6ca463` since 2026-12-12, both
md5-pinned in `test-parity_fourth_down.R`) on sdv-py's cfb4th oracle slice,
`tests/cfb/fixtures/cfb4th_2023_slice.csv`: 302 real 2023 fourth downs drawn from `cfbfastR::load_cfb_pbp(2023)` (see that directory's README). One row per play,
keyed by `id` (character). Inputs under cfbfastR's play-by-play names: `home` / `away` / `pos_team`
are labels built from `game_id` and `start.is_home` (all the models read of the teams), `spread` is
the CFBD home line (`-homeTeamSpread`), `pos_team_receives_2H_kickoff` is sdv-py's published flag
(first half only), and `sdvpy_pos_team_spread` checks the spread conversion. Outputs: sdv-py's
`go_wp`, `first_down_prob`, `wp_succeed`, `wp_fail`, `fg_make_prob`, `make_fg_wp`, `miss_fg_wp`,
`fg_wp`, `punt_wp`, `go_boost` and `fourth_down_recommendation`, as `sdvpy_*`.
`test-parity_fourth_down.R` pins the fourth-down and field-goal models and the punt table by md5. Re-capture:
`python data-raw/parity_fourth_down_oracle.py` (env `SDV_PY_ROOT`); do not hand-edit the file.
After a fourth-down, FG or punt refit, re-capture and set `oracle_fd_md5` / `oracle_fg_md5` /
`oracle_punt_md5` to the new files' md5.
An FG refit also moves the calculator fixture's `fg_make_prob`: regenerate
`fixtures/calculators/` (see its README) and update `fixture_model_md5` in
`test-calculator_parity.R`.
The tests read the cached release models, which are re-downloaded only once the cache is
older than `cfbfastR.cache_duration` (default 24 hours, counted from the download). The md5
pins read the cache whatever its age, so after a `cfb_model_artifacts` republish run
`cfb_clear_model_cache()` first: otherwise a stale cache fails the md5 pins by name.

`timeouts_oracle.csv.gz` — captured 2026-12-27 from sportsdataverse-py `a47ea574af` (`origin/main`,
`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`, `join_participants = False`). One row per play of 31 games, in
sdv-py's final order: the inputs `.espn_timeouts()` reads (`season`, `period`, `type`, `text`, `clock`, `wallclock`, the
header's `*_abbr` / `*_location` / `*_name` per team, and the play's `drive_id` /
`drive_start_yard_line` / `drive_start_period`, which decide the overtime window), `start_is_home`,
and sdv-py's `homeTimeoutCalled` / `awayTimeoutCalled` and start / end timeouts remaining per team
(`sdvpy_*`). Games, each picked so a rule decides at least one Timeout row: a name part (401752665),
the clock before the team (252440248), the 2004 mascot form with its "remaining" clock tail
(243250239), ties that charge both (242620002, 283332199, 322730166), initialisms (293110009
"SOUTHERN CAL", 283270254 "BRIGHAM YOUNG"), a full name match over an initialism (401012682
"OREGON ST"), the shortened-name resolver (252532649, 282430061, 252460251), media stoppages charged
to nobody (401677188), an adjacent repeat (401761657) and ten overtime games: 302540119; 401112081
and 323152633, whose feeds number every overtime 5, so the window comes from pairing the overtime
drives (sportsdataverse-py #505); 401236005, four overtimes with an OT4 drive row filed ahead of the
OT3 drive; 401754372, whose first overtime interleaves two drives, so a drive must count once
(sportsdataverse-py #1053); and five 2025+ games whose timeouts carry a wrong sequence number or
drive (401760426, 401757286, 401858496, 401862694, 401866418; sportsdataverse-py #1655), the last
with four overtimes, whose third and fourth share one timeout under the 2025 rule; and 401628455,
401856682 and 401858426, whose automatic two-minute timeouts (from 2024) charge nobody, and 401856742,
401856759, 401862776 and 401866408, where the feed leaves that row out or names a team twice. The 2026-11-01
capture (`4b78a45a3d`) pinned a wrong count on 401754372. Re-capture: `python
data-raw/parity_timeouts_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`, and `SDV_PY_SHA` when the
checkout is an export); do not hand-edit the file.

`kick_fumbler_text_oracle.csv.gz` — captured 2026-12-25 from sportsdataverse-py `4311f0c2ab`
(`_fumbler_name()`, `_is_fair_catch()`, `_fair_catch_spot()` and the flagged-touchback end spot) on
play texts of the released `espn_cfb_pbp` files of 2005, 2009, 2013, 2016, 2019, 2022 and 2025. Per
season: 200 fumble texts, every kickoff fair-caught beyond the 25 and up to 60 touchbacks or fair
catches with a penalty, drawn by the text's SHA-1. `fumbler` has no fragment to fall back on,
`fumbler_frag` the fragment "Zz Frag"; `end` is the yards to the end zone from a touchback at the 25.
The R functions also matched sdv-py on every fumble text (14,132) and every text with "kick" (63,382)
of those seven files. Re-capture: `python data-raw/parity_kick_fumbler_text_oracle.py` (env
`SDV_PY_ROOT`, `CFB_PBP_DIR`); do not hand-edit the file.

`compound_names_text_oracle.csv` — captured 2026-12-30 from sportsdataverse-py `65fad8b864`
(`_fumbler_name()` and `_recovery_name()`) on the released `espn_cfb_pbp` files of 2004-2026: all 31
distinct fumble texts with a surname particle before a capital ("de", "de la", "del", "van", "von")
or a pass told again after the recovery (`repeated`). `fumbler` and `fumbler_frag` are as in
`kick_fumbler_text_oracle.csv.gz`; `recoverer` is filled on the two repeated texts only, because
cfbfastR's recoverer otherwise keeps the school's code and sdv-py's does not. On all 25,613 distinct
fumble texts of 2014-2026, `.pbp_fumbler_name()` matched sdv-py on 25,603 before the particle rule and
on every one after it. Re-capture: `python data-raw/parity_compound_names_oracle.py` (env `SDV_PY_ROOT`,
`CFB_PBP_DIR`); do not hand-edit the file.

`game_story_cfb_pbp.parquet`, `game_story_tie_pbp.parquet`, `game_story_edited_pbp.parquet` and
`game_story_{summary,edges,moment,periods,runs,performers}_oracle.parquet` — captured 2026-11-29 from
sportsdataverse-py `bc1cd7a7ca4` (`cfb_game_story()`, `sportsdataverse/cfb/cfb_game_story.py` over the core in
`sportsdataverse/_common/game_story.py`). The inputs are sdv-py's own fixtures in `tests/fixtures/game_story/`,
real released plays projected to the columns the football adapter reads: `game_story_cfb_pbp.parquet` is
`espn_cfb_pbp_games.parquet` (2024: 401628319, a 63-0 blowout; 401628333, 34-27 in overtime; 401628337,
whose plays end 20-21 while the release's final says 14-21, so `periods_agree` is false), and
`game_story_tie_pbp.parquet` is 401772921 (GB 40, DAL 40, 2025) cut from `espn_nfl_pbp_games.parquet`: the
football adapter is shared with the NFL and college games cannot end tied. Clean released plays never reach
the null, NaN and score-correction branches, so `game_story_edited_pbp.parquet` holds 401628333 edited one way
per `case`: `no_wpa` (the deciding-score moment), `correction` (a score taken back), `both_score` (both
sides score on one play), `null_order` (plays without `game_play_number`), `nan_epa`, `no_success` (the
success rate cannot be priced), `null_offense` (plays without `pos_team_id`) and `stale_row` (no `wpa`, and
stale rows that hold the loser's score back until the winner's go-ahead score); the generator's docstring
gives each edit. Each oracle holds one frame for every case (`case`: `cfb`, `tie` and the eight edits).
`test-parity_game_story.R`. Re-capture: `export SDV_PY_ROOT=<sdv-py checkout>; uv run --project "$SDV_PY_ROOT" python
data-raw/parity_game_story_oracle.py`, then replace the sdv-py revision above with the one it prints; do not hand-edit the parquet. The R port also matched sdv-py on every
column of all 946 games of the 2024 `espn_cfb_pbp` release when it was written (not a committed test: it reads
the whole season file).

`qbr_pbp.csv.gz` + `qbr_oracle.csv` — captured 2026-12-01 from sportsdataverse-py `v0.1.4-1289-g064a3c5d75`
(`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`) for games 401110831, 401282116, 401752667, 401752740, 401520256; `join_participants = True`
for 401520256, 401752740, `False` for the rest.
`qbr_pbp.csv.gz` is every play sdv-py published, under cfbfastR's names (`play_type`, `play_text`,
`adj_TimeSecsRem`, `pos_team` as the ESPN team id, flags as 0/1), with sdv-py's own `sp`,
`kneel_down` and `scrimmage_play`. `qbr_oracle.csv` is sdv-py's QBR components per quarterback per
game (`qbr_epa`, `sack_epa`, `pass_epa`, `rush_epa`, `pen_epa`; empty = no qualifying play) from
the `"pass"` table of its box score, which averages over its scrimmage plays. Games: 401110831 and
401282116 each end a half on an anonymous "TEAM run for a loss of 2 yards" that sdv-py reads as a
kneel-down, by a passer row (`TEAM`, who also threw) that pass-or-rush would average it into;
401752667 has a named "J. Arnold takes a knee" (sdv-py leaves its rusher name empty, so it moves no
QBR row there, but it decides the text arm of the kneel detection). With participants joined, 401752740
has two quarterbacks' victory-formation kneels ("B. Pribula takes a knee", "J. Arnold takes a knee")
and 401520256 has one ("D. Irons takes a knee") plus an overtime "Two Point Pass" row. sdv-py marks
that row `scrimmage_play` true: its exclusion list spells the types "Two-Point Pass" / "Two-Point
Rush", which ESPN never files a play as, so the exclusion never fires. cfbfastR excludes the row on
purpose; it carries no passer name, so no QBR component moves, and `test-parity_qbr.R` checks the
derived flag play for play everywhere else. `test-parity_qbr.R`.
Re-capture: `python data-raw/parity_qbr_oracle.py`
(env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the files.

`sdvpy_two_pt_oracle.csv` and `two_pt_model_457.ubj` — captured 2026-12-12 from sportsdataverse-py
`v0.2.0-3-g659e9b0513b` (main, with the two-point refit of sportsdataverse-py #457, merged as #1637),
offline from the banked ESPN summaries of games 401762856 (home favored by 7.5) and 401858316 (home
underdog by 7) in cfbfastR-cfb-raw (`cfb/json/raw/`). The CSV holds 19 rows, every offensive touchdown
and every row sdv-py scores a two-point try on (`sdvpy_prob_2pt` is empty where it does not): the inputs
under cfbfastR's names (`spread` is
CFBD's sign, the negation of ESPN's `homeTeamSpread`; `home` / `pos_team` encode sdv-py's `is_home`) and
sdv-py's `prob_2pt` / `two_pt_wp` as `sdvpy_*`. The `.ubj` is sdv-py's bundled `cfb/models/two_pt_model.ubj`
(sha256 `503c8f177d902e7a…`), vendored so `test-parity_two_pt.R` runs offline; that test pins its md5.
Re-capture: `python data-raw/parity_two_pt_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not
hand-edit either file.

`usage_players_{2025,2026}_slice.parquet`, `usage_position_groups_{2025,2026}_slice.parquet` and
`injuries_2026_head.parquet` — copied 2026-12-14 unchanged from sportsdataverse-py `76420aa4935`
(`tests/cfb/fixtures/` and `tests/fixtures/model_release_loaders/injuries_2026.parquet`); they drive
`test-load_cfb_usage.R`. The usage slices are Alabama's three most-targeted players and its three
position groups with the most targets, cut from the `espn_cfb_usage_players` and
`espn_cfb_usage_position_groups` release assets: the 2025 files come from the 2026-12-04 rebuild, which
carries `rush_epa`, `target_epa`, `epa_per_rush` and `epa_per_target`; the 2026 files from the asset
published 2026-12-01, before that split, which has none of the four. The injuries file is the first 3
rows of the published `espn_cfb_injuries` 2026 asset. Re-capture from sdv-py; do not hand-edit them.

`cfb_schedules_{2001,2025}_slice.parquet`, `cfb_player_war_{2013,2026}_slice.parquet`,
`adv_player_usage_{2012,2022,2026}_slice.parquet`, `adv_team_usage_{2004,2026}_slice.parquet`,
`cfb_matchup_line_{2004,2025}_slice.parquet` and `cfb_team_portal_{2015,2026}_slice.parquet` — two to four
rows each, cut 2026-12-31 from the release assets of the same names on sportsdataverse-data (tags `cfb_schedules`,
`cfb_player_war`, `espn_cfb_adv_player_usage`, `espn_cfb_adv_team_usage`, `cfb_matchup_line`, `cfb_team_portal`);
they drive `test-load_cfb_releases.R`. Every column keeps its published type: the 2012 player usage file stores `adot`
and `position_group` with no type, the 2022 file `adot` only. Re-capture: `Rscript data-raw/release_loader_slices.R`,
which says how each season's rows are picked; do not hand-edit them.

`fumbles_kicks_feed.parquet`, `fumbles_kicks_box_teams.csv.gz` and `fumbles_kicks_oracle.parquet` — captured
2026-12-26 offline from the banked ESPN summaries of 15 games of 2014 to 2026 in cfbfastR-cfb-raw
(`cfb/json/raw/`; `data-raw/parity_fumbles_kicks_oracle.py` lists them and says why each); they drive
`test-parity_fumbles_kicks.R`. The feed (2,832 rows) is the frame `espn_cfb_pbp_v2(epa_wpa = TRUE)` hands to
`.run_epa_wpa()`; the box teams are the players each box score lists for one team only. The oracle (2,768 plays) is
sportsdataverse-py `99b433a5` with polars 2.2.0: play type, flags, yards, who fumbled and recovered, timeouts and EPA.
Before the port cfbfastR differed on 15 types, 31 recovering teams and 24 punts of these plays. Re-capture: `python
data-raw/parity_fumbles_kicks_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`), then `Rscript
data-raw/parity_fumbles_kicks_feed.R` (env `CFB_RAW_JSON`); do not hand-edit the files.

`recovery_sides_oracle.parquet` — captured 2026-12-27 offline from the banked ESPN summaries of 478 games of 2004 to
2026 in cfbfastR-cfb-raw (`cfb/json/raw/`); it drives `test-parity_recovery_sides.R`. One row per distinct text and pair of
teams (1,504), from the plays that say "recovered by" or name a kick-catch interference and hold no overturned call: the
text, the two teams' names and what sportsdataverse-py `99b433a5` (polars 2.2.0) `_parse_recovery_sides()` reads from them. Re-capture:
`python data-raw/parity_recovery_sides_oracle.py` (env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the file.

`timeout_next_play_feed.parquet` (re-captured 2026-12-26 to add the feed's end team, its other columns unchanged) and `timeout_next_play_oracle.parquet` — captured 2026-12-16 offline from the
banked ESPN summaries of games 401860914, 401864518 and 401856679 in cfbfastR-cfb-raw (`cfb/json/raw/`); they drive
`test-parity_timeout_next_play.R`. The feed is the 523-row frame `espn_cfb_pbp_v2(epa_wpa = TRUE)` hands to
`.run_epa_wpa()` (no roster, participants or betting line). The oracle is sportsdataverse-py `dd5ab7409de` (main):
its play type, `change_of_pos_team`, `is_turnover`, `EPA` and end spot for the same plays (511 rows; sdv-py drops the
period markers). The games hold a timeout by either team after a fumble the offense recovered, a kickoff touchback, an
interception, a punt and a fourth-down stop. Re-capture: `python data-raw/parity_timeout_next_play_oracle.py` (env
`SDV_PY_ROOT`, `CFB_RAW_JSON`) and `Rscript data-raw/parity_timeout_next_play_feed.R` (env `CFB_RAW_JSON`); do not
hand-edit either file.

`timeout_final_wp.csv` contains the last snap through the closing marker for the nine games with a
trailing timeout in the Dec 18 sample. The game and play IDs are in the file. Inputs come from the
full ESPN engine replay of the stored summaries in `cfbfastR-cfb-raw/cfb/json/raw`, immediately before
`.pbp_wpa_calcs_naive()`. The `oracle_after` column is `wp_after` from sportsdataverse-py 28996e51a48,
matched by play ID. The oracle omits closing markers. Both the naive and spread-aware estimates must
end at the recorded outcome on the last play, including the overtime missed kick.

`timeout_drive_markers.csv` captures the four plays around each of two ESPN period markers. On
401862783461 a missed field goal and timeout lead into halftime. On 401756948407 a punt ends the
quarter. Rows retain feed order from the Dec 18 raw-summary replay even when IDs are out of order.
In each case the new drive starts on the next live play.

`score_pts.csv.gz` — captured 2026-12-31 from two sportsdataverse-data releases: `cfbfastR_cfb_pbp` (the
plays, CFBD's repaired scores and, as `margin_move`, the `score_pts` published then) and `espn_cfb_pbp`
(`espn_pts`: `pos_score_pts` of the same play id, built by sportsdataverse-py from ESPN's list, with its sign
turned to the team in `offense_play` by team id; empty where ESPN lacks the play). Every row of seven games
with wrong scores: 400548048 (2014), 400869264 (2016), 401282218 and 401282249 (2021), 401404122 (2022), 401525494 (2023) and 401756901 (2025). `test-parity_score_pts.R`.

`score_early.csv.gz` — captured 2027-01-01 from the same two releases and with the same columns
(`margin_move` is the `score_pts` published on 2027-01-01, before points posted early were moved). Every row
of six games whose scores CFBD posts before the play that scored: 401012862 (2018), 401403873 (2022),
401520410 and 401525888 (2023), 401628500 (2024) and 401756933 (2025). `test-parity_score_pts.R`.

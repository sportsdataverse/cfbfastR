"""Capture cfbfastR's team-attribution parity oracle from sportsdataverse-py (offline, raw payloads on disk).

Runs sdv-py's pipeline on each game's ESPN summary payload as banked in cfbfastR-cfb-raw (`cfb/json/raw/`) and records,
for every play entering `__add_attribution_cols()`, each column that stage reads and each it writes (suffixed
`__out`). The recovering team is read from the text alone (`_parse_recovery_sides()`): the box score, which sdv-py lets
overrule the text, is not in the frame. test-parity_engine_replay.R covers that half on whole games.

Games: the 60 of `fixture_games.json`, and 30 picked for their fumbles (`FUMBLES`): punt return fumbles the punting
team recovered, sacks and runs the offense recovered itself, kickoff return fumbles, 2025-26 muffs in the vendor text; and 4 of 2004, whose penalties name
the team by nickname (`NICKNAMES`).

    SDV_PY_ROOT=<sdv-py checkout> CFB_RAW_JSON=<cfb/json/raw> python data-raw/parity_attribution_oracle.py
"""

import json
import logging
import multiprocessing as mp
import os
import pathlib
import subprocess
import sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
NICKNAMES = [242620002, 242762348, 243320062, 242622032]  # two Tigers, two Bulldogs, a Warriors, an Indians of 2004
RAW = pathlib.Path(os.environ.get("CFB_RAW_JSON", "/mnt/sdv_repos/cfbfastR-cfb-raw/cfb/json/raw"))
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "parity"
FUMBLES = [
    400547640, 400547976, 400609077, 400610225, 400869425, 400869428, 401019501, 401020677,
    401020774, 401022542, 401249032, 401249400, 401249862, 401267166, 401403954, 401415658,
    401520263, 401524041, 401551758, 401551786, 401628983, 401636942, 401754578, 401757278,
    401761649, 401778332, 401856678, 401858297, 401866424, 401871103,
]  # fmt: skip
READ = [
    "id", "season", "pos_team", "def_pos_team", "kickoff_play", "punt", "fg_attempt", "rush", "pass", "fumble_vec",
    "text", "int", "sp", "change_of_poss", "type.text", "homeTeamAbbrev", "awayTeamAbbrev", "homeTeamId", "awayTeamId",
    "homeTeamName", "awayTeamName", "homeTeamNameAlt", "awayTeamNameAlt", "homeTeamMascot", "awayTeamMascot",
    "penalty_detail", "penalty_declined", "penalty_offset", "penalty_no_play", "yds_penalty", "scrimmage_play",
    "start.yardsToEndzone", "end.yardsToEndzone", "start.pos_team.id", "end.pos_team.id",
]  # fmt: skip
WRITTEN = [
    "kicking_team", "return_team", "fumble_or_muff", "fumbling_team", "recovery_team", "recovery_team_2",
    "turnover_team", "is_turnover", "is_st_turnover", "penalized_team", "penalty_yards_signed", "penalty_team_id",
    "sack_team", "interception_team", "pass_breakup_team", "forced_fumble_team", "fumble_recovery_team",
    "punt_return_team", "kick_return_team", "fg_team", "punt_team", "int_turnover", "is_pos_team_turnover",
    "is_def_pos_team_turnover", "is_blocked_punt_turnover", "is_blocked_fg_turnover", "pos_fumble_lost",
    "def_fumble_lost",
]  # fmt: skip


def capture(game_id: int):
    sys.path.insert(0, SDV_PY)
    logging.disable(logging.CRITICAL)
    import polars as pl
    import sportsdataverse.cfb.cfb_pbp as M

    seen = []
    real = M._add_attribution_cols

    def hook(play_df, **kwargs):
        out = real(play_df, **{**kwargs, "parse_recovery_sides": M._parse_recovery_sides})
        seen.append(
            pl.concat(
                [
                    play_df.select([c for c in READ if c in play_df.columns]),
                    out.select(pl.col(c).alias(f"{c}__out") for c in WRITTEN),
                ],
                how="horizontal",
            )
        )
        return real(play_df, **kwargs)

    M._add_attribution_cols = hook
    try:
        proc = M.CFBPlayProcess(gameId=game_id, join_participants=False, odds_override=dict(
            gameSpread=2.5, overUnder=55.5, homeFavorite=True, gameSpreadAvailable=False, overUnderAvailable=False))
        proc.espn_cfb_pbp(summary=json.loads((RAW / f"{game_id}.json").read_text(encoding="utf-8")))
        proc.run_processing_pipeline()
    finally:
        M._add_attribution_cols = real
    if not seen:  # a feed the corrupt-game check refuses
        return None
    ints = ["start.pos_team.id", "end.pos_team.id", "pos_team", "def_pos_team", "homeTeamId", "awayTeamId", *[c for c in seen[0].columns if c.endswith("team__out")],
            "recovery_team_2__out", "penalty_team_id__out", "penalty_yards_signed__out"]
    return seen[0].with_columns(
        *(pl.col(c).cast(pl.Int64) for c in dict.fromkeys(ints)),
        pl.col("yds_penalty").cast(pl.Utf8),
        fixture_game_id=pl.lit(game_id, dtype=pl.Int64),
    )


if __name__ == "__main__":
    import polars as pl

    listed = json.loads((OUT / "fixture_games.json").read_text())
    games = [g["game_id"] for season in listed.values() for g in season] + FUMBLES + NICKNAMES
    with mp.get_context("spawn").Pool(4) as pool:
        frames = [f for f in pool.map(capture, games) if f is not None]
    oracle = pl.concat(frames, how="diagonal_relaxed")
    oracle.write_parquet(OUT / "attribution_oracle.parquet", compression="zstd", compression_level=19)
    sha = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"]).decode().strip()
    print(sha, oracle.shape, oracle["fixture_game_id"].n_unique())
    for c in ("is_turnover__out", "is_st_turnover__out", "def_fumble_lost__out"):
        print(c, oracle[c].sum())
    for c in ("recovery_team__out", "recovery_team_2__out", "kicking_team__out", "penalized_team__out"):
        print(c, oracle[c].is_not_null().sum())

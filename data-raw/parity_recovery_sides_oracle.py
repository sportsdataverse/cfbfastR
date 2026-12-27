"""Capture cfbfastR's "recovered by" parity oracle from sportsdataverse-py (offline, raw payloads on disk).

Runs sdv-py's pipeline on each game's ESPN summary payload as banked in cfbfastR-cfb-raw (`cfb/json/raw/`) and records,
for every distinct text that says "recovered by" or names a kick-catch interference, the text, the two teams' names and
what `_parse_recovery_sides()` reads: one side per clause, "home", "away" or "none", joined with "|". The box score is
left out. Plays with an overturned call are left out too: its account is cut from the text before this step.

Games: those already in the fixture (its `game_id` column), 478 of 2004 to 2026. Give ids to print those games only.

    SDV_PY_ROOT=<sdv-py checkout> CFB_RAW_JSON=<cfb/json/raw> python data-raw/parity_recovery_sides_oracle.py
"""

import json
import logging
import multiprocessing as mp
import os
import pathlib
import sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
RAW = pathlib.Path(os.environ.get("CFB_RAW_JSON", "/mnt/sdv_repos/cfbfastR-cfb-raw/cfb/json/raw"))
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "parity"
TEAMS = [
    "homeTeamAbbrev", "awayTeamAbbrev", "homeTeamName", "awayTeamName", "homeTeamNameAlt", "awayTeamNameAlt",
    "homeTeamMascot", "awayTeamMascot",
]  # fmt: skip


def capture(game_id: str):
    sys.path.insert(0, SDV_PY)
    logging.disable(logging.CRITICAL)
    import polars as pl
    import sportsdataverse.cfb.cfb_pbp as M

    proc = M.CFBPlayProcess(gameId=int(game_id), join_participants=False, odds_override=dict(
        gameSpread=2.5, overUnder=55.5, homeFavorite=True, gameSpreadAvailable=False, overUnderAvailable=False))
    proc.espn_cfb_pbp(summary=json.loads((RAW / f"{game_id}.json").read_text(encoding="utf-8")))
    proc.run_processing_pipeline()
    plays = proc.plays_json
    if not isinstance(plays, pl.DataFrame):
        plays = pl.DataFrame(plays, infer_schema_length=None)
    if "homeTeamAbbrev" not in plays.columns:  # a feed the corrupt-game check refuses
        return None
    plays = (
        plays.select("id", "text", *TEAMS)
        .cast(pl.Utf8)
        .filter(pl.col("text").str.contains("(?i)recovered by|kick catch"))
        .filter(~pl.col("text").str.contains("(?i)overturn|revers"))
    )
    sides = [
        "|".join(s or "none" for s in M._parse_recovery_sides({**r, "_clean_text": r["text"].strip()}))
        for r in plays.iter_rows(named=True)
    ]
    return plays.with_columns(pl.Series("sides", sides, dtype=pl.Utf8), game_id=pl.lit(game_id))


if __name__ == "__main__":
    import polars as pl

    path = OUT / "recovery_sides_oracle.parquet"
    games = sys.argv[1:] or sorted(pl.read_parquet(path)["game_id"].unique())
    with mp.get_context("spawn").Pool(4) as pool:
        frames = [f for f in pool.map(capture, games) if f is not None]
    oracle = pl.concat(frames).unique(["text", *TEAMS[:4]], keep="first", maintain_order=True)
    if sys.argv[1:]:
        print(oracle)
    else:
        oracle.write_parquet(path, compression="zstd", compression_level=19)
    print(oracle.shape, oracle["game_id"].n_unique())

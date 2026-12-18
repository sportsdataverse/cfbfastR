"""Capture cfbfastR's rush-wording oracle: the rusher and the yards sportsdataverse-py reads from a run, in the years ESPN
wrote "rushed" (2004) and "rush for" (2005-13), "run for" (2014 on), and the 2025+ vendor text "(14:55) No
Huddle-Shotgun #3 S.McGowan rush right for 2 yards gain".

Games: two with plays from each 2004-2013 season and from 2014, 2019, 2025 and 2026, in a fixed random draw
(`random.Random(20261216)`) of the summaries banked in cfbfastR-cfb-raw. Each goes through sdv-py's whole `CFBPlayProcess`
offline. Rows: every play sdv-py flags a rush, and every other play whose text has the word "rush".

Run from the cfbfastR root; <sdv-py> is a sportsdataverse-py checkout:

    CFB_RAW_DIR=<cfbfastR-cfb-raw>/cfb uv run --project <sdv-py> python data-raw/parity_rush_wording_oracle.py
"""

import itertools
import json
import os
import pathlib
import random

import polars as pl
from sportsdataverse.cfb.cfb_pbp import CFBPlayProcess

RAW = pathlib.Path(os.environ["CFB_RAW_DIR"])
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "parity"
# Prefixes narrow the search. A January game can belong to the previous season.
EARLY = {str(y - 1980): y for y in range(2004, 2014)}
LATE = {2014: "4005", 2019: "4011", 2025: "4017", 2026: "4018"}
SOURCE = {"text": "play_text", "type.text": "play_type"}


def season_rows():
    """Two games of each season that hold plays (a few captures are empty)."""
    ids = sorted(p.stem for p in (RAW / "json" / "raw").glob("*.json"))
    rng = random.Random(20261216)
    for prefix, season in [*EARLY.items(), *((v, k) for k, v in LATE.items())]:
        pool = [i for i in ids if i.startswith(prefix) and len(i) == 9]
        found = (f for f in (rows(season, i) for i in rng.sample(pool, 12)) if f is not None)
        selected = list(itertools.islice(found, 2))
        if len(selected) != 2:
            raise ValueError(f"Expected two captures with plays for {season}")
        yield from selected


def roster(game):
    payload = json.loads((RAW / "game_rosters" / "json" / f"{game}.json").read_text(encoding="utf-8"))
    return payload.get("data", []) if isinstance(payload, dict) else payload


def rows(season, game):
    summary = json.loads((RAW / "json" / "raw" / f"{game}.json").read_text(encoding="utf-8"))
    if (summary.get("header", {}).get("season") or {}).get("year") != season:
        return None
    has_roster = (RAW / "game_rosters" / "json" / f"{game}.json").exists()
    proc = CFBPlayProcess(
        gameId=int(game), path_to_json=str(RAW / "json" / "raw"), game_roster=roster(game) if has_roster else None
    )
    proc.join_participants = False
    proc.cfb_pbp_disk()
    proc.run_processing_pipeline(fourth_down_probs=False, two_pt_probs=False)
    plays = proc.plays_frame
    if plays is None or not plays.height:
        return None
    return plays.filter(pl.col("rush") | pl.col("text").str.contains(r"(?i)\brush")).select(
        pl.lit(int(game)).alias("game_id"),
        pl.lit(season).alias("season"),
        pl.col("id").cast(pl.Utf8),
        *[pl.col(k).alias(v) for k, v in SOURCE.items()],
        pl.col("rush").cast(pl.Int32),
        pl.col("statYardage").cast(pl.Int32).alias("yards_gained"),
        pl.col("rusher_player_name").cast(pl.Utf8).alias("want_rusher_player_name"),
        pl.col("yds_rushed").cast(pl.Int32).alias("want_yds_rushed"),
    )


frame = pl.concat(list(season_rows()))
early = frame.filter((pl.col("season") < 2014) & (pl.col("rush") == 1))
assert frame["game_id"].n_unique() == 28
assert early["want_rusher_player_name"].null_count() < 0.02 * early.height, "sdv-py lost the rushers"
frame.write_parquet(OUT / "rush_wording_oracle.parquet", compression="zstd")
print(frame.shape, early.shape)

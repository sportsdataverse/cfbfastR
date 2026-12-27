"""sdv-py's side of the fumbles and kicks fixture (tests/testthat/fixtures/parity/fumbles_kicks_oracle.parquet).

Runs sdv-py offline on the banked ESPN summaries and keeps, per play, its type, the flags and yards the port moves,
who fumbled and recovered, each team's timeouts and EPA. cfbfastR's side (the engine's input frame and the box
scores' teams) is parity_fumbles_kicks_feed.R, which reads the games from here.

Env: SDV_PY_ROOT (a sportsdataverse-py checkout), CFB_RAW_JSON (cfbfastR-cfb-raw/cfb/json/raw).
"""

import json
import logging
import multiprocessing as mp
import os
import subprocess
import sys
from pathlib import Path

OUT = Path(__file__).parents[1] / "tests/testthat/fixtures/parity/fumbles_kicks_oracle.parquet"
GAMES = {
    400547881: "2014: a sack-strip the offense recovers itself",
    401012295: "2018: the same, on a run",
    401864505: "2026: the same, in the vendor text",
    401634121: "2024: the punting team recovers the return man's fumble",
    401756938: "2025: the same, as a 'Punt Return'",
    401013131: "2018: the return man recovers his own fumble",
    401871096: "2026: a kick the feed types as a fumble",
    401858480: "2026: a touchdown a flag wiped out",
    401761648: "2025: a kickoff out of bounds, a timeout with no team",
    401856875: "2026: a kickoff out of bounds",
    401856671: "2026: a fumble out of bounds short on fourth down",
    401426553: "2022: plays with no text",
    401864519: "2026: a run credited to the spot of the foul",
    401019501: "2018: blocked punts",
    401403877: "2022: a blocked punt",
}
KEEP = {
    "id": "id_play",
    "season": "season",
    "type.text": "play_type",
    "rush": "rush",
    "pass": "pass",
    "punt": "punt",
    "fumble_vec": "fumble_vec",
    "downs_turnover": "downs_turnover",
    "kickoff_tb": "kickoff_tb",
    "kickoff_oob": "kickoff_oob",
    "punt_oob": "punt_oob",
    "kickoff_fair_catch": "kickoff_fair_catch",
    "fg_made": "fg_made",
    "yds_rushed": "yds_rushed",
    "yds_punted": "yds_punted",
    "is_turnover": "is_turnover",
    "fumbling_team": "fumbling_team",
    "recovery_team": "recovery_team",
    "start.posTeamTimeouts": "pos_team_timeouts_rem_before",
    "start.defPosTeamTimeouts": "def_pos_team_timeouts_rem_before",
    "EPA": "EPA",
}


def capture(game: int):
    sys.path.insert(0, os.environ["SDV_PY_ROOT"])
    logging.disable(logging.CRITICAL)
    import polars as pl
    from sportsdataverse.cfb.cfb_pbp import CFBPlayProcess

    line = dict(gameSpread=2.5, overUnder=55.5, homeFavorite=True, gameSpreadAvailable=False, overUnderAvailable=False)
    p = CFBPlayProcess(gameId=game, join_participants=False, odds_override=line)
    p.espn_cfb_pbp(summary=json.loads((Path(os.environ["CFB_RAW_JSON"]) / f"{game}.json").read_text(encoding="utf-8")))
    p.run_processing_pipeline(fourth_down_probs=False, two_pt_probs=False)
    flags = ["rush", "pass", "punt", "fumble_vec", "downs_turnover", "kickoff_tb", "kickoff_oob", "punt_oob",
             "kickoff_fair_catch", "fg_made", "is_turnover"]  # fmt: skip
    return p.plays_frame.select(pl.col(a).alias(b) for a, b in KEEP.items()).with_columns(
        pl.col("id_play").cast(pl.Utf8),
        *(pl.col(c).cast(pl.Int32, strict=False) for c in flags),
        *(pl.col(c).cast(pl.Utf8) for c in ("fumbling_team", "recovery_team")),
        *(pl.col(c).cast(pl.Float64, strict=False) for c in ("yds_rushed", "yds_punted", "EPA")),
        game_id=pl.lit(str(game)),
    )


if __name__ == "__main__":
    import polars as pl

    with mp.get_context("spawn").Pool(4) as pool:
        oracle = pl.concat(pool.map(capture, GAMES), how="diagonal_relaxed")
    oracle.write_parquet(OUT, compression="zstd", compression_level=19)
    sha = subprocess.check_output(["git", "-C", os.environ["SDV_PY_ROOT"], "rev-parse", "--short", "HEAD"], text=True)
    print(sha.strip(), oracle.shape)

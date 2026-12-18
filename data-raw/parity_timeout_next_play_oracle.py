"""sdv-py's side of the timeout fixture (tests/testthat/fixtures/parity/timeout_next_play_oracle.parquet).

Runs sdv-py offline on the banked ESPN summaries and keeps, per play, who has the ball next, the turnover
flag and EPA. cfbfastR's side (the engine's input frame) is parity_timeout_next_play_feed.R.

Env: SDV_PY_ROOT (a sportsdataverse-py checkout), CFB_RAW_JSON (cfbfastR-cfb-raw/cfb/json/raw).
"""

import os
import sys
from pathlib import Path

import polars as pl

sys.path.insert(0, os.environ["SDV_PY_ROOT"])
from sportsdataverse.cfb.cfb_pbp import CFBPlayProcess  # noqa: E402

GAMES = [401860914, 401864518, 401856679]
OUT = Path(__file__).parents[1] / "tests/testthat/fixtures/parity/timeout_next_play_oracle.parquet"
KEEP = {
    "id": "id_play",
    "type.text": "play_type",
    "change_of_pos_team": "change_of_pos_team",
    "is_turnover": "is_turnover",
    "EPA": "EPA",
    "end.yardsToEndzone": "yards_to_goal_end",
}

frames = []
for game in GAMES:
    p = CFBPlayProcess(gameId=game, path_to_json=os.environ["CFB_RAW_JSON"])
    p.join_participants = False
    p.cfb_pbp_disk()
    p.run_processing_pipeline(fourth_down_probs=False, two_pt_probs=False)
    d = p.plays_frame.select([pl.col(a).alias(b) for a, b in KEEP.items()])
    frames.append(d.with_columns(pl.lit(str(game)).alias("game_id"), pl.col("id_play").cast(pl.Utf8)))
pl.concat(frames, how="diagonal_relaxed").write_parquet(OUT)

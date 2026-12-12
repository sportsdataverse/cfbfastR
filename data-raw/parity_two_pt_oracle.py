"""Capture cfbfastR's two-point conversion parity oracle from sdv-py (offline).

Runs ``CFBPlayProcess.run_processing_pipeline()`` on the banked ESPN summaries of two games (one with
the home team favored, one with it the underdog) and writes one row per offensive touchdown or per
row sdv-py scores a two-point try on, so a row only one side scores is in the file: the inputs under
cfbfastR's play-by-play names (``spread`` is CFBD's sign, the negation of ESPN's ``homeTeamSpread``) and
sdv-py's ``prob_2pt`` / ``two_pt_wp`` as ``sdvpy_*`` (null where sdv-py does not score). It also copies the two-point booster sdv-py
scored with, so ``test-parity_two_pt.R`` scores the same plays with the same model, offline.

    python data-raw/parity_two_pt_oracle.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout; its bundled ``cfb/models/two_pt_model.ubj`` is the model
scored), ``CFB_RAW_JSON`` (cfbfastR-cfb-raw ``cfb/json/raw``). Do not hand-edit the output.
"""

import hashlib
import os
import pathlib
import shutil
import subprocess
import sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import pandas  # noqa: E402,F401  (load before xgboost)
import polars as pl  # noqa: E402
from sportsdataverse.cfb import CFBPlayProcess  # noqa: E402

RAW = os.environ.get("CFB_RAW_JSON", "/mnt/sdv_repos/cfbfastR-cfb-raw/cfb/json/raw")
GAMES = [401762856, 401858316]
DEST = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
MODEL = pathlib.Path(SDV_PY) / "sportsdataverse" / "cfb" / "models" / "two_pt_model.ubj"



def game_oracle(gid):
    p = CFBPlayProcess(gameId=gid, path_to_json=RAW)
    p.cfb_pbp_disk()
    plays = pl.DataFrame(p.run_processing_pipeline()["plays"], infer_schema_length=None)
    off_td = (pl.col("pass_td").cast(pl.Boolean) | pl.col("rush_td").cast(pl.Boolean)) & pl.col(
        "offense_score_play"
    ).cast(pl.Boolean)
    rows = plays.filter(pl.col("prob_2pt").is_not_null() | off_td.fill_null(False))
    assert rows["is_home"].null_count() == 0, "is_home is null on a scored row"
    return rows.select(
        pl.lit(str(gid)).alias("game_id"),
        pl.col("id").cast(pl.Utf8),
        pl.col("pos_score_diff_start").cast(pl.Float64),
        pl.col("pass_td").cast(pl.Int64),
        pl.col("rush_td").cast(pl.Int64),
        pl.col("offense_score_play").cast(pl.Int64),
        (-pl.col("homeTeamSpread").cast(pl.Float64)).alias("spread"),
        pl.col("overUnder").cast(pl.Float64).alias("over_under"),
        pl.lit("HOME").alias("home"),
        pl.when(pl.col("is_home").cast(pl.Boolean)).then(pl.lit("HOME")).otherwise(pl.lit("AWAY")).alias("pos_team"),
        pl.col("prob_2pt").cast(pl.Float64).alias("sdvpy_prob_2pt"),
        pl.col("two_pt_wp").cast(pl.Float64).alias("sdvpy_two_pt_wp"),
    )


oracle = pl.concat([game_oracle(g) for g in GAMES])
assert oracle.height > 0, "no scored two-point rows"
oracle.write_csv(DEST / "sdvpy_two_pt_oracle.csv", float_precision=10)
shutil.copyfile(MODEL, DEST / "two_pt_model_457.ubj")
sha = hashlib.sha256(MODEL.read_bytes()).hexdigest()
rev = subprocess.run(
    ["git", "-C", SDV_PY, "describe", "--always", "--tags"],
    capture_output=True,
    text=True,
)
print(
    f"{oracle.height} rows; two_pt_model.ubj sha256 {sha}; sportsdataverse-py {rev.stdout.strip()}"
)

"""Regenerate tests/testthat/fixtures/calculators/python_outputs.csv from sdv-py (offline).

Scores ``inputs.csv`` with sdv-py's ``model_calculators`` in the order ``test-calculator_parity.R``
runs cfbfastR's, keeps the fixture's columns, and renames the EP class columns to cfbfastR's
``.EP_LEV`` names. sdv-py reads the same ``cfb_model_artifacts`` cards and boosters cfbfastR does.

    python data-raw/calculator_parity_fixture.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout). Record the printed sdv-py revision in the fixture's README.
Do not hand-edit the output.
"""

import os, pathlib, subprocess, sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import polars as pl
from sportsdataverse.cfb import model_calculators as mc

FIX = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "calculators"
)
EP_NAMES = {
    "td_prob": "TD",
    "opp_td_prob": "Opp_TD",
    "fg_prob": "FG",
    "opp_fg_prob": "Opp_FG",
    "safety_prob": "Safety",
    "opp_safety_prob": "Opp_Safety",
    "no_score_prob": "No_Score",
}
COLS = [
    "season",
    "era0",
    "era1",
    "era2",
    "era3",
    "fg_make_prob",
    "era",
    "xpass",
    "two_pt_prob",
    "cp",
    "fd_conversion_prob",
    "fd_expected_yards",
    "qbr",
    *EP_NAMES.values(),
    "ep",
]

out = pl.read_csv(FIX / "inputs.csv")
for f in (
    mc.calculate_field_goal_probability,
    mc.calculate_xpass,
    mc.calculate_two_point_probability,
    mc.calculate_completion_probability,
    mc.calculate_fourth_down,
    mc.calculate_qbr,
    mc.calculate_expected_points,
):
    out = f(out)
out = out.rename(EP_NAMES).select(COLS)
out.write_csv(FIX / "python_outputs.csv")
rev = subprocess.run(
    ["git", "-C", SDV_PY, "describe", "--always", "--long", "--dirty"],
    capture_output=True,
    text=True,
).stdout.strip()
print(f"sdv-py {rev}")
print(out)

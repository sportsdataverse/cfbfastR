"""Capture cfbfastR's fourth-down decision-surface parity oracle from sdv-py (offline).

Runs ``cfb_fourth_down.get_4th_down_probs()`` on sdv-py's cfb4th oracle slice
(``tests/cfb/fixtures/cfb4th_2023_slice.csv``: 302 real 2023 fourth downs) and writes one row per
play: the inputs under cfbfastR's play-by-play names, and sdv-py's outputs as ``sdvpy_*``.
``test-parity_fourth_down.R`` scores the inputs with ``.pbp_add_fourth_down()``.

    python data-raw/parity_fourth_down_oracle.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout; its bundled ``cfb/models`` are the models scored).
Do not hand-edit the output.
"""

import hashlib, os, pathlib, subprocess, sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import pandas as pd
from sportsdataverse.cfb import cfb_fourth_down as fd

DEST = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
SLICE = pathlib.Path(SDV_PY) / "tests" / "cfb" / "fixtures" / "cfb4th_2023_slice.csv"
OUTS = [
    "go_wp",
    "first_down_prob",
    "wp_succeed",
    "wp_fail",
    "fg_make_prob",
    "make_fg_wp",
    "miss_fg_wp",
    "fg_wp",
    "punt_wp",
    "go_boost",
    "fourth_down_recommendation",
]

df = pd.read_csv(SLICE, dtype={"id": str, "game_id": str})
inp = df[[c for c in df.columns if not c.startswith("cfb4th_")]]
res = fd.get_4th_down_probs(inp).reset_index(drop=True)


def truthy(s):
    return s.astype(str).isin(["True", "true", "1", "1.0"])


home = truthy(inp["start.is_home"])
lab = lambda side: side + "_" + inp["game_id"]
out = pd.DataFrame(
    {
        "id": inp["id"],
        "game_id": inp["game_id"],
        "season": inp["season"],
        "home": lab("home"),
        "away": lab("away"),
        # the models read only whether the team with the ball is at home
        "pos_team": lab("home").where(home, lab("away")),
        "def_pos_team": lab("away").where(home, lab("home")),
        # the CFBD home line (negative when the home team is favoured); ESPN's homeTeamSpread is the
        # opposite sign
        "spread": -inp["homeTeamSpread"],
        "over_under": inp["overUnder"],
        "period": inp["period"],
        "TimeSecsRem": inp["start.TimeSecsRem"],
        "adj_TimeSecsRem": inp["start.adj_TimeSecsRem"],
        "down": inp["start.down"],
        "distance": inp["start.distance"],
        "yards_to_goal": inp["start.yardsToEndzone"],
        "pos_score_diff_start": inp["pos_score_diff_start"],
        "pos_team_timeouts_rem_before": inp["start.posTeamTimeouts"],
        "def_pos_team_timeouts_rem_before": inp["start.defPosTeamTimeouts"],
        "pos_team_receives_2H_kickoff": truthy(
            inp["start.pos_team_receives_2H_kickoff"]
        ).astype(int),
        "sdvpy_pos_team_spread": inp["start.pos_team_spread"],
    }
)
for c in OUTS:
    out["sdvpy_" + c] = res[c]
out.to_csv(DEST / "sdvpy_fourth_down_2023_slice.csv", index=False, float_format="%.17g")

rev = subprocess.run(
    ["git", "-C", SDV_PY, "describe", "--always", "--long", "--dirty"],
    capture_output=True,
    text=True,
).stdout.strip()
fd_sha = hashlib.sha256(
    (pathlib.Path(fd.__file__).parent / "models" / "fd_model.ubj").read_bytes()
)
print(f"sdv-py {rev}; fd_model.ubj sha256 {fd_sha.hexdigest()}; {len(out)} rows")

"""Re-capture cfbfastR's game-story parity oracle from sdv-py (offline, committed fixtures only).

Inputs are sdv-py's own real released-play fixtures (``tests/fixtures/game_story/``), copied next to the
oracle so the R test replays them without sdv-py:

* ``game_story_cfb_pbp.parquet`` -- ``espn_cfb_pbp_games.parquet`` as is (2024: 401628319, 401628333,
  401628337).
* ``game_story_tie_pbp.parquet`` -- 401772921 (GB 40, DAL 40, 2025, OT) from ``espn_nfl_pbp_games.parquet``:
  the football adapter is shared, and college games cannot end tied.

Cases (the ``case`` column of every oracle): ``cfb`` (the three college games), ``cfb_no_wpa`` (401628333
with ``wpa`` nulled: the deciding-score moment) and ``tie``. One parquet per frame,
``game_story_<frame>_oracle.parquet``, each the polars frame of ``cfb_game_story`` with ``case`` in front.
"""

import os, pathlib, shutil, subprocess, sys

SDV_PY = os.environ.get(
    "SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py"
)  # sdv-py checkout
sys.path.insert(0, SDV_PY)
import polars as pl
from sportsdataverse.cfb.cfb_game_story import cfb_game_story

SRC = pathlib.Path(SDV_PY) / "tests" / "fixtures" / "game_story"
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
shutil.copyfile(SRC / "espn_cfb_pbp_games.parquet", OUT / "game_story_cfb_pbp.parquet")
pl.read_parquet(SRC / "espn_nfl_pbp_games.parquet").filter(
    pl.col("game_id") == 401772921
).write_parquet(OUT / "game_story_tie_pbp.parquet")
cfb = pl.read_parquet(OUT / "game_story_cfb_pbp.parquet")
cases = {
    "cfb": cfb,
    "cfb_no_wpa": cfb.filter(pl.col("game_id") == 401628333).with_columns(
        pl.lit(None, dtype=pl.Float64).alias("wpa")
    ),
    "tie": pl.read_parquet(OUT / "game_story_tie_pbp.parquet"),
}
stories = {case: cfb_game_story(pbp) for case, pbp in cases.items()}
for frame in stories["cfb"]:
    out = pl.concat(
        [
            s[frame].select(pl.lit(case).alias("case"), pl.all())
            for case, s in stories.items()
        ]
    )
    out.write_parquet(OUT / f"game_story_{frame}_oracle.parquet")
    print(frame, out.height)
sha = (
    subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"])
    .decode()
    .strip()
)
print("sdv-py", sha)

"""Re-capture cfbfastR's game-story parity oracle from sdv-py (offline, committed fixtures only).

Inputs are sdv-py's own real released-play fixtures (``tests/fixtures/game_story/``), copied next to the
oracle so the R test replays them without sdv-py:

* ``game_story_cfb_pbp.parquet`` -- ``espn_cfb_pbp_games.parquet`` as is (2024: 401628319, 401628333,
  401628337).
* ``game_story_tie_pbp.parquet`` -- 401772921 (GB 40, DAL 40, 2025, OT) from ``espn_nfl_pbp_games.parquet``:
  the football adapter is shared, and college games cannot end tied.

Cases (the ``case`` column of every oracle): ``cfb`` (the three college games), ``tie``, and 401628333 edited
one way each, to reach the branches clean released plays do not: ``no_wpa`` (``wpa`` nulled: the
deciding-score moment), ``correction`` (the play after the home side's second score takes 3 points back),
``both_score`` (the away side gains 2 on that score's play and keeps them), ``null_order`` (three plays without
``game_play_number``), ``nan_epa`` (five passes with a NaN ``EPA``), ``no_success`` (no successful play: the
success rate cannot be priced) and ``null_offense`` (20 plays without ``pos_team_id``). One parquet per frame,
``game_story_<frame>_oracle.parquet``, each the polars frame of ``cfb_game_story`` with ``case`` in front.

Run: ``export SDV_PY_ROOT=<sdv-py checkout>; uv run --project "$SDV_PY_ROOT" python data-raw/parity_game_story_oracle.py``
"""

import os
import pathlib
import shutil
import subprocess
import sys

SDV_PY = os.environ["SDV_PY_ROOT"]
sys.path.insert(0, SDV_PY)
import polars as pl  # noqa: E402
from sportsdataverse.cfb.cfb_game_story import cfb_game_story  # noqa: E402

SRC = pathlib.Path(SDV_PY) / "tests" / "fixtures" / "game_story"
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
G = 401628333
shutil.copyfile(SRC / "espn_cfb_pbp_games.parquet", OUT / "game_story_cfb_pbp.parquet")
pl.read_parquet(SRC / "espn_nfl_pbp_games.parquet").filter(
    pl.col("game_id") == 401772921
).write_parquet(OUT / "game_story_tie_pbp.parquet")
cfb = pl.read_parquet(OUT / "game_story_cfb_pbp.parquet")
g = cfb.filter(pl.col("game_id") == G).sort("game_play_number").with_row_index("_r")
home_scores = g.filter(pl.col("homeScore").diff() > 0)["_r"].to_list()
passes = g.filter(pl.col("passer_player_id").is_not_null())["_r"].head(5).to_list()
r = pl.col("_r")


def edit(rows: list[int], col: str, value: object, dtype: pl.DataType) -> pl.DataFrame:
    return g.with_columns(
        pl.when(r.is_in(rows))
        .then(pl.lit(value, dtype=dtype))
        .otherwise(pl.col(col))
        .alias(col)
    )


cases = {
    "cfb": cfb,
    "tie": pl.read_parquet(OUT / "game_story_tie_pbp.parquet"),
    "no_wpa": g.with_columns(pl.lit(None, dtype=pl.Float64).alias("wpa")),
    "correction": g.with_columns(
        pl.when(r == home_scores[1] + 1)
        .then(pl.col("homeScore") - 3)
        .otherwise(pl.col("homeScore"))
        .alias("homeScore")
    ),
    "both_score": g.with_columns(
        pl.when(r >= home_scores[1])
        .then(pl.col("awayScore") + 2)
        .otherwise(pl.col("awayScore"))
        .alias("awayScore")
    ),
    "null_order": edit([10, 11, 12], "game_play_number", None, pl.Int64()),
    "nan_epa": edit(passes, "EPA", float("nan"), pl.Float64()),
    "no_success": g.with_columns(pl.lit(False).alias("EPA_success")),
    "null_offense": edit(list(range(30, 50)), "pos_team_id", None, pl.Int64()),
}
inputs = pl.concat(
    [
        pbp.drop("_r", strict=False).select(pl.lit(case).alias("case"), pl.all())
        for case, pbp in cases.items()
        if case not in ("cfb", "tie")
    ],
    how="vertical_relaxed",
)
inputs.write_parquet(OUT / "game_story_edited_pbp.parquet")
stories = {
    case: cfb_game_story(pbp.drop("_r", strict=False)) for case, pbp in cases.items()
}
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

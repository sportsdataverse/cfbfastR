"""Oracle for test-parity_running_score.R: sportsdataverse-py's repair of a game's running score.

    uv run python parity_running_score_oracle.py play_by_play_2025.parquet running_score.csv

The parquet is the ``cfbfastR_cfb_pbp`` release's 2025 season (copied 2026-12-30), whose scores are
CFBD's as they came. ``*_fixed`` is what sportsdataverse-py makes of them without a final score.
"""

import sys

import polars as pl
from sportsdataverse.cfb._scores import _repair_pass

#: a jump to a later score, points booked twice, a drop, and four games with none of it
GAMES = [401754516, 401754518, 401760379, 401767380, 401788977, 401752684, 401762835, 401757314]

plays = pl.read_parquet(sys.argv[1]).filter(pl.col("game_id").cast(pl.Int64).is_in(GAMES))
home_ball = pl.col("offense_play") == pl.col("home")
out = []
for _, game in plays.group_by("game_id", maintain_order=True):
    game = game.select(
        "game_id",
        scoring=pl.col("scoring_play") == 1,
        home=pl.when(home_ball).then("offense_score").otherwise("defense_score"),
        away=pl.when(home_ball).then("defense_score").otherwise("offense_score"),
    )
    fixed = {
        f"{side}_fixed": _repair_pass(game[side].to_list(), game["scoring"].to_list(), None, None)
        for side in ("home", "away")
    }
    out.append(game.with_columns(pl.Series(k, v, dtype=pl.Int32) for k, v in fixed.items()))
pl.concat(out).write_csv(sys.argv[2])

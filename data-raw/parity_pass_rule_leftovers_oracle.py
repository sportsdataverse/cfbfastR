"""Capture cfbfastR's oracle for the pass-rule leftovers and the kick returns from sportsdataverse-py.

Real rows of the `espn_cfb_pbp` release (2004-26, read 2026-12-15), one `family` each:

* `returns`: every kick, punt or fumble return whose length states a loss and whose value the field questions,
  and 25 other kick, punt or fumble rows a season. The yardages are what sdv-py's current parser reads (the
  release predates it), so the script runs sdv-py's own helpers on the rows.
* `pass_td_pick`: every "Passing Touchdown" whose text names an interception (10 picks, and touchdown passes
  whose try was picked).
* `penalty_run`: every run ESPN typed "Penalty" that sdv-py counts as a carry (2025-26).
* `grounding`: grounded throws typed "Sack" whose text says "pass incomplete" (2025-26, the first 40).
* `pick`: the first five interceptions of each season, a target in sdv-py.
* `kneel`: the one kneel-down on a NO PLAY snap ESPN typed "Rush" (400869478).

`sdv_*` columns are sdv-py's current values. A length sdv-py derives from the field position (its `_source` is
"derived") is left out of the comparison by the test, except on the rows `mirrored` marks. `next_start` is where
the receiving team snaps next, which decides the side a re-read return ended on.

Env: `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet`). Run with sdv-py on the path.
"""

import os
import pathlib

import polars as pl
from sportsdataverse.cfb.cfb_pbp import (
    _fumble_return_by_spots,
    _next_start_if_receivers,
    _signed_yards,
    _unmirror_kick_landings,
)

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "cfb_pbp"))
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "parity"
EXPECTED = {"returns": 1011, "pass_td_pick": 36, "penalty_run": 109, "grounding": 40, "pick": 115, "kneel": 1}
YDS = ["yds_kickoff", "yds_kickoff_return", "yds_punted", "yds_punt_return", "yds_fumble_return"]
# the four of the ten picks sdv-py types "Interception Return Touchdown", from CFBPlayProcess on the ten games
# (branch fix/cfb-pass-rule-leftovers, 2026-12-16); the release still types them "Passing Touchdown"
PICK_SIX = {"252450254161", "252460062009", "253230239079", "322870189223"}
COLS = [
    "season", "game_id", "id", "game_play_number", "start.pos_team.id", "end.pos_team.id", "type.text", "orig_play_type", "text", "period", "start.down", "start.distance",
    "start.yardsToEndzone", "end.yardsToEndzone", "statYardage", "change_of_poss", "fumble_vec",
    "kickoff_play", "punt", "punt_blocked", "kickoff_tb", "punt_tb", "yds_rushed",
    "yds_kickoff_source", "yds_punted_source", "yds_punt_return_source", *YDS,
    "rush", "pass", "kneel_down",
]  # fmt: skip
PUNT_LOSS = r"(?i)return(?:s|ed)?[^,]{0,40}? for a loss of (\d+)"


def families(df: pl.DataFrame) -> pl.DataFrame:
    t, ty = pl.col("text").fill_null(""), pl.col("type.text")
    kick = pl.col("kickoff_play") | pl.col("punt")
    returned = kick | pl.col("yds_fumble_return").is_not_null()
    odd = t.str.contains(r"(?i)\b(?:punt|kickoff) for (?:a loss of |-)\d") | (
        (pl.col("yds_kickoff_return") < -15) | (pl.col("yds_punt_return") < -15) | (pl.col("yds_fumble_return") < 0)
    )
    return pl.concat(
        [
            df.filter(returned & odd).with_columns(family=pl.lit("returns")),
            df.filter(returned & ~odd.fill_null(False)).sort("id").gather_every(97).head(25).with_columns(
                family=pl.lit("returns")
            ),
            df.filter((ty == "Passing Touchdown") & t.str.contains("(?i)intercept")).with_columns(
                family=pl.lit("pass_td_pick")
            ),
            df.filter((ty == "Penalty") & pl.col("rush")).with_columns(family=pl.lit("penalty_run")),
            df.filter((ty == "Sack") & t.str.contains("(?i)grounding") & t.str.contains("(?i)pass incomplete"))
            .sort("id")
            .with_columns(family=pl.lit("grounding")),
            df.filter(ty.str.starts_with("Interception Return") & pl.col("pass")).sort("id").head(5).with_columns(
                family=pl.lit("pick")
            ),
            df.filter(pl.col("kneel_down") & ~pl.col("rush")).with_columns(family=pl.lit("kneel")),
        ]
    )


def current_yards(df: pl.DataFrame) -> pl.DataFrame:
    """The yardages sdv-py's parser reads now, on release rows."""
    t = pl.col("text")
    loss = t.str.extract(PUNT_LOSS, 1).cast(pl.Int32)
    df = df.with_columns(
        yds_punt_return=pl.when(
            pl.col("punt") & (pl.col("yds_punt_return").is_null() | (pl.col("yds_punt_return") < 0)) & loss.is_not_null()
        )
        .then(-loss)
        .otherwise(pl.col("yds_punt_return")),
        yds_fumble_return=pl.when(pl.col("fumble_vec") & ~pl.col("kickoff_play") & t.str.contains("(?i)fumbl"))
        .then(
            pl.coalesce(
                _fumble_return_by_spots(),
                _signed_yards(t.str.extract(r"(?is)fumbl.*?return(?:ed)?\s+for (.+)")),
            )
        )
        .otherwise(pl.col("yds_fumble_return")),
    )
    fixed = _unmirror_kick_landings(df, pl.col("next_start"))
    moved = pl.any_horizontal(pl.Series(~df[c].eq_missing(fixed[c])) for c in YDS[:4])
    picked = (pl.col("family") == "pass_td_pick") & t.str.contains("(?i)intercepted by")
    pick_type = pl.when(pl.col("id").is_in(list(PICK_SIX))).then(pl.lit("Interception Return Touchdown"))
    return fixed.with_columns(
        pl.when(picked)
        .then(pick_type.otherwise(pl.lit("Interception Return")))
        .otherwise(pl.col("type.text"))
        .alias("type.text"),
        mirrored=moved,
    )


def main() -> None:
    frames = []
    for season in range(2004, 2027):
        path = PBP / f"play_by_play_{season}.parquet"
        have = pl.scan_parquet(path).collect_schema().names()
        df = pl.scan_parquet(path).select([c for c in COLS if c in have]).collect()
        df = df.sort("game_id", "game_play_number").with_columns(
            pl.col("game_id", "id").cast(pl.Utf8), next_start=_next_start_if_receivers().over("game_id")
        )
        frames.append(families(df.drop("start.pos_team.id", "end.pos_team.id", "game_play_number")))
    out = current_yards(pl.concat(frames, how="diagonal_relaxed"))
    out = pl.concat([out.filter(pl.col("family") != "grounding"), out.filter(pl.col("family") == "grounding").head(40)])
    counts = dict(out.group_by("family").len().iter_rows())
    assert counts == EXPECTED, counts
    out = out.rename(
        {"text": "play_text", "start.down": "down", "start.distance": "distance", "type.text": "sdv_play_type"}
        | {"start.yardsToEndzone": "yards_to_goal", "end.yardsToEndzone": "yards_to_goal_end"}
        | {"statYardage": "yards_gained", "yds_rushed": "sdv_yds_rushed"}
        | {c: f"sdv_{c}" for c in YDS}
    )
    out.write_parquet(OUT / "pass_rule_leftovers_oracle.parquet", compression="zstd")


if __name__ == "__main__":
    main()

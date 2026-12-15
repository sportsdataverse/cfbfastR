"""Capture cfbfastR's pass-flag parity oracle from the sportsdataverse-py `espn_cfb_pbp` release.

sportsdataverse-py sets two kinds of row differently from cfbfastR's play-type rule:

1. A completion on a Penalty-typed play that stood ("pass complete ... PENALTY ... declined") is a
   pass, a completion, an attempt and a target (`__add_play_category_flags`), unless the penalty
   nullified the play (`penalty_no_play`) or the row is a rush.
2. A snap ESPN ruled NO PLAY but typed as a play ("Pass Reception ... NO PLAY") is erased: no rush,
   pass, completion, attempt, target, sack or fumble, and no yards (`_erase_no_play_snap`). The
   ruling is read from the play's own text (`_ruling_head`): without a replay review's account of
   a reversed call, and on a scoring row only up to the touchdown's clock tail.

The release columns are sdv-py's real pipeline output, so this script only selects rows. It writes
`pass_flag_oracle.parquet` with every row of the seasons below that either rule can touch:

* `family = "penalty_completion"`: every Penalty-typed row whose text says "pass complete".
* `family = "no_play_text"`: every row not typed Penalty whose text says "no play" (word bounded).
  Where the marker sits in a review's tail or a try's tail, sdv-py keeps the flags; the rest are
  erased.

and asserts the counts it was written against, so a rebuilt release that moves them fails loudly.

Env: `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet` from the sportsdataverse-data
`espn_cfb_pbp` release; missing seasons are downloaded there).
"""

import datetime
import os
import pathlib
import urllib.request

import polars as pl

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "cfb_pbp"))
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
SEASONS = [2025]
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
# season: (penalty-typed "pass complete" rows, of them sdv-py passes; non-Penalty "no play" rows,
# of them sdv-py erases)
EXPECTED = {2025: (742, 21, 92, 74)}
COLS = [
    "game_id",
    "id",
    "type.text",
    "text",
    "scoringPlay",
    "pass",
    "rush",
    "completion",
    "pass_attempt",
    "target",
    "sack",
    "penalty_no_play",
    "pass_depth",
    "pass_direction",
    "air_yards",
    "yds_receiving",
]

frames = []
PBP.mkdir(parents=True, exist_ok=True)
for season in SEASONS:
    f = PBP / f"play_by_play_{season}.parquet"
    if not f.exists():
        part = f.with_suffix(
            ".part"
        )  # a failed download never leaves a file that looks whole
        urllib.request.urlretrieve(URL.format(season), part)
        part.replace(f)
    df = pl.read_parquet(f, columns=COLS)
    text = pl.col("text").fill_null("")
    pen = df.filter(
        (pl.col("type.text") == "Penalty") & text.str.contains("(?i)pass complete")
    )
    nop = df.filter(
        (pl.col("type.text") != "Penalty") & text.str.contains(r"(?i)\bno play\b")
    )
    erased = nop.filter(
        ~pl.col("pass").fill_null(False) & ~pl.col("rush").fill_null(False)
    )
    got = (
        pen.height,
        pen.filter(pl.col("pass").eq(True)).height,
        nop.height,
        erased.height,
    )
    assert got == EXPECTED[season], (
        f"{season}: counts {got}, expected {EXPECTED[season]}"
    )
    frames += [
        pen.with_columns(pl.lit("penalty_completion").alias("family")),
        nop.with_columns(pl.lit("no_play_text").alias("family")),
    ]
    print(season, "penalty_completion", got[:2], "no_play_text", got[2:])

oracle = (
    pl.concat(frames)
    .with_columns(
        pl.lit(SEASONS[0], dtype=pl.Int32).alias("season"),
        pl.col("game_id").cast(pl.Utf8),
        pl.col("id").cast(pl.Utf8),
    )
    .rename(
        {"type.text": "play_type", "text": "play_text", "scoringPlay": "scoring_play"}
    )
    .sort("family", "game_id", "id")
)
oracle.write_parquet(
    OUT / "pass_flag_oracle.parquet", compression="zstd", compression_level=22
)
print(datetime.date.today(), "polars", pl.__version__, "| oracle rows", oracle.height)

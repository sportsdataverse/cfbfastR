"""Capture cfbfastR's fumble / lateral parity oracle from the sportsdataverse-py `espn_cfb_pbp` release.

Follows `parity_pass_flag_oracle.py` (#246). The rows are where cfbfastR's play rule still read a play
differently from sportsdataverse-py (ACC-2026-0344):

* `family = "fumble_type"`: every row ESPN typed "Fumble" (2025+: a fumble with no recovery, e.g. out of
  bounds). sdv-py reads the pass or run in its text; cfbfastR had no "Fumble" arm, so neither flag.
* `family = "fumble_run"`: every row typed a fumble recovery, "Fumble Return Touchdown" or "Safety" whose
  text is a run in ESPN's 2025+ form ("rush right for 6 yards gain") and not the older "run for".
  cfbfastR's rush rule read "run for" only.
* `family = "fumble_td_sack"`: every strip-sack sdv-py types "Fumble Recovery (Opponent) Touchdown". ESPN's
  summary endpoint (sdv-py's input, `orig_play_type`) types none of them so, but its core-v2 feed (cfbfastR's
  input) types six of the nine so, and cfbfastR's pass rule had no "sacked" arm for that type. The core-v2 type
  is stored as `core_v2_play_type` (CORE_V2 below, read from `espn_cfb_pbp_v2(<game>)$orig_play_type` on
  2026-12-15).
* `family = "fumble_pick"`: every pass typed a fumble recovery whose text says it was intercepted (the
  returner fumbled). Both libraries booked it a completion; sdv-py now books it an interception and an
  attempt, not a completion. The release still holds the old flags until the next reprocess, so the R
  test asserts the corrected flags itself.
* `family = "lateral_catch"`: every completion with a lateral after the catch ("lateral to" or "lat. to"). Both libraries read the
  lateral's "N yards loss" as the receiver's; the release still holds sdv-py's old value on the rows
  that moved, and the R test reads the expected value from the catch's own text.

The input type is `orig_play_type` (ESPN's own, before either library retypes it). The release columns
are sdv-py's real pipeline output, so this script only selects rows, and it asserts the counts it was
written against, so a rebuilt release that moves them fails loudly.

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
SEASON = 2025
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
FR = [
    "Fumble Recovery (Opponent)",
    "Fumble Recovery (Opponent) Touchdown",
    "Fumble Recovery (Own)",
    "Fumble Recovery (Own) Touchdown",
]
RUSH_RE = r"\brush (?:(?:left|right|middle) )?(?:for\b|,)"
EXPECTED = {
    "fumble_type": 76,
    "fumble_run": 402,
    "fumble_td_sack": 9,
    "fumble_pick": 8,
    "lateral_catch": 19,
}
# ESPN core-v2's own type for the fumble_td_sack rows (espn_cfb_pbp_v2(<game>)$orig_play_type, 2026-12-15)
CORE_V2 = {
    "401752757123": "Fumble Recovery (Opponent) Touchdown",
    "401752780648": "Fumble Recovery (Opponent) Touchdown",
    "401754523103934301": "Fumble Recovery (Opponent) Touchdown",
    "401756941745": "Fumble Recovery (Opponent) Touchdown",
    "40176250090": "Fumble Recovery (Opponent) Touchdown",
    "401762858678": "Fumble Return Touchdown",
    "401762875716": "Fumble Return Touchdown",
    "401777352720": "Fumble Recovery (Opponent) Touchdown",
    "401778326390": "Fumble Return Touchdown",
}
COLS = [
    "game_id",
    "id",
    "orig_play_type",
    "type.text",
    "text",
    "scoringPlay",
    "change_of_poss",
    "start.down",
    "start.distance",
    "start.yardsToEndzone",
    "statYardage",
    "pass",
    "rush",
    "completion",
    "pass_attempt",
    "target",
    "sack",
    "int",
    "yds_receiving",
    "yds_rushed",
    "penalty_no_play",
]

PBP.mkdir(parents=True, exist_ok=True)
f = PBP / f"play_by_play_{SEASON}.parquet"
if not f.exists():
    part = f.with_suffix(
        ".part"
    )  # a failed download never leaves a file that looks whole
    urllib.request.urlretrieve(URL.format(SEASON), part)
    part.replace(f)
df = pl.read_parquet(f, columns=COLS)
t = pl.col("text").fill_null("")
ot = pl.col("orig_play_type")
fam = (
    pl.when(ot == "Fumble")
    .then(pl.lit("fumble_type"))
    .when(
        ot.is_in([*FR, "Safety", "Fumble Return Touchdown"])
        & t.str.contains(RUSH_RE)
        & ~t.str.contains("run for")
    )
    .then(pl.lit("fumble_run"))
    .when(
        (pl.col("type.text") == "Fumble Recovery (Opponent) Touchdown")
        & t.str.contains("(?i)sacked")
    )
    .then(pl.lit("fumble_td_sack"))
    .when(
        ot.is_in(FR) & (pl.col("pass") == True) & t.str.contains("(?i)pass intercepted")
    )
    .then(pl.lit("fumble_pick"))
    .when(
        (pl.col("pass") == True)
        & t.str.contains(r"(?i)\bcomplete\b.*\b(?:lateral|lat\.)")
    )
    .then(pl.lit("lateral_catch"))
    .otherwise(None)
    .alias("family")
)
oracle = (
    df.with_columns(fam)
    .filter(pl.col("family").is_not_null())
    .with_columns(
        pl.lit(SEASON, dtype=pl.Int32).alias("season"),
        pl.col("game_id").cast(pl.Utf8),
        pl.col("id").cast(pl.Utf8),
    )
    .with_columns(
        pl.col("id")
        .replace_strict(CORE_V2, default=None, return_dtype=pl.Utf8)
        .alias("core_v2_play_type")
    )
    .rename(
        {
            "type.text": "sdv_play_type",
            "text": "play_text",
            "scoringPlay": "scoring_play",
            "start.down": "down",
            "start.distance": "distance",
            "start.yardsToEndzone": "yards_to_goal",
            "statYardage": "yards_gained",
        }
    )
    .sort("family", "game_id", "id")
)
got = dict(oracle.group_by("family").len().iter_rows())
assert got == EXPECTED, f"counts {got}, expected {EXPECTED}"
sacks = oracle.filter(pl.col("family") == "fumble_td_sack")["id"].to_list()
assert sorted(sacks) == sorted(CORE_V2), (
    "fumble_td_sack ids moved; re-read their core-v2 types"
)
oracle.write_parquet(
    OUT / "fumble_pass_oracle.parquet", compression="zstd", compression_level=22
)
print(
    datetime.date.today(), "polars", pl.__version__, "| oracle rows", oracle.height, got
)

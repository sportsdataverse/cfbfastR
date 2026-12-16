"""Capture cfbfastR's enforced-team oracle: the penalized team of a play that declines or offsets one foul and enforces
another, as sportsdataverse-py reads it (owner decision 2026-12-15: the team whose foul was ENFORCED is penalized).

Rows: every penalty-flagged row of the 2004-2026 `espn_cfb_pbp` release that is declined or offsetting and also
enforces a foul (sdv-py's `_penalty_enforced`). For each, sdv-py's `_penalty_team_text()` (the enforced foul's
clause) is resolved with its `_parse_penalty_team_side`; a clause it cannot resolve falls to the foul-label rule
(`penalty_detail` in `_DEFENSIVE_PENALTIES` -> defense, else offense), as `add_attribution_cols` does.
`expected_penalized_team` is that team, `release_penalty_team_id` the release's (the first-named team). The script
asserts the per-season counts of rows and of team changes it was written against.

Run from a sportsdataverse-py checkout carrying `_penalty_team_text` (sdv-py branch fix/cfb-penalty-enforced-team):

    uv run --project <sdv-py> python data-raw/parity_enforced_team_oracle.py

Env: `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet` from the sportsdataverse-data `espn_cfb_pbp` release;
missing seasons are downloaded there).
"""

import os
import pathlib
import urllib.request

import polars as pl
from sportsdataverse.cfb.cfb_pbp import (
    _parse_penalty_team_side,
    _penalty_enforced,
    _penalty_team_text,
)
from sportsdataverse.football.attribution import _DEFENSIVE_PENALTIES

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "cfb_pbp"))
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
SEASONS = range(2004, 2027)
NAMES = [
    "homeTeamAbbrev",
    "awayTeamAbbrev",
    "homeTeamName",
    "awayTeamName",
    "homeTeamNameAlt",
    "awayTeamNameAlt",
    "homeTeamMascot",
    "awayTeamMascot",
]
COLS = [
    "game_id",
    "id",
    "season",
    "orig_play_type",
    "text",
    "penalty_flag",
    "penalty_declined",
    "penalty_offset",
    "penalty_detail",
    "penalty_team_id",
    "pos_team_id",
    "def_pos_team_id",
    "homeTeamId",
    "awayTeamId",
    *NAMES,
]
# per season: (declined / offsetting rows that enforce another foul, rows whose penalized team changes)
EXPECTED = {
    "2005": [22, 0],
    "2006": [20, 0],
    "2007": [40, 4],
    "2008": [14, 0],
    "2009": [23, 0],
    "2010": [29, 0],
    "2011": [22, 1],
    "2012": [19, 1],
    "2013": [34, 0],
    "2014": [15, 0],
    "2015": [2, 0],
    "2016": [12, 0],
    "2017": [23, 0],
    "2018": [14, 1],
    "2019": [10, 0],
    "2020": [2, 0],
    "2021": [33, 0],
    "2022": [21, 0],
    "2023": [46, 0],
    "2024": [50, 0],
    "2025": [88, 4],
    "2026": [124, 1],
}


def release(season: int) -> pl.DataFrame:
    PBP.mkdir(parents=True, exist_ok=True)
    f = PBP / f"play_by_play_{season}.parquet"
    if not f.exists():
        part = f.with_suffix(
            ".part"
        )  # a failed download never leaves a file that looks whole
        urllib.request.urlretrieve(URL.format(season), part)
        part.replace(f)
    return pl.read_parquet(f, columns=COLS)


disposed = (pl.col("penalty_declined") == True) | (pl.col("penalty_offset") == True)  # noqa: E712
frames = []
for season in SEASONS:
    d = release(season).filter(
        (pl.col("penalty_flag") == True) & disposed & _penalty_enforced()
    )  # noqa: E712
    if d.is_empty():
        continue
    side = d.select(
        pl.struct([_penalty_team_text().alias("text"), *NAMES]).map_elements(
            _parse_penalty_team_side, return_dtype=pl.Utf8
        )
    ).to_series()
    d = d.with_columns(
        expected_penalized_team=pl.when(side == "home")
        .then(pl.col("homeTeamId"))
        .when(side == "away")
        .then(pl.col("awayTeamId"))
        .when(pl.col("penalty_detail").is_in(list(_DEFENSIVE_PENALTIES)))
        .then(pl.col("def_pos_team_id"))
        .otherwise(pl.col("pos_team_id"))
        .cast(pl.Int64),
        release_penalty_team_id=pl.col("penalty_team_id").cast(pl.Int64),
    ).drop("penalty_team_id", "penalty_detail")
    frames.append(d)
oracle = pl.concat(frames, how="diagonal_relaxed").with_columns(
    pl.col("season").cast(pl.Int32),
    pl.col("game_id").cast(pl.Utf8),
    pl.col("id").cast(pl.Utf8),
)
counts = {
    str(r["season"]): [r["rows"], r["changes"]]
    for r in oracle.group_by("season")
    .agg(
        rows=pl.len(),
        changes=(
            pl.col("expected_penalized_team") != pl.col("release_penalty_team_id")
        ).sum(),
    )
    .sort("season")
    .to_dicts()
}
print(counts, oracle.height)
if EXPECTED:
    assert counts == EXPECTED, counts
oracle.rename({"text": "play_text"}).sort("season", "game_id", "id").write_parquet(
    OUT / "enforced_team_oracle.parquet"
)

"""Capture cfbfastR's `yds_penalty` parity oracle: sportsdataverse-py's signed value on real 2006 / 2014 / 2025 games.

`yds_penalty` is the foul's enforced yards, signed by the fouling side in the offense's frame (owner, 2026-12-15):
positive when the penalized team is the defense, negative when it is the offense. Both libraries read the yards
from the text the same way (sdv-py's #1544: "N yards, accepted" first, else the first "N yards" after "Penalty",
else "(N Yards)"), give a declined / offsetting foul 0 unless the text enforces another (`_penalty_enforced`),
and drop a magnitude above 25 yards (50 before 2014) as a mis-parse.

The games (`GAMES`): for each season, the first two (by game id) of the `espn_cfb_pbp` release that carried a row of
each family below, plus the season's first four, pinned so a re-capture reads the same ones. Every penalty-flagged row of those games is kept. sportsdataverse-py's
`CFBPlayProcess` runs on each game's ESPN summary payload as banked in cfbfastR-cfb-raw (`cfb/json/raw/`), offline,
so the oracle is the code's output today, not the release's; the script asserts that its magnitudes equal the
release's (the release was built 2026-12-14 with the same readers, unsigned), and the family counts it was written
against.

Families (`family`, first match wins): `over_cap` (no yards: the stated number is no enforcement),
`declined_enforced` (declined / offsetting, yet another foul enforced), `offsetting`, `declined`, `text_negative`
(the text prints "(-N Yards)"), `penalty_typed_pass` (ESPN typed a pass "Penalty"), `offense` / `defense` (who
fouled, nonzero yards), `other`.

Run from a sportsdataverse-py checkout carrying the signed `yds_penalty` (sdv-py branch fix/cfb-yds-penalty-signed):

    uv run --project <sdv-py> python data-raw/parity_yds_penalty_oracle.py

Env: `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet` from the sportsdataverse-data `espn_cfb_pbp`
release; missing seasons are downloaded there), `CFB_RAW_JSON_DIR` (cfbfastR-cfb-raw's `cfb/json/raw`).
"""

import json
import os
import pathlib
import urllib.request
import warnings

import polars as pl
from sportsdataverse.cfb.cfb_pbp import CFBPlayProcess

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "cfb_pbp"))
RAW = pathlib.Path(os.environ["CFB_RAW_JSON_DIR"])
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
# picked from the 2026-12-14 release: the first four games of each season, plus the first two with a row of each family
GAMES = {
    2006: [262430009, 262430021, 262430041, 262430066, 262450002, 262450059, 262450099, 262450142, 262450153, 262450167, 262450245, 262450277],
    2014: [400547640, 400547641, 400547642, 400547643, 400547644, 400547646, 400547647, 400547651, 400547662, 400547667, 400547739],
    2025: [401752665, 401752666, 401752667, 401752668, 401752674, 401752675, 401752682, 401752684, 401752687, 401752692],
}
SEASONS = [2006, 2014, 2025]
EXPECTED = {
    "2006/declined": 7,
    "2006/declined_enforced": 2,
    "2006/defense": 51,
    "2006/offense": 80,
    "2006/offsetting": 3,
    "2006/other": 4,
    "2006/over_cap": 4,
    "2006/penalty_typed_pass": 10,
    "2014/declined": 9,
    "2014/declined_enforced": 2,
    "2014/defense": 44,
    "2014/offense": 61,
    "2014/offsetting": 2,
    "2014/other": 3,
    "2014/over_cap": 10,
    "2014/penalty_typed_pass": 33,
    "2014/text_negative": 40,
    "2025/declined": 8,
    "2025/declined_enforced": 2,
    "2025/defense": 25,
    "2025/offense": 49,
    "2025/offsetting": 2,
    "2025/other": 2,
    "2025/over_cap": 3,
    "2025/penalty_typed_pass": 36,
    "2025/text_negative": 11,
}
IN_COLS = [
    "game_id",
    "id",
    "season",
    "orig_play_type",
    "text",
    "period.number",
    "start.down",
    "start.distance",
    "start.yardsToEndzone",
    "statYardage",
    "change_of_poss",
    "homeTeamId",
    "awayTeamId",
    "homeTeamName",
    "awayTeamName",
    "homeTeamMascot",
    "awayTeamMascot",
    "homeTeamAbbrev",
    "awayTeamAbbrev",
    "homeTeamNameAlt",
    "awayTeamNameAlt",
]
OUT_COLS = [
    "yds_penalty",
    "penalty_yards_signed",
    "penalized_team",
    "pos_team",
    "def_pos_team",
]

t = pl.col("text").fill_null("")
y = pl.col("yds_penalty")
declined_or_offset = (pl.col("penalty_declined") == True) | (
    pl.col("penalty_offset") == True
)  # noqa: E712
FAMILY = (
    pl.when(y.is_null())
    .then(pl.lit("over_cap"))
    .when(declined_or_offset & (y != 0))
    .then(pl.lit("declined_enforced"))
    .when(pl.col("penalty_offset") == True)  # noqa: E712
    .then(pl.lit("offsetting"))
    .when(pl.col("penalty_declined") == True)  # noqa: E712
    .then(pl.lit("declined"))
    .when(t.str.contains(r"\(-\d{1,3} (?i:yards?)\)"))
    .then(pl.lit("text_negative"))
    .when((pl.col("orig_play_type") == "Penalty") & t.str.contains(r"(?i)\bpass\b"))
    .then(pl.lit("penalty_typed_pass"))
    .when((y != 0) & (pl.col("penalized_team") == pl.col("pos_team")))
    .then(pl.lit("offense"))
    .when((y != 0) & (pl.col("penalized_team") == pl.col("def_pos_team")))
    .then(pl.lit("defense"))
    .otherwise(pl.lit("other"))
    .alias("family")
)


def release(season: int) -> pl.DataFrame:
    PBP.mkdir(parents=True, exist_ok=True)
    f = PBP / f"play_by_play_{season}.parquet"
    if not f.exists():
        part = f.with_suffix(
            ".part"
        )  # a failed download never leaves a file that looks whole
        urllib.request.urlretrieve(URL.format(season), part)
        part.replace(f)
    cols = [
        "game_id",
        "id",
        "orig_play_type",
        "text",
        "penalty_flag",
        "penalty_declined",
        "penalty_offset",
    ]
    cols += ["yds_penalty", "penalty_team_id", "pos_team_id", "def_pos_team_id"]
    return (
        pl.read_parquet(f, columns=cols)
        .filter(pl.col("penalty_flag") == True)  # noqa: E712
        .rename(
            {
                "penalty_team_id": "penalized_team",
                "pos_team_id": "pos_team",
                "def_pos_team_id": "def_pos_team",
            }
        )
        .with_columns(pl.col("game_id").cast(pl.Int64), pl.col("id").cast(pl.Int64))
    )


def processed(game_id: int) -> pl.DataFrame:
    summary = json.loads((RAW / f"{game_id}.json").read_text(encoding="utf-8"))
    proc = CFBPlayProcess(gameId=game_id, join_participants=False)
    proc.espn_cfb_pbp(summary=summary)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        proc.run_processing_pipeline()
    return proc.plays_frame


frames = []
for season in SEASONS:
    rel = release(season).with_columns(FAMILY)
    for gid in GAMES[season]:
        pf = processed(gid).filter(pl.col("penalty_flag") == True)  # noqa: E712
        pf = pf.select(
            *[pl.col(c) for c in IN_COLS if c in pf.columns],
            *[pl.col(c).cast(pl.Int64) for c in OUT_COLS],
            "penalty_declined",
            "penalty_offset",
        ).with_columns(pl.col("game_id").cast(pl.Int64), pl.col("id").cast(pl.Int64))
        frames.append(
            pf.join(
                rel.select(
                    "id", "family", pl.col("yds_penalty").alias("release_yds_penalty")
                ),
                on="id",
                how="left",
            )
        )
oracle = pl.concat(frames, how="diagonal_relaxed").with_columns(
    pl.col("season").cast(pl.Int32)
)

# sdv-py's magnitudes today are the release's (only the sign is new); a row the release does not hold is reported
missing = oracle.filter(pl.col("family").is_null())
assert missing.height == 0, missing.select("id", "text").head()
moved = oracle.filter(
    ~(
        (pl.col("yds_penalty").is_null() & pl.col("release_yds_penalty").is_null())
        | (
            pl.col("yds_penalty").abs() == pl.col("release_yds_penalty").abs()
        ).fill_null(False)
    )
)
assert moved.height == 0, moved.select(
    "id", "yds_penalty", "release_yds_penalty", "text"
).head()
# the sign is the fouling side's, on every row that moves yards
nz = oracle.filter(pl.col("yds_penalty").fill_null(0) != 0)
sign = pl.when(pl.col("penalized_team") == pl.col("def_pos_team")).then(1).otherwise(-1)
assert (nz["yds_penalty"].sign() == nz.select(sign).to_series()).all()

counts = {
    f"{r['season']}/{r['family']}": r["len"]
    for r in oracle.group_by("season", "family")
    .len()
    .sort("season", "family")
    .to_dicts()
}
print(counts, oracle.height)
if EXPECTED:
    assert counts == EXPECTED, counts

oracle.rename({"text": "play_text"}).with_columns(
    pl.col("game_id").cast(pl.Utf8), pl.col("id").cast(pl.Utf8)
).sort("season", "game_id", "id").write_parquet(OUT / "yds_penalty_oracle.parquet")

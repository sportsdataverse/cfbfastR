"""Re-capture cfbfastR's pass_depth / pass_direction parity oracles from sdv-py's football/espn_text.py.

sportsdataverse-py #1355 anchored both columns on ESPN's charted-pass phrase, "pass [complete |
incomplete ][short | deep ][up the | to the | across the ]left|middle|right" (`PASS_DEPTH_RE`,
`PASS_DIRECTION_RE`), where the older patterns took any whitespace-bounded "short" / "deep" /
"left" / "middle" / "right" in the text. `CFBPlayProcess` gates both on `pass == True`.

1. Rewrites `pass_depth__out` and `pass_direction__out` in `direction_oracle.parquet` (the 60-game
   offline corpus) with the anchored patterns, gated the same way, and prints how many rows moved.
   No other column of that file is touched.
2. Writes `pass_direction_oracle.parquet` from the espn_cfb_pbp release seasons below. Of the
   pass-typed rows whose text names short, deep, left, middle or right in any case (the only rows
   either pattern can read), it keeps every row #1355 moves and a seeded sample of the rest, with
   the pre-#1355 values recomputed from the text with the old loose patterns as
   `pass_depth__old` / `pass_direction__old` and sdv-py's as `__out`. Recomputing the old values
   rather than reading the release columns keeps the moved rows findable after a rebuild.

Env: `SDV_PY_ROOT` (sdv-py checkout; only `sportsdataverse/football/espn_text.py` is loaded, so the
package's heavy imports are skipped), `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet` from the
sportsdataverse-data `espn_cfb_pbp` release; missing seasons are downloaded there).
"""

import datetime, importlib.util, os, pathlib, subprocess, urllib.request
import polars as pl

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
spec = importlib.util.spec_from_file_location(
    "espn_text", f"{SDV_PY}/sportsdataverse/football/espn_text.py"
)
espn_text = importlib.util.module_from_spec(spec)
spec.loader.exec_module(espn_text)
PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "cfb_pbp"))
OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
SEASONS = [2004, 2012]  # the two seasons with the most rows #1355 moves
KEEP_UNMOVED = 1500  # per season, sampled; every moved row is kept
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
OLD_DEPTH = r"\s(short|deep)\s"
OLD_DIRECTION = r"\s(left|middle|right)\s"


def gated(pattern):
    return (
        pl.when(pl.col("pass") == True)
        .then(pl.col("text").str.extract(pattern, 1))
        .otherwise(None)
    )


# 1. the offline corpus
d = pl.read_parquet(OUT / "direction_oracle.parquet")
new = d.with_columns(
    gated(espn_text.PASS_DEPTH_RE).alias("pass_depth__out"),
    gated(espn_text.PASS_DIRECTION_RE).alias("pass_direction__out"),
)
for col in ("pass_depth__out", "pass_direction__out"):
    print(
        "direction_oracle",
        col,
        "rows moved:",
        d.filter(d[col].ne_missing(new[col])).height,
    )
new.write_parquet(
    OUT / "direction_oracle.parquet", compression="zstd", compression_level=22
)

# 2. release text
moved = pl.col("pass_depth__old").ne_missing(pl.col("pass_depth__out")) | pl.col(
    "pass_direction__old"
).ne_missing(pl.col("pass_direction__out"))
frames = []
PBP.mkdir(parents=True, exist_ok=True)
for season in SEASONS:
    f = PBP / f"play_by_play_{season}.parquet"
    if not f.exists():
        urllib.request.urlretrieve(URL.format(season), f)
    df = pl.read_parquet(f, columns=["game_id", "id", "text", "pass"])
    df = df.filter(
        (pl.col("pass") == True)
        & pl.col("text").str.contains(r"(?i)short|deep|left|middle|right")
    ).select(
        pl.lit(season, dtype=pl.Int32).alias("season"),
        pl.col("game_id").cast(pl.Utf8),
        pl.col("id").cast(pl.Utf8),
        pl.col("text").cast(pl.Utf8),
        pl.col("pass").cast(pl.Boolean),
        pl.col("text").str.extract(OLD_DEPTH, 1).alias("pass_depth__old"),
        pl.col("text").str.extract(OLD_DIRECTION, 1).alias("pass_direction__old"),
        pl.col("text").str.extract(espn_text.PASS_DEPTH_RE, 1).alias("pass_depth__out"),
        pl.col("text")
        .str.extract(espn_text.PASS_DIRECTION_RE, 1)
        .alias("pass_direction__out"),
    )
    rest = df.filter(~moved).sort("id")
    frames.append(df.filter(moved))
    frames.append(rest.sample(min(KEEP_UNMOVED, rest.height), seed=1355))
oracle = pl.concat(frames).sort("season", "game_id", "id")
oracle.write_parquet(
    OUT / "pass_direction_oracle.parquet", compression="zstd", compression_level=22
)
sha = (
    subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"])
    .decode()
    .strip()
)
print(datetime.date.today(), "sdv-py", sha, "| oracle rows", oracle.height)
print(
    oracle.group_by("season")
    .agg(
        rows=pl.len(),
        moved=moved.sum(),
        depth_moved=pl.col("pass_depth__old")
        .ne_missing(pl.col("pass_depth__out"))
        .sum(),
        direction_moved=pl.col("pass_direction__old")
        .ne_missing(pl.col("pass_direction__out"))
        .sum(),
        direction_read=pl.col("pass_direction__out").is_not_null().sum(),
    )
    .sort("season")
)

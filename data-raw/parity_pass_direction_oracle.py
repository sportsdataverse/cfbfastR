"""Re-capture cfbfastR's pass_depth / pass_direction parity oracles from sdv-py's football/espn_text.py.

sportsdataverse-py #1355 anchored both columns on ESPN's charted-pass phrase, "pass [complete |
incomplete ][short | deep ][up the | to the | across the ]left|middle|right" (`PASS_DEPTH_RE`,
`PASS_DIRECTION_RE`), where the older patterns took any whitespace-bounded "short" / "deep" /
"left" / "middle" / "right" in the text. `CFBPlayProcess` gates both on `pass == True`.

This script applies sdv-py's two patterns to the text with polars (Rust regex); it does not run
`CFBPlayProcess`. What the oracle pins is that R's ICU engine reads the patterns as Rust does, on
real text, under the same `pass` gate. Step 2 also asserts that the release's own `pass_depth` /
`pass_direction` columns (written by sdv-py's real pipeline) equal the gated patterns on every row
of each season it reads, so the oracle matches the real code path too.

1. Rewrites `pass_depth__out` and `pass_direction__out` in `direction_oracle.parquet` (the 60-game
   offline corpus) with the gated patterns, and prints how many rows moved. No other column of
   that file is touched.
2. Writes `pass_direction_oracle.parquet` from the espn_cfb_pbp release seasons below. Of the rows
   whose text names short, deep, left, middle or right in any case (the only rows either pattern
   can read), it keeps every pass row #1355 moves, a sample of the unmoved pass rows, a sample of
   non-pass rows, and every pass row with no text. The pre-#1355 values are recomputed from the
   text with the old loose patterns as `pass_depth__old` / `pass_direction__old`, and sdv-py's
   patterns give `__out`. Recomputing the old values rather than reading the release columns keeps
   the moved rows findable after a rebuild. Samples are the rows with the smallest md5 of their
   play id, so a polars upgrade does not change which rows are kept.

Env: `SDV_PY_ROOT` (sdv-py checkout; only `sportsdataverse/football/espn_text.py` is loaded, so the
package's heavy imports are skipped; the default is the droplet path, on Windows pass the local
`sdv-py` checkout), `CFB_PBP_DIR` (folder of `play_by_play_<season>.parquet` from the
sportsdataverse-data `espn_cfb_pbp` release; missing seasons are downloaded there).
"""

import datetime
import hashlib
import importlib.util
import os
import pathlib
import subprocess
import urllib.request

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
# 2004 and 2012 have the most rows #1355 moves; 2025 is the charted-pass era, where
# almost every pass names a depth and a direction.
SEASONS = [2004, 2012, 2025]
KEEP_UNMOVED = 1500  # pass rows per season, sampled; every moved row is kept
KEEP_NON_PASS = 200  # non-pass rows per season, sampled
# Release rows whose final `pass` is FALSE but that carry a depth / direction: pass-typed snaps
# ruled NO PLAY (accepted or offsetting fouls). sdv-py reads both columns in
# `__add_play_category_flags` and clears `pass` later, in `_erase_no_play_snap` (called from
# `_credit_to_spot_of_foul`). Pinned per season so a release built without the gate fails.
NO_PLAY_WITH_VALUE = {2004: 0, 2012: 0, 2025: 43}
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"
OLD_DEPTH = r"\s(short|deep)\s"
OLD_DIRECTION = r"\s(left|middle|right)\s"
WORDS = r"(?i)short|deep|left|middle|right"
IS_PASS = pl.col("pass").eq(True)


def gated(pattern):
    return pl.when(IS_PASS).then(pl.col("text").str.extract(pattern, 1)).otherwise(None)


def first_by_md5(df, n):
    """The n rows with the smallest md5 of their play id: stable across polars versions."""
    key = df["id"].map_elements(
        lambda s: hashlib.md5(s.encode()).hexdigest(), return_dtype=pl.Utf8
    )
    return df.with_columns(key.alias("_k")).sort("_k").head(n).drop("_k")


# 1. the offline corpus. A re-run after the 2026-12-15 capture prints 0 moved: the file already
#    holds the anchored values (that capture moved 26 pass_direction__out rows).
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
        part = f.with_suffix(".part")  # a failed download never leaves a file that looks whole
        urllib.request.urlretrieve(URL.format(season), part)
        part.replace(f)
    raw = pl.read_parquet(
        f,
        columns=["game_id", "id", "text", "pass", "pass_depth", "pass_direction", "air_yards"],
    )
    df = raw.select(
        pl.lit(season, dtype=pl.Int32).alias("season"),
        pl.col("game_id").cast(pl.Utf8),
        pl.col("id").cast(pl.Utf8),
        pl.col("text").cast(pl.Utf8),
        pl.col("pass").cast(pl.Boolean),
        gated(OLD_DEPTH).alias("pass_depth__old"),
        gated(OLD_DIRECTION).alias("pass_direction__old"),
        gated(espn_text.PASS_DEPTH_RE).alias("pass_depth__out"),
        gated(espn_text.PASS_DIRECTION_RE).alias("pass_direction__out"),
        pl.col("pass_depth").cast(pl.Utf8).alias("_release_depth"),
        pl.col("pass_direction").cast(pl.Utf8).alias("_release_direction"),
        pl.col("air_yards").alias("_air_yards"),
    )
    # The release (sdv-py's real pipeline) must agree with the patterns: on every pass row,
    # and wherever it set a value. A value on a non-pass row must be one of the NO PLAY snaps
    # above, and their count is pinned.
    for pattern, rel in (
        (espn_text.PASS_DEPTH_RE, "_release_depth"),
        (espn_text.PASS_DIRECTION_RE, "_release_direction"),
    ):
        read = pl.col("text").str.extract(pattern, 1)
        bad = df.filter(
            pl.col(rel).ne_missing(read)
            & (IS_PASS.fill_null(False) | pl.col(rel).is_not_null())
        ).height
        assert bad == 0, f"{season}: {bad} rows where the release's {rel[9:]} differs"
        off_gate = df.filter(~IS_PASS.fill_null(False) & pl.col(rel).is_not_null())
        assert off_gate.height == NO_PLAY_WITH_VALUE[season], (
            f"{season}: {off_gate.height} non-pass rows carry a {rel[9:]}"
        )
        assert off_gate["text"].str.contains("NO PLAY").all(), f"{season}: {rel[9:]} off the gate"
    # cp / cpoe read pass_direction only where air_yards is present: count the moved rows that have it
    print(season, "moved rows with air_yards:", df.filter(moved & pl.col("_air_yards").is_not_null()).height)
    df = df.drop("_release_depth", "_release_direction", "_air_yards")
    words = pl.col("text").str.contains(WORDS).fill_null(False)
    passes = df.filter(IS_PASS & words)
    frames.append(passes.filter(moved))
    frames.append(first_by_md5(passes.filter(~moved), KEEP_UNMOVED))
    frames.append(
        first_by_md5(df.filter(~IS_PASS.fill_null(False) & words), KEEP_NON_PASS)
    )
    frames.append(df.filter(IS_PASS & pl.col("text").is_null()))
oracle = pl.concat(frames).unique(maintain_order=True).sort("season", "game_id", "id")
oracle.write_parquet(
    OUT / "pass_direction_oracle.parquet", compression="zstd", compression_level=22
)
sha = (
    subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"])
    .decode()
    .strip()
)
print(
    datetime.date.today(),
    "sdv-py",
    sha,
    "polars",
    pl.__version__,
    "| oracle rows",
    oracle.height,
)
with pl.Config(tbl_cols=-1, tbl_width_chars=200):
    print(
        oracle.group_by("season")
        .agg(
            rows=pl.len(),
            non_pass=(~IS_PASS.fill_null(False)).sum(),
            no_text=pl.col("text").is_null().sum(),
            depth_moved=pl.col("pass_depth__old")
            .ne_missing(pl.col("pass_depth__out"))
            .sum(),
            direction_moved=pl.col("pass_direction__old")
            .ne_missing(pl.col("pass_direction__out"))
            .sum(),
            depth_read=pl.col("pass_depth__out").is_not_null().sum(),
            direction_read=pl.col("pass_direction__out").is_not_null().sum(),
        )
        .sort("season")
    )

"""Re-capture cfbfastR's kickoff-end and fumbler-name parity oracle from sdv-py (offline).

Runs sdv-py's own text rules on real ESPN play texts from the released espn_cfb_pbp files:

* ``kind = "fumble"``: ``_fumbler_name()`` with no fragment to fall back on (``fumbler``) and with
  the fragment "Zz Frag" (``fumbler_frag``), so a row shows whether the fallback is allowed.
* ``kind = "kick"``: ``_is_fair_catch()``, ``_fair_catch_spot()`` and the yards to the end zone after
  a touchback at the 25 (``end``), which a flag enforced after the touchback moves.

From each season: 200 distinct fumble texts, every kickoff fair-caught beyond the 25, and 60
kickoffs with a penalty in the text. Rows are drawn by the text's SHA-1, so a re-capture on the
same files picks the same ones.

    python data-raw/parity_kick_fumbler_text_oracle.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout), ``CFB_PBP_DIR`` (``play_by_play_{season}.parquet`` from the
``espn_cfb_pbp`` release). Do not hand-edit the output.
"""

import gzip, hashlib, os, pathlib, subprocess, sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import polars as pl
from sportsdataverse.cfb._yardage import _is_fair_catch
from sportsdataverse.cfb.cfb_pbp import (
    _KICK_PENALTY_ENFORCED_RE,
    _fair_catch_spot,
    _fumbler_name,
    _last_spot_number,
)

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "."))
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests/testthat/fixtures/parity"
SEASONS = [2005, 2009, 2013, 2016, 2019, 2022, 2025]
TEXT = pl.col("text")


def drawn(df, n=None):
    key = pl.Series("_k", [hashlib.sha1(t.encode()).hexdigest() for t in df["text"]], dtype=pl.Utf8)
    df = df.with_columns(key).sort("_k").drop("_k")
    return df if n is None else df.head(n)


def season_rows(season):
    texts = pl.scan_parquet(PBP / f"play_by_play_{season}.parquet").select("text").drop_nulls().unique().collect()
    fumbles = drawn(texts.filter(TEXT.str.contains("(?i)fumbl")), 200).with_columns(
        kind=pl.lit("fumble"),
        fumbler=_fumbler_name(TEXT, pl.lit(None, pl.Utf8)),
        fumbler_frag=_fumbler_name(TEXT, pl.lit("Zz Frag")),
    )
    kicks = texts.filter(TEXT.str.contains("(?i)kickoff"))
    kicks = pl.concat(
        [
            drawn(kicks.filter(_is_fair_catch() & (_fair_catch_spot() > 25))),
            drawn(kicks.filter(TEXT.str.contains("(?i)penalty") & (_is_fair_catch() | TEXT.str.contains("(?i)touchback"))), 60),
        ]
    ).unique(maintain_order=True)
    # sdv-py's end-spot rule for a kickoff touchback (__add_yardage_cols), its season spot fixed at the 25
    moved = (
        TEXT.str.contains(_KICK_PENALTY_ENFORCED_RE)
        & ~TEXT.str.contains(r"(?i)\bno play\b")
        & _last_spot_number().is_not_null()
    )
    kicks = kicks.with_columns(
        kind=pl.lit("kick"),
        fair_catch=_is_fair_catch(),
        spot=_fair_catch_spot(),
        end=pl.when(moved).then(100 - _last_spot_number()).otherwise(75),
    )
    return pl.concat([fumbles, kicks], how="diagonal").with_columns(season=pl.lit(season))


oracle = pl.concat([season_rows(s) for s in SEASONS], how="diagonal").select(
    "season", "kind", "text", "fumbler", "fumbler_frag", "fair_catch", "spot", "end"
)
# mtime=0 keeps the gzip bytes stable across re-captures
with gzip.GzipFile(OUT / "kick_fumbler_text_oracle.csv.gz", "wb", compresslevel=9, mtime=0) as fh:
    oracle.write_csv(fh)
sha = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short=10", "HEAD"]).decode().strip()
print(oracle.group_by("season", "kind").len().sort("season", "kind"), "sdv-py", sha)

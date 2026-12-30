"""Re-capture cfbfastR's compound-surname and repeated-pass parity oracle from sdv-py (offline).

Runs sdv-py's `_fumbler_name()` and `_recovery_name()` on real ESPN play texts from the released
espn_cfb_pbp files of 2004 onward. Every distinct fumble text is kept that

* holds a surname particle before a capital ("Jayden de Laura"), so
  both the names that need one and the texts where it belongs to someone else are pinned; or
* tells the pass again after the recovery ("recovered by NMSU Chris Bellamy PAVIA, Diego pass").

`fumbler` has no fragment to fall back on and `fumbler_frag` has "Zz Frag", as in
`parity_kick_fumbler_text_oracle.py`. `recoverer` is filled on the repeated texts only
(`repeated` true): cfbfastR's recoverer keeps the school's code elsewhere, sdv-py's does not.

    python data-raw/parity_compound_names_oracle.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout), ``CFB_PBP_DIR`` (``play_by_play_{season}.parquet`` from the
``espn_cfb_pbp`` release). Do not hand-edit the output.
"""

import os, pathlib, subprocess, sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import polars as pl
from sportsdataverse.cfb.cfb_pbp import (
    _REPEATED_PASS,
    _fumble_recovery_name_expr,
    _fumbler_name,
    _recovery_name,
)

PBP = pathlib.Path(os.environ.get("CFB_PBP_DIR", "."))
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests/testthat/fixtures/parity"
SEASONS = range(2004, 2027)
TEXT = pl.col("text")
PARTICLE = r"\b(?:de|de la|del|van|von) [A-Z]"

rows = pl.concat(
    pl.scan_parquet(PBP / f"play_by_play_{s}.parquet")
    .select(pl.lit(s).alias("season"), pl.col("id").cast(pl.Utf8).alias("play_id"), "type.text", "text")
    .filter(TEXT.str.contains("(?i)fumble") & (TEXT.str.contains(PARTICLE) | TEXT.str.contains(_REPEATED_PASS)))
    .collect()
    for s in SEASONS
)
oracle = (
    rows.unique("text", keep="first", maintain_order=True)
    .with_columns(
        repeated=TEXT.str.contains(_REPEATED_PASS),
        fumbler=_fumbler_name(TEXT, pl.lit(None, pl.Utf8)),
        fumbler_frag=_fumbler_name(TEXT, pl.lit("Zz Frag")),
        fumble_recovered_player=_fumble_recovery_name_expr(),
    )
    .with_columns(recoverer=pl.when("repeated").then(_recovery_name()))
    .sort("season", "play_id")
    .select("season", "play_id", "type.text", "text", "repeated", "fumbler", "fumbler_frag", "recoverer")
)
oracle.write_csv(OUT / "compound_names_text_oracle.csv")
sha = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short=10", "HEAD"]).decode().strip()
print(oracle.group_by("season", "repeated").len().sort("season"), oracle.height, "sdv-py", sha)

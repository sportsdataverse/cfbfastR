"""Re-capture cfbfastR's rush_direction parity oracles from sdv-py's football/espn_text.py.

1. Checks `rush_direction__out` in `direction_oracle.parquet` (the 60-game offline corpus) against
   sdv-py's clause-anchored `rush_direction` (sportsdataverse-py #1662), gated on `rush == True`, the
   way `CFBPlayProcess` gates it, and prints how many rows would change (0 at 76420aa4935).
2. Writes `rush_direction_oracle.parquet`: every rush-typed row of the espn_cfb_pbp release seasons
   below whose text names "left", "middle" or "right" in any case (the only rows that can read a
   direction), with the pre-#1662 value as `rush_direction__old`. That value is recomputed from the
   text with the old loose pattern (`\s(left|middle|right)\s`), not read from the release, so a
   re-capture after the release is rebuilt still shows the five changed rows.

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
SEASONS = [2012, 2024]  # the two seasons #1662 changed (3 + 2 rows)
URL = "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_cfb_pbp/play_by_play_{}.parquet"

# 1. the offline corpus: a check only. Its values do not change under #1662, so it is not rewritten.
d = pl.read_parquet(OUT / "direction_oracle.parquet")
new = pl.when(pl.col("rush") == True).then(espn_text.rush_direction("text")).otherwise(None)
moved = d.filter(pl.col("rush_direction__out").ne_missing(new)).height
print("direction_oracle rows whose rush_direction__out would change:", moved)

# 2. release text
frames = []
PBP.mkdir(parents=True, exist_ok=True)
for season in SEASONS:
    f = PBP / f"play_by_play_{season}.parquet"
    if not f.exists():
        urllib.request.urlretrieve(URL.format(season), f)
    df = pl.read_parquet(f, columns=["game_id", "id", "text", "rush"])
    df = df.filter(
        (pl.col("rush") == True) & pl.col("text").str.contains(r"(?i)left|middle|right")
    )
    frames.append(
        df.select(
            pl.lit(season, dtype=pl.Int32).alias("season"),
            pl.col("game_id").cast(pl.Utf8),
            pl.col("id").cast(pl.Utf8),
            pl.col("text").cast(pl.Utf8),
            pl.col("rush").cast(pl.Boolean),
            pl.col("text")
            .str.extract(r"\s(left|middle|right)\s", 1)
            .alias("rush_direction__old"),
            espn_text.rush_direction("text").alias("rush_direction__out"),
        )
    )
oracle = pl.concat(frames)
oracle.write_parquet(
    OUT / "rush_direction_oracle.parquet", compression="zstd", compression_level=22
)
sha = (
    subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "--short", "HEAD"])
    .decode()
    .strip()
)
changed = oracle.filter(
    pl.col("rush_direction__old").ne_missing(pl.col("rush_direction__out"))
)
print(
    datetime.date.today(),
    "sdv-py",
    sha,
    "| corpus rush rows",
    d["rush"].sum(),
    "| release rows",
    oracle.height,
    "changed",
    changed.height,
)
print(
    changed.select(
        "season", "game_id", "rush_direction__old", "rush_direction__out", "text"
    )
)

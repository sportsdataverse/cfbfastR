"""Re-capture cfbfastR's xQBR parity oracle from sdv-py (offline, raw payloads on disk).

Runs ``CFBPlayProcess.run_processing_pipeline()`` on banked ESPN summaries and writes two files:

* ``qbr_pbp.csv.gz`` -- every play of each game as sdv-py processed it, under cfbfastR's column
  names: the columns ``create_qbr()`` reads, the play type / text / spot it derives scrimmage
  plays from, and sdv-py's own ``sp`` / ``kneel_down`` / ``scrimmage_play`` flags.
* ``qbr_oracle.csv`` -- sdv-py's per-quarterback per-game QBR components (``qbr_epa``,
  ``sack_epa``, ``pass_epa``, ``rush_epa``, ``pen_epa``) read from the ``"pass"`` table of its own
  box score (``advBoxScore``), i.e. averaged over its scrimmage plays.

``test-parity_qbr.R`` replays ``create_qbr()`` on the plays and compares.

    python data-raw/parity_qbr_oracle.py

Env: ``SDV_PY_ROOT`` (sdv-py checkout), ``CFB_RAW_JSON`` (cfbfastR-cfb-raw ``cfb/json/raw``).
Do not hand-edit the output.
"""

import datetime, gzip, os, pathlib, re, subprocess, sys

SDV_PY = os.environ.get("SDV_PY_ROOT", "/mnt/sdv_repos/sportsdataverse-py")
sys.path.insert(0, SDV_PY)
import polars as pl
from sportsdataverse.cfb import CFBPlayProcess

RAW = os.environ.get("CFB_RAW_JSON", "/mnt/sdv_repos/cfbfastR-cfb-raw/cfb/json/raw")
FIX = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "parity"
)
GAMES = [401110831, 401282116, 401752667, 401752740, 401520256]
# Games captured with ESPN's participants joined: only then does sdv-py name the rusher
# on a "takes a knee", so a quarterback's victory-formation kneel reaches his QBR row.
JOIN_PARTICIPANTS = {401752740, 401520256}

# published column -> cfbfastR column
PBP_COLS = {
    "id": "id_play",
    "season": "season",
    "type.text": "play_type",
    "text": "play_text",
    "start.adj_TimeSecsRem": "adj_TimeSecsRem",
    "pos_team": "pos_team",
    "passer_player_name": "passer_player_name",
    "rusher_player_name": "rusher_player_name",
    "pass": "pass",
    "rush": "rush",
    "sack_vec": "sack_vec",
    "fumble_vec": "fumble_vec",
    "penalty_flag": "penalty_flag",
    "kickoff_play": "kickoff_play",
    "punt": "punt",
    "fg_attempt": "fg_attempt",
    "sp": "sp",
    "kneel_down": "kneel_down",
    "scrimmage_play": "scrimmage_play",
    "EPA": "EPA",
    "home_wp_before": "home_wp_before",
}
FLAGS = [
    "pass",
    "rush",
    "sack_vec",
    "fumble_vec",
    "penalty_flag",
    "kickoff_play",
    "punt",
    "fg_attempt",
    "sp",
    "kneel_down",
    "scrimmage_play",
]
COMPONENTS = ["qbr_epa", "sack_epa", "pass_epa", "rush_epa", "pen_epa"]


def game_frames(gid):
    p = CFBPlayProcess(gameId=gid, path_to_json=RAW)
    p.join_participants = gid in JOIN_PARTICIPANTS
    p.cfb_pbp_disk()
    out = p.run_processing_pipeline()
    plays = out["plays"]
    pbp = (
        pl.DataFrame(
            [{c: r.get(c) for c in PBP_COLS} for r in plays], infer_schema_length=None
        )
        .select([pl.col(k).alias(v) for k, v in PBP_COLS.items()])
        .with_columns(
            pl.lit(str(gid)).alias("game_id"),
            pl.col("id_play").cast(pl.Utf8),
            pl.col("pos_team").cast(pl.Utf8),
            *[pl.col(c).cast(pl.Boolean).fill_null(False).cast(pl.Int8) for c in FLAGS],
        )
    )
    box = pl.DataFrame(out["advBoxScore"]["pass"], infer_schema_length=None)
    oracle = box.select(
        pl.lit(str(gid)).alias("game_id"),
        pl.col("pos_team").cast(pl.Utf8),
        pl.col("passer_player_name").alias("athlete_name"),
        *[pl.col(c).cast(pl.Float64).fill_nan(None) for c in COMPONENTS],
    )
    lead = ["game_id", "id_play"]
    return pbp.select(lead + [c for c in pbp.columns if c not in lead]), oracle


def main():
    pbps, oracles = [], []
    for gid in GAMES:
        pbp, oracle = game_frames(gid)
        pbps.append(pbp)
        oracles.append(oracle)
    pbp = pl.concat(pbps, how="diagonal_relaxed")
    oracle = pl.concat(oracles, how="diagonal_relaxed").sort(
        ["game_id", "pos_team", "athlete_name"]
    )
    with gzip.GzipFile(FIX / "qbr_pbp.csv.gz", "wb", compresslevel=9, mtime=0) as fh:
        pbp.write_csv(fh)
    oracle.write_csv(FIX / "qbr_oracle.csv")
    sha = (
        subprocess.check_output(
            ["git", "-C", SDV_PY, "describe", "--always", "--dirty", "--abbrev=10"]
        )
        .decode()
        .strip()
    )
    print("games", GAMES, "plays", pbp.height, "qbs", oracle.height, "sdv-py", sha)
    section = f"""`qbr_pbp.csv.gz` + `qbr_oracle.csv` — captured {datetime.date.today()} from sportsdataverse-py `{sha}`
(`CFBPlayProcess.run_processing_pipeline()` run offline on the ESPN summary payloads banked in
cfbfastR-cfb-raw `cfb/json/raw/`) for games {", ".join(map(str, GAMES))}; `join_participants = True`
for {", ".join(map(str, sorted(JOIN_PARTICIPANTS)))}, `False` for the rest.
`qbr_pbp.csv.gz` is every play sdv-py published, under cfbfastR's names (`play_type`, `play_text`,
`adj_TimeSecsRem`, `pos_team` as the ESPN team id, flags as 0/1), with sdv-py's own `sp`,
`kneel_down` and `scrimmage_play`. `qbr_oracle.csv` is sdv-py's QBR components per quarterback per
game (`qbr_epa`, `sack_epa`, `pass_epa`, `rush_epa`, `pen_epa`; empty = no qualifying play) from
the `"pass"` table of its box score, which averages over its scrimmage plays. Games: 401110831 and
401282116 each end a half on an anonymous "TEAM run for a loss of 2 yards" that sdv-py reads as a
kneel-down, by a passer row (`TEAM`, who also threw) that pass-or-rush would average it into;
401752667 has a named "J. Arnold takes a knee" (sdv-py leaves its rusher name empty, so it moves no
QBR row there, but it decides the text arm of the kneel detection). With participants joined, 401752740
has two quarterbacks' victory-formation kneels ("B. Pribula takes a knee", "J. Arnold takes a knee")
and 401520256 has one ("D. Irons takes a knee") plus an overtime "Two Point Pass" row. sdv-py marks
that row `scrimmage_play` true: its exclusion list spells the types "Two-Point Pass" / "Two-Point
Rush", which ESPN never files a play as, so the exclusion never fires. cfbfastR excludes the row on
purpose; it carries no passer name, so no QBR component moves, and `test-parity_qbr.R` checks the
derived flag play for play everywhere else. `test-parity_qbr.R`.
Re-capture: `python data-raw/parity_qbr_oracle.py`
(env `SDV_PY_ROOT`, `CFB_RAW_JSON`); do not hand-edit the files."""
    readme = FIX / "README.md"
    text = readme.read_text(encoding="utf-8")
    pat = re.compile(
        r"`qbr_pbp\.csv\.gz` \+ `qbr_oracle\.csv` — .*?(?=\n\n`[\w.]+`(?: \+ `[\w.]+`)? — |\Z)",
        re.S,
    )
    new = (
        pat.sub(lambda _: section, text, count=1)
        if pat.search(text)
        else text.rstrip("\n") + "\n\n" + section + "\n"
    )
    readme.write_text(new, encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()

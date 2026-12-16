"""Capture cfbfastR's player-identity oracle: which athlete sportsdataverse-py says a play-text name is, and who it
says threw a pass the text leaves nameless (`sportsdataverse/cfb/cfb_player_ids.py`).

Each game of `GAMES` goes through sdv-py's whole `CFBPlayProcess` offline, with the summary, game roster and
participants banked in cfbfastR-cfb-raw. `__attach_player_ids` is wrapped, so each row holds what went into the match
(names, teams, flags, text) and what came out (`want_*`). Four files are written:

- `player_identity_plays.parquet`: one row per play; `part_*` are ESPN's participant ids of the play.
- `player_identity_roster.parquet`: the game rosters (`athlete_id`, `display_name`, `team_id`).
- `player_identity_box.parquet`: each player's official counts, as `.espn_cfb_pbp_sidecar()$box` shapes them.
- `player_identity_feed.parquet`: the plays of `FEED_GAME` as `espn_cfb_game_drives(participants = "wide")` returns
  them, for the offline `espn_cfb_pbp_v2()` test.

Run from the cfbfastR root; <sdv-py> is a sportsdataverse-py checkout carrying `cfb_player_ids`:

    CFB_RAW_DIR=<cfbfastR-cfb-raw>/cfb uv run --project <sdv-py> python data-raw/parity_player_identity_oracle.py
"""

import json
import os
import pathlib
import re

import polars as pl
from sportsdataverse.cfb.cfb_pbp import CFBPlayProcess
from sportsdataverse.cfb.cfb_player_ids import _BOX_COUNTS
from sportsdataverse.football.espn_box import parse_espn_player_box

RAW = pathlib.Path(os.environ["CFB_RAW_DIR"])
OUT = pathlib.Path(__file__).resolve().parents[1] / "tests" / "testthat" / "fixtures" / "parity"
GAMES = [
    # a teammate who took the id, or one player under two names
    242480251, 242692579, 252460251, 252530058, 252812390, 252812711, 253020197, 253090096, 260040030, 262590025,
    272930145, 283410349, 292970150, 293180201, 312810070, 322730189, 323360277, 332570328, 333550030, 400548051,
    400763600, 401282674, 401403935, 401524039,
    # nameless throws: one box passer, two or more, and more throws than the box
    401309548, 401309839, 401282237, 401405058, 401415259, 401525890, 401645381,
]  # fmt: skip
FEED_GAME = 401309839
TEAMS = ["pos_team", "def_pos_team", "kicking_team", "return_team", "punt_return_team", "fumble_recovery_team"]
FLAGS = ["pass", "rush", "sack", "completion", "punt_fair_catch", "kickoff_fair_catch"]
PARTS = ["passer", "rusher", "receiver", "punter", "kicker", "returner", "pass_defender", "sacked_by", "forced_by"]


def aux(folder, game):
    payload = json.loads((RAW / folder / "json" / f"{game}.json").read_text(encoding="utf-8"))
    return payload.get("data", []) if isinstance(payload, dict) else payload


def capture(game):
    """The frame before and after sdv-py's id match, for one game."""
    seen = {}
    name = "_CFBPlayProcess__attach_player_ids"
    original = getattr(CFBPlayProcess, name)

    def wrapped(self, frame):
        seen["before"] = frame
        seen["after"] = original(self, frame)
        return seen["after"]

    setattr(CFBPlayProcess, name, wrapped)
    try:
        proc = CFBPlayProcess(
            gameId=game,
            path_to_json=str(RAW / "json" / "raw"),
            game_roster=aux("game_rosters", game),
            participants=aux("play_participants", game),
        )
        proc.join_participants = False
        proc.cfb_pbp_disk()
        proc.run_processing_pipeline(fourth_down_probs=False, two_pt_probs=False)
    finally:
        setattr(CFBPlayProcess, name, original)
    return seen["before"], seen["after"]


def text(frame, column):
    return frame[column].cast(pl.Utf8) if column in frame.columns else pl.Series([None] * frame.height, dtype=pl.Utf8)


def play_rows(game):
    before, after = capture(game)
    by_play = {int(r["play_id"]): r for r in aux("play_participants", game)}
    ids = before["id"].cast(pl.Int64).to_list()
    cols = {"game_id": [game] * before.height, "id": [str(i) for i in ids]}
    cols["play_text"], cols["play_type"] = text(before, "text"), text(before, "type.text")
    for column in TEAMS:
        cols[column if column.endswith(("kicking_team", "return_team", "recovery_team")) else f"{column}_id"] = text(
            before, column
        )
    for column in FLAGS:
        cols[column] = (before[column] == True).fill_null(False).cast(pl.Int32)  # noqa: E712
    for role in PARTS:
        values = [by_play.get(i, {}).get(f"{role}_player_id") for i in ids]
        cols[f"part_{role}_player_id"] = pl.Series([None if v is None else str(v) for v in values], dtype=pl.Utf8)
    for name_col, id_col, _ in CFBPlayProcess._PLAYER_ID_TEAM_MAP:
        cols[name_col] = text(before, name_col)
        cols[f"want_{id_col}"] = text(after, id_col)
    cols["want_passer_player_name"] = text(after, "passer_player_name")
    return pl.DataFrame(cols)


def box_rows(game):
    boxscore = json.loads((RAW / "json" / "raw" / f"{game}.json").read_text(encoding="utf-8")).get("boxscore")
    keys = dict(_BOX_COUNTS.values())
    return [
        {
            "game_id": game,
            "athlete_id": str(row["athlete_id"]),
            "display_name": row["athlete"],
            "team_id": str(row["team_id"]),
            "category": row["category"],
            "count": int((re.search(r"(\d+)$", str(row.get(keys[row["category"]]) or 0)) or [0, 0])[1]),
        }
        for row in parse_espn_player_box(boxscore)
        if row["category"] in keys
    ]


def roster_rows(game):
    return [
        {
            "game_id": game,
            "athlete_id": str(a["athlete_id"]),
            "display_name": a.get("full_name") or a.get("athlete_display_name"),
            "team_id": str(a["team_id"]),
        }
        for a in aux("game_rosters", game)
    ]


def feed_rows(game):
    """The summary's plays under the column names of cfbfastR's core-v2 drives frame, participants included."""
    summary = json.loads((RAW / "json" / "raw" / f"{game}.json").read_text(encoding="utf-8"))
    by_play = {str(r["play_id"]): r for r in aux("play_participants", game)}
    rows = []
    for drive in summary["drives"]["previous"]:
        for play in drive["plays"]:
            row = {
                "play_id": play["id"],
                "sequence_number": play["sequenceNumber"],
                "type_id": play["type"]["id"],
                "type_text": play["type"]["text"],
                "text": play.get("text"),
                "period": play["period"]["number"],
                "clock": play["clock"]["displayValue"],
                "scoring_play": play["scoringPlay"],
                "home_score": play["homeScore"],
                "away_score": play["awayScore"],
                "stat_yardage": float(play["statYardage"]),
                "is_turnover": False,
                "drive_drive_id": drive["id"],
                "drive_start_text": drive["start"].get("text"),
                "drive_start_yard_line": drive["start"].get("yardLine"),
                "drive_start_period": drive["start"]["period"]["number"],
                "drive_end_text": drive.get("end", {}).get("text"),
                "drive_end_yard_line": drive.get("end", {}).get("yardLine"),
                "drive_yards": drive["yards"],
                "drive_result": drive.get("result"),
                "drive_team_id": drive["team"].get("id"),
            }
            for side in ("start", "end"):
                at = play.get(side, {})
                row |= {
                    f"{side}_down": at.get("down"),
                    f"{side}_distance": at.get("distance"),
                    f"{side}_yard_line": at.get("yardLine"),
                    f"{side}_yards_to_endzone": at.get("yardsToEndzone"),
                    f"{side}_team_id": at.get("team", {}).get("id"),
                    f"{side}_down_distance_text": at.get("downDistanceText"),
                }
            who = by_play.get(play["id"], {})
            for role in PARTS:
                for kind in ("id", "name"):
                    value = who.get(f"{role}_player_{kind}")
                    row[f"{role}_player_{kind}"] = None if value is None else str(value)
            scoring = play.get("scoringType", {})
            row |= {"scoring_type_name": scoring.get("name"), "scoring_type_display_name": scoring.get("displayName")}
            rows.append(row)
    return pl.DataFrame(rows, infer_schema_length=None)


plays = pl.concat([play_rows(g) for g in GAMES])
roster = pl.DataFrame([r for g in GAMES for r in roster_rows(g)])
box = pl.DataFrame([r for g in GAMES for r in box_rows(g)])

# the cases the R test names
selvin = plays.filter((pl.col("game_id") == 252460251) & (pl.col("rusher_player_name") == "Selvin Young"))
assert selvin.height == 8 and selvin["want_rusher_player_id"].null_count() == 8
assert set(plays.filter(pl.col("passer_player_name") == "Justin Lewis")["want_passer_player_id"]) == {"191344"}
assert plays.filter(pl.col("want_passer_player_name") == "Dylan Morris").height == 46
assert plays.height and plays["id"].n_unique() == plays.height

for frame, stem in ((plays, "plays"), (roster, "roster"), (box, "box"), (feed_rows(FEED_GAME), "feed")):
    frame.write_parquet(OUT / f"player_identity_{stem}.parquet", compression="zstd")
    print(stem, frame.shape)

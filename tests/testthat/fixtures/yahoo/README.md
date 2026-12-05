# Yahoo Sports fixtures

Real Yahoo shangrila response bodies for the offline scoreboard and box score tests in `test-yahoo_cfb.R`,
copied unchanged from sportsdataverse-py (`tests/fixtures/yahoo/`, captured 2026-11-20), plus two
2026-12-05 captures of a pregame week (trimmed as listed, then re-serialized with a 1-space indent). `...` is
`https://graphite-secure.sports.yahoo.com/v1/query/shangrila` plus `lang=en-US&region=US&tz=America%2FChicago`.

| File | Request | Trimming |
|---|---|---|
| `shangrila_league_game_ids_by_date_ncaaf_2025_w5.json` | `GET .../leagueGameIdsByDate?...&leagues=ncaaf&season=2025&week=5` | HTTP 200; the first 3 of 107 game ids |
| `shangrila_scoreboard_game_ncaaf_2025_w5.json` | `GET .../scoreboardGame?...&gameId=<the first 5 week-5 ids, comma-joined>` | HTTP 200, 105 KB; the 3 games in the id fixture, without each game's `bets`, `gameOddsSummary`, `brief` and the all-null `teams` |
| `shangrila_playbook_boxscore_ncaaf.json` | `GET .../playbookBoxscore?...&gameId=ncaaf.g.202509270116&isFootball=true` | HTTP 200, 90 KB; each lineup cut to 2 players with stats + 1 without, `footballStatTypes` to the stats used, `footballPositions` to 3; drives, play-by-play, win probability, odds, recap videos, series history and the teams' `lastGames` / `injuredPlayers` / `rankPolls` / `teamStandings` / `playoffSeeds` dropped |
| `shangrila_league_game_ids_by_date_ncaaf_2026_w15_pregame.json` | `GET .../leagueGameIdsByDate?...&leagues=ncaaf&season=2026&week=15`, captured 2026-12-05 in this repo | HTTP 200; the 2 of 6 ids kept in the scoreboard file below |
| `shangrila_scoreboard_game_ncaaf_2026_w15_pregame.json` | `GET .../scoreboardGame?...&gameId=<the 6 week-15 ids, comma-joined>`, captured 2026-12-05 in this repo | HTTP 200, 60 KB; kept Navy @ Army (pregame, null scores) and one unscheduled `TBD @ TBD` postseason slot (null scores, null venue, `ncaaf.t.0` teams), dropping each game's `bets`, `gameOddsSummary`, `brief` and `teams` as above |

Yahoo retired its editorial feed (`api-secure.sports.yahoo.com/v1/editorial/s`) on 2026-11-20; it answers 404 for
every request.

# ESPN response fixtures

Real ESPN response bodies for the offline tests in `test-error_handling_espn.R`, stored gzipped and
unmodified. Game 401862844 is Navy vs Army on 2026-12-12, still scheduled when captured: ESPN has no
win probability, per-team statistics, leaders, records or roster for it yet. Event 1 does not exist.
site.api.espn.com was fetched through a residential proxy (it answers this repo's droplet with an
Akamai 403); sports.core.api.espn.com directly.

| File | Request | HTTP | JSON bytes | md5 of the JSON | Captured |
|---|---|---:|---:|---|---|
| `scoreboard_20240701_offseason.json.gz` | `http://site.api.espn.com/apis/site/v2/sports/football/college-football/scoreboard?limit=150&groups=80&dates=20240701` | 200 | 3957 | `f2ac4d319e584d4099c56d79a793d66f` | 2026-12-05 UTC |
| `summary_401862844_scheduled.json.gz` | `http://site.api.espn.com/apis/site/v2/sports/football/college-football/summary?event=401862844` | 200 | 84755 | `60a786197d45bda622f7a34b24279374` | 2026-12-05 UTC |
| `core_drives_401862844_empty_page.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/drives?limit=25` | 200 | 214 | `694d7a5db7d9c9b6c28b1814a75214c3` | 2026-12-05 UTC |
| `core_probabilities_401862844_400.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/probabilities?limit=1000` | 400 | 136 | `3abd190648e6de4886c0bae7733b31d1` | 2026-12-05 UTC |
| `core_competitor_statistics_401862844_404.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors/2426/statistics` | 404 | 111 | `927c7fccbcaf59aa516391f450c442ea` | 2026-12-05 UTC |
| `core_competitor_leaders_401862844_404.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors/349/leaders?lang=en&region=us` | 404 | 117 | `e22eb82500866ab4b7875c8eebb781e0` | 2026-12-05 UTC |
| `core_competitor_records_401862844_404.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors/349/records?lang=en&region=us` | 404 | 90 | `e29b1c1be814cccc013af51d36b106b7` | 2026-12-05 UTC |
| `core_competitor_roster_401862844_404.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors/349/roster?lang=en&region=us` | 404 | 89 | `eac4ff7a01ae9c6f410fc440b605c5bc` | 2026-12-05 UTC |
| `core_competitor_statistics_unknown_event_404.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/1/competitions/1/competitors/2426/statistics` | 404 | 64 | `0e79545c0f88043466d6be69105668e2` | 2026-12-05 UTC |
| `core_status_401862844_scheduled.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/status` | 200 | 379 | `d2885ca5df26bbcf593336275a72605b` | 2026-12-05 UTC |
| `core_competitors_401862844.json.gz` | `https://sports.core.api.espn.com/v2/sports/football/leagues/college-football/events/401862844/competitions/401862844/competitors?lang=en&region=us` | 200 | 1527 | `16a23a52999c8d879cba1d49a3a79c15` | 2026-12-05 UTC |

`scoreboard_20240701_offseason`: an off-season date; `events` is empty, `leagues` is not. The same body
came back for `dates=2024&week=20&seasontype=2` (`espn_cfb_schedule()`).
`core_drives_401862844_empty_page`: the core-v2 empty page every list endpoint returns for a query
that matched nothing (`count` 0, empty `items`, plus `$ref`).
`core_status_401862844_scheduled`: the status the game wrappers read after a sub-resource 404/400;
`type.state` is `"pre"`. The played-game case in the tests swaps that one value for `"post"`.

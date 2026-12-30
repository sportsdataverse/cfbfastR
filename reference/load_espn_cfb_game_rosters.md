# **Load ESPN college football game rosters from the SportsDataverse data repo**

Loads season-level game rosters – one row per player-game with team,
position, and status, keyed by ESPN athlete id. Published to the
`espn_cfb_game_rosters` release tag on the sportsdataverse-data repo.

## Usage

``` r
load_espn_cfb_game_rosters(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Published coverage runs 2004 through the most recent season.
  Pass `seasons = TRUE` for every published season. (Min: 2004)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `cfbfastR_data` tibble. When both `dbConnection` and
`tablename` are supplied, the rows are appended to that table and `NULL`
is returned instead. In that mode, if a requested season's file cannot
be read, the load stops and nothing is written; a default load skips the
current season until its file is published.

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | integer | ESPN athlete id. |
| athlete_uid | character | ESPN universal identifier for the athlete, a tilde-delimited string encoding sport, league and athlete id (e.g., "s:20~l:23~a:4427461"). |
| athlete_guid | character | ESPN globally unique identifier for the athlete, as a hyphenated UUID-style string. |
| athlete_type | character | Sport type ESPN assigns to the athlete record (e.g., "football"). |
| first_name | character | Athlete first name. |
| last_name | character | Athlete last name. |
| full_name | character | Athlete full name. |
| athlete_display_name | character | Player display name. |
| short_name | character | Athlete short name, such as "J. Williams". |
| weight | double | Listed weight (lbs). |
| display_weight | character | Human-readable weight (e.g. `205 lbs`). |
| height | double | Listed height (inches). |
| display_height | character | Human-readable height (e.g. `6' 1"`). |
| slug | character | URL slug of the player. |
| jersey | character | Jersey number. |
| linked | logical | ESPN's `linked` flag on the athlete record. |
| active | logical | TRUE if the player was active for the game. |
| alternate_ids_sdr | character | ESPN's alternate (SDR) identifier for the athlete, as text. |
| birth_place_city | character | City where the athlete was born (e.g., "Delray Beach"). |
| birth_place_state | character | State abbreviation of the athlete's birthplace, such as "FL"; NA when unknown. |
| birth_place_country | character | Country of the athlete's birthplace (e.g., "USA", "Canada"). |
| birth_country_alternate_id | character | ESPN's internal alternate identifier for the athlete's birth country, paired with birth_place_country and the flag fields. |
| birth_country_abbreviation | character | Abbreviation of the athlete's birth country (e.g., "USA", "CAN"). |
| headshot_href | character | URL of the athlete headshot image. |
| headshot_alt | character | Alt text attached to the athlete's headshot image, typically the player's name; NA when no headshot is available. |
| hand_type | character | Uppercase handedness code for the athlete (e.g., "LEFT", "RIGHT", "BOTH"); NA for most players. |
| hand_abbreviation | character | One-letter handedness abbreviation (e.g., "L", "R", "B"); NA for most players. |
| hand_display_value | character | Display label for the athlete's handedness (e.g., "Left", "Both"); NA for most players. |
| nickname | character | Short name of the team, usually the school. From 2005. |
| flag_href | character | URL of the birth-country flag image hosted on ESPN's CDN under teamlogos/countries. |
| flag_alt | character | Alt text ESPN attaches to the birth-country flag image, which is the country's name spelled out. |
| flag_rel | character | Stringified relationship list ESPN ships with the flag image; the only non-missing value observed is a single country-flag entry. |
| experience_years | double | Class year of the athlete as a number, starting at 1 for a freshman. |
| experience_display_value | character | Class-year label for the athlete's eligibility (e.g., "Senior", "Freshman"). |
| experience_abbreviation | character | Abbreviated class year of the athlete (e.g., "SR", "FR"). |
| status_id | character | ESPN athlete status id: 1 = active, 2 = inactive. |
| status_name | character | Athlete status: "Active" or "Inactive". |
| status_type | character | Athlete status in lower case: "active" or "inactive". |
| status_abbreviation | character | Athlete status label; ESPN puts the full word here ("Active", "Inactive"). |
| middle_name | character | Athlete's middle name or initial (e.g., "J."); NA for nearly all rows. |
| starter | logical | TRUE if the athlete started the game. |
| jersey_right | character | Secondary or alternate jersey number display string from ESPN's roster record, distinct from the primary jersey number. |
| valid | logical | TRUE if the roster entry is flagged valid by ESPN. |
| did_not_play | logical | TRUE if the athlete did not play. |
| display_name | character | Display name of the athlete. |
| position_id | integer | ESPN position id. From 2026. |
| position_name | character | Position name (e.g. `Quarterback`). From 2026. |
| position_display_name | character | Human-readable position name. From 2026. |
| position_abbreviation | character | Position abbreviation (e.g. `QB`). From 2026. |
| position_leaf | logical | `TRUE` for a most-specific (leaf) position. From 2026. |
| position_parent_href | character | ESPN API URL of the broader position group above a leaf position; NA for a grouping position. From 2026. |
| athlete_href | character | ESPN Core v2 API reference URL for the athlete's season record, ending in the athlete id. |
| position_href | character | ESPN Core v2 API reference URL for the position resource ESPN lists the athlete at. |
| statistics_href | character | ESPN Core v2 API reference URL for this athlete's stat line in this game, NA for the roughly 71 percent of listed players who recorded no stats. |
| team_id | integer | ESPN team id. |
| order | integer | ESPN's order of the two teams in the game, 0 or 1. |
| home_away | character | `home` or `away`. |
| winner | logical | TRUE if this team won the game. |
| team_guid | character | ESPN globally unique identifier for the athlete's team, as a hyphenated UUID-style string. |
| team_uid | character | ESPN universal identifier for the team, a tilde-delimited string encoding sport, league and team id (e.g., "s:20~l:23~t:48"). |
| team_slug | character | URL slug of the team, such as "army-black-knights". |
| team_location | character | Team location / school name. |
| team_name | character | Team nickname. |
| team_nickname | character | Short name of the team, usually the school. |
| team_abbreviation | character | Team abbreviation. |
| team_display_name | character | Full team display name. |
| team_short_display_name | character | Short team display name. |
| team_color | character | Primary team color as a hex code without the leading \#. |
| team_alternate_color | character | Alternate team color as a hex code without the leading \#. |
| is_active | logical | ESPN's active flag for the team. |
| is_all_star | logical | Whether the team is an all-star team. |
| team_alternate_ids_sdr | character | The team's Sportradar alternate identifier, which maps one-to-one with team_id. |
| logo_href | character | URL of the default team logo. |
| logo_dark_href | character | URL of the dark-variant team logo. |
| game_id | integer | ESPN game identifier. |
| season | integer | Season (4-digit year). |
| week | integer | Game week of the season. |
| age | double | Athlete's age in years as listed by ESPN; NA for most rows. |
| date_of_birth | character | Player date of birth (if published). |
| citizenship | character | Country of the athlete's citizenship (e.g., "USA"); NA for nearly all rows. |
| draft_display_text | character | ESPN's summary of the player's NFL draft pick, for example "Year: 2021 Round: 6 Pick: 203"; NA when there is none. |
| draft_round | double | NFL draft round; NA for nearly every row. |
| draft_year | double | NFL draft year; NA for nearly every row. |
| draft_selection | double | Overall NFL draft pick number; NA for nearly every row. |
| draft_team_href | character | API link to the team that drafted the player. Sparse: absent entirely from the 2023 and 2024 assets and populated on only a small share of 2025 rows. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_espn_cfb_game_rosters(2004))
#> ── ESPN college football game rosters from the SportsDataverse data repo ───────
#> ℹ Data updated: 2026-12-30 17:42:30 UTC
#> # A tibble: 43,010 × 72
#>    athlete_id athlete_uid        athlete_guid  athlete_type first_name last_name
#>         <int> <chr>              <chr>         <chr>        <chr>      <chr>    
#>  1     101304 s:20~l:23~a:101304 8eca16e2-da8… football     Kevin      Lewis    
#>  2     116150 s:20~l:23~a:116150 f60e5508-361… football     Eric       Green    
#>  3     116152 s:20~l:23~a:116152 bb556416-79c… football     Vincent    Fuller   
#>  4     116153 s:20~l:23~a:116153 bd2359a6-9d8… football     Richard    Johnson  
#>  5     116157 s:20~l:23~a:116157 3f16ca2f-315… football     Vinnie     Burns    
#>  6     116161 s:20~l:23~a:116161 e93576eb-b89… football     Brandon    Manning  
#>  7     116164 s:20~l:23~a:116164 332f1091-b1e… football     Travis     Conway   
#>  8     116168 s:20~l:23~a:116168 aaa00691-98d… football     Jared      Mazzetta 
#>  9     116171 s:20~l:23~a:116171 f65bc797-f03… football     Jim        Davis    
#> 10     116172 s:20~l:23~a:116172 32948407-a0b… football     James      Anderson 
#> # ℹ 43,000 more rows
#> # ℹ 66 more variables: full_name <chr>, athlete_display_name <chr>,
#> #   short_name <chr>, weight <dbl>, display_weight <chr>, height <dbl>,
#> #   display_height <chr>, age <dbl>, date_of_birth <chr>, slug <chr>,
#> #   jersey <chr>, linked <lgl>, active <lgl>, alternate_ids_sdr <chr>,
#> #   birth_place_city <chr>, birth_place_state <chr>, experience_years <dbl>,
#> #   experience_display_value <chr>, experience_abbreviation <chr>, …
# }
```

# **Load college football player id crosswalk from the SportsDataverse data repo**

Loads the season-level player id crosswalk linking ESPN athlete ids to
CBS Sports, Fox Sports and Yahoo Sports player ids, matched from each
provider's box scores. One row per ESPN athlete and ESPN team in a
season that at least one provider matched; a player on two teams in one
season has one row per team. Fox and Yahoo ids start in 2017 (2016 rows
carry CBS ids only), and Yahoo ids are sparse before 2023 (31-64 percent
of rows in 2017-2022). Rarely, one provider id maps to two ESPN athlete
ids, so a join from the provider side can return extra rows. Published
to the `cfb_crosswalk` release tag on the sportsdataverse-data repo.

For one table across seasons that also carries NCAA, 247Sports and On3
ids, see
[`load_cfb_player_aliases()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_player_aliases.md).

## Usage

``` r
load_cfb_players_crosswalk(
  seasons = most_recent_cfb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Arguments

- seasons:

  A vector of 4-digit years associated with given college football
  seasons. Pass `seasons = TRUE` for every published season. (Min: 2016)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `cfbfastR_data` tibble, or `NULL` after appending the rows to
`tablename` when `dbConnection` and `tablename` are both given. In that
mode, if a requested season's file cannot be read, the load stops and
nothing is written; a default load skips the current season until its
file is published.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | College football season (the fall year). |
| espn_team_id | integer | ESPN team id the athlete played for that season. |
| espn_athlete_id | character | ESPN athlete id, as a string. Convert it before joining loaders that carry it as a number. |
| espn_player_name | character | Player name as ESPN's game rosters give it. |
| cbs_player_id | character | CBS Sports player id matched to the athlete for this team and season; `NA` when no CBS box score names the player. |
| cbs_player_name | character | Player name as CBS Sports prints it; `NA` when `cbs_player_id` is `NA`. |
| fox_athlete_id | character | Fox Sports player id matched to the athlete for this team and season; `NA` when no Fox box score names the player (every row in 2016). |
| fox_player_name | character | Player name as Fox Sports prints it; `NA` when `fox_athlete_id` is `NA`. |
| yahoo_player_id | character | Yahoo Sports player id in Yahoo's dotted form (e.g. `ncaaf.p.323761`); `NA` when no Yahoo box score names the player (every row in 2016). |
| yahoo_player_name | character | Player name as Yahoo Sports prints it; `NA` when `yahoo_player_id` is `NA`. |

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_cfb_players_crosswalk(2024))
#> ── college football player id crosswalk from the SportsDataverse data repo ─────
#> ℹ Data updated: 2026-12-18 23:07:04 UTC
#> # A tibble: 13,905 × 10
#>    season espn_team_id espn_athlete_id espn_player_name      cbs_player_id
#>     <int>        <int> <chr>           <chr>                 <chr>        
#>  1   2024            2 4372046         Fa'Najae Gotay        2962790      
#>  2   2024            2 4427532         Eugene Asante         3126602      
#>  3   2024            2 4429114         Zykeivous Walker      3162034      
#>  4   2024            2 4429185         Austin Keys           3162190      
#>  5   2024            2 4429285         Philip Blidi          3168545      
#>  6   2024            2 4429381         Trill Carter          3121236      
#>  7   2024            2 4430590         Payton Thorne         3132633      
#>  8   2024            2 4430870         KeAndre Lambert-Smith 3163041      
#>  9   2024            2 4430879         Tate Johnson          NA           
#> 10   2024            2 4430888         Jerrin Thompson       3162935      
#> # ℹ 13,895 more rows
#> # ℹ 5 more variables: cbs_player_name <chr>, fox_athlete_id <chr>,
#> #   fox_player_name <chr>, yahoo_player_id <chr>, yahoo_player_name <chr>
# }
```

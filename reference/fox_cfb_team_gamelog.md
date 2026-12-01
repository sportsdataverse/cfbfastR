# **Get Fox Sports college football team game log**

Flattens the Bifrost `team/{id}/gamelog` into one tidy, long row per
(game, stat-category, stat). The endpoint groups team per-game stats by
category (passing, rushing, defense, ...) and season-type split.

## Usage

``` r
fox_cfb_team_gamelog(team_id)
```

## Arguments

- team_id:

  (character/numeric, required): Fox Bifrost team id (e.g. `"11"`).

## Value

A `cfbfastR`-tagged tibble with one row per (game, stat):

- `team_id`: character.: Fox team id echoed back.

- `season_type`: character.: Split label ("REGULAR SEASON",
  "POSTSEASON").

- `category`: character.: Stat category ("passing", "rushing",
  "defense", ...).

- `game_id`: character.: Fox event id for the game.

- `game_date`: character.: Game date (M/D).

- `opponent`: character.: Opponent abbreviation ("@PITT").

- `stat`: character.: Stat column name (deduped; e.g. "yds", "yds_2").

- `value`: character.: Stat value as displayed.

## Examples

``` r
# \donttest{
  try(fox_cfb_team_gamelog(team_id = "11"))
#> ── Team game log from Fox Sports (Bifrost) ─────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-01 18:15:58 UTC
#> # A tibble: 340 × 8
#>    team_id season_type    category game_id game_date opponent stat     value
#>    <chr>   <chr>          <chr>    <chr>   <chr>     <chr>    <chr>    <chr>
#>  1 11      REGULAR SEASON passing  44411   11/28     BC       comp     29   
#>  2 11      REGULAR SEASON passing  44411   11/28     BC       att      40   
#>  3 11      REGULAR SEASON passing  44411   11/28     BC       pct      72.5 
#>  4 11      REGULAR SEASON passing  44411   11/28     BC       yds      431  
#>  5 11      REGULAR SEASON passing  44411   11/28     BC       pyds_att 13.3 
#>  6 11      REGULAR SEASON passing  44411   11/28     BC       td       5    
#>  7 11      REGULAR SEASON passing  44411   11/28     BC       int      0    
#>  8 11      REGULAR SEASON passing  44411   11/28     BC       sck      1    
#>  9 11      REGULAR SEASON passing  44411   11/28     BC       yds_2    6    
#> 10 11      REGULAR SEASON passing  44411   11/28     BC       qbr      204.3
#> # ℹ 330 more rows
# }
```

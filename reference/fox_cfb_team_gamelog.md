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
#> ℹ Data updated: 2027-01-01 02:50:29 UTC
#> # A tibble: 340 × 8
#>    team_id season_type category game_id game_date opponent stat     value
#>    <chr>   <chr>       <chr>    <chr>   <chr>     <chr>    <chr>    <chr>
#>  1 11      POSTSEASON  passing  44506   12/30     UTAH     comp     33   
#>  2 11      POSTSEASON  passing  44506   12/30     UTAH     att      43   
#>  3 11      POSTSEASON  passing  44506   12/30     UTAH     pct      76.7 
#>  4 11      POSTSEASON  passing  44506   12/30     UTAH     yds      276  
#>  5 11      POSTSEASON  passing  44506   12/30     UTAH     pyds_att 7.9  
#>  6 11      POSTSEASON  passing  44506   12/30     UTAH     td       1    
#>  7 11      POSTSEASON  passing  44506   12/30     UTAH     int      1    
#>  8 11      POSTSEASON  passing  44506   12/30     UTAH     sck      3    
#>  9 11      POSTSEASON  passing  44506   12/30     UTAH     yds_2    23   
#> 10 11      POSTSEASON  passing  44506   12/30     UTAH     qbr      133.7
#> # ℹ 330 more rows
# }
```

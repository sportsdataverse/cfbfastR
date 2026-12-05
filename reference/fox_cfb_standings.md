# **Get Fox Sports college football conference standings**

Flattens the Bifrost `team/{id}/standings` conference table (the
standings of the given team's conference). Note: the league-wide
`league/standings` endpoint returns header-only tables, so this is keyed
by team.

## Usage

``` r
fox_cfb_standings(team_id)
```

## Arguments

- team_id:

  (character/numeric, required): Fox Bifrost team id (e.g. `"11"`).

## Value

A `cfbfastR`-tagged tibble with one row per team in the conference;
columns are the standings headers (rank, team, `conf`, `w_l`, `home`,
`away`, `pf`, `pa`, ...) plus `team_id`, `section` (conference), and
`entity_id` (Fox team id). Column set varies with the standings
template.

## Examples

``` r
# \donttest{
  try(fox_cfb_standings(team_id = "11"))
#> ── Standings data from Fox Sports (Bifrost) ────────────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-05 17:35:23 UTC
#> # A tibble: 17 × 12
#>    team_id section    atlantic_coast v2      conf  w_l   home  away  pf    pa   
#>    <chr>   <chr>      <chr>          <chr>   <chr> <chr> <chr> <chr> <chr> <chr>
#>  1 11      CONFERENCE 1              Miami … 9-0   11-1  7-0   4-1   514   229  
#>  2 11      CONFERENCE 2              Wake F… 8-1   11-1  5-1   6-0   520   186  
#>  3 11      CONFERENCE 3              Louisv… 7-2   8-4   5-1   3-2   446   281  
#>  4 11      CONFERENCE 4              Clemson 5-3   8-4   4-3   4-1   251   233  
#>  5 11      CONFERENCE 5              SMU     5-4   7-5   6-1   1-4   377   314  
#>  6 11      CONFERENCE 6              Stanfo… 5-4   7-5   5-1   2-4   302   420  
#>  7 11      CONFERENCE 7              Virgin… 5-4   7-5   6-1   1-3   347   252  
#>  8 11      CONFERENCE 8              Duke    4-5   7-5   4-2   3-3   339   204  
#>  9 11      CONFERENCE 9              North … 3-5   6-6   2-4   3-2   317   268  
#> 10 11      CONFERENCE 10             Florid… 3-5   5-7   3-4   2-3   312   319  
#> 11 11      CONFERENCE 11             Boston… 3-5   5-7   4-2   1-5   242   344  
#> 12 11      CONFERENCE 12             Virgin… 3-6   6-6   3-3   3-3   363   320  
#> 13 11      CONFERENCE 13             Pittsb… 3-6   6-6   5-2   1-4   324   277  
#> 14 11      CONFERENCE 14             Syracu… 3-6   5-7   2-4   3-3   330   339  
#> 15 11      CONFERENCE 15             NC Sta… 3-6   5-7   4-3   1-4   325   327  
#> 16 11      CONFERENCE 16             Califo… 3-6   4-8   3-4   1-4   273   381  
#> 17 11      CONFERENCE 17             Georgi… 2-6   3-9   2-5   1-4   264   409  
#> # ℹ 2 more variables: strk <chr>, entity_id <chr>
# }
```

# **Get Fox Sports college football statistical leaders**

Flattens a Bifrost `league/stats-con/{who}/{category}/{page}`
leaderboard table.

## Usage

``` r
fox_cfb_league_leaders(
  category = "passing",
  who = "player",
  page = 0,
  group_id = "2"
)
```

## Arguments

- category:

  (character): Stat category. One of `passing`, `rushing`, `receiving`,
  `defense`, `kicking`, `returning`, `scoring`, `yardage` (team adds
  `downs`, `turnovers`). Defaults to `"passing"`.

- who:

  (character): `"player"` or `"team"`. Defaults to `"player"`.

- page:

  (integer): 0-based page index. Defaults to `0`.

- group_id:

  (character): Conference/group filter id. Defaults to `"2"` (FBS).

## Value

A `cfbfastR`-tagged tibble with one row per player/team; columns are the
leaderboard headers plus `entity_id`.

## Examples

``` r
# \donttest{
  try(fox_cfb_league_leaders(category = "passing"))
#> ── Statistical leaders from Fox Sports (Bifrost) ───────────── cfbfastR 3.1.0 ──
#> ℹ Data updated: 2026-12-05 17:35:21 UTC
#> # A tibble: 75 × 7
#>    players v2             comp  gp    entity_id patt  att_g
#>    <chr>   <chr>          <chr> <chr> <chr>     <chr> <chr>
#>  1 1       C. Veltkamp    326   12    195564    NA    NA   
#>  2 2       D. Mensah      296   12    210786    NA    NA   
#>  3 3       N. Fifita      293   12    197318    NA    NA   
#>  4 4       S. Leavitt     292   12    212300    NA    NA   
#>  5 5       D. Mestemaker  286   12    228850    NA    NA   
#>  6 6       M. Johnson     283   13    179185    NA    NA   
#>  7 7       E. Grunkemeyer 278   12    223282    NA    NA   
#>  8 8       M. Alejado     271   11    222163    NA    NA   
#>  9 9       T. Chambliss   263   12    238651    NA    NA   
#> 10 10      J. Maiava      261   12    196106    NA    NA   
#> # ℹ 65 more rows
# }
```

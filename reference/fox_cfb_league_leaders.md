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
#> ℹ Data updated: 2026-12-25 01:59:42 UTC
#> # A tibble: 75 × 7
#>    players v2             comp  gp    entity_id patt  att_g
#>    <chr>   <chr>          <chr> <chr> <chr>     <chr> <chr>
#>  1 1       D. Mensah      365   14    210786    NA    NA   
#>  2 2       C. Veltkamp    350   13    195564    NA    NA   
#>  3 3       M. Johnson     304   14    179185    NA    NA   
#>  4 4       N. Fifita      293   12    197318    NA    NA   
#>  5 5       S. Leavitt     292   12    212300    NA    NA   
#>  6 6       D. Mestemaker  286   12    228850    NA    NA   
#>  7 7       E. Grunkemeyer 278   12    223282    NA    NA   
#>  8 8       O. McCown      277   14    197171    NA    NA   
#>  9 9       M. Alejado     271   11    222163    NA    NA   
#> 10 10      D. Warren      268   13    190846    NA    NA   
#> # ℹ 65 more rows
# }
```

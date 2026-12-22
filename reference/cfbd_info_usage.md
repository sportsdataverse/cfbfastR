# **Get API key usage information**

**Get API key usage information** Call volume and remaining quota for
the configured CFBD API key.

## Usage

``` r
cfbd_info_usage(days = NULL, limit = NULL, api = NULL, proxy = NULL)
```

## Arguments

- days:

  (*Integer* optional): Look-back window in days.

- limit:

  (*Integer* optional): Maximum rows to return.

- api:

  (*String* optional): API filter – `all`, `cfb` or `cbb`.

- proxy:

  (*List* optional): Per-call proxy override passed to `get_req()`.
  `NULL` (default) falls back to `getOption("cfbfastR.proxy")` and then
  the `http(s)_proxy` environment variables, so a caller can override
  the shared setting for one endpoint.

## Value

`cfbd_info_usage()` - A tibble with 11 columns:

|  |  |  |
|----|----|----|
| col_name | types | description |
| api | character | API the request was made against (`cfb` or `cbb`). |
| endpoint | character | API endpoint path. |
| kind | character | Row type – `top_endpoint` (aggregated count) or `recent_request` (single event). |
| requests | integer | Number of requests recorded. |
| occurred_at | character | Timestamp for the row (last use for `top_endpoint`, request time for `recent_request`). |
| window_start | character | Start of the reporting window (ISO 8601). |
| window_end | character | End of the reporting window (ISO 8601). |
| total_requests | integer | Total requests in the window. |
| total_cfb_requests | integer | College football requests in the window. |
| total_cbb_requests | integer | College basketball requests in the window. |
| unique_endpoints | integer | Distinct endpoints called in the window. |

## Examples

``` r
# \donttest{
  try(cfbd_info_usage())
#> ── Get API key usage information from CollegeFootballData.com ──────────────────
#> ℹ Data updated: 2026-12-22 03:49:44 UTC
#> # A tibble: 20 × 11
#>    api   endpoint            kind   requests occurred_at window_start window_end
#>    <chr> <chr>               <chr>     <int> <chr>       <chr>        <chr>     
#>  1 cfb   /plays/stats        top_e…    15278 2026-12-22… 2026-12-15T… 2026-12-2…
#>  2 cfb   /games              top_e…     3405 2026-12-22… 2026-12-15T… 2026-12-2…
#>  3 cfb   /drives             top_e…     3328 2026-12-22… 2026-12-15T… 2026-12-2…
#>  4 cfb   /lines              top_e…     3259 2026-12-22… 2026-12-15T… 2026-12-2…
#>  5 cfb   /plays              top_e…     2999 2026-12-22… 2026-12-15T… 2026-12-2…
#>  6 cfb   /recruiting/players top_e…     1736 2026-12-22… 2026-12-15T… 2026-12-2…
#>  7 cfb   /roster             top_e…     1480 2026-12-22… 2026-12-15T… 2026-12-2…
#>  8 cfb   /teams              top_e…     1138 2026-12-22… 2026-12-15T… 2026-12-2…
#>  9 cfb   /teams/matchup      top_e…      934 2026-12-22… 2026-12-15T… 2026-12-2…
#> 10 cfb   /recruiting/teams   top_e…      823 2026-12-22… 2026-12-15T… 2026-12-2…
#> 11 cfb   /metrics/fg/ep      recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 12 cfb   /ratings/elo        recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 13 cfb   /scoreboard         recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 14 cfb   /live/plays         recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 15 cfb   /games/weather      recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 16 cfb   /info/usage         recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 17 cfb   /ratings/core       recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 18 cfb   /games/teams        recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 19 cfb   /games/teams        recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> 20 cfb   /rankings           recen…       NA 2026-12-22… 2026-12-15T… 2026-12-2…
#> # ℹ 4 more variables: total_requests <int>, total_cfb_requests <int>,
#> #   total_cbb_requests <int>, unique_endpoints <int>
# }
```

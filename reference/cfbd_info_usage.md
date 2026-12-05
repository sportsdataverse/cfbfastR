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
#> ℹ Data updated: 2026-12-05 16:42:56 UTC
#> # A tibble: 20 × 11
#>    api   endpoint             kind  requests occurred_at window_start window_end
#>    <chr> <chr>                <chr>    <int> <chr>       <chr>        <chr>     
#>  1 cfb   /plays/stats         top_…    11867 2026-12-05… 2026-11-28T… 2026-12-0…
#>  2 cfb   /games               top_…     4504 2026-12-05… 2026-11-28T… 2026-12-0…
#>  3 cfb   /drives              top_…     4163 2026-12-05… 2026-11-28T… 2026-12-0…
#>  4 cfb   /lines               top_…     4090 2026-12-05… 2026-11-28T… 2026-12-0…
#>  5 cfb   /plays               top_…     3711 2026-12-05… 2026-11-28T… 2026-12-0…
#>  6 cfb   /roster              top_…     1910 2026-12-05… 2026-11-28T… 2026-12-0…
#>  7 cfb   /recruiting/players  top_…     1796 2026-12-05… 2026-11-28T… 2026-12-0…
#>  8 cfb   /teams               top_…     1457 2026-12-05… 2026-11-28T… 2026-12-0…
#>  9 cfb   /teams/matchup       top_…     1187 2026-12-05… 2026-11-28T… 2026-12-0…
#> 10 cfb   /recruiting/teams    top_…     1063 2026-12-05… 2026-11-28T… 2026-12-0…
#> 11 cfb   /ratings/elo         rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 12 cfb   /ratings/core        rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 13 cfb   /rankings            rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 14 cfb   /games/weather       rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 15 cfb   /rankings            rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 16 cfb   /rankings            rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 17 cfb   /passing/players/se… rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 18 cfb   /metrics/wp          rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 19 cfb   /punting/teams/seas… rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> 20 cfb   /games/teams         rece…       NA 2026-12-05… 2026-11-28T… 2026-12-0…
#> # ℹ 4 more variables: total_requests <int>, total_cfb_requests <int>,
#> #   total_cbb_requests <int>, unique_endpoints <int>
# }
```

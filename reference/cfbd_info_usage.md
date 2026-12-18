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
#> ℹ Data updated: 2026-12-18 22:59:56 UTC
#> # A tibble: 20 × 11
#>    api   endpoint            kind   requests occurred_at window_start window_end
#>    <chr> <chr>               <chr>     <int> <chr>       <chr>        <chr>     
#>  1 cfb   /plays/stats        top_e…    15548 2026-12-18… 2026-12-11T… 2026-12-1…
#>  2 cfb   /games              top_e…     5610 2026-12-18… 2026-12-11T… 2026-12-1…
#>  3 cfb   /drives             top_e…     5406 2026-12-18… 2026-12-11T… 2026-12-1…
#>  4 cfb   /lines              top_e…     5313 2026-12-18… 2026-12-11T… 2026-12-1…
#>  5 cfb   /plays              top_e…     4831 2026-12-18… 2026-12-11T… 2026-12-1…
#>  6 cfb   /recruiting/players top_e…     2621 2026-12-18… 2026-12-11T… 2026-12-1…
#>  7 cfb   /roster             top_e…     2463 2026-12-18… 2026-12-11T… 2026-12-1…
#>  8 cfb   /teams              top_e…     1895 2026-12-18… 2026-12-11T… 2026-12-1…
#>  9 cfb   /teams/matchup      top_e…     1571 2026-12-18… 2026-12-11T… 2026-12-1…
#> 10 cfb   /recruiting/teams   top_e…     1394 2026-12-18… 2026-12-11T… 2026-12-1…
#> 11 cfb   /lines              recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 12 cfb   /plays              recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 13 cfb   /games/weather      recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 14 cfb   /games/teams        recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 15 cfb   /games/teams        recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 16 cfb   /games/schedule     recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 17 cfb   /games              recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 18 cfb   /plays/stats        recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 19 cfb   /records            recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> 20 cfb   /records            recen…       NA 2026-12-18… 2026-12-11T… 2026-12-1…
#> # ℹ 4 more variables: total_requests <int>, total_cfb_requests <int>,
#> #   total_cbb_requests <int>, unique_endpoints <int>
# }
```

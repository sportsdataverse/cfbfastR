# A failed release read as rds_from_url() / parquet_from_url() report it: the
# real .read_release_asset() (one try, so a non-404 failure does not sleep)
# raises its warning, classed when `failure` is a 404, and the reader returns
# a zero-column table.
fail_release_read <- function(url, failure) {
  .read_release_asset(url, function(u) {
    warning("cannot open URL '", u, "': ", failure, call. = FALSE)
    stop("cannot open the connection", call. = FALSE)
  }, tries = 1L)
  data.table::data.table()
}

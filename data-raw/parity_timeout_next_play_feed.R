# cfbfastR's side of the timeout fixture (tests/testthat/fixtures/parity/timeout_next_play_feed.parquet):
# the frame espn_cfb_pbp_v2(epa_wpa = TRUE) hands to .run_epa_wpa(), read offline from the banked ESPN
# summaries. sdv-py's side is parity_timeout_next_play_oracle.py.
#
# Env: CFB_RAW_JSON (cfbfastR-cfb-raw/cfb/json/raw). Run from the package root.
source("data-raw/parity_engine_feed.R")
arrow::write_parquet(engine_feed(c("401860914", "401864518", "401856679")),
                     "tests/testthat/fixtures/parity/timeout_next_play_feed.parquet")

# cfbfastR's side of the fumbles and kicks fixture: the frame espn_cfb_pbp_v2(epa_wpa = TRUE) hands to
# .run_epa_wpa() (fumbles_kicks_feed.parquet), and the team of each player its box scores list for one team only
# (fumbles_kicks_box_teams.csv.gz). sdv-py's side is parity_fumbles_kicks_oracle.py, which holds the games.
#
# Env: CFB_RAW_JSON (cfbfastR-cfb-raw/cfb/json/raw). Run from the package root.
source("data-raw/parity_engine_feed.R")
src <- readLines("data-raw/parity_fumbles_kicks_oracle.py")
games <- unique(stringr::str_extract(grep("^    40\\d{7}:", src, value = TRUE), "\\d{9}"))
out <- "tests/testthat/fixtures/parity/fumbles_kicks_"
arrow::write_parquet(engine_feed(games), paste0(out, "feed.parquet"), compression = "zstd", compression_level = 19)
teams <- lapply(games, function(g) {
  t <- .boxscore_recoverer_teams(summary_json(g)$boxscore$players)
  data.frame(game_id = rep(g, length(t)), key = names(t), team_id = unname(t))
})
con <- gzfile(paste0(out, "box_teams.csv.gz"), "wt", encoding = "UTF-8")
utils::write.csv(dplyr::bind_rows(teams), con, row.names = FALSE)
close(con)

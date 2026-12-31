# Cuts the fixtures of tests/testthat/test-load_cfb_releases.R from the published
# release files on sportsdataverse-data. Rows are taken as they are, with the
# file's own column types (a column published with no type stays that way).
#   Rscript data-raw/release_loader_slices.R [directory holding the files]
# With no argument the files are downloaded to a temporary directory.
suppressPackageStartupMessages(library(arrow))

dir <- commandArgs(TRUE)[1]
base <- "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/"
out_dir <- file.path("tests", "testthat", "fixtures", "parity")

read_release <- function(tag, season) {
  name <- paste0(sub("^espn_cfb_", "", tag), "_", season, ".parquet")
  path <- file.path(if (is.na(dir)) tempdir() else dir, name)
  if (!file.exists(path)) utils::download.file(paste0(base, tag, "/", name), path, mode = "wb")
  read_parquet(path, as_data_frame = FALSE)
}

# `pick` gets the season as a data frame and returns the row numbers to keep.
cut_slice <- function(tag, season, pick) {
  tbl <- read_release(tag, season)
  rows <- sort(pick(as.data.frame(tbl)))
  slice <- tbl$Take(rows - 1L)
  name <- paste0(sub("^espn_cfb_", "", tag), "_", season, "_slice.parquet")
  # a few rows of up to 268 columns: the smallest once the package tarball is gzipped
  write_parquet(slice, file.path(out_dir, name), compression = "uncompressed", use_dictionary = FALSE,
                write_statistics = FALSE)
}
first <- function(n) function(df) seq_len(n)

cut_slice("cfb_schedules", 2001, first(3))
# the 2025 season's title game, a Division III game and a ranked home team
cut_slice("cfb_schedules", 2025, function(df) {
  c(which(df$playoff_bracket_slot == "CH"), which(df$home_division == "iii")[1], which(df$home_rank == 1)[1])
})
cut_slice("cfb_player_war", 2013, first(3))
cut_slice("cfb_player_war", 2026, function(df) match(c("QB", "RB", "WR", "TE"), df$position))
# 2012 publishes adot and position_group with no type, 2022 adot only, 2026 neither
cut_slice("espn_cfb_adv_player_usage", 2012, first(3))
cut_slice("espn_cfb_adv_player_usage", 2022, first(3))
cut_slice("espn_cfb_adv_player_usage", 2026, function(df) which(!is.na(df$adot) & !is.na(df$position_group))[1:3])
# with one offense that never reached the red zone
cut_slice("espn_cfb_adv_team_usage", 2004, function(df) c(1:2, which(is.na(df$rz_plays))[1]))
cut_slice("espn_cfb_adv_team_usage", 2026, first(2))
cut_slice("cfb_matchup_line", 2004, first(2))
cut_slice("cfb_matchup_line", 2025, function(df) c(1L, nrow(df)))
cut_slice("cfb_team_portal", 2015, first(3))
cut_slice("cfb_team_portal", 2026, first(3))

# Plays CFBD lists twice under two id schemes, or files in the wrong quarter, on real games of 2025:
# 401752816 and 401760366 mix ESPN's provisional rows with the final ones; 401752687 has a first-quarter
# touchdown filed after the end of the game. `*_cfbd.csv` is the published cfbfastR_cfb_pbp file of
# December 29, 2026 (id order), `*_espn.csv` the play list of the published espn_cfb_pbp file.

read_fixture <- function(name) {
  path <- test_path("fixtures", "parity", name)
  skip_if_not(file.exists(path), "parity fixture not shipped")
  utils::read.csv(path, colClasses = c(id_play = "character", game_id = "character"))
}
admin <- c("Timeout", "End Period", "End of Half", "End of Game", "placeholder")
state <- function(game, period, down, distance, spot) {
  key <- paste(game, period, down, distance, spot)
  paste(key, ave(seq_along(key), key, FUN = seq_along))
}

test_that("a second copy of a play is dropped and a play the final rows lack stays", {
  cfbd <- read_fixture("two_id_schemes_cfbd.csv")
  espn <- read_fixture("two_id_schemes_espn.csv")
  expect_identical(sum(!espn$id_play %in% cfbd$id_play) > 90, TRUE)
  out <- .pbp_ensure_play_order(cfbd)
  out <- out[order(match(out$game_id, unique(cfbd$game_id)), out$play_order), ]

  provisional <- function(d) nchar(d$id_play) - nchar(d$game_id) < 9
  expect_identical(sum(!provisional(out)), sum(!provisional(cfbd))) # no final row goes
  # ESPN has none of the provisional ids; the plays it has and CFBD's final rows lack, by state
  expect_false(any(cfbd$id_play[provisional(cfbd)] %in% espn$id_play))
  gone <- espn[!espn$id_play %in% cfbd$id_play & !espn$espn_type %in% admin, ]
  gone <- state(gone$game_id, gone$espn_period, gone$espn_down, gone$espn_distance, gone$espn_yards_to_goal)
  snaps <- cfbd[provisional(cfbd) & !cfbd$play_type %in% admin, ]
  kept <- snaps$id_play %in% out$id_play
  real <- function(d) state(d$game_id, d$period, d$down, d$distance, d$yards_to_goal) %in% gone
  expect_gt(mean(real(snaps[kept, ])), 0.85)
  expect_lt(mean(real(snaps[!kept, ])), 0.05)
  # overtime has one clock: a three-yard completion the final rows lack stays, a second copy goes
  expect_true("401752816763" %in% out$id_play)
  expect_false("401752816783" %in% out$id_play)
  ot <- out$id_play[out$game_id == "401752816"][order(out$play_order[out$game_id == "401752816"])]
  expect_lt(match("401752816763", ot), match("401752816105225215", ot)) # 1st and 10, then 2nd and 7
  expect_lte(nrow(out[out$game_id == "401752816", ]), sum(espn$game_id == "401752816"))
})

test_that("every row is in its own quarter, where ESPN has it", {
  cfbd <- read_fixture("two_id_schemes_cfbd.csv")
  espn <- read_fixture("two_id_schemes_espn.csv")
  out <- .pbp_ensure_play_order(cfbd)
  for (g in split(out, out$game_id)) {
    g <- g[order(g$play_order), ]
    expect_false(is.unsorted(g$period), info = g$game_id[1])
    rank <- espn$espn_order[match(g$id_play, espn$id_play)]
    expect_lte(sum(diff(rank[!is.na(rank)]) < 0), 2)
  }
  # the touchdown filed last: 7-0, then the kickoff
  g <- out[out$game_id == "401752687", ]
  g <- g[order(g$play_order), ]
  i <- which(g$id_play == "401752687104999903")
  expect_identical(g$play_type[i], "Passing Touchdown")
  expect_identical(which(cfbd$id_play[cfbd$game_id == "401752687"] == "401752687104999903"), sum(cfbd$game_id == "401752687"))
  expect_true(abs(espn$espn_order[espn$id_play == g$id_play[i]] - i) <= 3)
})

test_that("a provisional row goes before a later drive's plays on the same clock, and after its own", {
  row <- function(id, type, clock, drive, gain = 0) {
    data.frame(
      game_id = "401000002", id_play = paste0("401000002", id), period = 1, clock_minutes = clock, clock_seconds = 0,
      offense_play = "A", down = 1, distance = 10, yards_to_goal = 40 + gain, yards_gained = gain, play_type = type,
      drive_number = drive
    )
  }
  type_order <- function(df) {
    out <- .pbp_ensure_play_order(df)
    out$play_type[order(out$play_order)]
  }
  # a touchdown, then the kickoff that opens the next drive
  df <- rbind(row(101849901, "Punt", 9, 1), row(101859901, "Kickoff", 8, 3), row(101869901, "Rush", 7, 3),
              row(21, "Passing Touchdown", 8, 2, 40))
  expect_identical(type_order(df), c("Punt", "Passing Touchdown", "Kickoff", "Rush"))
  # a kickoff and its return for a touchdown
  df$play_type[4] <- "Kickoff Return Touchdown"
  df$drive_number[4] <- 3
  expect_identical(type_order(df), c("Punt", "Kickoff", "Kickoff Return Touchdown", "Rush"))
})

test_that("games with one id scheme in period order are left as they are", {
  df <- data.frame(
    game_id = 401000001, id_play = paste0("401000001", 101849900 + 1:6), period = c(1, 1, 2, 3, 4, 5),
    clock_minutes = c(9, 14, 3, 3, 0, 0), clock_seconds = 0, offense_play = "A", down = 1, distance = 10,
    yards_to_goal = 75, yards_gained = 0, play_type = "Rush", drive_number = 1:6
  )
  expect_identical(.pbp_ensure_play_order(df)$play_order, 1:6)
  # negative ids (a whole game, or its overtime) keep their place
  df$id_play[5:6] <- c("-101", "-102")
  expect_identical(.pbp_ensure_play_order(df)$play_order, 1:6)
  expect_identical(.place_wrong_quarter_rows(c(1, 1, 2, 2, 1), c(900, 500, 800, 700, 600), c(1, 2, 3, 3, 1)), c(1L, 5L, 2:4))
  # a late fourth-quarter row among overtime's does not turn its possessions around
  expect_identical(.place_wrong_quarter_rows(c(4, 5, 4, 5), c(10, 0, 5, 0), c(1, 2, 1, 3)), c(1L, 3L, 2L, 4L))
  expect_identical(.place_wrong_quarter_rows(c(1, NA, 1), c(9, 9, 9), 1:3), 1:3)
})

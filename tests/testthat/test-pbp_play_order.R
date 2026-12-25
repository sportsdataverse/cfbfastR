oracle_order <- function(d) {
  .espn_play_order(d$id, d$sequence, d$period, d$clock, d$drive_id, d$type,
                   d$start_text, d$end_text, d$season, d$home_score, d$away_score,
                   wallclock = d$wallclock, scoring = d$scoring,
                   drive_start_period = d$drive_start_period, drive_end_period = d$drive_end_period,
                   text = d$text, down = d$down, finals = as.numeric(c(d$home_final[1], d$away_final[1])))
}

test_that(".espn_play_order() orders plays as sdv-py does", {
  # fixtures/parity/play_order_oracle.csv.gz: raw ESPN plays for 78 games chosen to
  # exercise each repair (late inserts, drive reunite, tries filed after the kickoff,
  # crossed scoring drives, late quarter rows, rows filed after regulation, overtime,
  # duplicate ids), with the rank sdv-py's _sort_plays_ot_aware() gives
  # every row. Offline; see fixtures/parity/README.md for the commit.
  oracle <- utils::read.csv(test_path("fixtures", "parity", "play_order_oracle.csv.gz"),
                            colClasses = "character", na.strings = "")
  bad <- Filter(Negate(is.null), lapply(split(oracle, oracle$game_id), function(d) {
    d <- d[order(as.integer(d$row)), ]
    got <- oracle_order(d)
    # sdv-py drops a repeat filed after regulation: it has no rank there, and is listed here
    repeats <- which(is.na(d$sdvpy_rank))
    want <- setdiff(order(as.integer(d$sdvpy_rank)), repeats)
    ok <- identical(setdiff(as.integer(got), repeats), want) && setequal(attr(got, "reissued"), repeats)
    if (!ok) d$game_id[1]
  }))
  expect_identical(unlist(bad), NULL)
  # the fixture must be one plain id order gets wrong, or it proves nothing
  moved <- vapply(split(oracle, oracle$game_id), function(d) {
    d <- d[order(as.integer(d$row)), ]
    !identical(order(nchar(d$id), d$id, method = "radix"), order(as.integer(d$sdvpy_rank)))
  }, logical(1))
  expect_gte(sum(moved), 30L)
})

test_that("the repairs that read the score, the drive's periods and the final change their games", {
  oracle <- utils::read.csv(test_path("fixtures", "parity", "play_order_oracle.csv.gz"),
                            colClasses = "character", na.strings = "")
  game <- function(g) {
    d <- oracle[oracle$game_id == g, ]
    d[order(as.integer(d$row)), ]
  }
  ids <- function(d) d$id[oracle_order(d)]
  # Army's field goal (17-14) was entered after Navy's tying kick
  d <- game("401862844")
  expect_lt(match("401862844325", ids(d)), match("401862844316", ids(d)))
  # without ESPN's scoring flag there is nothing to judge the two drives by
  expect_gt(match("401862844325", ids(transform(d, scoring = NA))), match("401862844316", ids(transform(d, scoring = NA))))
  # a third-quarter completion with an id among the fourth quarter's
  d <- game("401858206")
  o <- ids(d)
  expect_identical(o[match("401858206878", o) + 1L], "401858206654")
  # Memphis' last three downs of the first half, filed after "End of 4th quarter"
  d <- game("401762508")
  o <- ids(d)
  expect_false(is.unsorted(as.integer(d$period[oracle_order(d)])))
  # the repeats of plays already in place, and none of them before the game is final
  d <- game("401757303")
  expect_length(attr(oracle_order(d), "reissued"), 3L)
  expect_null(attr(oracle_order(transform(d, home_final = NA)), "reissued"))
})

test_that(".pbp_ensure_play_order() falls back to exact id order", {
  # 18-digit ids sit past 2^53, where as.numeric() can no longer tell them apart
  df <- data.frame(game_id = 1, id_play = c("401635534101849911", "401635534101849902", "4016355341018499"))
  expect_identical(.pbp_ensure_play_order(df)$play_order, c(3L, 2L, 1L))
  # numeric ids: as.character(4e17) is "4e+17", which would sort by its length
  num <- data.frame(game_id = 1, id_play = c(4e17, 39e16 + 1))
  expect_identical(.pbp_ensure_play_order(num)$play_order, c(2L, 1L))
  df$play_order <- c(1L, 2L, 3L)
  expect_identical(.pbp_ensure_play_order(df)$play_order, c(1L, 2L, 3L))
})

test_that("a negative CFBD id goes after the game's positive ones, larger magnitudes later", {
  rank <- function(id, game_id = 1) .pbp_ensure_play_order(data.frame(game_id = game_id, id_play = id))$play_order
  # CFBD 2025, game 401762831: regulation has 18-digit ids, overtime -22402 to -22446
  expect_identical(rank(c("-22414", "-22402", "401762831104934901", "401762831101879901")), c(4L, 3L, 2L, 1L))
  # a game numbered below zero throughout (38 in 2022) runs by magnitude, text or number
  expect_identical(rank(c("-9", "-22446", "-101")), c(1L, 3L, 2L))
  expect_identical(rank(c(-9, -22446, -101)), c(1L, 3L, 2L))
  # short ids (CFBD from late 2025) differ in length: play 14 before play 100
  expect_identical(rank(c("401767424100", "40176742414", "4017674245")), c(3L, 2L, 1L))
  # the sign never moves a play into another game
  expect_identical(rank(c("-5", "7", "3"), game_id = c(1, 1, 2)), c(2L, 1L, 3L))
})

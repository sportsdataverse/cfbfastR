test_that(".espn_play_copies() drops ESPN's play copies as sdv-py does", {
  # fixtures/parity/copies_oracle.csv.gz: the frame sdv-py hands
  # _drop_espn_play_copies() for 20 games (in that order), whether sdv-py drops
  # each row there or in the adjacent-copy rule after it, and the type a stub
  # echo leaves on the play it repeats. Offline; see fixtures/parity/README.md.
  o <- utils::read.csv(test_path("fixtures", "parity", "copies_oracle.csv.gz"),
                       colClasses = "character", na.strings = "")
  got <- do.call(rbind, lapply(split(o, factor(o$game_id, unique(o$game_id))), function(d) {
    d <- d[order(as.integer(d$row)), ]
    cp <- .espn_play_copies(d$type, d$text, d$drive_id, as.integer(d$period), d$start_team,
                            as.integer(d$start_down), as.integer(d$start_distance),
                            as.integer(d$start_ytg), d$clock, d$id)
    type <- d$type
    type[cp$retype] <- type[cp$from[cp$retype]]
    data.frame(drop = cp$drop, type = type)
  }))
  expect_identical(got$drop, o$sdvpy_drop == "True")
  kept <- o$sdvpy_drop != "True"
  expect_identical(got$type[kept], o$sdvpy_type[kept])
  expect_gte(sum(o$sdvpy_drop == "True"), 100L)
})

test_that(".espn_drop_play_copies() drops copies from a Core-v2 frame in any row order", {
  # the adapter's wrapper: Core-v2 column names, rows in feed order (shuffled
  # here), copies dropped by play, the frame's own row order kept, a stub echo's
  # type moved with its id and abbreviation. 401752854 carries every copy kind.
  o <- utils::read.csv(test_path("fixtures", "parity", "copies_oracle.csv.gz"),
                       colClasses = "character", na.strings = "")
  d <- o[o$game_id == "401752854", ]
  d <- d[order(as.integer(d$row)), ]
  # replayed in sdv-py's order, or this proves nothing about the wrapper
  expect_identical(as.integer(.espn_play_order(d$id, d$sequence, d$period, d$clock, d$drive_id, d$type,
                                               d$start_text, d$end_text, 2025, d$home_score, d$away_score)),
                   seq_len(nrow(d)))
  df <- data.frame(
    tag = d$row, play_id = d$id, sequence_number = d$sequence, period = as.integer(d$period),
    clock = d$clock, drive_drive_id = d$drive_id, type_text = d$type,
    type_id = paste0("id:", d$type), type_abbreviation = paste0("ab:", d$type),
    start_down_distance_text = d$start_text, end_down_distance_text = d$end_text,
    home_score = d$home_score, away_score = d$away_score, text = d$text,
    start_team_id = d$start_team, start_down = as.integer(d$start_down),
    start_distance = as.integer(d$start_distance), start_yards_to_endzone = as.integer(d$start_ytg)
  )
  set.seed(9)
  df <- df[sample(nrow(df)), ]
  out <- .espn_drop_play_copies(df, 2025)
  dropped <- d$row[d$sdvpy_drop == "True"]
  expect_identical(out$tag, df$tag[!df$tag %in% dropped])
  want <- d$sdvpy_type[match(out$tag, d$row)]
  expect_identical(out$type_text, want)
  expect_identical(out$type_id, paste0("id:", want))
  expect_identical(out$type_abbreviation, paste0("ab:", want))
  expect_true(any(out$type_text != df$type_text[match(out$tag, df$tag)], na.rm = TRUE))
})

test_that(".untyped_admin_re flags the untyped rows sdv-py drops before ordering", {
  # fixtures/parity/admin_oracle.csv.gz: every feed play of six games -- 2004's untyped markers,
  # "Begin Drive", an OT drive header, empty rows, a lone kick, lone two-point tries in OT -- with
  # sdv-py's own filter (type null and the text matching _UNTYPED_ADMIN_RE); the wrapper drops
  # these rows, which is.na(type_text) & this regex reads
  o <- utils::read.csv(test_path("fixtures", "parity", "admin_oracle.csv.gz"),
                       colClasses = "character", na.strings = "")
  text <- ifelse(o$text_null == "True", "", ifelse(is.na(o$text), "", o$text))
  got <- is.na(o$type) & grepl(.untyped_admin_re, text, ignore.case = TRUE, perl = TRUE)
  expect_identical(got, o$sdvpy_admin == "True")
  expect_gte(sum(got), 15L)
})

test_that("a block of plays filed after regulation keeps no repeat and no score from there", {
  # 401757303: six fourth-quarter plays filed after "End of 4th quarter" at 42-23, off the final
  d <- utils::read.csv(test_path("fixtures", "parity", "play_order_oracle.csv.gz"),
                       colClasses = "character", na.strings = "")
  d <- d[d$game_id == "401757303", ]
  d <- d[order(as.integer(d$row)), ]
  df <- data.frame(
    play_id = d$id, sequence_number = d$sequence, period = as.integer(d$period), clock = d$clock,
    drive_drive_id = d$drive_id, type_text = d$type, text = d$text, start_down = as.integer(d$down),
    start_down_distance_text = d$start_text, end_down_distance_text = d$end_text,
    home_score = as.integer(d$home_score), away_score = as.integer(d$away_score),
    scoring_play = d$scoring == "True", drive_start_period = as.integer(d$drive_start_period),
    drive_end_period = as.integer(d$drive_end_period), wallclock = d$wallclock,
    # not in this fixture, and without them the copy rules leave these rows alone
    start_team_id = NA_character_, start_distance = NA_integer_, start_yards_to_endzone = NA_integer_
  )
  out <- .espn_drop_play_copies(df, 2025, finals = as.numeric(c(d$home_final[1], d$away_final[1])))
  expect_false(any(paste0("401757303", c("845", "848", "851")) %in% out$play_id))
  moved <- out[out$play_id %in% paste0("401757303", c("834", "839", "855")), ]
  expect_identical(moved$home_score, rep(28L, 3))
  expect_identical(moved$away_score, rep(23L, 3))
  # the engine sorts the frame again: with the repaired scores the order must stay the same
  finals <- as.numeric(c(d$home_final[1], d$away_final[1]))
  first <- df$play_id[.espn_frame_play_order(df, 2025, finals)]
  expect_identical(out$play_id[.espn_frame_play_order(out, 2025, finals)], first[first %in% out$play_id])
  # before the game is final there is no telling a stale block from the game's last plays
  live <- .espn_drop_play_copies(df, 2025)
  expect_true(all(paste0("401757303", c("845", "848", "851")) %in% live$play_id))
  expect_identical(live$home_score[live$play_id == "401757303834"], 42L)
  # an official's note in the block (one row's type swapped for it) keeps ESPN's score
  df$type_text[df$play_id == "401757303834"] <- "Official Note"
  noted <- .espn_drop_play_copies(df, 2025, finals = as.numeric(c(d$home_final[1], d$away_final[1])))
  expect_identical(noted$home_score[noted$play_id == "401757303834"], 42L)
  expect_false(anyNA(noted$home_score))
})

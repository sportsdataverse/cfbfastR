### Parity oracle for sdv-py's football game story:
###   sportsdataverse/cfb/cfb_game_story.py (adapter) +
###   sportsdataverse/_common/game_story.py (core)  -> cfb_game_story()
###
### Inputs are sdv-py's real released-play fixtures (and one game edited one
### way per case, to reach the null, NaN and score-correction branches); the
### oracles are sdv-py's output, one parquet per frame, keyed by `case` (see
### fixtures/parity/README.md and data-raw/parity_game_story_oracle.py).

skip_on_cran()

gs_path <- function(...) testthat::test_path("fixtures", "parity", ...)

# the play id as load_espn_cfb_pbp() hands it over: character
gs_read <- function(file) {
  x <- as.data.frame(arrow::read_parquet(gs_path(file)))
  for (col in names(x)) {
    if (inherits(x[[col]], "integer64")) {
      x[[col]] <- bit64::as.character.integer64(x[[col]])
    }
  }
  x
}

gs_cases <- function() {
  edited <- gs_read("game_story_edited_pbp.parquet")
  edited <- lapply(split(edited, edited$case), function(x) x[, names(x) != "case"])
  c(
    list(
      cfb = gs_read("game_story_cfb_pbp.parquet"),
      tie = gs_read("game_story_tie_pbp.parquet")
    ),
    edited
  )
}

gs_frames <- c("summary", "edges", "moment", "periods", "runs", "performers")

gs_types <- list(
  summary = c(
    "integer", "integer", "integer", "integer", "integer", "integer",
    "integer", "integer", "logical", "logical", "integer", "logical"
  ),
  edges = c(
    "integer", "integer", "integer", "character", "character", "character",
    "double", "double", "double", "integer"
  ),
  moment = c(
    "integer", "character", "integer", "integer", "character", "integer",
    "character", "double", "double", "integer", "integer", "character"
  ),
  periods = c(
    "integer", "integer", "character", "logical",
    "integer", "integer", "integer", "integer"
  ),
  runs = rep("integer", 9),
  performers = c(
    "integer", "integer", "integer", "character", "character", "double"
  )
)

gs_types_of <- function(df) unname(vapply(df, typeof, ""))

gs_expect_frame <- function(r, o, info) {
  expect_identical(names(r), names(o), info = info)
  expect_equal(nrow(r), nrow(o), info = info)
  if (nrow(r) != nrow(o)) return(invisible())
  for (col in names(o)) {
    i <- paste(info, col)
    if (is.double(r[[col]])) {
      # float sums: the two engines add in different orders
      expect_equal(r[[col]], as.double(o[[col]]), tolerance = 1e-9, info = i)
    } else {
      expect_identical(as.character(r[[col]]), as.character(o[[col]]), info = i)
    }
  }
}

test_that("cfb_game_story matches sdv-py on every frame, row and column", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cases <- gs_cases()
  oracles <- lapply(gs_frames, function(f) {
    gs_read(paste0("game_story_", f, "_oracle.parquet"))
  })
  names(oracles) <- gs_frames
  expect_setequal(names(cases), unique(oracles$summary$case))
  for (case in names(cases)) {
    story <- cfb_game_story(cases[[case]])
    expect_identical(names(story), gs_frames)
    for (frame in gs_frames) {
      o <- oracles[[frame]]
      o <- o[o$case == case, names(o) != "case", drop = FALSE]
      r <- as.data.frame(story[[frame]])
      info <- paste(case, frame)
      expect_identical(gs_types_of(r), gs_types[[frame]], info = info)
      gs_expect_frame(r, o, info)
    }
  }
})

test_that("the oracle covers the cases it is there for", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  s <- gs_read("game_story_summary_oracle.parquet")
  m <- gs_read("game_story_moment_oracle.parquet")
  e <- gs_read("game_story_edges_oracle.parquet")
  cfb <- s[s$case == "cfb", ]
  expect_setequal(cfb$game_id, c(401628319, 401628333, 401628337))
  expect_true(cfb$overtime[cfb$game_id == 401628333])
  # 401628337: the plays end 20-21, the release's final is 14-21
  expect_false(cfb$periods_agree[cfb$game_id == 401628337])
  expect_false(s$decided[s$case == "tie"])
  expect_identical(m$rule[m$case == "no_wpa"], "deciding_score")
  # stale rows hold the loser's score back until the winner's next score: that score is the lead it keeps
  stale <- m[m$case == "stale_row", ]
  expect_identical(stale$rule, "deciding_score")
  expect_identical(stale$order, 167L) # the overtime touchdown, not the first-quarter field goal at 3-0
  expect_true(all(m$rule[m$case == "cfb"] == "max_abs_wpa"))
  # no successful play: the success rate cannot be priced and ranks last
  sr <- e[e$case == "no_success" & e$edge == "success_rate", ]
  expect_true(is.na(sr$points_worth))
  expect_equal(sr$rank, 9L)
})

test_that("cfb_game_story reads integer64 ids, pos_team and a data.table", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cfb <- gs_cases()$cfb
  a <- cfb_game_story(cfb)
  raw <- as.data.frame(arrow::read_parquet(gs_path("game_story_cfb_pbp.parquet")))
  expect_true(inherits(raw$id, "integer64"))
  expect_identical(cfb_game_story(raw), a)
  renamed <- cfb
  names(renamed)[names(renamed) == "pos_team_id"] <- "pos_team"
  expect_identical(cfb_game_story(renamed), a)
  expect_identical(cfb_game_story(data.table::as.data.table(cfb)), a)
})

test_that("cfb_game_story drops plays without a game_id, with a warning", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cfb <- gs_cases()$cfb
  orphan <- cfb[cfb$game_id == 401628319, ][1:3, ]
  orphan$game_id <- NA_integer_
  expect_warning(got <- cfb_game_story(rbind(cfb, orphan)), "dropped rows without a.*3 pbp")
  expect_identical(got, cfb_game_story(cfb))
})

test_that("cfb_game_story returns the documented empty frames", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cfb <- gs_cases()$cfb
  empty <- cfb_game_story(cfb[0, ])
  expect_identical(names(empty), gs_frames)
  for (frame in gs_frames) {
    expect_equal(nrow(empty[[frame]]), 0L)
    expect_identical(gs_types_of(empty[[frame]]), gs_types[[frame]], info = frame)
  }
  drop <- c("EPA", "late_down")
  expect_error(cfb_game_story(cfb[, setdiff(names(cfb), drop)]), "EPA")
})

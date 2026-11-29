### Parity oracle for sdv-py's football game story:
###   sportsdataverse/cfb/cfb_game_story.py (adapter) +
###   sportsdataverse/_common/game_story.py (core)  -> cfb_game_story()
###
### Inputs are sdv-py's real released-play fixtures; the oracles are its output,
### one parquet per frame, keyed by `case` (see fixtures/parity/README.md).

gs_path <- function(...) testthat::test_path("fixtures", "parity", ...)

gs_read <- function(file) {
  x <- as.data.frame(arrow::read_parquet(gs_path(file)))
  for (col in names(x)) {
    if (inherits(x[[col]], "integer64")) x[[col]] <- bit64::as.character.integer64(x[[col]])
  }
  x
}

gs_cases <- function() {
  # the play id arrives as load_espn_cfb_pbp() hands it over: character
  cfb <- gs_read("game_story_cfb_pbp.parquet")
  no_wpa <- cfb[cfb$game_id == 401628333, ]
  no_wpa$wpa <- NA_real_
  list(cfb = cfb, cfb_no_wpa = no_wpa, tie = gs_read("game_story_tie_pbp.parquet"))
}

gs_frames <- c("summary", "edges", "moment", "periods", "runs", "performers")

gs_types <- list(
  summary = c("integer", "integer", "integer", "integer", "integer", "integer", "integer",
              "integer", "logical", "logical", "integer", "logical"),
  edges = c("integer", "integer", "integer", "character", "character", "character",
            "double", "double", "double", "integer"),
  moment = c("integer", "character", "integer", "integer", "character", "integer",
             "character", "double", "double", "integer", "integer", "character"),
  periods = c("integer", "integer", "character", "logical", "integer", "integer", "integer", "integer"),
  runs = rep("integer", 9),
  performers = c("integer", "integer", "integer", "character", "character", "double")
)

test_that("cfb_game_story matches sdv-py on every frame, row and column", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cases <- gs_cases()
  for (frame in gs_frames) {
    oracle <- gs_read(paste0("game_story_", frame, "_oracle.parquet"))
    for (case in names(cases)) {
      r <- as.data.frame(cfb_game_story(cases[[case]])[[frame]])
      o <- oracle[oracle$case == case, setdiff(names(oracle), "case"), drop = FALSE]
      info <- paste(case, frame)
      expect_identical(names(r), names(o), info = info)
      expect_identical(unname(vapply(r, typeof, "")), gs_types[[frame]], info = info)
      expect_equal(nrow(r), nrow(o), info = info)
      if (nrow(r) != nrow(o)) next
      for (col in names(o)) {
        if (is.double(r[[col]])) {
          # float sums: the two engines add in different orders
          expect_equal(r[[col]], as.double(o[[col]]), tolerance = 1e-9, info = paste(info, col))
        } else {
          expect_identical(as.character(r[[col]]), as.character(o[[col]]), info = paste(info, col))
        }
      }
    }
  }
})

test_that("the oracle covers the cases it is there for", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  s <- gs_read("game_story_summary_oracle.parquet")
  m <- gs_read("game_story_moment_oracle.parquet")
  expect_setequal(s$game_id[s$case == "cfb"], c(401628319, 401628333, 401628337))
  expect_true(any(s$overtime & s$case == "cfb"))
  expect_false(all(s$periods_agree))  # 401628337: the plays end on another score
  expect_false(s$decided[s$case == "tie"])
  expect_identical(m$rule[m$case == "cfb_no_wpa"], "deciding_score")
  expect_true(all(m$rule[m$case == "cfb"] == "max_abs_wpa"))
})

test_that("cfb_game_story reads pos_team when pos_team_id is absent, and from a data.table", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cfb <- gs_cases()$cfb
  a <- cfb_game_story(cfb)
  renamed <- cfb
  names(renamed)[names(renamed) == "pos_team_id"] <- "pos_team"
  expect_identical(cfb_game_story(renamed), a)
  expect_identical(cfb_game_story(data.table::as.data.table(cfb)), a)
})

test_that("cfb_game_story returns the documented empty frames and names missing columns", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cfb <- gs_cases()$cfb
  empty <- cfb_game_story(cfb[0, ])
  expect_identical(names(empty), gs_frames)
  for (frame in gs_frames) {
    expect_equal(nrow(empty[[frame]]), 0L)
    expect_identical(unname(vapply(empty[[frame]], typeof, "")), gs_types[[frame]], info = frame)
  }
  expect_error(cfb_game_story(cfb[, setdiff(names(cfb), c("EPA", "late_down"))]), "EPA")
})

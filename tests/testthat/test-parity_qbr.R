### Parity oracle: sdv-py's xQBR components on real games -> create_qbr()
###
### fixtures/parity/qbr_pbp.csv.gz holds every play of five real games as
### sdv-py's CFBPlayProcess published them, under cfbfastR's column names;
### fixtures/parity/qbr_oracle.csv holds sdv-py's per-quarterback per-game QBR
### components from its own box score (provenance in fixtures/parity/README.md).
### sdv-py averages them over its scrimmage plays -- no special teams, no
### kneel-down, no timeout / extra point / two-point try / "Penalty" row -- so
### create_qbr() must too.
###
### The plays are replayed twice: as sdv-py published them, carrying its
### `scrimmage_play` flag, and with `scrimmage_play`, `sp`, `kneel_down` and
### `fg_attempt` dropped, which is what a cfbfastR frame looks like: then the
### flag is derived from the play type, text and clock.
###
### Tolerance 1e-9 (absolute): the same weighted means over the same doubles,
### which the csv round-trips exactly; only summation order can differ.
###
### Not compared: `exp_qbr`. It is the booster's output on these components, and
### which booster the cfb_model_artifacts bundle serves is not pinned to the
### capture; the components are what decides it.

pbp_path <- testthat::test_path("fixtures", "parity", "qbr_pbp.csv.gz")
oracle_path <- testthat::test_path("fixtures", "parity", "qbr_oracle.csv")
components <- c("qbr_epa", "sack_epa", "pass_epa", "rush_epa", "pen_epa")

read_qbr_fixture <- function(path) {
  utils::read.csv(path, colClasses = c(game_id = "character",
                                       pos_team = "character"),
                  stringsAsFactors = FALSE, encoding = "UTF-8",
                  na.strings = "")
}

compare_to_oracle <- function(pbp) {
  oracle <- read_qbr_fixture(oracle_path)
  out <- as.data.frame(create_qbr(pbp, qbr_model = NA))
  key <- function(d) paste(d$game_id, d$pos_team, d$athlete_name, sep = "|")
  # The same quarterbacks: anyone who threw a pass on a scrimmage play.
  expect_setequal(key(out), key(oracle))
  m <- merge(oracle, out, by = c("game_id", "pos_team", "athlete_name"),
             suffixes = c("_py", "_r"))
  expect_equal(nrow(m), nrow(oracle))
  for (cmp in components) {
    py <- m[[paste0(cmp, "_py")]]
    r <- m[[paste0(cmp, "_r")]]
    # No qualifying play is missing on both sides, never a number on one.
    expect_identical(is.na(r), is.na(py), label = paste(cmp, "missingness"))
    ok <- !is.na(py) & !is.na(r)
    expect_lt(max(c(0, abs(r[ok] - py[ok]))), 1e-9, label = paste(cmp, "max abs diff"))
  }
}

skip_if_no_qbr_oracle <- function() {
  testthat::skip_if_not(file.exists(pbp_path) && file.exists(oracle_path),
                        "QBR parity oracle not generated")
}

test_that("create_qbr reproduces sdv-py's QBR components on real games", {
  skip_if_no_qbr_oracle()
  compare_to_oracle(read_qbr_fixture(pbp_path))
})

test_that("create_qbr derives sdv-py's scrimmage plays when the frame has no flag", {
  skip_if_no_qbr_oracle()
  pbp <- read_qbr_fixture(pbp_path)
  bare <- pbp[, setdiff(names(pbp),
                        c("scrimmage_play", "sp", "kneel_down", "fg_attempt"))]
  derived <- .qbr_scrimmage_play(bare)
  # Allow-list, by design: sdv-py's exclusion list spells the try types
  # "Two-Point Pass" / "Two-Point Rush", which ESPN never files a play as, so
  # it keeps the "Two Point Pass" row of 401520256 as a scrimmage play.
  # cfbfastR excludes it (the row names no passer, so no component moves).
  try_row <- pbp$play_type %in% c("Two Point Pass", "Two Point Rush")
  expect_equal(sum(try_row), 1L)
  expect_false(any(derived[try_row]))
  # Play for play everywhere else -- the anonymous end-of-half TEAM kneels and
  # the named "takes a knee" rows (three of them quarterbacks') included.
  expect_identical(derived[!try_row], pbp$scrimmage_play[!try_row] == 1)
  compare_to_oracle(bare)
})

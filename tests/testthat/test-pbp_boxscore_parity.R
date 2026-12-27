### pbp-to-boxscore parity gate.
###
### Ported from sdv-py's `tools/validation/checks/boxscore_parity`. The per-play
### parity tests check a play against itself; this checks whether the flags ADD
### UP to ESPN's official team box, which is the only cheap end-to-end judge of
### whether parsing put the right events on the right TEAM. An attribution bug
### leaves every per-play assertion green and shows up here immediately.
###
### Floors are measured from real data, never guessed, and are per-stat because
### parity is strongly era-dependent: modern seasons reconcile above 90% on the
### count stats while 2004 yardage sits near zero. A single pooled threshold
### would be simultaneously too loose for one era and impossible for the other.

pbp_path <- testthat::test_path("fixtures", "parity", "boxparity_pbp.parquet")
box_path <- testthat::test_path("fixtures", "parity", "boxparity_box.parquet")
golden_path <- testthat::test_path("fixtures", "parity", "sdvpy_golden.parquet")

skip_if_no_fixture <- function() {
  testthat::skip_on_cran()
  testthat::skip_if_not(all(file.exists(pbp_path, box_path, golden_path)),
                        "boxscore-parity fixtures not generated")
  testthat::skip_if_not_installed("arrow")
}

measured <- function(seasons = 2004:2100) {
  p <- as.data.frame(arrow::read_parquet(pbp_path))
  b <- as.data.frame(arrow::read_parquet(box_path))
  # The box counts accepted fouls, charged to the penalized team: the golden
  # fixture holds the same plays in the same order with those columns.
  g <- as.data.frame(arrow::read_parquet(
    golden_path, col_select = c("game_id", "text", "penalty_yards_signed", "penalty_declined",
                                "penalty_offset", "penalty_team_id")
  ))
  stopifnot(identical(as.character(g$game_id), as.character(p$game_id)),
            identical(as.integer(g$penalty_yards_signed), as.integer(p$penalty_yards_signed)))
  p <- cbind(p, g[c("text", "penalty_declined", "penalty_offset", "penalty_team_id")])
  # Both frames carry fixture_game_id; the pbp side also carries sdv-py's own
  # game_id with the same value, so drop it rather than colliding the two.
  p$game_id <- as.character(p$fixture_game_id)
  p$fixture_game_id <- NULL
  b$game_id <- as.character(b$fixture_game_id)
  b$fixture_game_id <- NULL
  b$team_key <- as.character(b$team_key)
  agg <- .pbp_boxscore_aggregate(p)
  .pbp_boxscore_parity(agg[agg$season %in% seasons, ], b)
}

test_that("the aggregation encodes the three NCAA conventions", {
  testthat::skip_on_cran()
  # These are the definitions that were PROVEN against the box, and two are the
  # opposite of the NFL's. Getting any of them wrong shifts a whole stat.
  # The last row gives B a possession of its own. That is not padding: the
  # penalty totals are LEFT-joined onto the offensive aggregate (as sdv-py does),
  # so a team with no offensive snaps carries no row to attach its penalties to.
  # Every real game has both teams on offence, so this is the realistic shape.
  pbp <- data.frame(
    game_id = "G1", season = 2024,
    pos_team_id = c("A", "A", "A", "A", "A", "B"),
    def_pos_team_id = c("B", "B", "B", "B", "B", "A"),
    rush = c(1, 0, 0, 0, 0, 0), pass = c(0, 1, 1, 0, 0, 0),
    completion = c(0, 1, 0, 0, 0, 0), sack = c(0, 0, 1, 0, 0, 0),
    int = 0, fumble_lost = 0,
    penalty_flag = c(0, 0, 0, 1, 1, 0),
    penalty_yards_signed = c(0, 0, 0, 15, -5, 0),
    yds_rushed = c(7, 0, 0, 0, 0, 0), yds_receiving = c(0, 12, 0, 0, 0, 0),
    yds_sacked = c(0, 0, -8, 0, 0, 0), stringsAsFactors = FALSE
  )
  a <- .pbp_boxscore_aggregate(pbp)
  ta <- a[a$team_key == "A", ]
  tb <- a[a$team_key == "B", ]

  # NCAA charges a sack to RUSHING -- attempt and yardage both.
  expect_equal(ta$rush_att, 2)
  expect_equal(ta$rush_yds, -1)
  # Pass attempts EXCLUDE sacks.
  expect_equal(ta$pass_att, 1)
  expect_equal(ta$pass_yds, 12)
  # A penalty belongs to the team that COMMITTED it: positive signed yardage
  # means the offence gained, so the defence was flagged.
  expect_equal(tb$penalties, 1)
  expect_equal(tb$penalty_yds, 15)
  expect_equal(ta$penalties, 1)
  expect_equal(ta$penalty_yds, 5)
})

test_that("turnovers are interceptions plus fumbles lost", {
  testthat::skip_on_cran()
  pbp <- data.frame(
    game_id = "G1", season = 2024, pos_team_id = "A", def_pos_team_id = "B",
    rush = 0, pass = c(1, 1, 0), completion = 0, sack = 0,
    int = c(1, 0, 0), fumble_lost = c(0, 0, 1),
    penalty_flag = 0, penalty_yards_signed = 0,
    yds_rushed = 0, yds_receiving = 0, yds_sacked = 0, stringsAsFactors = FALSE
  )
  a <- .pbp_boxscore_aggregate(pbp)
  expect_equal(a$interceptions, 1)
  expect_equal(a$fumbles_lost, 1)
  expect_equal(a$turnovers, 2)
})

test_that("an empty frame yields the documented schema, not an error", {
  testthat::skip_on_cran()
  a <- .pbp_boxscore_aggregate(data.frame())
  expect_s3_class(a, "data.frame")
  expect_equal(nrow(a), 0L)
  expect_true(all(c("game_id", "team_key", "turnovers", "penalty_yds") %in% names(a)))
})

test_that("parity against ESPN's own box clears the measured floors", {
  testthat::skip_on_cran()
  skip_if_no_fixture()
  # Floors measured 2026-08-19 (penalties 2026-12-16, by era 2026-12-26) over the
  # 60-game fixture corpus. The pooled ones are loose, since the pre-2014 games drag
  # the yardage stats down hard; each era is also held to its own. Raise them only
  # after confirming a parity CHANGE is an improvement; never lower one to silence a
  # regression you have not explained.
  eras <- list(all = 2004:2100, pre_2014 = 2004:2013, from_2014 = 2014:2100)
  expect_named(.pbp_boxscore_parity_floors, names(eras))
  for (era in names(eras)) {
    m <- measured(eras[[era]])
    floors <- .pbp_boxscore_parity_floors[[era]]
    expect_setequal(m$stat, names(floors))
    for (i in seq_len(nrow(m))) {
      expect_gte(m$rate[i], floors[[m$stat[i]]],
                 label = paste0(m$stat[i], " parity, ", era, ": ", round(m$rate[i], 3), " (n=", m$n[i], ")"))
    }
  }
})

test_that("the parity measurement is not silently grading a subset", {
  testthat::skip_on_cran()
  skip_if_no_fixture()
  m <- measured()
  # A null join key is removed by the join, which SHIFTS the measured rate with
  # nothing reported -- the check would quietly grade itself on whatever
  # matched. Every stat must be measured over a comparable number of rows.
  expect_gt(min(m$n), 50L)
  expect_lt(max(m$n) - min(m$n), max(m$n) * 0.5)
})

test_that("the aggregate covers every team-game that has offensive plays", {
  testthat::skip_on_cran()
  skip_if_no_fixture()
  p <- as.data.frame(arrow::read_parquet(pbp_path))
  b <- as.data.frame(arrow::read_parquet(box_path))
  p$game_id <- as.character(p$fixture_game_id)
  b$game_id <- as.character(b$fixture_game_id)
  b$team_key <- as.character(b$team_key)
  a <- .pbp_boxscore_aggregate(p)

  key <- function(d) paste(d$game_id, d$team_key)
  missing <- b[!key(b) %in% key(a), , drop = FALSE]

  # 112 aggregate rows vs 120 box rows looks like the join silently losing
  # eight team-games. Measured 2026-08-19: it is not. The eight belong to FOUR
  # games that contribute exactly one play row each, with a null pos_team --
  # no offensive plays exist to aggregate, so no row can be produced. Asserted
  # rather than assumed, because the benign reading and the bug look identical
  # from the row counts alone.
  for (g in unique(missing$game_id)) {
    pg <- p[p$game_id == g, , drop = FALSE]
    # Resolve the key the way production does. Reading `pg$pos_team` directly
    # would make this assertion VACUOUS if the column were ever renamed:
    # `all(is.na(NULL))` is TRUE, so a genuinely missing aggregate would pass.
    key <- .attr_col(pg, "pos_team_id", "pos_team")
    expect_false(is.null(key),
                 label = paste0("game ", g, " has no offensive-team key column"))
    expect_true(all(is.na(key)),
                label = paste0("game ", g, " has offensive plays but no aggregate"))
  }
})

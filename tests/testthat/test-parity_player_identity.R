# Who a play-text name is, and who threw a nameless pass, against
# sportsdataverse-py on whole real games (2004-2024). The rows hold what went
# into sdv-py's match and what came out; see
# data-raw/parity_player_identity_oracle.py.

identity_fixture <- function(stem) {
  as.data.frame(arrow::read_parquet(
    testthat::test_path("fixtures", "parity", paste0("player_identity_", stem, ".parquet"))
  ))
}

skip_if_no_arrow <- function() {
  skip_on_cran()
  skip_if_not_installed("arrow")
}

# R's own match on one game, with the roster and box score sdv-py had.
identity_run <- function(game, box = TRUE) {
  of <- function(stem) {
    d <- identity_fixture(stem)
    d[d$game_id == game, , drop = FALSE]
  }
  plays <- of("plays")
  counts <- of("box")
  ids <- c("athlete_id", "display_name", "team_id")
  parts <- plays[, grep("^part_", names(plays))]
  names(parts) <- sub("^part_", "", names(parts))
  out <- .pbp_attach_player_ids(
    plays[, !grepl("^(want|part)_", names(plays))],
    roster = rbind(of("roster")[, ids], counts[, ids]),
    participants = cbind(play_id = plays$id, parts),
    boxscore = if (box) counts
  )
  want <- plays[, grep("^want_", names(plays))]
  names(want) <- sub("^want_", "", names(want))
  list(r = out, want = want)
}

differs <- function(a, b) !((is.na(a) & is.na(b)) | (a == b) %in% TRUE)

test_that("a teammate gets no id from his surname", {
  skip_if_no_arrow()
  # 2005 Louisiana @ Texas: ESPN lists only Vince Young
  g <- identity_run(252460251)$r
  selvin <- g$rusher_player_name %in% "Selvin Young"
  expect_equal(sum(selvin), 8L)
  expect_true(all(is.na(g$rusher_player_id[selvin])))
  expect_true(all(g$rusher_player_id[g$rusher_player_name %in% "Vince Young"] == "135107"))
  # 2012 Kansas @ West Virginia: the kicker is not his quarterback
  g <- identity_run(323360277)$r
  corey <- g$kickoff_player_name %in% "Corey Smith"
  expect_equal(sum(corey), 10L)
  expect_true(all(is.na(g$kickoff_player_id[corey])))
})

test_that("one player under two names keeps his id where the box score shows it", {
  skip_if_no_arrow()
  # 2009 Maryland @ Duke: the text calls Thaddeus Lewis "Justin Lewis"
  g <- identity_run(292970150)$r
  justin <- g$passer_player_name %in% "Justin Lewis"
  expect_gte(sum(justin), 44L)
  expect_setequal(g$passer_player_id[justin], "191344")
  # without a box score nothing can prove it
  g <- identity_run(292970150, box = FALSE)$r
  expect_true(all(is.na(g$passer_player_id[justin])))
})

test_that("ESPN naming him on the play vouches for the text name", {
  skip_if_no_arrow()
  # 2014 Western Kentucky @ Florida Atlantic: "Greg Howell" is Buddy Howell
  g <- identity_run(400548051)$r
  fumble <- g$fumble_player_name %in% "Greg Howell"
  expect_gte(sum(fumble), 1L)
  expect_setequal(g$fumble_player_id[fumble], "3122716")
})

test_that("a nameless throw takes the only box passer, else stays TEAM", {
  skip_if_no_arrow()
  g <- identity_run(401309839)$r
  expect_equal(sum(g$passer_player_name %in% "Dylan Morris"), 46L)
  expect_setequal(g$passer_player_id[g$passer_player_name %in% "Dylan Morris"], "4569598")
  # 2021 Robert Morris @ Central Michigan: one box passer against four
  g <- identity_run(401309548)$r
  nameless <- grepl("^pass incomplete", g$play_text) & g$pass == 1
  expect_setequal(g$passer_player_name[nameless & g$pos_team_id == "2523"], "George Martin")
  expect_setequal(g$passer_player_name[nameless & g$pos_team_id == "2117"], "TEAM")
  # more throws than his official attempts: a play ESPN files twice
  plays <- identity_fixture("plays")
  plays <- plays[plays$game_id == 401309839 & plays$pos_team_id %in% "264", ]
  plays$passer_player_id <- NA_character_
  box <- identity_fixture("box")
  box <- box[box$game_id == 401309839, ]
  once <- .pbp_fill_sole_passer(plays, box)
  twice <- .pbp_fill_sole_passer(rbind(plays, plays), box)
  expect_equal(sum(once$passer_player_id %in% "4569598"), 46L)
  expect_false(any(twice$passer_player_id %in% "4569598"))
})

test_that("the passer of a nameless throw is TEAM, not the word incomplete", {
  skip_if_no_arrow()
  plays <- identity_fixture("plays")
  plays <- plays[grepl("^pass (in)?complete", plays$play_text) & plays$play_type %in%
                   c("Pass Incompletion", "Pass Reception", "Pass Completion"), ]
  expect_gt(nrow(plays), 100L)
  df <- data.frame(
    game_id = plays$game_id, season = 2022, id_play = plays$id, play_type = plays$play_type,
    play_text = plays$play_text, period = 1, down = 1, distance = 10, yards_to_goal = 50,
    yards_gained = 0, change_of_poss = 0, change_of_pos_team = 0
  )
  df <- add_player_cols(.pbp_clean_pbp_dat(penalty_detection(df), season = 2022))
  expect_setequal(df$passer_player_name[df$pass == 1], "TEAM")
})

test_that("R agrees with sdv-py on every id and passer of every game", {
  skip_if_no_arrow()
  games <- unique(identity_fixture("plays")$game_id)
  expect_length(games, 31L)
  cells <- do.call(rbind, lapply(games, function(game) {
    g <- identity_run(game)
    cols <- intersect(names(g$want), names(g$r))
    do.call(rbind, lapply(cols, function(col) {
      at <- which(differs(g$r[[col]], g$want[[col]]))
      if (!length(at)) return(NULL)
      data.frame(game, col, id = g$r$id[at], r = g$r[[col]][at], want = g$want[[col]][at],
                 name = g$r[[sub("_id(2?)$", "_name\\1", col)]][at])
    }))
  }))
  # Every id agrees. sdv-py also drops the play call from a name it matched
  # ("Chip Bowden screen"); R keeps the text, and its id is the same.
  expect_setequal(cells$col, "passer_player_name")
  expect_equal(nrow(cells), 10L)
  expect_equal(sub(" (screen|sideline|crossing|deep out)$", "", cells$r), cells$want)
})

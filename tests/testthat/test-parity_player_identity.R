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

# espn_cfb_pbp_v2(epa_wpa = TRUE) on the real feed of Montana @ Washington 2021,
# with the requests and the model stages mocked.
identity_v2 <- function(resolve_names = TRUE) {
  game <- 401309839
  of <- function(stem) {
    d <- identity_fixture(stem)
    d[d$game_id == game, , drop = FALSE]
  }
  ids <- c("athlete_id", "display_name", "team_id")
  box <- of("box")
  side <- list(names = unique(box[, ids[1:2]]), records = unique(box[, ids]), box = box[, names(box) != "game_id"])
  team <- function(p, id, name, abbreviation, score) {
    stats::setNames(
      list(id, name, name, abbreviation, NA, NA, NA, score),
      paste0(p, c("_team_id", "_team", "_team_name", "_team_abbreviation", "_team_color",
                  "_team_alternate_color", "_team_rank", "_final_score"))
    )
  }
  meta <- c(
    list(season = 2021, season_type = 2L, week = 1L, neutral_site = FALSE, conference_competition = FALSE,
         game_date = "2021-09-04"),
    team("home", "264", "Washington", "WASH", 7L), team("away", "149", "Montana", "MONT", 13L)
  )
  pass_on <- function(x, ...) x
  match_ids <- .pbp_attach_player_ids
  given <- NULL
  local_mocked_bindings(
    .pbp_attach_player_ids = function(raw_df, ...) {
      given <<- list(...)
      match_ids(raw_df, ...)
    },
    espn_cfb_game_drives = function(...) identity_fixture("feed"),
    .espn_pbp_game_meta = function(...) meta,
    .espn_cfb_pbp_sidecar = function(...) side,
    .espn_cfb_roster_frame = function(...) of("roster")[, ids],
    .espn_cfb_pbp_line = function(...) list(spread = NA_real_, over_under = NA_real_),
    .cfb_model = function(...) NULL,
    .pbp_prep_epa_df_after = pass_on, .pbp_create_epa = pass_on, .pbp_add_vegas_wp = pass_on,
    .pbp_create_wpa_naive = pass_on, .pbp_add_cp_cpoe = pass_on, .pbp_add_xpass = pass_on,
    .pbp_add_two_pt_prob = pass_on, .pbp_add_two_pt_decision = pass_on, .pbp_add_fourth_down = pass_on
  )
  plays <- espn_cfb_pbp_v2(game, epa_wpa = TRUE, output = "full", resolve_names = resolve_names)
  list(plays = as.data.frame(plays), given = given)
}

test_that("espn_cfb_pbp_v2() returns the passers and ids the engine resolved", {
  skip_if_no_arrow()
  run <- identity_v2()
  x <- run$plays
  throws <- x$pass %in% 1 & !(x$sack %in% 1)
  expect_equal(sum(throws & x$passer_player_name %in% "Dylan Morris"), 46L)
  expect_equal(sum(throws & x$passer_player_id %in% "4569598"), 46L)
  expect_equal(sum(throws & x$passer_player_id %in% "4048241"), 22L)
  # the id match also gets ESPN's participants, which can vouch for a name
  feed <- identity_fixture("feed")
  at <- match(feed$play_id, run$given$participants$play_id)
  expect_equal(run$given$participants$returner_player_id[at], feed$returner_player_id)
  expect_gt(sum(!is.na(feed$returner_player_id)), 0L)
  # with no box score the same throws are the team's
  x <- identity_v2(resolve_names = FALSE)$plays
  expect_equal(sum(x$passer_player_name %in% "Dylan Morris"), 0L)
  expect_gt(sum(x$passer_player_name %in% "TEAM"), 46L)
})

test_that("a player known only by initial beats the opponent's full name", {
  roster <- data.frame(
    athlete_id = c("222", "222", "111"), display_name = c("Brandon Smith", "Brandon Smith", "B. Smith"),
    team_id = c("2", "2", "1")
  )
  df <- data.frame(rusher_player_name = "Brandon Smith", fumble_player_name = "Brandon Smith", pos_team_id = "1")
  out <- .pbp_attach_player_ids(df, roster)
  expect_equal(out$rusher_player_id, "111")
  # pos_team_id only guesses the fumbler's team
  expect_equal(out$fumble_player_id, "222")
})

test_that("a passer the text names is never TEAM", {
  df <- data.frame(
    game_id = 1, season = 2005, id_play = 1:3, play_type = c("Sack", "Sack", "Pass Incompletion"),
    play_text = c("Zack Asack sacked at the Duke 18 for a loss of 5 yards.", "sacked for a loss of 4 yards to the Mont 32",
                  "pass incomplete to Jay Fagnano"),
    period = 1, down = 1, distance = 10, yards_to_goal = 50, yards_gained = 0, change_of_poss = 0, change_of_pos_team = 0
  )
  out <- add_player_cols(.pbp_clean_pbp_dat(penalty_detection(df), season = 2005))
  expect_equal(out$passer_player_name[out$pass %in% 1 & out$id_play > 1], c("TEAM", "TEAM"))
  expect_false(out$passer_player_name[1] %in% "TEAM")
})

test_that("a play vouches for a name only when it calls him nothing else", {
  # a capture cut inside "OSU BOLDEN, Silas"
  expect_true(.text_vouches("punt return by osu bolden silas", "osu bolden", "silas bolden", FALSE))
  expect_true(.text_vouches("greg howell fumbled", "greg howell", "buddy howell", TRUE))
  expect_false(.text_vouches("greg howell fumbled", "greg howell", "buddy howell", FALSE))
  expect_false(.text_vouches("greg howell run buddy howell fumbled", "greg howell", "buddy howell", TRUE))
})

test_that("a fair catch is no counted return", {
  df <- data.frame(punt_fair_catch = c(1, 0), kickoff_fair_catch = c(0, 1))
  expect_equal(.counted_category("punt_return", df), c(NA, "puntReturns"))
  expect_equal(.counted_category("kickoff_return", df), c("kickReturns", NA))
})

test_that("only a throw with no passer at all is filled", {
  plays <- data.frame(
    play_text = c("pass incomplete to Jay Fagnano", "pass incomplete to Jay Fagnano", "TEAM pass incomplete",
                  "pass incomplete to Jay Fagnano"),
    pass = 1, sack = 0, pos_team_id = "264", passer_player_name = "TEAM",
    passer_player_id = c(NA, "-264", NA, "111")
  )
  box <- data.frame(athlete_id = "4569598", display_name = "Dylan Morris", team_id = "264", category = "passing", count = 9L)
  out <- .pbp_fill_sole_passer(plays, box)
  expect_equal(out$passer_player_id, c("4569598", "4569598", NA, "111"))
  expect_equal(out$passer_player_name, c("Dylan Morris", "Dylan Morris", "TEAM", "TEAM"))
})

test_that("ESPN's own participant stands over the engine's match", {
  espn <- data.frame(play_id = c("1", "2"), passer_player_id = c("10", NA))
  engine <- data.frame(id_play = c("2", "1"), passer_player_id = c("20", "99"))
  expect_equal(.espn_fill_identity(espn, engine)$passer_player_id, c("10", "20"))
})

test_that("a filled name and id are one athlete's", {
  # ESPN's id without a name, where the engine has another athlete, no id, nobody, or the same one
  espn <- data.frame(play_id = as.character(1:6), passer_player_name = c(NA, NA, NA, NA, "Sam Jones", "Alex Jones"),
                     passer_player_id = c("10", "10", "20", NA, NA, NA))
  engine <- data.frame(id_play = as.character(1:6), passer_player_name = "Alex Jones",
                       passer_player_id = c("20", NA, "20", "20", "20", "20"))
  out <- .espn_fill_identity(espn, engine)
  expect_equal(out$passer_player_name, c(NA, NA, "Alex Jones", "Alex Jones", "Sam Jones", "Alex Jones"))
  expect_equal(out$passer_player_id, c("10", "10", "20", "20", NA, "20"))
})

test_that("only ESPN's participant in the role vouches for a name", {
  plays <- data.frame(
    id_play = as.character(1:7),
    play_text = c("pass complete to Corey Smith for 5 yards", "pass complete to Corey Smith for 5 yards",
                  "pass complete to Corey Smith for 5 yards Corey Smith fumbled", "Corey Smith sacked Corey Smith fumbled",
                  "Corey Smith run for 4 yards Corey Smith fumbled",
                  "punt for 40 yards, Corey Smith returns for 5 yards Corey Smith fumbled",
                  "pass intercepted Corey Smith return for 5 yards Corey Smith fumbled"),
    pass = c(1, 1, 1, 1, 0, 0, 1), rush = c(0, 0, 0, 0, 1, 0, 0), sack = c(0, 0, 0, 1, 0, 0, 0),
    int = c(0, 0, 0, 0, 0, 0, 1), completion = c(1, 1, 1, 0, 0, 0, 0),
    pos_team_id = rep(c("9", "8"), c(5, 2)), def_pos_team_id = rep(c("8", "9"), c(5, 2)),
    receiver_player_name = c("Corey Smith", "Corey Smith", NA, NA, NA, NA, NA),
    fumble_player_name = c(NA, NA, rep("Corey Smith", 5))
  )
  roster <- data.frame(athlete_id = "111", display_name = "John Smith", team_id = "9")
  # he threw it, caught it, threw it, was sacked, ran it, returned it, intercepted it; one play at a time,
  # since a name a play vouches for is his everywhere
  him <- function(...) ifelse(1:7 %in% c(...), "111", NA)
  parts <- data.frame(play_id = as.character(1:7), passer_player_id = him(1, 3, 4), receiver_player_id = him(2),
                      rusher_player_id = him(5), returner_player_id = him(6), pass_defender_player_id = him(7))
  got <- lapply(1:7, function(i) {
    .pbp_attach_player_ids(plays[i, ], roster = roster, participants = parts[i, ], boxscore = NULL)
  })
  expect_equal(vapply(got[1:2], `[[`, character(1), "receiver_player_id"), c(NA, "111"))
  expect_equal(vapply(got[3:7], `[[`, character(1), "fumble_player_id"), c(NA, rep("111", 4)))
})

test_that("a player who recovers the fumble he lost, forced or sacked loose keeps his id", {
  # real plays (400548408104849906, 400876092101874101, 400548376103998001, 401112512102959808, 401524060103887405):
  # ESPN's athlete goes by another first name than the text's, and is listed as the returner, the forcer, the
  # sacker and the rusher -- and last as the passer of a ball his receiver lost, which says nothing
  plays <- data.frame(
    id_play = as.character(1:5),
    play_text = c(
      "Adam Lutz punt for 34 yds , Isaiah Lewis returns for no gain to the AppSt 28 Isaiah Lewis fumbled, recovered by AppSt Isaiah Lewis",
      "Matthew Dayes run for 3 yds to the Vandy 20 Matthew Dayes fumbled, forced by Arnold Tarpley, recovered by Vandy Arnold Tarpley",
      "Justin Worley sacked by Jalen Tabor for a loss of 13 yards to the Tenn 30 Justin Worley fumbled, recovered by Fla Jalen Tabor",
      "Micale Cunningham run for a loss of 6 yards to the NCSt 49 Micale Cunningham fumbled, recovered by Lvile Micale Cunningham",
      "pass complete to Anthony Gould for no gain Anthony Gould fumbled, recovered by ORST Sam Uiagalelei"
    ),
    pass = c(0, 0, 1, 0, 1), rush = c(0, 1, 0, 1, 0), sack = c(0, 0, 1, 0, 0), int = 0, completion = c(0, 0, 0, 0, 1),
    pos_team_id = "9", def_pos_team_id = "9", fumble_recovery_team = "9",
    fumble_recovered_player_name = c("AppSt Isaiah Lewis", "Vandy Arnold Tarpley", "Fla Jalen Tabor",
                                     "Lvile Micale Cunningham", "ORST Sam Uiagalelei")
  )
  roster <- data.frame(athlete_id = as.character(1:5), team_id = "9",
                       display_name = c("Ike Lewis", "Tre Tarpley", "Teez Tabor", "Malik Cunningham", "DJ Uiagalelei"))
  him <- function(i) ifelse(1:5 == i, as.character(i), NA)
  parts <- data.frame(play_id = as.character(1:5), returner_player_id = him(1), forced_by_player_id = him(2),
                      sacked_by_player_id = him(3), rusher_player_id = him(4), passer_player_id = him(5))
  out <- .pbp_attach_player_ids(plays, roster = roster, participants = parts, boxscore = NULL)
  expect_equal(out$fumble_recovered_player_id, c("1", "2", "3", "4", NA))
})

test_that("a fumble after a return is looked up on the returning team", {
  # Syracuse @ Florida State 2014 (400547766103967401): the fumbler is Bobo Wilson, not Austin Wilson
  df <- data.frame(
    id_play = "400547766103967401", pos_team_id = "183", def_pos_team_id = "52", fumble_player_name = "Jesus Wilson",
    play_text = paste("Riley Dixon punt for 43 yds , Jesus Wilson returns for no gain to the FlaSt 21",
                      "Jesus Wilson fumbled, recovered by Syrac Sam Rodgers")
  )
  roster <- data.frame(athlete_id = c("545284", "546817"), display_name = c("Austin Wilson", "Bobo Wilson"),
                       team_id = c("183", "52"))
  parts <- data.frame(play_id = "400547766103967401", returner_player_id = "546817")
  expect_equal(.pbp_attach_player_ids(df, roster, parts)$fumble_player_id, "546817")
  # nothing says Jesus is Bobo without the participant
  expect_equal(.pbp_attach_player_ids(df, roster)$fumble_player_id, NA_character_)
})

test_that("given sdv-py's names and teams, R gives every id and passer sdv-py does", {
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

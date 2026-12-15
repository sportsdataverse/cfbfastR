### Parity oracles for the two play-text derivations:
###   CFBPlayProcess.__add_air_yards_cols  -> .pbp_add_air_yards_cols()
###   the depth/direction block of __add_player_cols
###                                        -> .pbp_add_pass_direction_cols()
###
### Same 60-game offline corpus. Each oracle snapshots every column the Python
### stage reads and every column it writes (suffixed `__out`).

air_path <- testthat::test_path("fixtures", "parity", "airyards_oracle.parquet")
dir_path <- testthat::test_path("fixtures", "parity", "direction_oracle.parquet")

differs <- function(a, b) {
  a <- as.character(a)
  b <- as.character(b)
  !((is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b))
}

replay <- function(path, fn) {
  o <- as.data.frame(arrow::read_parquet(path))
  inp <- setdiff(names(o), c(grep("__out$", names(o), value = TRUE), "fixture_game_id"))
  out <- lapply(split(seq_len(nrow(o)), o$fixture_game_id), function(ix) {
    res <- fn(o[ix, inp, drop = FALSE])
    cbind(data.frame(.row = ix), res[, setdiff(names(res), inp), drop = FALSE])
  })
  list(r = do.call(rbind, out), o = o)
}


test_that("air yards match sdv-py on every row", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(air_path), "air-yards fixture not generated")
  skip_if_not_installed("arrow")
  x <- replay(air_path, .pbp_add_air_yards_cols)

  # Exact parity on every row, both directions: sdv-py resolves the article
  # form too since #418, and this port learns the vendor abbreviations the same
  # way, so there is no longer a partition to explain away.
  for (nm in c("air_yardsToEndzone", "air_yards", "yards_after_catch")) {
    bad <- sum(differs(x$r[[nm]], x$o[[paste0(nm, "__out")]][x$r$.row]))
    expect_equal(bad, 0L, info = paste0(nm, ": ", bad, " of ", nrow(x$r)))
  }
})

test_that("vendor abbreviations the payload does not carry still resolve", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(air_path), "air-yards fixture not generated")
  skip_if_not_installed("arrow")
  x <- replay(air_path, .pbp_add_air_yards_cols)
  o <- x$o[x$r$.row, ]
  # The five 2025/26 games whose text abbreviation is not ESPN's (TA&M-SC,
  # UNLV-HAW, CCU-GAST, LIB-DEL, NDSU-JVST). Every spot-phrase pass play in
  # them must resolve -- the payload-abbreviation fallback alone resolved 0-51%.
  vendor <- o$fixture_game_id %in% c(401752772, 401760418, 401761645, 401757293, 401864577)
  spot <- grepl("caught at|thrown to", o$text, ignore.case = TRUE)
  expect_gt(sum(vendor & spot), 200L)
  expect_equal(sum(is.na(x$r$air_yardsToEndzone[vendor & spot])), 0L)
})

test_that("the air-yards oracle is not degenerate", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(air_path), "air-yards fixture not generated")
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(air_path))

  # A column that is all-NA in the oracle cannot fail a comparison, so the test
  # above would pass on a stub. Both sides of the field must be represented too
  # -- the whole point of the stage is siding the catch abbreviation, and an
  # oracle with only one side would not test it. Re-captured 2026-09-01 from
  # sdv-py 9efee9f1 (see fixtures/parity/README.md): the 56 fixture games
  # contribute ~140 air-yards rows (ESPN only annotates the catch point on
  # recent seasons); the five vendor-abbreviation games add several hundred.
  expect_gt(sum(!is.na(o$air_yards__out)), 400L)
  expect_gt(sum(!is.na(o$yards_after_catch__out)), 200L)
  expect_gt(length(unique(stats::na.omit(o$air_yardsToEndzone__out))), 40L)
  expect_true("end.yardsToEndzone" %in% names(o))
  # Both sides of the field, asserted directly: a port that mirrors the catch
  # point about midfield would still pass a uniqueness count.
  yl <- suppressWarnings(as.integer(stringr::str_match(
    o$text, stringr::regex(.catch_spot_re, ignore_case = TRUE))[, 3]))
  out <- o$air_yardsToEndzone__out
  expect_gt(sum(!is.na(out) & out == yl), 50L)          # defending side
  expect_gt(sum(!is.na(out) & out == 100L - yl), 50L)   # possessing side
})

test_that("the catch point is sided against the right team", {
  testthat::skip_on_cran()
  # "caught at HOM35" with the possessing team owning that side means 65 yards
  # still to the endzone; the same text on the DEFENDING team's side means 35.
  # Getting this backwards silently mirrors every air-yards value about midfield.
  df <- data.frame(
    play_text = c("A. Smith pass complete to B. Jones caught at HOM35",
                  "A. Smith pass complete to B. Jones caught at AWY35"),
    pos_team_id = c("1", "1"), def_pos_team_id = c("2", "2"),
    home_team_id = c("1", "1"),
    home_team_abbreviation = c("HOM", "HOM"),
    away_team_abbreviation = c("AWY", "AWY"),
    yards_to_goal = c(80, 80), yards_gained = c(30, 30),
    completion = c(1, 1), stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(out$air_yardsToEndzone, c(65L, 35L))
  expect_equal(out$air_yards, c(15L, 45L))
  expect_equal(out$yards_after_catch, c(15L, -15L))
})

test_that("an abbreviation ESPN spells differently still resolves", {
  testthat::skip_on_cran()
  # ESPN ships two abbreviation forms for some teams -- "caught at BUF35" in the
  # text while the payload carries "BUFF". Prefix-tolerant matching is what
  # keeps those plays from silently losing their air yards.
  df <- data.frame(
    play_text = "pass complete caught at BUF35",
    pos_team_id = "1", def_pos_team_id = "2", home_team_id = "1",
    home_team_abbreviation = "BUFF", away_team_abbreviation = "AWY",
    yards_to_goal = 80, yards_gained = 30, completion = 1,
    stringsAsFactors = FALSE
  )
  expect_equal(.pbp_add_air_yards_cols(df)$air_yardsToEndzone, 65L)
})

test_that("yards after catch is computed for completions only", {
  testthat::skip_on_cran()
  # An incompletion has a catch point but no yards after it; subtracting there
  # would invent a number.
  df <- data.frame(
    play_text = c("pass complete caught at HOM35", "pass incomplete thrown to HOM35"),
    pos_team_id = c("1", "1"), def_pos_team_id = c("2", "2"),
    home_team_id = c("1", "1"),
    home_team_abbreviation = c("HOM", "HOM"), away_team_abbreviation = c("AWY", "AWY"),
    yards_to_goal = c(80, 80), yards_gained = c(30, 0),
    completion = c(1, 0), stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(out$yards_after_catch, c(15L, NA_integer_))
  # The target still gets air yards -- that is the point of "thrown to".
  expect_equal(out$air_yards, c(15L, 15L))
})

test_that("no catch text yields NA, not zero", {
  testthat::skip_on_cran()
  df <- data.frame(
    play_text = "J. Smith run for 5 yards",
    pos_team_id = "1", def_pos_team_id = "2", home_team_id = "1",
    home_team_abbreviation = "HOM", away_team_abbreviation = "AWY",
    yards_to_goal = 80, yards_gained = 5, completion = 0,
    stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  expect_true(is.na(out$air_yardsToEndzone))
  expect_true(is.na(out$air_yards))
})

.vendor_game <- function(extra) {
  # NDSU (home, payload "NDSU") vs Jacksonville St (away, payload "JVST", text "JSU").
  base <- data.frame(
    play_text = c("#3 C.Miller rush for 5 yards to the JSU30",
                  "#3 C.Miller rush for 4 yards to the JSU26",
                  "#3 C.Miller rush for 2 yards to the NDSU40",
                  "#3 C.Miller rush for 3 yards to the NDSU43"),
    pos_team_id = "2449", def_pos_team_id = "55", home_team_id = "2449",
    home_team_abbreviation = "NDSU", away_team_abbreviation = "JVST",
    yards_to_goal = c(35, 30, 62, 60), yards_to_goal_end = c(30, 26, 60, 57),
    yards_gained = c(5, 4, 2, 3), completion = 0, stringsAsFactors = FALSE
  )
  rbind(base, extra)
}

test_that("a vendor abbreviation is learned from the game's own end spots", {
  testthat::skip_on_cran()
  # "JSU" is not a prefix of the payload's "JVST": only the end spots can side it.
  df <- .vendor_game(data.frame(
    play_text = c("#2 N.Hayes pass complete short left to #18 J.Williams caught at JSU47, for 14 yards",
                  "#12 C.Creel pass incomplete short right to #9 R.Johnson thrown to JSU33"),
    pos_team_id = c("55", "2449"), def_pos_team_id = c("2449", "55"), home_team_id = "2449",
    home_team_abbreviation = "NDSU", away_team_abbreviation = "JVST",
    yards_to_goal = c(65, 40), yards_to_goal_end = c(51, 40),
    yards_gained = c(14, 0), completion = c(1, 0), stringsAsFactors = FALSE
  ))
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(utils::tail(out$air_yardsToEndzone, 2), c(53L, 33L))
  expect_equal(utils::tail(out$air_yards, 2), c(12L, 7L))
  expect_equal(utils::tail(out$yards_after_catch, 2), c(2L, NA_integer_))
})

test_that("the side vote needs a majority and two votes, and uses the last spot", {
  testthat::skip_on_cran()
  df <- .vendor_game(data.frame(
    play_text = c(
      # a mis-stated spot that says JSU is the possessing side (end 70 at "JSU30")
      "#3 C.Miller rush for 1 yard to the JSU30",
      # a fumble return: two spots, only the LAST matches the end yardline
      "#3 C.Miller rush for 5 yards to the JSU30, fumble, recovered by JSU returned to the NDSU45",
      # a lone "XYZ" spot: one vote cannot establish a side
      "#3 C.Miller rush for 1 yard to the XYZ30",
      "pass complete to Y caught at JSU20, for 5 yards",
      "pass complete to Y caught at XYZ20, for 5 yards"),
    pos_team_id = "2449", def_pos_team_id = "55", home_team_id = "2449",
    home_team_abbreviation = "NDSU", away_team_abbreviation = "JVST",
    yards_to_goal = c(71, 35, 31, 25, 25), yards_to_goal_end = c(70, 55, 30, 20, 20),
    yards_gained = c(1, 5, 1, 5, 5), completion = c(0, 0, 0, 1, 1), stringsAsFactors = FALSE
  ))
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(utils::tail(out$air_yardsToEndzone, 2), c(20L, NA_integer_))
})

test_that("vendor token shapes with a space, a dot or two words all parse", {
  testthat::skip_on_cran()
  df <- data.frame(
    play_text = c("pass complete to X caught at HOM 10, for 2 yards",
                  "pass complete to X caught at AWY.41, for 9 yards",
                  "pass incomplete to X thrown to Sac St10",
                  "pass incomplete to X thrown to NC ST19"),
    pos_team_id = "1", def_pos_team_id = "2", home_team_id = "1",
    home_team_abbreviation = c("HOM", "HOM", "SACST", "NCST"),
    away_team_abbreviation = "AWY",
    yards_to_goal = c(20, 50, 30, 30), yards_gained = c(2, 9, 0, 0),
    completion = c(1, 1, 0, 0), stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(out$air_yardsToEndzone, c(90L, 41L, 90L, 81L))
})

test_that("a spot at the 50 needs no abbreviation", {
  testthat::skip_on_cran()
  df <- data.frame(
    play_text = c("pass complete to X caught at 50, for 3 yards",
                  "pass complete to X caught at the 50, for 3 yards"),
    pos_team_id = "1", def_pos_team_id = "2", home_team_id = "1",
    home_team_abbreviation = "HOM", away_team_abbreviation = "AWY",
    yards_to_goal = 60, yards_gained = 3, completion = 1, stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  expect_equal(out$air_yardsToEndzone, c(50L, 50L))
  expect_equal(out$air_yards, c(10L, 10L))
})

test_that("the side map is learned per game, not across the frame", {
  testthat::skip_on_cran()
  # The same text token "ST" means the home team in game A and the away team in
  # game B; a frame-wide vote would blend them.
  a <- data.frame(game_id = "A",
    play_text = c("rush for 5 yards to the ST30", "rush for 4 yards to the ST26", "pass complete caught at ST20, for 5 yards"),
    pos_team_id = "9", def_pos_team_id = "1", home_team_id = "1",
    home_team_abbreviation = "STATE", away_team_abbreviation = "OPP",
    yards_to_goal = c(35, 30, 25), yards_to_goal_end = c(30, 26, 20), yards_gained = c(5, 4, 5),
    completion = c(0, 0, 1), stringsAsFactors = FALSE)
  b <- data.frame(game_id = "B",
    play_text = c("rush for 5 yards to the ST30", "rush for 4 yards to the ST26", "pass complete caught at ST20, for 5 yards"),
    pos_team_id = "7", def_pos_team_id = "8", home_team_id = "7",
    home_team_abbreviation = "HOME", away_team_abbreviation = "AWAY",
    yards_to_goal = c(75, 70, 85), yards_to_goal_end = c(70, 74, 80), yards_gained = c(5, 4, 5),
    completion = c(0, 0, 1), stringsAsFactors = FALSE)
  out <- .pbp_add_air_yards_cols(rbind(a, b))
  # game A: ST is the defending side (end 30 == 30) -> catch at ST20 = 20 to go
  # game B: ST is the possessing side (end 70 == 100-30) -> catch at ST20 = 80 to go
  expect_equal(out$air_yardsToEndzone[c(3, 6)], c(20L, 80L))
})

test_that("a null possessing team yields NA, not a guess", {
  testthat::skip_on_cran()
  # Deliberate divergence from sdv-py (cfb_pbp.py __add_air_yards_cols: a null
  # pos_team collapses both sides to the away abbreviation and emits 65 here).
  # R only sides what it can prove: the defending team's side still resolves,
  # the possessing team's side does not.
  df <- data.frame(
    play_text = c("pass complete caught at AWY35", "pass complete caught at HOM35"),
    pos_team_id = NA_character_, def_pos_team_id = c("2", "2"), home_team_id = "1",
    home_team_abbreviation = "HOM", away_team_abbreviation = "AWY",
    yards_to_goal = 80, yards_gained = 30, completion = 1, stringsAsFactors = FALSE
  )
  out <- .pbp_add_air_yards_cols(df)
  # AWY is still the known DEFENDING side -> 35 (sdv-py says 65); HOM cannot be
  # sided without the possessing team -> NA.
  expect_equal(out$air_yardsToEndzone, c(35L, NA_integer_))
  expect_equal(out$air_yards, c(45L, NA_integer_))
})

test_that("the ESPN v2 pipeline carries the end yardline into the side vote", {
  testthat::skip_on_cran()
  skip_if_offline()
  # NDSU-Jacksonville St 2026: the text says "JSU", the payload says "JVST". Only
  # the game-learned side (fed by end_yards_to_endzone through the v2 adapter)
  # resolves these plays -- the payload-abbreviation fallback alone gets 49%.
  x <- tryCatch(espn_cfb_pbp_v2(game_id = 401864577, epa_wpa = TRUE), error = function(e) NULL)
  if (!is.data.frame(x) || nrow(x) == 0 || !"air_yardsToEndzone" %in% names(x)) {
    skip("espn_cfb_pbp_v2(401864577, epa_wpa = TRUE) not available at test time")
  }
  spot <- grepl("caught at|thrown to", x$play_text, ignore.case = TRUE) & grepl("JSU[0-9]", x$play_text)
  expect_gt(sum(spot), 10L)
  expect_equal(sum(is.na(x$air_yardsToEndzone[spot])), 0L)
})

test_that("pass depth, direction and the hurry flag match sdv-py", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(dir_path), "direction fixture not generated")
  skip_if_not_installed("arrow")
  x <- replay(dir_path, .pbp_add_pass_direction_cols)

  for (nm in c("pass_depth", "pass_direction", "rush_direction", "qb_hurry")) {
    k <- paste0(nm, "__out")
    if (!k %in% names(x$o)) next
    bad <- sum(differs(x$r[[nm]], x$o[[k]][x$r$.row]))
    expect_equal(bad, 0L, info = paste0(nm, ": ", bad, " of ", nrow(x$r)))
  }
})

test_that("depth and direction matching is case-sensitive on purpose", {
  testthat::skip_on_cran()
  # ESPN writes the charted-pass phrase in lowercase, and sdv-py's patterns
  # are case-sensitive. No release row tells the two apart, so this synthetic
  # second row is the guard: it reads only if case is folded, so it fails if
  # the pattern ever gains (?i).
  df <- data.frame(
    play_text = c("A. Smith pass complete deep left to B. Jones",
                  "A. Smith pass complete Deep Left to B. Jones"),
    pass = c(1, 1), rush = c(0, 0), stringsAsFactors = FALSE
  )
  out <- .pbp_add_pass_direction_cols(df)
  expect_equal(out$pass_depth, c("deep", NA))
  expect_equal(out$pass_direction, c("left", NA))
})

test_that("the phrase starts at the word pass and takes only complete or incomplete before the depth", {
  testthat::skip_on_cran()
  # Both read nothing under sdv-py's patterns: "bypass" has no word boundary
  # before "pass", and "intercepted" is not one of the two outcomes the
  # phrase allows.
  df <- data.frame(play_text = c("A. Smith bypass short left to B. Jones",
                                 "A. Smith pass intercepted short left by B. Jones"),
                   pass = 1, rush = 0, stringsAsFactors = FALSE)
  out <- .pbp_add_pass_direction_cols(df)
  expect_equal(out$pass_depth, c(NA_character_, NA_character_))
  expect_equal(out$pass_direction, c(NA_character_, NA_character_))
})

test_that("the flags gate which direction column is filled", {
  testthat::skip_on_cran()
  # Only the play's own flag decides which direction column is filled.
  df <- data.frame(
    play_text = c("pass complete short right to B. Jones", "run left for 3 yards"),
    pass = c(1, 0), rush = c(0, 1), stringsAsFactors = FALSE
  )
  out <- .pbp_add_pass_direction_cols(df)
  expect_equal(out$pass_direction, c("right", NA))
  expect_equal(out$rush_direction, c(NA, "left"))
  # Text the rush pattern would read: only the flag keeps it out.
  out <- .pbp_add_pass_direction_cols(data.frame(
    play_text = "pass complete short left for 10 yards", pass = 1, rush = 0
  ))
  expect_true(is.na(out$rush_direction))
})

test_that("a charted-pass phrase that ends the text still reads", {
  testthat::skip_on_cran()
  # sdv-py #1355 ends the phrase on a word boundary, not a trailing space: the
  # old whitespace-bounded pattern read no direction from an incompletion
  # that ends on it. Both texts are from sdv-py's test_pass_depth_direction
  # (tests/test_play_matrix_fields.py).
  df <- data.frame(play_text = c("(10:29) Shotgun #8 J.Sharman pass incomplete short right",
                                 "(10:28) No Huddle-Shotgun #12 D.DeShields pass incomplete short"),
                   pass = 1, rush = 0, stringsAsFactors = FALSE)
  out <- .pbp_add_pass_direction_cols(df)
  expect_equal(out$pass_direction, c("right", NA))
  expect_equal(out$pass_depth, c("short", "short"))
})

test_that("qb_hurry is FALSE on null text, never NA", {
  testthat::skip_on_cran()
  # It stays a clean boolean so downstream filters and models do not have to
  # special-case a missing description.
  df <- data.frame(play_text = c("QB hurried by #55 T. Jones", "run for 3", NA),
                   pass = c(1, 0, 0), rush = c(0, 1, 0), stringsAsFactors = FALSE)
  out <- .pbp_add_pass_direction_cols(df)
  expect_equal(out$qb_hurry, c(TRUE, FALSE, FALSE))
})

pass_path <- testthat::test_path("fixtures", "parity", "pass_direction_oracle.parquet")

test_that("pass depth and direction match sdv-py on 2004, 2012 and 2025 release rows", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(pass_path), "pass_direction fixture not generated")
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(pass_path))
  r <- .pbp_add_pass_direction_cols(data.frame(text = o$text, pass = o$pass, rush = FALSE))
  for (nm in c("pass_depth", "pass_direction")) {
    bad <- differs(r[[nm]], o[[paste0(nm, "__out")]])
    expect_equal(sum(bad), 0L, info = paste(nm, paste(head(o$text[bad], 3), collapse = " | ")))
  }
  # Fixture sanity, not a check of the port: every row sdv-py #1355 moves in
  # these seasons is here. 2004's "across the middle" incompletions gain a
  # direction; 2012's vendor word order ("deep pass complete", "deep out pass",
  # "middle pass complete") loses both.
  moved <- function(nm, season) {
    sum(differs(o[[paste0(nm, "__old")]], o[[paste0(nm, "__out")]])[o$season == season])
  }
  expect_equal(moved("pass_direction", 2004), 2943L)
  expect_equal(moved("pass_depth", 2004), 0L)
  expect_equal(moved("pass_direction", 2012), 628L)
  expect_equal(moved("pass_depth", 2012), 444L)
  expect_gt(sum(!is.na(o$pass_direction__out)), 4000L)
  # 2025 is the charted-pass era, where the port reads both columns
  in_2025 <- o$season == 2025
  expect_gt(sum(!is.na(r$pass_depth[in_2025])), 1000L)
  expect_gt(sum(!is.na(r$pass_direction[in_2025])), 1000L)
  # the gate: non-pass rows and pass rows with no text read nothing
  gated_out <- !(o$pass %in% TRUE) | is.na(o$text)
  expect_gte(sum(!(o$pass %in% TRUE)), 600L)
  expect_gt(sum(is.na(o$text)), 0L)
  expect_true(all(is.na(r$pass_depth[gated_out]) & is.na(r$pass_direction[gated_out])))
})

test_that("pass depth and direction read only the charted-pass phrase (sdv-py #1355 cases)", {
  testthat::skip_on_cran()
  # Verbatim from sportsdataverse-py tests/test_play_matrix_fields.py::test_pass_depth_direction
  # (real ESPN play text, college and NFL).
  cases <- list(
    c("(00:24) No Huddle-Shotgun #1 T.Castellanos pass incomplete deep right to #0 D.Robinson thrown to CLE30 broken up by #23 A.Hampton", "deep", "right"),
    c("(10:05) No Huddle-Shotgun #4 L.Fife pass complete short left to #5 D.Faupel caught at NMSU29, for 3 yards to the NMSU29 (#8 C.Hood)", "short", "left"),
    c("(10:29) Shotgun #8 J.Sharman pass incomplete short right", "short", "right"),
    c("(10:28) No Huddle-Shotgun #12 D.DeShields pass incomplete short", "short", NA),
    c("(7:25) Shotgun JENNINGS, Kevin pass up the middle complete for 14 yards to PITTMAN JR., Randy to the BC0, 1ST DOWN, TOUCHDOWN SMU, clock 07:25 (Scoring play confirmed).", NA, "middle"),
    c("(14:18) (Shotgun) K.Murray pass short left to T.McBride pushed ob at ARI 36 for 11 yards (I.Yiadom).", "short", "left"),
    c("(15:00) (Shotgun) G.Minshew pass incomplete short right.", "short", "right"),
    c("(14:09) J.Allen pass incomplete deep right. thrown away from outside the pocket", "deep", "right"),
    c("(5:29) (Shotgun) M.Stafford scrambles right end ran ob at MIN 12 for 5 yards (H.Smith).", NA, NA),
    c("(1:49) (Shotgun) G.Minshew scrambles right end ran ob at MIA 9 for 5 yards (J.Holland). The Replay Official reviewed the short of the line to gain ruling, and the play was REVERSED.", NA, NA),
    c("(13:24) J.Cutler scrambles up the middle to MIN 11 for 2 yards. J.Cutler pass incomplete short left to E.Bennett.", "short", "left"),
    c("(4:22) J.Kitna pass to M.Furrey for 13 yards, TOUCHDOWN. Pass thrown right corner 5 yards deep end zone.", NA, NA),
    c("Brian Griese (DEN) pass incomplete to the right side.", NA, "right"),
    c("Brian Griese (DEN) pass incomplete to the left side.", NA, "left"),
    c("Brian Griese (DEN) pass across the middle complete to Rod Smith (DEN) for 8 yards.", NA, "middle"),
    c("Brian Griese (DEN) pass incomplete across the middle.", NA, "middle"),
    c("Kerry Collins (NYG) pass across the middle intercepted by Tony Parrish (SFO). Returned for 6 yards.", NA, "middle"),
    c("pass complete to RB for 4 yards", NA, NA),
    c("sacked for a loss of 5 yards", NA, NA)
  )
  txt <- vapply(cases, `[[`, "", 1)
  out <- .pbp_add_pass_direction_cols(data.frame(text = txt, pass = TRUE, rush = FALSE))
  expect_equal(out$pass_depth, vapply(cases, `[[`, "", 2), ignore_attr = TRUE)
  expect_equal(out$pass_direction, vapply(cases, `[[`, "", 3), ignore_attr = TRUE)
  # test_pass_fields_null_for_non_pass: a rush gets neither
  out <- .pbp_add_pass_direction_cols(data.frame(text = "run short left for 5 yards", pass = FALSE, rush = TRUE))
  expect_true(is.na(out$pass_depth))
  expect_true(is.na(out$pass_direction))
})

rush_path <- testthat::test_path("fixtures", "parity", "rush_direction_oracle.parquet")

test_that("rush_direction matches sdv-py on every 2012 and 2024 release rush row", {
  testthat::skip_on_cran()
  skip_if_not(file.exists(rush_path), "rush_direction fixture not generated")
  skip_if_not_installed("arrow")
  o <- as.data.frame(arrow::read_parquet(rush_path))
  r <- .pbp_add_pass_direction_cols(data.frame(text = o$text, pass = FALSE, rush = o$rush))
  bad <- differs(r$rush_direction, o$rush_direction__out)
  expect_equal(sum(bad), 0L, info = paste(head(o$text[bad], 5), collapse = " | "))
  # Not degenerate: sdv-py #1662 changed exactly these five rows, all to a read.
  moved <- differs(o$rush_direction__old, o$rush_direction__out)
  expect_setequal(o$game_id[moved], c("322450151", "322592653", "323080002", "401634185", "401636866"))
  expect_true(all(is.na(o$rush_direction__old[moved])))
  expect_gt(sum(!is.na(o$rush_direction__out)), 4000L)
})

test_that("rush_direction reads only the rush clause (sdv-py #1662 cases)", {
  testthat::skip_on_cran()
  # Verbatim from sportsdataverse-py tests/test_play_matrix_fields.py::test_rush_direction:
  # release play text (season, game_id) unless marked as a design pin.
  cases <- list(
    # NFL gap phrases (2024, 2025)
    c("D.Achane left guard to MIA 7 for 1 yard (A.Mosby).PENALTY on GB-K.Enagbare, Defensive Offside, 5 yards, enforced at MIA 6 - No Play.", "left"),
    c("T.Hill left end pushed ob at NYJ 21 for 6 yards (B.Echols).", "left"),
    c("(Shotgun) J.Hurts scrambles right end to PHI 23 for 8 yards (K.Murray).", "right"),
    c("(Shotgun) J.Hurts scrambles up the middle to DAL 33 for 4 yards (K.Clark).", "middle"),
    # 2003-04 feed: "rushed left|right side"
    c("Priest Holmes (KAN) rushed left side for 15 yards.", "left"),
    c("Cedric Benson (TEX) rushed right side for 18 yards.", "right"),
    # 2025+ college vendor
    c("(13:14) #7 B.Hall rush right for 0 yards to the UNC35 (#11 M.Short)", "right"),
    # sentence-final and comma-bounded: the loose match missed them (2024, 2012)
    c("Cook,Cam rush middle.", "middle"),
    c("Jameon Lewis rush right, fumbled, recovered by MisSt Jameon Lewis at the Troy 32, Jameon Lewis for 2 yards, to the Troy 30, tackled by Dimitri Miles.", "right"),
    c("Michael Dobson rush up the middle, fumbled, forced by Brandon Grier, recovered by AppSt Ronald Blair at the ECaro 40, Ronald Blair for a loss of 3 yards, to the ECaro 43, tackled by Jeremy Grove.", "middle"),
    c("ROSS, Charles rush up middle for 4 yards to the UTEP0, TOUCHDOWN, clock 14:54, BOSWELL, Chris kick attempt GOOD.", "middle"),
    # a fumble does not end the clause: the feed repeats the run after "fumbled" (2025)
    c("Cameren Smith run for a loss of 12 yards to the APP 23 Cameren Smith fumbled, recovered by APP Kyle Arnholt  Smith,Cameren rush left for loss of 12 yards to the APP15, fumble by Smith,Cameren recovered by APP Arnholt,Kyle, Arnholt,Kyle rush (King,Jonny).", "left"),
    # a direction outside the rush clause is not the run's
    c("(Shotgun) P.Mahomes pass incomplete short left to N.Gray.PENALTY on KC-P.Mahomes, Illegal Forward Pass, 5 yards, enforced at BLT 15.", NA),
    c("Saquon Barkley 4 Yd Rush TWO-POINT CONVERSION ATTEMPT. S.Barkley rushes right guard. ATTEMPT SUCCEEDS.", NA),
    c("(Shotgun) D.Stanton to DET 17 for -8 yards (C.Canty). FUMBLES (C.Canty), and recovers at DET 17. D.Stanton pass incomplete short right to N.Burleson (A.Ross).", NA),
    # a team, not a direction
    c("Benny Cunningham rush for 5 yards to the GTech 38, MIDDLE TENN penalty 10 yard holding accepted.", NA),
    c("(00:55) Kneel down by Middle Tenn. at FIU03 for loss of 2 yards", NA),
    c("Jeremiah Bryson rush for 7 yards to the MTnSt 6, tackled by Brent Harstad, MIDDLE TENN penalty 6 yard personal foul on N/A accepted.", NA),
    # Yahoo NFL re-skin: a side with no gap, before the yardage
    c("T.Etienne left for 4 yards (tackled by D.Godchaux).", "left"),
    # design pins: a clause that opens the text ends nothing
    c("PENALTY on DAL-T.Smith, False Start, 5 yards, declined. E.Elliott left end to DAL 40 for 4 yards.", "left"),
    c("TWO-POINT CONVERSION ATTEMPT. S.Barkley rushes right guard. ATTEMPT SUCCEEDS.", "right"),
    # design pins: one per clause-end marker
    c("J.Doe rush for 3 yards. PENALTY on DAL-B.Roe, Holding, 10 yards, enforced at left end.", NA),
    c("D.Henry rush for 5 yards, lateral to A.Brown, A.Brown left end for 10 yards.", NA),
    c("J.Doe rush for 5 yards, laterals to A.Brown, A.Brown left end for 10 yards.", NA),
    c("J.Doe rush for 5 yards, lateralled to A.Brown, A.Brown right end for 10 yards.", NA),
    c("J.Doe rush for 1 yard for a TOUCHDOWN (2pt: J.Doe rush right, GOOD).", NA),
    c("J.Doe rush for 1 yard for a TOUCHDOWN. 2-point conversion: J.Doe rush right, good.", NA),
    c(NA_character_, NA_character_),
    # Pins beyond sdv-py's table: the first marker ends the clause, not the last; the phrase is
    # case-sensitive; both patterns need a word boundary at each end.
    c("J.Doe rush for 3 yards. PENALTY on DAL-B.Roe, Holding, enforced at left end. 2-point conversion: J.Doe rush right, good.", NA),
    c("J.Doe RUSH left.", NA),
    c("J.Doe left fork for 3 yards.", NA),
    c("J.Doe rush lefty for 3 yards.", NA),
    c("J.Doe ran laterally, then left end for 4 yards.", "left")
  )
  txt <- vapply(cases, `[`, "", 1)
  want <- vapply(cases, `[`, "", 2)
  out <- .pbp_add_pass_direction_cols(data.frame(play_text = txt, pass = FALSE, rush = TRUE))
  expect_equal(out$rush_direction, want)
})

test_that("a line break inside the text still ends the clause at a penalty", {
  testthat::skip_on_cran()
  # The clause-end pattern spans line breaks (?s), like sdv-py's.
  out <- .rush_direction("J.Doe rush for 3 yards.\nPENALTY on X, Holding, enforced at left end.")
  expect_true(is.na(out))
})

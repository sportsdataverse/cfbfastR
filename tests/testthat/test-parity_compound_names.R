### Parity oracle: sdv-py's `_fumbler_name` and `_recovery_name` on the real texts
### with a surname particle ("Jayden de Laura fumbled") or a pass told twice
### ("recovered by NMSU Chris Bellamy PAVIA, Diego pass ...") ->
### .pbp_fumbler_name(), .pbp_recoverer_before_repeat() and add_player_cols().
###
### `compound_names_text_oracle.csv` holds every such text of 2004-2026; see
### fixtures/parity/README.md for the commit.

read_compound_names <- function() {
  path <- testthat::test_path("fixtures", "parity", "compound_names_text_oracle.csv")
  skip_if_not(file.exists(path), "compound name text oracle not present")
  o <- utils::read.csv(path, colClasses = "character", na.strings = "", encoding = "UTF-8")
  o$repeated <- o$repeated == "true"
  o
}

test_that("a fumbler keeps the particle of his surname, and nobody else's", {
  o <- read_compound_names()
  expect_identical(.pbp_fumbler_name(o$text, NA_character_), o$fumbler)
  expect_identical(.pbp_fumbler_name(o$text, "Zz Frag"), o$fumbler_frag)
  # texts where he fumbled, and texts where he threw or recovered the ball
  de_laura <- grepl("de Laura", o$text)
  expect_identical(sum(o$fumbler[de_laura] == "Jayden de Laura"), 10L)
  expect_gte(sum(o$fumbler[de_laura] != "Jayden de Laura"), 5L)
})

test_that("a recovery name stops where the text tells the pass again", {
  o <- read_compound_names()
  expect_identical(o$recoverer[o$repeated], c("Chris Bellamy", NA))
  expect_identical(.pbp_recoverer_before_repeat(o$text, "a name")[o$repeated], o$recoverer[o$repeated])
  # every other text leaves the name as it was
  expect_identical(unique(.pbp_recoverer_before_repeat(o$text, "a name")[!o$repeated]), "a name")
  expect_identical(.pbp_recoverer_before_repeat(NA_character_, NA_character_), NA_character_)
})

test_that("add_player_cols() carries both names to the play", {
  o <- read_compound_names()
  o <- o[o$repeated | o$fumbler == "Jayden de Laura", ]
  out <- add_player_cols(data.frame(
    play_text = o$text, play_type = o$type.text,
    pass = as.integer(grepl(" pass |sacked", o$text)), rush = as.integer(grepl(" run ", o$text)),
    sack = as.integer(grepl("sacked", o$text)), fumble_vec = 1L,
    stringsAsFactors = FALSE
  ))
  expect_identical(out$fumble_player_name, o$fumbler)
  expect_identical(out$fumble_recovered_player_name[o$repeated], c("Chris Bellamy", NA))
})

test_that("the recoverer before a repeated pass matches the roster", {
  # the play's own fixture row keeps the name read before the repeat was cut off
  rows <- utils::read.csv(testthat::test_path("fixtures", "parity", "fumble_recoverers.csv"),
                          colClasses = "character", na.strings = "")
  play <- rows[grepl("Chris Bellamy PAVIA", rows$play_text), ]
  expect_identical(nrow(play), 1L)
  name <- .pbp_recoverer_before_repeat(play$play_text, play$fumble_recovered_player_name)
  expect_identical(name, "Chris Bellamy")
  play$fumble_recovered_player_name <- name
  flags <- c("pass", "rush", "sack", "int", "completion")
  play[flags] <- lapply(play[flags], as.integer)
  parts <- play[grepl("_player_id$", names(play))]
  parts$play_id <- play$id_play
  # the passer, and the receiver who fumbled and recovered
  roster <- data.frame(
    athlete_id = c(play$passer_player_id, play$receiver_player_id),
    display_name = c("Diego Pavia", "Chris Bellamy"), team_id = play$team_id
  )
  got <- .pbp_attach_player_ids(
    play[seq_len(match("fumble_recovered_player_name", names(play)))],
    roster = roster, participants = parts, boxscore = NULL
  )
  expect_identical(got$fumble_recovered_player_id, play$receiver_player_id)
})

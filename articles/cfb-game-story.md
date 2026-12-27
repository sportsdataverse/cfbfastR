# How the Winner Won: Game Stories in Expected Points

A box score says who won.
[`cfb_game_story()`](https://cfbfastR.sportsdataverse.org/reference/cfb_game_story.md)
says how: it adds up expected points (EPA) by phase of play and turns
one game, or a whole season of them, into six small tables.

## Get the plays

The function reads the ESPN plays that
[`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md)
returns. That call downloads a whole season, so pick your games from it:

``` r

library(cfbfastR)

pbp <- load_espn_cfb_pbp(2024) |>
  dplyr::filter(game_id %in% c(401628319, 401628333, 401628337))
```

This article uses those three games from a small file kept with the
package’s tests, so it builds without a download.

``` r

library(cfbfastR)
library(dplyr)
library(ggplot2)

pbp <- arrow::read_parquet("../tests/testthat/fixtures/parity/game_story_cfb_pbp.parquet") |>
  mutate(id = as.character(id)) # play ids are too long for a number

story <- cfb_game_story(pbp)
names(story)
```

    ## [1] "summary"    "edges"      "moment"     "periods"    "runs"      
    ## [6] "performers"

Teams come back as ESPN ids.
[`espn_cfb_teams()`](https://cfbfastR.sportsdataverse.org/reference/espn_cfb_teams.md)
has every name; these are the six we need.

``` r

teams <- c(
  "333" = "Alabama", "98" = "Western Kentucky", "238" = "Vanderbilt",
  "259" = "Virginia Tech", "2" = "Auburn", "25" = "California"
)
team <- function(id) unname(teams[as.character(id)])

story$summary |>
  transmute(game_id, home = team(home_team_id), home_score, away = team(away_team_id), away_score,
            winner = team(winner_team_id), margin, overtime, periods_agree) |>
  knitr::kable()
```

| game_id | home | home_score | away | away_score | winner | margin | overtime | periods_agree |
|---:|:---|---:|:---|---:|:---|---:|:---|:---|
| 401628319 | Alabama | 63 | Western Kentucky | 0 | Alabama | 63 | FALSE | TRUE |
| 401628333 | Vanderbilt | 34 | Virginia Tech | 27 | Vanderbilt | 7 | TRUE | TRUE |
| 401628337 | Auburn | 14 | California | 21 | California | 7 | FALSE | FALSE |

`periods_agree` is a check on the feed. The plays of California’s win at
Auburn end at 20-21 and the official final is 14-21, so it is `FALSE`
there.

## Where the points came from

Vanderbilt beat Virginia Tech 34-27 in overtime to open 2024. `edges`
prices each part of the game from the winner’s side: `points_worth` is
the winner’s expected points from it less the loser’s.

There are two kinds of edge. The four `accounting` edges cover every
play once, so they add up to the game’s net EPA. That is the margin less
the expected points each half starts and ends with, so it won’t equal
the final margin: here it is 2.4 in a 7-point game. The `split` edges
are overlapping cuts of the same plays, so read each one alone and never
add them.

``` r

labels <- c(
  passing = "Passing", rushing = "Rushing", special_teams = "Special teams", other = "Penalties and other",
  turnovers = "Turnovers", explosive_plays = "Explosive plays", success_rate = "Success rate",
  red_zone = "Red zone", late_downs = "Third and fourth down"
)

vandy <- story$edges |>
  filter(game_id == 401628333) |>
  mutate(
    edge = labels[edge],
    kind = ifelse(kind == "accounting", "Every play once (adds up)", "Overlapping cuts (read alone)")
  )

vandy |>
  summarise(net_epa = sum(points_worth[grepl("adds up", kind)])) |>
  knitr::kable(digits = 1)
```

| net_epa |
|--------:|
|     2.4 |

``` r

ggplot(vandy, aes(points_worth, reorder(edge, points_worth), fill = points_worth > 0)) +
  geom_col(width = 0.6, show.legend = FALSE) +
  geom_vline(xintercept = 0, linewidth = 0.4, color = "grey40") +
  geom_text(aes(label = sprintf("%+.1f", points_worth), hjust = ifelse(points_worth > 0, -0.2, 1.2)),
            size = 3.4, color = "grey20") +
  facet_wrap(~kind, scales = "free_y") +
  scale_fill_manual(values = c("TRUE" = "#2a78d6", "FALSE" = "#e34948")) +
  scale_x_continuous(expand = expansion(mult = 0.3)) +
  labs(
    title = "Vanderbilt won it in the red zone",
    subtitle = "Expected points: right of zero helped Vanderbilt, left helped Virginia Tech",
    x = NULL, y = NULL, caption = "Data: ESPN plays from cfbfastR | Aug. 31, 2024"
  ) +
  theme_minimal(base_size = 12) +
  theme(panel.grid.major.y = element_blank(), panel.grid.minor = element_blank(),
        strip.text = element_text(face = "bold", hjust = 0), plot.title.position = "plot")
```

![Horizontal bars of Vanderbilt's edges over Virginia Tech in expected
points. Among the edges that add up, penalties and other plays are worth
2.0, rushing 1.2, special teams 0.2 and passing minus 1.0. Among the
overlapping cuts, the red zone is worth 15.3, turnovers 6.9, success
rate 4.3, third and fourth down minus 6.1 and explosive plays minus
7.5.](cfb-game-story_files/figure-html/edges_plot-1.png)

Phase by phase the teams were almost even. Virginia Tech had more from
explosive plays and on late downs. Vanderbilt won inside the 20 and
never turned the ball over.

## The play that swung it

`moment` is the play with the largest change in win probability,
whichever side it helped. `winner_wpa` is that change for the team that
won.

``` r

story$moment |>
  transmute(winner = team(story$summary$winner_team_id[match(game_id, story$summary$game_id)]),
            period, clock, offense = team(team_id), text, winner_wpa) |>
  knitr::kable(digits = 3)
```

| winner | period | clock | offense | text | winner_wpa |
|:---|---:|:---|:---|:---|---:|
| Alabama | 1 | 11:20 | Western Kentucky | Easton Messer run for 2 yds to the WKU 22 | -0.017 |
| Vanderbilt | 4 | 4:21 | Virginia Tech | Kyron Drones pass complete to Ali Jennings for 62 yds for a TD (John Love KICK) | -0.288 |
| California | 4 | 2:15 | Auburn | Payton Thorne pass intercepted Nohl Williams return for no gain to the CAL 44 | 0.296 |

In Nashville it went against the winner: Kyron Drones’ 62-yard touchdown
put Virginia Tech ahead 27-20 with 4:21 left, and Vanderbilt still won.

## Quarter by quarter

`periods` rebuilds the line score, and `runs` finds each side’s longest
stretch of points without an answer.

``` r

story$periods |>
  filter(game_id == 401628333) |>
  transmute(quarter = period_label, Vanderbilt = home_pts, `Virginia Tech` = away_pts,
            score = paste0(home_cum, "-", away_cum)) |>
  knitr::kable()
```

| quarter | Vanderbilt | Virginia Tech | score |
|:--------|-----------:|--------------:|:------|
| Q1      |          3 |             0 | 3-0   |
| Q2      |         14 |             3 | 17-3  |
| Q3      |          3 |            10 | 20-13 |
| Q4      |          7 |            14 | 27-27 |
| OT      |          7 |             0 | 34-27 |

``` r

story$runs |>
  filter(game_id == 401628333) |>
  transmute(team = team(team_id), points, start_period, end_period,
            score_after = paste0(home_score_after, "-", away_score_after)) |>
  knitr::kable()
```

| team          | points | start_period | end_period | score_after |
|:--------------|-------:|-------------:|-----------:|:------------|
| Vanderbilt    |     17 |            1 |          2 | 17-0        |
| Virginia Tech |     17 |            3 |          4 | 20-27       |

Vanderbilt scored 17 straight, then Virginia Tech scored 17 straight.

## Who did it

`performers` names each side’s player with the most EPA as a passer,
rusher and receiver combined.

``` r

story$performers |>
  transmute(game_id, team = team(team_id), player_name, epa = value) |>
  knitr::kable(digits = 1)
```

|   game_id | team             | player_name           |  epa |
|----------:|:-----------------|:----------------------|-----:|
| 401628319 | Western Kentucky | K.D. Hutchinson       |  2.0 |
| 401628319 | Alabama          | Jalen Milroe          | 19.5 |
| 401628333 | Vanderbilt       | Diego Pavia           | 18.6 |
| 401628333 | Virginia Tech    | Kyron Drones          | 16.8 |
| 401628337 | Auburn           | KeAndre Lambert-Smith |  4.9 |
| 401628337 | California       | Fernando Mendoza      |  8.8 |

## A whole season at once

Give the function every game and it returns one set of tables, so season
questions are one step away. This counts how often each phase was the
winner’s best:

``` r

season <- cfb_game_story(load_espn_cfb_pbp(2024))

season$edges |>
  dplyr::filter(kind == "accounting", !is.na(winner_team_id)) |>
  dplyr::slice_min(rank, by = game_id) |>
  dplyr::count(edge, sort = TRUE)
```

`sportsdataverse-py` has the same function with the same columns,
[`cfb_game_story()`](https://cfbfastR.sportsdataverse.org/reference/cfb_game_story.md)
in `sportsdataverse.cfb`, and the two are tested against each other.

## **Citation**

To cite the [**`cfbfastR`**](https://cfbfastR.sportsdataverse.org/) R
package in publications, use:

BibTeX Citation

``` bibtex
@misc{cfbfastr,
  author = {Saiem Gilani and Akshay Easwaran and Jared Lee and Eric Hess},
  title = {cfbfastR: Access College Football Play by Play Data},
  url = {https://cfbfastR.sportsdataverse.org/},
  year = {2021}
}
```

## **Related SportsDataverse packages**

- [**cfbfastR**](https://cfbfastR.sportsdataverse.org/) - college
  football
- [**hoopR**](https://hoopR.sportsdataverse.org/) - men’s basketball
- [**wehoop**](https://wehoop.sportsdataverse.org/) - women’s basketball
- [**baseballr**](https://baseballr.sportsdataverse.org/) - baseball
- [**fastRhockey**](https://fastRhockey.sportsdataverse.org/) - hockey
- [**oddsapiR**](https://oddsapiR.sportsdataverse.org/) - betting odds
- [**cfbseedR**](https://cfbseedR.sportsdataverse.org/) - college
  football season and playoff simulation (CRAN)
- [**cfb4th**](https://cfb4th.sportsdataverse.org/) - college football
  fourth-down decisions (r-universe)
- [**sdvplotR**](https://sdvplotR.sportsdataverse.org/) - team logos,
  colours and tables for every SportsDataverse league (CRAN)
- [**sportyR**](https://sportyR.sportsdataverse.org/) - playing
  surfaces, including the college football field (CRAN)
- [**cfbplotR**](https://cfbplotR.sportsdataverse.org/) - college
  football logos and colours (r-universe)
- [**sportsdataverse-py**](https://py.sportsdataverse.org/) - the Python
  package
- [**sportsdataverse-R**](https://r.sportsdataverse.org/) - the R
  meta-package

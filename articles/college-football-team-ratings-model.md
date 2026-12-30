# College Football Team Ratings: Opponent-Adjusted EPA, Week by Week

**How good is a team once you account for who it played?**
[`load_cfb_ratings_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings_weekly.md)
answers that for every FBS team after every week since 2004. Each rating
is in [expected points added
(EPA)](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iv.md)
per play against an average team, and uses only the games played by
then. So you can ask what the numbers said *before* a game, not just how
the season ended.

Everything below is computed here from the published files.

## Loading the ratings

``` r

library(cfbfastR)
library(dplyr)
library(ggplot2)

ratings <- load_cfb_ratings_weekly(2015:2025)

final_2025 <- ratings |>
  filter(season == 2025) |>
  filter(through_week == max(through_week))

teams <- load_espn_cfb_team_summaries(2025) |>
  select(team_id, team = pos_team)

final_2025 |>
  inner_join(teams, by = "team_id") |>
  arrange(net_rank) |>
  select(net_rank, team, adj_off_epa, adj_def_epa, adj_net) |>
  mutate(across(starts_with("adj"), \(x) round(x, 2))) |>
  head(10)
```

    ## # A tibble: 10 × 5
    ##    net_rank team       adj_off_epa adj_def_epa adj_net
    ##       <int> <chr>            <dbl>       <dbl>   <dbl>
    ##  1        1 Notre Dame        0.32       -0.29    0.61
    ##  2        2 Texas Tech        0.1        -0.47    0.57
    ##  3        3 Ohio State        0.17       -0.37    0.54
    ##  4        4 Indiana           0.23       -0.21    0.43
    ##  5        5 Oregon            0.25       -0.17    0.42
    ##  6        6 Miami             0.15       -0.27    0.42
    ##  7        7 Vanderbilt        0.39        0       0.39
    ##  8        8 Texas A&M         0.24       -0.15    0.39
    ##  9        9 Utah              0.25       -0.14    0.38
    ## 10       10 Georgia           0.16       -0.19    0.35

There is one row per team and week. The columns to know:

| Column | Meaning |
|----|----|
| `adj_off_epa` | EPA per play on offense, adjusted for the defenses faced |
| `adj_def_epa` | EPA per play allowed, adjusted for the offenses faced. **Lower is better** |
| `adj_net` | `adj_off_epa - adj_def_epa`: the overall rating |
| `net_rank` | Rank by `adj_net` that week |
| `through_week` | The last week the rating has seen |
| `fei_net` | The same idea by drive instead of by play |
| `adj_st_epa` | Special teams. Not part of `adj_net` |

## How it works

1.  **Take the plays that say something.** Runs and passes only, leaving
    out garbage time, when the score is already out of reach.
2.  **Rate every offense and defense together.** One regression asks how
    much each offense and each defense moved the EPA of its plays. An
    offense that did well against strong defenses comes out ahead of one
    that did the same against weak ones. The estimates are pulled toward
    average, more so for a team with few plays. A team’s rating is then
    the average, game by game, of its EPA per play minus what its
    opponent usually allows.
3.  **Repeat after every week**, from scratch, on the games played so
    far.

There is no preseason information in it: no recruiting, no returning
starters, nothing from last year.

## Offense and defense

``` r

ggplot(final_2025, aes(adj_off_epa, adj_def_epa)) +
  geom_hline(yintercept = 0, colour = "grey70") +
  geom_vline(xintercept = 0, colour = "grey70") +
  geom_point(alpha = 0.6, size = 2, colour = "#2C3D50") +
  scale_y_reverse() +
  labs(
    title = "Adjusted offense and defense, end of the 2025 regular season",
    subtitle = "EPA per play, FBS teams. Up and to the right is better",
    x = "Offense (EPA per play)",
    y = "Defense (EPA per play allowed, reversed)",
    caption = "Data: cfbfastR::load_cfb_ratings_weekly()"
  ) +
  theme_minimal()
```

![Scatter plot of each FBS team's adjusted offensive EPA per play
against its adjusted defensive EPA per play at the end of the 2025
regular season. Teams in the upper right are good at
both.](college-football-team-ratings-model_files/figure-html/plot-1.png)

## How early can you trust it?

Not in September. This is how closely each week’s rating agrees with the
same team’s rating at the end of the regular season, 2015 to 2025 (1 is
perfect agreement):

``` r

season_end <- ratings |>
  group_by(season) |>
  filter(through_week == max(through_week)) |>
  ungroup() |>
  select(season, team_id, final = adj_net)

ratings |>
  inner_join(season_end, by = c("season", "team_id")) |>
  filter(through_week %in% c(1, 3, 5, 7, 9, 12)) |>
  group_by(through_week) |>
  summarise(correlation = round(cor(adj_net, final), 2))
```

    ## # A tibble: 6 × 2
    ##   through_week correlation
    ##          <int>       <dbl>
    ## 1            1        0.58
    ## 2            3        0.74
    ## 3            5        0.86
    ## 4            7        0.91
    ## 5            9        0.95
    ## 6           12        0.98

Part of that rise is built in, because the final rating contains the
early games. The test in the next section doesn’t have that problem.

## How well does it call the next game?

Take each FBS game from week 5 on, and rate both teams on the weeks
before it. Turn the gap between them, plus home field, into a predicted
margin. The two numbers that do the turning are fitted on 2015 to 2022
and then tested on 2023 to 2025.

``` r

before <- ratings |>
  transmute(season, week = through_week + 1L, team_id, adj_net)

games <- load_espn_cfb_schedules(2015:2025) |>
  filter(season_type == 2, status == "STATUS_FINAL", week >= 5) |>
  transmute(
    season, week, home_id, away_id,
    home_field = as.integer(!neutral_site),
    margin = home_score - away_score
  ) |>
  inner_join(before, by = c("season", "week", "home_id" = "team_id")) |>
  inner_join(before, by = c("season", "week", "away_id" = "team_id"), suffix = c("_home", "_away")) |>
  mutate(gap = adj_net_home - adj_net_away)

fit <- lm(margin ~ 0 + home_field + gap, data = filter(games, season <= 2022))
home_only <- lm(margin ~ 0 + home_field, data = filter(games, season <= 2022))
round(coef(fit), 1)
```

    ## home_field        gap 
    ##        2.8       42.4

``` r

test <- games |>
  filter(season >= 2023) |>
  mutate(predicted = predict(fit, pick(everything())), baseline = predict(home_only, pick(everything())))

result <- test |>
  summarise(
    games = n(),
    typical_miss = mean(abs(margin - predicted)),
    home_field_only = mean(abs(margin - baseline)),
    winners_called = mean((predicted > 0) == (margin > 0))
  )
result |> mutate(across(-games, \(x) round(x, 3)))
```

    ## # A tibble: 1 × 4
    ##   games typical_miss home_field_only winners_called
    ##   <int>        <dbl>           <dbl>          <dbl>
    ## 1  1658         12.9            15.2          0.706

On 1,658 games it had not seen, the rating missed the margin by 12.9
points on average. Knowing only who was at home, the miss is 15.2. It
called 71% of the winners. So it says a lot about a team, and one
football game still has plenty of surprises left.

The fit also gives you a rule of thumb: **a gap of 0.10 in `adj_net` is
worth about 4 points**, and home field about 3.

## Limitations

- **Early weeks are thin.** With no preseason information, two or three
  games decide the rating. For a September forecast, use something that
  knows about last season.
- **It doesn’t know who is hurt,** suspended or on a new team.
- **FBS teams only.** Games against FCS teams count, but FCS teams
  aren’t in the file.
- **Special teams are separate.** `adj_net` is offense and defense
  alone.
- **It isn’t a betting line.** The test compares it with home field, not
  with the market.
- **The test isn’t fully blind.** The recipe was itself chosen partly
  for how well it called the next week. Only the two fitted numbers
  above had never seen 2023 to 2025.

## Where to go next

- [What is
  EPA?](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iv.md)
  explains the unit, and [Part
  V](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-v.md)
  the win probability model.
- [Simulating a season with
  cfbseedR](https://cfbfastR.sportsdataverse.org/articles/cfbseedR-season-simulation.md)
  turns ratings into playoff chances.
- Reference:
  [`load_cfb_ratings_weekly()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings_weekly.md),
  and
  [`load_cfb_ratings()`](https://cfbfastR.sportsdataverse.org/reference/load_cfb_ratings.md)
  for one row per season.

## Citation

``` bibtex
@misc{cfbfastr,
  author = {Saiem Gilani and Akshay Easwaran and Jared Lee and Eric Hess},
  title = {cfbfastR: Access College Football Play by Play Data},
  url = {https://cfbfastR.sportsdataverse.org/},
  year = {2021}
}
```

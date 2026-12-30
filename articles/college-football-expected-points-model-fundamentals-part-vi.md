# CPOE, xpass, Field Goals and Fourth Downs: The Derived Models (Part VI)

[Expected
points](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-i.md)
and [win
probability](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-v.md)
are the foundation. Everything in this article is built on top of them,
and all of it ships in the same
[`cfb_model_artifacts`](https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfb_model_artifacts)
bundle.

There is a useful distinction to draw first. Some of these are
**models** — they predict a thing and you read the number. Others are
**analytic surfaces**: they build the game state that *would* follow a
choice, score it with the WP model, and compare. Fourth down and the
two-point decision are surfaces, and they are ports of
[`cfb4th`](https://github.com/sportsdataverse/cfb4th).

## The bundle at a glance

| Artifact | Objective | Features | Produces |
|----|----|----|----|
| `ep_model` | `multi:softprob` (7) | 8 | `ep_before`, `ep_after`, `EPA` |
| `wp_naive` | `binary:logistic` | 12 | `wp_before`, `wpa` |
| `wp_spread` | `binary:logistic` | 13 | `vegas_wp` |
| `cfb_cp_model` | `binary:logistic` | 8 | `cp`, `cpoe` |
| `xpass_model` | `binary:logistic` | 7 | `xpass`, `pass_oe` |
| `fg_model` | `binary:logistic` | 5 | field-goal probability |
| `cfb_cp_model_air_yards` | `binary:logistic` | 11 | `cp` where the target spot is known |
| `two_pt_model` | `binary:logistic` | 3 | `prob_2pt` |
| `fd_model` | `multi:softprob` (**76**) | 9 | fourth-down gain distribution |
| `qbr_model` | `reg:squarederror` | 9 | QBR |
| `wp_ot_reach` | `binary:logistic` | 8 | the overtime part of `wp_before` ([Part V](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-v.html#overtime)) |

Plus `punt_distribution.parquet`, which is not a model at all — see
below.

## Completion probability and CPOE

`cp` is the probability a given pass attempt is completed, from down,
distance, field position, score, clock, home field, period and a
passing-down indicator. **CPOE** is the difference between what happened
and what was expected, on a percentage-point scale:

``` math
\mathrm{CPOE} = 100 \times (\text{completion} - \mathrm{cp})
```

| Situation            | `cp`  |
|----------------------|-------|
| 1st & 10, own 25     | 0.688 |
| 3rd & 3, opponent 40 | 0.608 |
| 2nd & 20, own 20     | 0.670 |
| 3rd & 12, own 30     | 0.504 |

(Home team, tied, at the start of the game.)

CPOE is the standard way to separate a quarterback’s accuracy from his
situation. A 65% completion rate throwing 3rd-and-12s is a much better
performance than 65% throwing 1st-and-10s, and CPOE is what says so.

Note that this model has **no receiver, pressure, or air-yards input** —
it is a situational baseline, not a throw-difficulty model. A
quarterback checking down constantly will post good CPOE.

### From 2025: a second model with air yards

ESPN’s play-by-play gives the spot of the target from 2025 on. Where it
does, `cp` comes from a second model that also reads the length of the
throw, whether it went over the middle, and whether ESPN names a hurry.
On 1st and 10 at your own 25:

| Air yards | `cp`  |
|-----------|-------|
| 0         | 0.731 |
| 5         | 0.662 |
| 10        | 0.459 |
| 20        | 0.348 |
| 30        | 0.273 |
| 40        | 0.258 |

In
[`load_espn_cfb_pbp()`](https://cfbfastR.sportsdataverse.org/reference/load_espn_cfb_pbp.md),
`cp_model` says which model scored the play (`"air_yards"` or
`"game_state"`), and `cp_game_state` always holds the first model’s
answer. **The two are not on one scale.** Use `cp` for a single throw
and `cp_game_state` for anything you sum or average, above all across
seasons.

Read the hurry input with care. ESPN mentions a hurry mostly when the
pass falls incomplete: in 2026, 7.5% of the passes with a hurry were
caught, against 62% of the others. So a hurry here says as much about
the result as about the pressure, and a completed pass with one earns
about 90 points of CPOE.

## Expected pass rate (`xpass` and `pass_oe`)

`xpass` is the probability a play *is* a pass, given the situation — a
model of tendency, not of quality. `pass_oe` (pass rate over expected)
is `100 * (pass - xpass)`, and measures how much more pass-happy a team
is than its situations warrant.

| Situation              | `xpass` |
|------------------------|---------|
| 1st & goal, opponent 3 | 0.162   |
| 3rd & 2, opponent 40   | 0.286   |
| 2nd & 2, own 33        | 0.331   |
| 1st & 10, own 25       | 0.451   |
| 2nd & 8, own 27        | 0.572   |
| 3rd & 8, opponent 40   | 0.805   |

(2026 season, tied, at the start of the game.) The spread is the point:
16% on 1st and goal from the 3, 81% on 3rd and 8. Any raw pass-rate
statistic is mostly measuring which of these situations a team found
itself in. `pass_oe` removes that.

Predicting each season from the others, forecasts and actual pass rates
were 0.7 percentage points apart on average ([model
report](https://github.com/sportsdataverse/cfbfastR-cfb-data/blob/main/docs/models/xpass.md)).

### An era-encoding trap

The rule era enters these models two different ways, with **one set of
cutpoints**:

| Models | Encoding | Cuts | Constant |
|----|----|----|----|
| `xpass` | ordinal `era`, 0–3 | 2006 / 2013 / 2020 | `.XPASS_ERA_CUTS` |
| `fg`, `qbr`, `fd` | one-hot `era0`–`era3` | 2006 / 2013 / 2020 | `.FG_ERA_CUTS` |

Same cutpoints, different shapes: a 2019 play is ordinal `era = 2` and
one-hot `era2`. Each model card’s `era_contract` declares its encoding,
so if you score these by hand, build the era feature in the shape that
model’s card asks for. `cfbfastR` and `sportsdataverse-py` both use the
cards’ cuts and agree with each other.

**A caveat for older outputs.** Before 3.1.0, both consumers cut the
ordinal `era` at 2017, while the trainer (`cfbfastR-cfb-data`) derives
both encodings from one constant, `ERA_BOUNDS = (2006, 2013, 2020)`. So
2018–2020 were scored in bucket 3 by a model trained with them in bucket
2. `era` carries under 1% of `xpass`’s gain, so the effect was small but
not zero: across a grid of realistic situations it moved `xpass` by a
mean of **0.9 percentage points** and at most **2.9**. It never touched
`prob_2pt`, since that model did not split on `era`. Keep it in mind
when comparing `pass_oe` from earlier releases
([cfbfastR-cfb-data#70](https://github.com/sportsdataverse/cfbfastR-cfb-data/issues/70)).

## The field goal model

Five features: `yards_to_goal` and the one-hot era. Kick distance is
`yards_to_goal + 17`.

| `yards_to_goal` | Kick | P(make) |
|-----------------|------|---------|
| 2               | 19   | 0.955   |
| 10              | 27   | 0.896   |
| 17              | 34   | 0.809   |
| 20              | 37   | 0.765   |
| 25              | 42   | 0.675   |
| 30              | 47   | 0.616   |
| 33              | 50   | 0.537   |
| 38              | 55   | 0.432   |
| 43              | 60   | 0.346   |
| 48              | 65   | 0.310   |

(2021 season or later.) A 50-yarder is close to a coin flip, which is a
useful number to carry around.

**Era matters, and it is not a rounding effect.** Kicking has genuinely
improved, and the model captures it — the same 42-yard attempt across
the four eras:

| Era                   | P(make), 42 yards |
|-----------------------|-------------------|
| `era0` (through 2006) | 0.560             |
| `era1` (2007–2013)    | 0.594             |
| `era2` (2014–2020)    | 0.613             |
| `era3` (2021+)        | 0.675             |

Nearly twelve percentage points from the oldest era to the current one.
Distance carries 95% of the model’s gain and the era about 5%, but
scoring a historical kick with `era3` — or a modern one with `era0` — is
still a real error, not a nicety.

**The tail runs out at 61 yards.** From there outward the model returns
a constant **0.310**: a 61-yard and a 70-yard attempt get identical
probabilities. Only 39 of the 44,835 kicks it was trained on were that
long, so there is almost nothing to learn from. Treat anything past 60
yards as “the model has run out of evidence” rather than an estimate.

**A longer kick is never rated easier.** Since December 2026 the model
is held to that rule. Earlier versions broke it in two places by up to 3
points.

**How well does it do?** Each season was predicted by a model fitted on
the other 22. The average forecast was 73.4% and 73.5% of the kicks were
good. Its Brier score (the mean squared error of a probability, lower is
better) was 0.174, against 0.195 for giving every kick the average, and
it was the better of the two in all 23 seasons.

The model also has **no kicker identity, weather or altitude input**. A
kick in Laramie and a kick in a dome get the same number.

## The two-point model

Three features: `posteam_spread`, `posteam_total` and `pos_score_diff`.
It produces `prob_2pt`, which feeds the two-point decision surface —
`two_pt_wp`, `xp_wp`, `two_pt_wp_diff` and `two_pt_recommendation`.

**`posteam_total` is not the game total.** It is the possessing team’s
*implied team total*, built from the line and the over/under:

``` r

home_total <- (homeTeamSpread + overUnder) / 2
away_total <- (overUnder - homeTeamSpread) / 2
```

A 55-point game with a 7-point spread gives roughly 24 and 31, so the
feature lives around **14–42**, not 45–65. This matters if you score the
model yourself: feed it a game total and every prediction lands off the
end of the training support, where the model is flat and meaningless.

Over the real support, for an even line in a tied game:

| `posteam_total` | `prob_2pt` |
|-----------------|------------|
| 14              | 0.344      |
| 20              | 0.397      |
| 24              | 0.409      |
| 30              | 0.421      |
| 32              | 0.421      |
| 38              | 0.417      |

Across a realistic grid — spread ±21, team total 16–40, score margin ±10
— the model runs **0.344 to 0.499**, mean **0.422**. Teams made
**42.5%** of the 3,560 tries it was trained on.

### It got more pessimistic in December 2026

The first version averaged 0.511 on this grid, well above what teams
make. The current one learns from the scoreboard, and its average
forecast matches what happened (42.4% against 42.5% when each season is
predicted from the others). That matters for the decision: at 42%, a try
is worth about 0.84 points, less than the extra point.

**It separates good chances from bad ones only a little.** Its Brier
score was 0.2437, against 0.2445 for giving every try the average, and
it was the better of the two in 12 of 19 seasons. Think of `prob_2pt` as
“about 42%, a bit less for a team that was not expected to score much”.

ESPN’s touchdown rows rarely carry the try before 2014, so nearly all
the training tries are from 2014 on. Treat earlier seasons as an
extrapolation.

**Practical consequence.** The surface’s arithmetic is sound — verified
**bit-identical to `sportsdataverse-py` to eight decimal places** — but
`cfb4th`’s rule has no margin, and will recommend two on a difference of
0.0001. **Read `two_pt_wp_diff` and treat anything under a couple of
percentage points as a coin flip**, rather than the bare recommendation.

## The fourth-down decision

This is the most elaborate surface in the package, and the 76-class
model is the interesting part.

`fd_model` is a `multi:softprob` classifier over **76 classes: yards
gained, from −10 to +65**. It does not predict whether a fourth down is
converted. It predicts the *whole distribution* of what happens if you
go for it.

The go branch then:

1.  Scores the 76-class distribution for the fourth-down state.
2.  Expands the play into **one hypothetical game state per outcome** —
    every yardage result gets its own down, distance and field position.
3.  Scores each with the win probability model.
4.  Averages, weighted by the distribution.

That average is `go_wp` — the win probability of going for it,
integrated over everything that could happen.

Adding up the outcomes that reach the line to gain turns the
distribution into a conversion probability. At midfield, for an even
game with a 28-point team total:

| 4th and | Conversion |
|---------|------------|
| 1       | 73%        |
| 2       | 60%        |
| 3       | 52%        |
| 5       | 45%        |
| 8       | 36%        |
| 10      | 31%        |
| 15      | 20%        |

**How well does it do?** On 25,326 third and fourth downs of 2026, a
season it was not trained on, it expected 42.7% to convert and 41.7%
did.

The punt branch is different again. **`cfb4th` does not model punts.**
It joins an empirical distribution of punt end-yardlines from
`punt_distribution.parquet`, expands to one state per landing spot,
scores each, and averages. The field-goal branch uses the FG model
above, weighting a make against a miss and the field position each
produces.

The outputs:

| Column | Meaning |
|----|----|
| `go_wp`, `fg_wp`, `punt_wp` | win probability of each choice |
| `go_wp_diff`, `fg_wp_diff`, `punt_wp_diff` | each against the best alternative |
| `go_boost` | how much going for it gains over the best kicking option |
| `first_down_prob` | conversion probability from the distribution |
| `wp_succeed`, `wp_fail` | WP after converting / failing |
| `fourth_down_recommendation` | the call |

``` r

# Do not add an install step for cfbfastR here. pkgdown and R CMD check
# render this vignette against the package being built; installing the
# CRAN release would overwrite that dev build, and any function added
# since the last release would vanish mid-render.
library(cfbfastR)
library(dplyr)

pbp <- cfbfastR::load_cfb_pbp(2025)

pbp |>
  dplyr::filter(down == 4, !is.na(go_boost)) |>
  dplyr::select(pos_team, distance, yards_to_goal, go_wp, fg_wp, punt_wp,
                go_boost, first_down_prob, fourth_down_recommendation) |>
  dplyr::arrange(dplyr::desc(go_boost)) |>
  dplyr::slice_head(n = 20)
```

Sorting by `go_boost` finds the fourth downs where going for it was most
clearly right — and, sorted the other way, the punts that cost the most.

As with the two-point surface, **`go_boost` is more useful than the
recommendation**: a 0.001 edge and a 0.08 edge are different decisions,
and only the magnitude distinguishes them.

## QBR

A regression (`reg:squarederror`) on nine features: five EPA components
(`qbr_epa`, `sack_epa`, `pass_epa`, `rush_epa`, `pen_epa`) and the
one-hot era. `qbr_epa` carries 92% of the gain. The pre-game spread was
an input until December 2026, when leaving it out did better on games
the model had not seen.

This is worth being clear about, because QBR is often described as a
black box. Here it is not a new measurement of anything — it is **a
re-scaling of EPA components onto the 0–100 scale people recognise**,
fit to reproduce the published QBR values. Everything it knows, it knows
from EPA. If you want to understand why a quarterback’s QBR is what it
is, look at his EPA splits; there is nothing else in there.

On 1,110 quarterback games of 2026, which it was not trained on, its
correlation with ESPN’s number was 0.91 and its typical miss was 9
points. It also came out about 4 points too low on average, so compare
it with itself, not with ESPN’s.

## Everything degrades to `NA`

A design decision worth knowing about: none of these surfaces fail the
pipeline. If a model artifact cannot be fetched, or `arrow` is missing,
or the punt table is unavailable, or the game has no pre-game line, the
columns are added as `NA` rather than the stage erroring.

This means **you must check for `NA` rather than assuming a column is
populated** — particularly `vegas_wp` and the two decision surfaces,
which need a spread. The upside is that a network problem degrades your
play-by-play instead of destroying it.

``` r

pbp |>
  dplyr::summarise(dplyr::across(
    c(EPA, wpa, vegas_wp, cpoe, xpass, go_boost),
    ~ mean(is.na(.x))
  ))
```

## Seeing it applied

[Game on Paper](https://gameonpaper.com) surfaces most of this per game:
the win probability chart, per-play EPA, and fourth-down decision
context. Its [glossary](https://gameonpaper.com/glossary) defines the
derived metrics in the same terms used here.

## Frequently asked

**What is CPOE in college football?** Completion percentage over
expected — the gap between a passer’s actual completions and what the
situation predicted, in percentage points. It separates accuracy from
difficulty of situation.

**What is pass rate over expected (`pass_oe`)?** How much more often a
team passes than its down, distance, score and clock suggest. It
measures aggression, not effectiveness.

**How accurate is the college field goal model?** In the modern era
(`era3`, 2021+) it gives about 81% at 34 yards and 54% at 50. Older eras
are materially lower — 42 yards is 0.68 in `era3` against 0.56 in
`era0`. It has no kicker, weather or altitude input, and is flat beyond
60 yards, where data runs out.

**Should I trust `two_pt_recommendation`?** Not on its own — `cfb4th`’s
rule has no margin and will recommend two on a difference of 0.0001.
Read `two_pt_wp_diff` and treat small margins as coin flips. The
underlying `prob_2pt` model is right on average (about 42%) but
separates one try from another only slightly.

**Should I trust `fourth_down_recommendation`?** Use `go_boost` instead.
The recommendation has no margin, so it treats a 0.0001 edge as a
decision.

## The series

1.  [Expected points: how the model
    works](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-i.md)
2.  [How the model is
    built](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-ii.md)
3.  [A history of expected points
    models](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iii.md)
4.  [What is
    EPA?](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iv.md)
5.  [Win probability, WPA and
    `vegas_wp`](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-v.md)
6.  CPOE, xpass, field goals and fourth downs — this article

## Data and artifacts

- **Models** —
  [`cfb_model_artifacts`](https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfb_model_artifacts)
- **Season play-by-play** —
  [`cfbfastR-data`](https://github.com/sportsdataverse/cfbfastR-data)
- **Source** — [`cfbfastR`](https://github.com/sportsdataverse/cfbfastR)
  ·
  [`sportsdataverse-py`](https://github.com/sportsdataverse/sportsdataverse-py)
  · [`cfb4th`](https://github.com/sportsdataverse/cfb4th)
- **Applied, live** — [Game on Paper](https://gameonpaper.com)
- **Raw API** —
  [CollegeFootballData.com](https://collegefootballdata.com), courtesy
  of [@CFB_data](https://x.com/CFB_data)

## Citation

    Gilani, S., Easwaran, A., Lee, J., and Hess, E. (2026). cfbfastR: Access College
    Football Play by Play Data. R package version 3.1.0.
    https://cfbfastr.sportsdataverse.org

Authors, contributors and related SportsDataverse packages are listed on
the [package home page](https://cfbfastR.sportsdataverse.org/index.md).

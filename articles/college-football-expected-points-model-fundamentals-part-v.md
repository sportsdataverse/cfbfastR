# Win Probability in College Football: wp, WPA and vegas_wp (Part V)

**Win probability (WP) is the chance the team with the ball wins the
game, given the score, time, field position, down, distance and
timeouts.** Where [expected
points](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-i.md)
asks “how many points is this situation worth”, win probability asks the
question that actually settles games — and the two can disagree sharply.

**WPA — win probability added — is the change in WP across a play**,
exactly parallel to
[EPA](https://cfbfastR.sportsdataverse.org/articles/college-football-expected-points-model-fundamentals-part-iv.md):

``` math
\mathrm{WPA} = \mathrm{WP}_{\text{after}} - \mathrm{WP}_{\text{before}}
```

## Why not just use EPA?

Because points and wins are the same thing only in the middle of a game.

Down 3 with a minute left, a 12-yard completion to the opponent’s 30 is
worth modest EPA — a few tenths of a point. It is worth enormous WPA,
because it moves a field goal from unlikely to routine. Conversely, a
60-yard touchdown while up 28 in the fourth quarter is worth large EPA
and almost exactly zero WPA. You had already won.

The distinction matters whenever you rank *plays* or evaluate
*decisions*. EPA is the better measure of performance, because it is not
distorted by score and clock. WPA is the better measure of leverage,
precisely because it *is* — a play is worth more WPA exactly when the
game state makes it matter more.

## What the model uses

The naive model is a gradient-boosted binary classifier over twelve
features:

| Feature | What it carries |
|----|----|
| `pos_score_diff_start` | current score margin |
| `ExpScoreDiff_Time_Ratio` | expected margin per second remaining |
| `adj_TimeSecsRem` | seconds left **in the game** |
| `TimeSecsRem` | seconds left in the half |
| `is_home` | home field |
| `pos_team_receives_2H_kickoff` | who gets the ball after halftime |
| `down`, `distance`, `yards_to_goal` | the situation |
| `pos_team_timeouts_rem_before`, `def_pos_team_timeouts_rem_before` | clock control |
| `period` | quarter |

Each feature’s share of the total gain in the shipped booster:

| Feature                   | Gain         |
|---------------------------|--------------|
| `pos_score_diff_start`    | 49.9%        |
| `ExpScoreDiff_Time_Ratio` | 45.6%        |
| `is_home`                 | 2.5%         |
| `yards_to_goal`           | 0.6%         |
| `adj_TimeSecsRem`         | 0.6%         |
| everything else           | \< 0.5% each |

About 95% of the model is *score margin and score margin scaled by
time*. That is the correct shape for the problem — football win
probability is overwhelmingly about the lead and how long the opponent
has to erase it — but it is worth knowing before you over-interpret a WP
swing on a 2nd-and-7.

### Expected points is an input to win probability

The second-most important feature is built from EP:

``` r

adj_TimeSecsRem          <- ifelse(half == 1, 1800 + TimeSecsRem, TimeSecsRem)
ExpScoreDiff             <- pos_score_diff_start + ep_before
ExpScoreDiff_Time_Ratio  <- ExpScoreDiff / (adj_TimeSecsRem + 1)
```

`ExpScoreDiff` is **the current margin plus what the current drive is
worth** — in effect, the score once this possession resolves. Dividing
by time remaining turns it into “how big is the effective lead, relative
to how long is left to do something about it.”

So the four articles before this one are not a detour. The EP model
feeds the WP model directly: a better EP estimate is a better WP
estimate.

## What the numbers look like

Scoring the naive model for a home team that has the ball, with both
teams holding all their timeouts:

| Situation                            | WP        |
|--------------------------------------|-----------|
| 1st & 10 own 25, tied, opening drive | **0.573** |
| 1st & 10 own 25, down 7, Q1 10:00    | 0.320     |
| 1st & 10 own 25, up 7, Q1 10:00      | 0.800     |
| 1st & 10 own 25, tied, Q4 5:00       | 0.647     |
| 1st & 10 own 25, down 3, Q4 2:00     | 0.279     |
| 4th & 2 opp 35, down 2, Q4 1:00      | 0.370     |
| 1st & goal opp 5, down 4, Q4 0:30    | 0.788     |
| 1st & 10 own 25, up 21, Q4 10:00     | 0.999     |

These are the booster’s own numbers. Close to the end of a tied game,
the `wp_before` in your play-by-play is a little different, because the
chance of [overtime](#overtime) is mixed in.

Two of these are worth pausing on.

**The opening drive is 0.573, not 0.500.** That is home-field advantage:
the same drive is 0.371 for the visitors. A tied game is not a coin flip
if you are the home team.

**1st and goal from the 5, trailing by 4, with thirty seconds left is
0.788.** Down by more than a field goal, needing a touchdown, with
almost no time — and you are a heavy favourite, because you are five
yards from the win with four downs to get there. No expected-points
figure conveys that. This is precisely the kind of situation where EPA
and WPA part company.

``` r

# Do not add an install step for cfbfastR here. pkgdown and R CMD check
# render this vignette against the package being built; installing the
# CRAN release would overwrite that dev build, and any function added
# since the last release would vanish mid-render.
library(cfbfastR)
library(dplyr)

pbp <- cfbfastR::load_cfb_pbp(2025)

pbp |>
  dplyr::filter(!is.na(wpa)) |>
  dplyr::select(pos_team, period, clock.minutes, pos_score_diff_start,
                play_text, wp_before, wp_after, wpa, vegas_wp) |>
  dplyr::arrange(dplyr::desc(abs(wpa))) |>
  dplyr::slice_head(n = 10)
```

Sorting by `abs(wpa)` is the quickest way to find the plays that decided
a season.

## WPA and its edge cases

`wp_after = wp_before + wpa`, and the defensive view is simply
`1 - wp_after` — win probability is zero-sum in a way expected points is
not.

Two overlays are applied that a naive difference would get wrong:

- **Turnovers.** Possession changes hands, so the raw model output is
  for the *other* team. WPA is computed against the complement, the same
  way EPA negates expected points across a change of possession.
- **End of half and end of period.** A play that ends a half does not
  hand the next situation to anyone in the usual sense; `wpa_half_end`
  handles the transition so the last snap of a half is not credited with
  a phantom swing.

These are the same two places EPA needs care, for the same reason.

## `vegas_wp`: what the market knew

The naive model treats both teams as anonymous. Kickoff between the best
team in the country and the worst is 50/50 plus home field, because
nothing in those twelve features says who is playing.

That is a defensible choice — it measures *in-game* leverage without
prejudice — but it is wrong as a forecast. So a second model adds one
feature:

``` r

elapsed_share <- pmax((3600 - adj_TimeSecsRem) / 3600, 0)
spread_time   <- pos_team_spread * exp(-4 * elapsed_share)
```

`spread_time` is the pre-game line, **exponentially decayed as the game
runs down**. The market’s opinion should dominate before any football
has been played, and count for less once sixty minutes of evidence
exist. This is a faithful port of the `nflfastR` / `sportsdataverse-py`
construction, decay constant included.

| Game point | `adj_TimeSecsRem` | Elapsed | `spread_time` (7-point line) |
|------------|-------------------|---------|------------------------------|
| Kickoff    | 3600              | 0.00    | 7.00                         |
| End of Q1  | 2700              | 0.25    | 2.58                         |
| Halftime   | 1800              | 0.50    | 0.95                         |
| End of Q3  | 900               | 0.75    | 0.35                         |
| 2:00 left  | 120               | 0.97    | 0.15                         |
| Final gun  | 0                 | 1.00    | 0.13                         |

### The feature decays much faster than its influence

It is tempting to read that table as “by halftime the spread counts for
13% of what it did at kickoff.” **That is wrong, and it is worth
understanding why.**

`spread_time` is an *input*. What matters is the model’s response to it,
which is a learned, non-linear function — and a tree ensemble is free to
react sharply to small values. The actual effect is how far `vegas_wp`
moves from the same model’s answer for an even line, in an otherwise
identical tied game. As a share of that move at kickoff:

| Line                    | Kickoff | Q1 end | Halftime | Q3 end | Q4 10:00 |
|-------------------------|---------|--------|----------|--------|----------|
| +7                      | 100%    | 77%    | 69%      | 46%    | 32%      |
| +10                     | 100%    | 88%    | 68%      | 45%    | 40%      |
| +14                     | 100%    | 90%    | 66%      | 49%    | 36%      |
| +21                     | 100%    | 91%    | 73%      | 54%    | 45%      |
| −14 (underdog has ball) | 100%    | 100%   | 76%      | 51%    | 40%      |

**Roughly two thirds to three quarters of the spread’s influence
survives to halftime**, not 13%. The model compensates for the shrinking
feature by responding to it more steeply. The exponential decay sets the
*scale* the model trains against; it does not set the weight the model
gives it.

### The two models do not share a baseline

It is tempting to measure the market’s effect as `vegas_wp − wp`
instead. That does not work, and it is worth being precise about why.

`wp_spread` is **well behaved in `spread_time`**. Sweeping the feature
from −20 to +20 with the state held fixed, win probability rises
essentially monotonically at every point in the game — 0.11 to 0.92 at
kickoff — with only a handful of tiny decreasing steps out of eighty. A
bigger favourite does not get a lower win probability. There is no
reversal.

What actually happens is that the two models **disagree about the
pick’em case**. Setting `spread_time` to exactly zero and comparing:

| Game point | `wp` (naive) | `wp_spread` at `spread_time = 0` | Gap    |
|------------|--------------|----------------------------------|--------|
| Kickoff    | 0.573        | 0.488                            | −0.086 |
| Halftime   | 0.596        | 0.511                            | −0.085 |
| End of Q3  | 0.614        | 0.536                            | −0.078 |
| Q4 10:00   | 0.623        | 0.547                            | −0.076 |
| Q4 2:00    | 0.746        | 0.650                            | −0.096 |

An **offset of roughly −0.08 to −0.10**, present everywhere.

This is not a bug — it is the two models answering different questions.
A pick’em line for the *home* team means the market rates the visitor as
the better side by about a field position’s worth of home advantage. So
`wp_spread` is right to say about 0.49, and `wp` is right to say 0.573
for an *average* home team. They disagree because “no spread
information” and “a spread of zero” are different statements.

The consequence is the practical one:

**`vegas_wp − wp` is not the market’s contribution.** It is the market’s
contribution *plus* a baseline difference of −0.08 or more between two
separately-trained models. For a modest line late in a game, where the
decayed `spread_time` is worth only a few hundredths, the offset
dominates and the difference goes negative — which looks like the spread
reversing sign and is nothing of the kind.

Practical guidance:

- Use `wp` **or** `vegas_wp` for a question, and stay in one of them.
  They are two coherent models, not a model and an adjustment.
- Do not difference them. The quantity that comes out is dominated by a
  baseline offset, not by the spread.
- `vegas_wp` adds the most where the line is large and the game is
  young, which is exactly where you would want it.

This is the same split `nflfastR` draws between `wp` and `vegas_wp`, and
`cfbfastR` keeps `wp_before` **completely unchanged** — `vegas_wp` is
added alongside rather than replacing it, with `vegas_wpa` and
`vegas_wp_after` derived using the same turnover and half-end overlays.

### Two sign conventions that must agree

This is the sort of thing that produces a confidently backwards win
probability chart:

- CFBD’s `spread` is **negative when the home team is favoured**.
- The model reads **positive `spread_time` as the team in possession
  being favoured**.

Those are not the same convention, and the conversion depends on who has
the ball. The mapping was verified across 83 games rather than assumed —
worth knowing if you build `spread_time` yourself.

### When is `vegas_wp` `NA`?

Wherever the game has no pre-game line: the ESPN play-by-play path, and
CFBD before 2013. The column is added as `NA` rather than the stage
failing, so filter on it rather than assuming it is populated.

``` r

# in-game leverage, team-agnostic -- use for play and decision evaluation
pbp$wp_before

# forecast that knows who is playing -- use for "should they have won?"
pbp$vegas_wp
```

**Which should you use?** For evaluating a decision or a play’s
leverage, the naive `wp` is usually right: it asks what this situation
is worth to anybody. For “how surprising was this result”, `vegas_wp` is
right, because a 14-point comeback against a 21-point favourite is a
different event from the same comeback against an even opponent.

## How well do they do?

Each season was predicted by models fitted on the other seasons,
2,336,419 plays in all:

| Model        | Brier score | Gap between forecast and outcome |
|--------------|-------------|----------------------------------|
| `wp` (naive) | 0.133       | 0.4 percentage points            |
| `vegas_wp`   | 0.113       | 0.4 percentage points            |

The Brier score is the mean squared error of a probability, so lower is
better: knowing the line helps. The second number compares groups of
plays with a similar forecast to how often those teams won. When either
model says 70%, the team wins about 70% of the time ([naive
report](https://github.com/sportsdataverse/cfbfastR-cfb-data/blob/main/docs/models/wp_naive.md),
[spread
report](https://github.com/sportsdataverse/cfbfastR-cfb-data/blob/main/docs/models/wp_spread.md)).

## Overtime

Both boosters were trained on games settled in regulation, so on their
own they answer “who wins if this does not go to overtime”. A third
model corrects that. `wp_ot_reach` estimates the chance that the game
reaches overtime:

- **In regulation**, `wp_before` is the booster’s answer weighted by the
  chance of finishing in regulation, plus the value of an overtime game
  weighted by the chance of reaching it. That value is a coin flip for
  `wp`, and depends on the pre-game line for `vegas_wp`. It matters late
  in tied games, where the boosters alone overrate the team with the
  ball.
- **In overtime**, the boosters are not used. The possession is played
  out through the overtime rules: how often a drive from here ends in a
  touchdown, a field goal or nothing, and what the other team can answer
  with. The two-point shootout that starts in the third overtime
  (since 2021) is not modeled on its own: its plays are valued like any
  other overtime possession.

ESPN’s overtime feed has possession and score errors, so treat overtime
win probabilities as rougher than the rest.

## Limits

- **Neither model knows anything about the teams beyond the spread.**
  The naive model knows nothing at all; `vegas_wp` knows only the
  market’s pre-game number.
- **No injury, weather, or personnel information** enters either.
- **The tails are the hardest part.** A model trained on 2.3 million
  plays sees very few genuine 0.99 → 0.20 collapses, so extreme values
  are the least well-estimated. Treat 0.997 and 0.999 as “almost
  certainly won”, not as a meaningful ordering.
- **Timeouts are in the model but carry about 0.1% of the gain each**,
  which is probably an underweight relative to how much late-game
  coaches agonise over them.

## Seeing it applied

Every game page on [Game on Paper](https://gameonpaper.com) renders the
win probability chart for that game, with the play-by-play beneath it
showing the WP swing on each snap — the plays with the largest `|wpa|`
are the ones the chart’s cliffs correspond to.

## Frequently asked

**What is a good WPA for a single play?** Anything above ±0.10 is a
genuinely big play; ±0.30 is a game-turning one. Regular-season games
are usually decided by a handful of plays above 0.15.

**Why is win probability not 50% at kickoff?** Home-field advantage. The
naive model puts the home team near 0.57 in a tied game on the opening
drive. With `vegas_wp`, the spread moves it further.

**What is the difference between `wp` and `vegas_wp`?** `wp` ignores who
is playing; `vegas_wp` adds the pre-game spread, decayed as the game
progresses. `vegas_wp` is `NA` when no line is available.

**Can win probability be wrong?** It is a probability, not a prediction.
A team at 0.95 loses one time in twenty, and over a season that will
happen many times. The model is wrong only if teams at 0.95 fail to win
about 95% of the time.

## Next

Part VI covers the derived surfaces built on these two models —
completion probability and CPOE, expected pass rate (`xpass` /
`pass_oe`), the field goal and two-point models, fourth-down decisions,
and QBR.

## Data and artifacts

- **Models** —
  [`cfb_model_artifacts`](https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/cfb_model_artifacts)
  (`wp_naive.ubj`, `wp_spread.ubj`)
- **Season play-by-play** —
  [`cfbfastR-data`](https://github.com/sportsdataverse/cfbfastR-data)
- **Source** — [`cfbfastR`](https://github.com/sportsdataverse/cfbfastR)
  ·
  [`sportsdataverse-py`](https://github.com/sportsdataverse/sportsdataverse-py)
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

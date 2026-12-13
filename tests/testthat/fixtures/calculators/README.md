# Cross-language calculator parity fixture

`inputs.csv` is a four-row frame spanning all four rule eras (2005, 2013, 2018,
2024) and carrying every column the calculators need. `python_outputs.csv` holds
what `sportsdataverse-py` produces for it.

**Generated 2026-12-12 from sportsdataverse-py `2772fbcb828`** by
`data-raw/calculator_parity_fixture.py`. That commit is on the branch of
sportsdataverse-py #1646, one commit behind its head `e5580355f41` (which adds
only `tests/cfb/test_cfb_fourth_down.py`), and the PR was squash-merged as
`c0db1914e23`; all three bundle the same models. The fixture is for the
`cfb_model_artifacts` bundle 2026.12.12 (the 2026-12-12 FG and two-point refits;
only `fg_make_prob` and `two_pt_prob` moved). `test-calculator_parity.R` pins
the md5 of both refit models. Before that it was
generated 2026-12-03 from `v0.1.4-1303-g3dcf687b6e7` and first from
`e60c6df79`, with `qbr` regenerated 2026-10-12 from `10e20cfdd`. Regenerate
only from sportsdataverse-py main at `c0db1914e23` or later, and record the new
SHA here: a fixture without provenance cannot be reproduced or trusted.

Both languages read the SAME published model cards from the `cfb_model_artifacts`
bundle, so a divergence here means one of them derives features differently.
That is exactly the class of bug that let cfbfastR-cfb-data#70 sit unnoticed
across two consumers: both kept a private copy of the era cuts and both drifted
to a boundary the trainer never used.

Covers seven calculators and 20 output columns: field goal, xpass, two-point,
completion probability, fourth down, QBR, and expected points (its seven class
probabilities plus `ep`), along with the derived era columns.

The EP class columns are written under R's `.EP_LEV` names (`TD`, `Opp_TD`,
`FG`, ...). Python names them `td_prob`, `opp_td_prob`, `fg_prob`, ...; the
generator renames them so the fixture is directly comparable and the parity test
needs no translation table. The two languages genuinely order the classes
differently and each applies the bundle's own permutation, which is why the
values agree despite the naming.

The tests read the cached release models, which are re-downloaded only once the cache is
older than `cfbfastR.cache_duration` (default 24 hours, counted from the download). The md5
pins read the cache whatever its age, so after a `cfb_model_artifacts` republish run
`cfb_clear_model_cache()` first: otherwise a stale cache fails the md5 pins by name.

To regenerate, run `python data-raw/calculator_parity_fixture.py` (env
`SDV_PY_ROOT`); do not hand-edit the output. When a model the fixture reads was
refit, set its md5 in `fixture_model_md5` (`test-calculator_parity.R`) to the
new model's, or the pin fails against the regenerated fixture.

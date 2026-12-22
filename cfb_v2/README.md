# CFB Model v2

Current engine version: `3.0.0`. See [the v3 guide](../cfb_v3/README.md) for current
commands, isolated artifacts, and corrected validation. The sections below document
the v2 implementation and its historical results; their old performance numbers do
not describe v3. The existing module paths and `run_cfb_v2.R` now execute the v3 engine.

This is the parallel production pipeline. It does not modify or source the original
`model_final.Rmd` or `cfb_model_rebuild.R`.

See [`IMPLEMENTATION_GUIDE.md`](IMPLEMENTATION_GUIDE.md) for the chronological rebuild
history, design decisions, verification commands, and current limitations.

## Design contract

- The football model predicts score margin without team names, conference labels,
  polls, betting lines, FPI, PFF, or public power ratings.
- The ATS layer is separate. It calibrates the pure model's out-of-sample margin edge
  against a market spread and cannot feed the CFP bracket model. It cannot label a play
  official unless at least 100 validation picks clear the 52.38% -110 break-even rate.
- Market spreads above 21 points retain a model side but are marked
  `large_spread_review` and reported with low confidence; their cached requested-side
  ATS accuracy is below 50%.
- Full production training begins in 2021. The 2020 season receives half weight.
  Earlier seasons and non-CFP bowls receive zero weight.
- Team-form and coach histories exclude FCS games and non-CFP bowls. The core uses
  2.4 home-field points (zero at neutral sites); team-specific home field is a
  challenger only.
- Preseason roster, quarterback, portal, and returning-production inputs are multiplied
  by `100/60/30/10/0%` in Weeks `0-1/2/3/4/5+`.
- Frozen preseason returning production, 247 talent, portal depth, and prior-year
  incoming-transfer PPA feed a separate full preseason challenger under the `ps_`
  prefix. Production uses that roster-aware model directly through Week 4; the inputs
  themselves fade once by `100/60/30/10%`. Week 5 and the postseason switch exactly
  to the foundation model. The roster-rebuild score remains a diagnostic review flag
  and does not apply a second prediction-level weight.
  Week 1 AP/Coaches poll features remain diagnostic-only challengers.
  Production runs require `cfb_v2/data/preseason_team_priors.csv`, including
  coverage of the predicted season through Week 4.
- Prior-season team performance is capped at 10% from Week 8 onward.
- Coach assignments are interval records keyed by team, season, start week, and end
  week. Overlap or a missing as-of coach stops the run.
- PFF, FEI, Massey, KFord, travel, and weather are challenger inputs. Challenger
  columns use the `challenger_` prefix and are excluded from the production model.
- Article and live runs have different immutable DuckDB run IDs. A Friday article
  snapshot is never updated in place.

## First-time setup

From `CFBPlayoffPrediction`:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R --mode=init
```

This creates `cfb_v2/data/cfb_v2.duckdb` and CSV contracts in `cfb_v2/inbox`.
The weekly run intentionally fails if a required source is empty. Silent fallback to
old coach, line, or feature data is not allowed.

Put the CFBD key in an ignored `.Renviron` file at the project root:

```text
CFBD_API_KEY=your_key_here
```

Confirm R can see it without printing the key:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' -e `
  "cat(cfbfastR::has_cfbd_key(), '\n')"
```

## Historical foundation command

Build the completed 2020-2025 game, team-form, and coach foundation with one command:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R `
  --mode=build-foundation --seasons=2020:2025 --overwrite=true
```

Public pulls are cached beneath `cfb_v2/cache`. Add `--refresh-schedule=true`,
`--refresh-pbp=true`, `--refresh-coaches=true`, or `--refresh-espn=true` only when
that source should be downloaded again. `--overwrite=true` replaces the three
generated inbox foundation files after their existing contents have been reviewed.

The historical source hierarchy is:

- CFBD regular/postseason schedules and season-specific FBS membership.
- cfbfastR compact play-by-play for competitive EPA and efficiency features.
- ESPN metadata for CFP, bowl, and conference-championship labels only.
- CFBD coach-season history plus dated public in-season transition tables.
- `cfb_v2/inbox/coach_assignment_overrides.csv` as the highest-priority correction.

Public coach changes become effective at the first scheduled game after the reported
date. A confirmed manual team-season override replaces the public assignment; public
assignments replace game-count inference. End-of-season hiring tables are excluded so
future permanent hires cannot leak into earlier games.

Audit outputs are written to:

- `cfb_v2/output/foundation/foundation_qa.csv`
- `cfb_v2/output/foundation/coach_assignment_qa.csv`
- `cfb_v2/data/historical_coach_seasons.csv`
- `cfb_v2/data/historical_coach_ratings.csv`
- `cfb_v2/data/coach_transitions.csv`
- `cfb_v2/data/cfb_v2.duckdb`

## Rolling backtest command

Run the cached foundation through season-by-season folds with one command:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R --mode=backtest
```

The command compares the ridge core with team-home-field and residual-forest
challengers, then writes the report, fold predictions, summary metrics, and selected
coach split beneath `cfb_v2/output/backtest`.

The rejected accelerated-history challenger can be reproduced independently with:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' `
  .\cfb_v2\backtest_accelerated_history.R
```

It caps prior-team history at 10% beginning in Week 5, reconstructs the affected
features from cached games, and writes a paired report beneath
`cfb_v2/output/experiments/accelerated_history_cap_week5`. It does not alter production
configuration or output.

## Preseason challenger command

Freeze the 2021-2026 preseason sources (CFBD returning production, 247 team talent,
transfer portal, prior-year player PPA, and Week 1 AP/Coaches poll points) into one
timestamped row per team-season:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R `
  --mode=build-preseason --seasons=2021:2026 --overwrite=true
```

Raw pulls are cached beneath `cfb_v2/cache/preseason`; add `--refresh-preseason=true`
to re-download. The frozen output is `cfb_v2/data/preseason_team_priors.csv` with
season-normalized values only (percentiles and vote shares, never raw ranks) and no
team or conference identity predictors. An FBS team missing from returning
production stops the build unless it was not an FBS member with games the prior
season — 2020 COVID opt-outs (Connecticut, Old Dominion in 2021) and first-year
FBS members (Jacksonville State, Sam Houston in 2023) pass with visibly empty
returning fields instead.

Production uses the full roster-aware model while its inputs are active. This avoids
shrinking evidence twice after the features have already received their weekly fade.
On 384 held-out Week 0/1 games it improved foundation MAE from 15.30 to 14.77 with
83.9% winner accuracy. On 328 held-out Week 2 games it improved MAE from 15.03 to
14.61 and forced ATS from 48.0% to 50.2%. Forced ATS remains below the 52.38% -110
break-even rate, so those sides are diagnostics, not official plays. `--mode=backtest`
reports `ridge_core` as the phase-faded production model,
`preseason_ablation_challenger` as the foundation control, and
`preseason_full_challenger` as the uncapped profile. It also retains the
`preseason_hype_challenger` with diagnostic Week 1 poll features. A fold uses preseason
features only when at least two frozen seasons predate its test season; earlier
folds evaluate the pre-promotion set, because one covered season of faded rows
cannot support the extra collinear features. The Week 0/1 diagnostics land in
`cfb_v2/output/backtest/preseason_challenger_report.md` covering margin MAE,
straight-up accuracy, ATS accuracy, uncertainty coverage, conference slices, and
the learned points-per-standard-deviation effect of each preseason feature.

The poll hype features are diagnostic by design: the production contract excludes
polls, so `preseason_poll_vote_share` and `hype_gap` exist to quantify how far
preseason AP/Coaches sentiment misleads relative to prior on-field results (the
2025 Clemson/LSU pattern), not to rate teams. The 2021-2025 backfill measured
their marginal value at roughly a tenth of the talent signal, confirming the
exclusion.

## Week 0/1 production runs

After freezing the current preseason priors, generate the August 29 card with:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' `
  .\cfb_v2\dry_run_aug29_2026.R --refresh=false
```

Generate the preliminary Week 1 article slate, excluding games that start before the
Friday, September 4 at 1 p.m. Eastern publication cutoff, with:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' `
  .\cfb_v2\dry_run_aug29_2026.R --slate=week1 --refresh=true
```

After Week 1 is final, generate the preliminary Week 2 slate with:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' `
  .\cfb_v2\dry_run_aug29_2026.R --slate=week2 --refresh=true
```

The Week 2 path requires compact 2026 cfbfastR play-by-play and complete CFBD schedule,
membership, and market coverage. It uses only completed games from an earlier
chronological feature week. EPA component features blend current-season performance at
40% with prior performance at 60%, preseason challenger inputs receive 60% weight,
and the model's separately learned recent-form features remain active. The 2020-2025
model coefficients stay frozen. A cached replay uses `--refresh=false`.

The command reads the frozen 2021-2026 priors, fits the foundation, returning-only,
and full-preseason controls, and leads with the phase-faded preseason production model. It snapshots
the selected DraftKings/FanDuel market, writes all four component margins, and builds
an exact blended feature-contribution chart. Use `--refresh=true` only to refresh the
market source; frozen team priors are changed through `--mode=build-preseason`.

Every run writes a new source ledger, prediction CSV, report, feature chart, and
self-contained `dashboard.html` under its timestamped output directory. Missing
returning rows and FCS-to-FBS transitions remain visible. Use `--refresh=false` to
replay the latest cached CFBD market snapshot.

## Static dashboard

Week 0/1 dry runs and normal article/live runs automatically render a static Quarto
dashboard beside the prediction CSV. The Slate page is the article card; Model vs
Market contains edge and feature diagnostics; Availability keeps injury, provisional,
and coach-review flags visible. The full card can be searched, sorted, and filtered
without a server.

Quarto CLI must be available on `PATH`. Confirm it once on a new machine with:

```powershell
quarto --version
```

Rerender the most recent saved prediction snapshot without rerunning the model:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\cfb_v2\render_dashboard.R
```

Or render a specific CSV:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\cfb_v2\render_dashboard.R `
  --predictions="cfb_v2/output/2026/week_1_preliminary/<run-id>/predictions.csv"
```

The generated HTML embeds its styles, scripts, and charts in one file. Open it
directly for a screenshot or upload that file to any static host for a read-only URL.

## Weekly command

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R `
  --mode=article --season=2026 --week=1 --as-of="2026-09-04 13:00:00"
```

The `--as-of` value is interpreted in `America/New_York`. The output includes expected
home margin, median fair spread, uncertainty, straight-up pick, ATS edge, cover
probability, confidence, injury scenarios, and top model drivers. CSV, Parquet, and
static dashboard copies are written beneath `cfb_v2/output/<season>/week_<week>`.

To require a side in a game that would normally pass:

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' .\run_cfb_v2.R `
  --mode=article --season=2026 --week=1 --as-of="2026-09-04 13:00:00" `
  --force=401752001
```

The model chooses the side favored by its margin edge and stores
`article_pick`; it supplies the requested side without pretending that the validated
best-bet threshold passed.

Use `--mode=live` for a later refresh. Live results are separate records and do not
alter the article card.

## Required inbox data

`schedule.csv`
: One row per game. The spread convention is separate: negative means the home team
  is favored. Neutral-site games receive exactly zero generic home-field points.

`lines.csv`
: Timestamped provider observations. DraftKings and FanDuel are the production books.
  The article output retains each book, opening consensus, article-time consensus,
  best home line, and best away line. Closing lines belong in historical
  `training_games.csv` for grading only.

`coach_assignments.csv` and `coach_history.csv`
: Mandatory canonical IDs, week-effective assignments, prior performance above an
  independent expectation, opponent level, context strength, and capped postseason
  experience. Both 65/35 and 70/30 recent/history ratings are persisted; 65/35 is the
  initial production setting until rolling validation chooses otherwise.

`coach_history_manual.csv`
: Sourced supplement for seasons the public FBS ledger cannot see (FCS or other
  lower-level head-coaching stints, documented-neutral rows for genuinely first-time
  head coaches). Every row requires an explicit source; rows that collide with a
  public coach-season stop the run instead of replacing it. Lower-level value flows
  through the standard level multipliers and the portability cap.

First-year FBS teams are handled by the FCS-to-FBS bridge: membership history
identifies transitions, a conservative prior calibrated on the historical movers
and FBS/FCS crossover games fills only their missing history fields, `margin_sd`
is inflated by the calibrated transition spread, predictions carry a visible
`fbs_transition` flag, and picks fall to low confidence and `transition_review`
status whenever bridge variance dominates the projection. The backtest reports a
dedicated `fbs_transition` slice.

`team_week_features.csv`
: Pregame team rows only. Current-season fields must contain games completed before
  kickoff. Week 0/1 rows use prior and preseason columns because current-season fields
  are empty.

`training_games.csv`
: One row per historical game with the same numeric matchup feature names used for
  prediction, final margin, and optional closing spread. Current-season final values
  cannot appear in a pregame feature column.

`membership.csv`, `rankings.csv`, and `cfp_probabilities.csv`
: Schedule inclusion only. They include P4 games, Notre Dame, UConn, ranked teams,
  non-P4 teams at 2% CFP probability, and each non-P4 conference leader. These fields
  are not predictors.

`injuries.csv`
: Approved sources are conference/school reports, game notes or depth charts, verified
  beat reporting, and explicit manual exceptions. Starting quarterbacks and kickers,
  starting offensive linemen, skill players at 25% opportunity share, and defenders at
  50% snap share or major havoc usage can move the projection. Conflicting reports stop
  automatic pick status and request review.

## Public-data adapters

`adapters.R` includes version-tolerant wrappers for:

- CFBD regular and postseason game endpoints
- season-specific `cfbfastR::cfbd_team_info()` FBS membership
- `cfbfastR::load_cfb_pbp()`
- `cfbfastR::cfbd_betting_lines()` when `CFBD_API_KEY` is configured
- competitive-play EPA aggregation with garbage-time and clock-kill removal

Official injury reports and DraftKings/FanDuel snapshots do not share a stable public
API. They enter through the strict timestamped CSV contracts so a scraper or manual
fallback can be changed without changing the model.

## Grading health checks

`cfb_v2/grade_snapshot.R` adds three season-to-date checks to every weekly grade:

- The model should not beat the betting line by more than 10%. If it does, suspect a leak.
- Real misses should not exceed the error behind the win probabilities by more than 25%.
- Favorites should win about as often as their published probabilities say.

Checks need 50 graded games before giving a verdict. For cards graded elsewhere, such as
the random forest, pass one graded CSV per week:

```powershell
Rscript run_grading_checks.R week12_graded.csv week13_graded.csv
```

Each file needs a projected margin (`expected_margin` or `pred_margin`), a home spread
(`market_home_spread` or `close_spread_home`), a home win probability
(`home_win_probability` or `home_win_prob`), and a result (`actual_margin`, `score_diff`,
or home and away scores). Include `game_id` so repeated games are caught.

## Verification

```powershell
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' -e `
  "testthat::test_file('cfb_v2/tests/test_v2.R', reporter='stop')"
& 'C:\Program Files\R\R-4.2.2\bin\Rscript.exe' -e `
  "testthat::test_file('cfb_v2/tests/test_predictor_safeguards.R', reporter='stop')"
```

The suite covers phase fading, modern-era weights, bowl/FCS rules, canceled games,
garbage-time filtering, coach snapshot/count anomalies, dated transition intervals,
stable coach identities, pure-model exclusions, large-spread extrapolation, neutral
sites, forced picks, eligibility, injuries, line snapshots, CFP bye uncertainty,
rolling splits, deterministic simulations, and DuckDB immutability.

`test_predictor_safeguards.R` covers the production predictor allowlist, existing
DuckDB compatibility for optional `information_available_at`, and live
`prediction_as_of` cutoffs. Offline tests inject a dummy preseason puller and do
not install a `cfbfastR` stub. Live CFBD wrappers (`pull_cfbd_*`, adapters, and
historical pulls) still require a real `cfbfastR` package and `CFBD_API_KEY`; that
sports-data integration is not exercised by the offline suite.

`information_available_at` is optional. Missing provenance is left unknown and is
not labeled verified. If the column is supplied, every value must be a finite
timestamp at or before `prediction_as_of`. Timestamps are not manufactured.

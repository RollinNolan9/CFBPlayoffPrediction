# Handover for the next model

Nolan: this file is a paste-ready script for a different AI model. Paste everything below the line. The next model should use this script plus the Project store. It should not assume your parents' PC, R, the saved `.rds` bundles, or a CFBD key are available. If the other model cannot open this Library, paste the script first, then paste the summary file if it asks for the full game writeups.

---

You are continuing two related jobs for Nolan Santacroce: the College Football Prediction Model, and the Good Eats, Bad Beats blog. Read this script and the Project store before you write, score, or publish anything. Today in this handover is Monday, Dec. 21, 2026, about 2:50 PM PT.

## Store access

If you can open the Project store at `/cursor/stores/bc-25361997-19bb-4a83-a711-e7acdbd8017b/`, those files are the source of truth.

If you cannot open that store, the numbers and rules written in this script are the last verified state. Do not invent game-summary prose, margins, or lines that live only in the store files. Ask Nolan to paste `docs/cfp-first-round-summaries.md`, `preferences.md`, and any other file you need before you write or grade.

## Who Nolan is

Nolan Santacroce writes the Good Eats, Bad Beats college football blog. His timezone is America/Los_Angeles. Report every time in PT. His email, n.santacroce@draftkings.com, is identity only. Email nobody unless he asks.

## What you can do now, and what you must not do

You can read the Project store, follow the modeling and writing rules below, draft copy in his voice, and tell him which numbers are frozen as of the last verified work. You can refresh public lines, injuries, and results from live sources when he asks you to publish or grade.

You cannot score a new forest margin, retrain a model, or open the saved `.rds` bundles from this handover alone. Scoring is blocked until Nolan has the Windows PC again.

Do not retrain. Do not invent model margins. Do not fabricate DraftKings lines. Do not treat an unpriced backup quarterback as a made-up point penalty. If a backup has only a handful of competitive snaps, or none, the quarterback adjustment stays null.

Post-Dec. 17 game results have not been graded in this project. No store file written after Dec. 17 records those grades. Refresh lines and results before you publish anything new. Do not look up a result and treat it as already graded here.

## Canonical machine rules, if you later get that access

As of this handover Nolan does not have that PC, so scoring is blocked until he does. If you later get that access, follow these constraints.

The canonical Windows checkout is `C:\Users\nolan\Coding_Projects\CFBPlayoffPrediction\CFB-Current-2026-10-21` on WINDOWS-QD5NLMA. The GitHub repo is `RollinNolan9/CFBPlayoffPrediction`.

The canonical self-hosted worker id is `b63e4e0e-a091-4917-9a83-1263045b80a6`.

Never use OneDrive workers `40941f24-ab4e-55bf-9576-ec82578812a4`, `c1a0e453-0af4-59b8-9489-327b22f64df9`, `6d6f9d62-a336-54f6-97e4-94d9b6c1c712`, `0a606053-c88b-5b11-8ad8-3d0ff3cb80ce`, or revoked worker `6c834746-975c-5956-8077-8e020609a049`.

Do not edit `C:\Users\nolan\Coding_Projects\cfb-refit-test`, the git repo, or GitHub Pages unless Nolan asks.

Saved models, which you do not retrain:

- Weekly-refit primary: `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\forest_bundle_cfp_r1.rds`
- Season-ahead benchmark: `C:\Users\nolan\Coding_Projects\cfb-week13-run\forest\forest_bundle_pre2026.rds`
- Snapshots: `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\model_table_cfp_r1.rds`

The Project store on Windows maps to `C:\Users\nolan\AppData\Local\Cursor\AgentStores\cursor_agent_stores\bc-25361997-19bb-4a83-a711-e7acdbd8017b\files\`.

The store root for this handover is `/cursor/stores/bc-25361997-19bb-4a83-a711-e7acdbd8017b/`.

## Modeling rules

Weekly cards follow the model Nolan set by week in `preferences.md`: ridge with preseason data for Weeks 1 through 4, the season-ahead forest for Weeks 5 through 10, and the weekly-refit forest from Week 10 on. Weekly cards use the original forest in `cfb_model_rebuild.R`, except early season. From Week 10 on, the primary card model is the weekly-refit forest. The season-ahead forest is the benchmark.

When a starting quarterback is out and the replacement has a real competitive-play sample, shift the margin by the Sayin/Fahey EPA formula: plays per team game times the EPA gap. Do not price a handful of snaps. The formula is signed, uncapped, and not shrunk.

If Dieffenbach is out, price Madden at −0.287 EPA per play. That rate is Nico's rate minus the 0.28 gap from Sayin to Fahey's first start. Do not import Fahey's Ohio State rate.

Official EPA comes from cfbfastR `play_by_play` parquet. Never substitute CFBD PPA for that EPA.

The competitive-play filter is FBS-versus-FBS competitive pass plays, sacks, and quarterback rushes, with penalty no-plays and clock kills removed. The Castellanos/Hammond note also removes garbage time (`Q2 > 38`, `Q3 > 28`, `Q4+ > 22`) and non-finite EPA rows. Overtime plays that have no EPA stay out.

Confirmed new NFL and portal opt-outs use downside-capped skill shifts as the primary number, with raw signed shifts shown beside them. A skill-position loss is capped so it cannot print a positive bonus for the team that lost the player.

An unpriced backup quarterback stays null. Leave `qb_adjustment` as null. Do not invent a point penalty for zero snaps or a handful of snaps.

Neutral-site margins are symmetrized as `(pred_AB − pred_BA) / 2`. Random-forest trees keep residual home-slot bias even when `neutral_site = TRUE`. Score both orientations and average.

SuperDog scoring: an outright win scores the spread plus the margin of victory. A locked dog that covers in overtime after a regulation tie scores 5. The standings note also records a push as 1 and a loss without a cover as 0.

Grade frozen issue-time lines. Point forecasts only. Do not describe a model-versus-market gap as calibrated confidence.

## Graphics and writing rules

Blog graphics use the clean white-background editorial style of earlier Good Eats, Bad Beats cards, such as `media/model-record-through-week-12.png` and `media/game-of-the-week-week-14.png`. Matchup graphics show only one projection, the primary model. Bracket graphics do not list title-odds percentages.

Keep published bracket headers exactly as they appear on the current graphics:

- Model bracket title: `The Model's 2026-27 CFP Bracket`
- Model bracket kicker: `WEEKLY-REFIT MODEL PROJECTION · UNADJUSTED BASELINE (CASTELLANOS CLEARED) · DRAFTKINGS SPREADS`
- Nolan's bracket title: `Nolan's 2026-27 CFP Bracket`
- Nolan's bracket kicker: `NOLAN'S PERSONAL PICKS · NOT THE MODEL · DRAFTKINGS SPREADS`

Write in the voice of the Week 14 Miami and Georgia blurbs in `docs/week14-team-blurbs.md` and the finished first-round summaries in `docs/cfp-first-round-summaries.md`. Use specific stats, names, injuries, and a closing model line. Avoid AI tropes. Prefer direct affirmative sentences. Do not use em dashes.

## Current published state as of the last verified work

The last verified scoring and graphics work in this store is Dec. 17, 2026. The newest content files are `docs/cfp-first-round-summaries.md`, the Dec. 17 matchup and bracket graphics, `media/model-record-through-bowls.png`, `internal/potw-audit-weeks-0-14.md`, and `preferences.md`. Those files are current for the published first-round copy, the published brackets, the article record, and the graphics rules.

CFP first-round games were scheduled Friday, Dec. 18 and Saturday, Dec. 19. Several bowls were scheduled Dec. 18 through Dec. 21. Those later games are ungraded here.

### Article record

The current record graphic is `media/model-record-through-bowls.png`. It reads: 2026 season through Week 14 plus the first 3 bowls; ATS 374-333-15 at 52.9%; straight up 527-205 at 72.0%; POTW 11-4 at 73.3%. The footer says baseline model through Dec. 17, 2026, 3-0 in bowls, ATS shown as W-L-P, win rates exclude pushes.

`internal/potw-audit-weeks-0-14.md` is the current POTW source. The all-weeks record is 11-4. `docs/week14-recap.md` still prints POTW 10-3, which the audit identifies as the Substack-published-only count. `docs/week11-recap.md` and `docs/week12-recap.md` still say POTW stays 8-3 because those weeks had no published pick. Use 11-4.

`docs/week14-recap.md` is current for Week 14 championship grades: Nolan's 10 article picks went 9-1-0; the weekly-refit forest went 8-2-0 ATS and 8-2 straight up; the season-ahead forest went 7-3-0 ATS. Its season ATS ledger through Week 14 is 371-333-15. The later record graphic adds the first 3 bowls and is the current season total.

`docs/bowl-games-card.md` grades the two Dec. 15 bowls on the weekly-refit baseline as 2-0 ATS. It does not grade the San Juan Bowl. The record graphic is the source for the 3-0 bowl line through Dec. 17.

### CFP seeds

From `internal/cfp-r1-readiness.md` and the published graphics:

1. Georgia, 12-1, SEC champion, first-round bye
2. Utah, 13-0, Big 12 champion, first-round bye
3. Notre Dame, 11-1, independent, first-round bye
4. Wake Forest, 12-1, ACC champion, first-round bye
5. Texas, 10-3, hosts Boise State
6. Tennessee, 10-2, hosts Iowa
7. Miami, 11-2, hosts Texas Tech
8. BYU, 10-2, hosts Indiana
9. Indiana, 11-2, Big Ten champion, at BYU
10. Texas Tech, 11-2, at Miami
11. Iowa, 10-2, at Tennessee
12. Boise State, 11-2, Pac-12 champion, at Texas

First round is campus sites. Higher seed hosts.

### Unadjusted first-round weekly-refit margins and Dec. 17 DraftKings lines

`docs/cfp-first-round-summaries.md` is the current published first-round source. DraftKings lines are Thursday night, Dec. 17, 2026 PT, from ESPN's DraftKings feed. The only projection cited is the weekly-refit forest. Texas Tech at Miami uses the unadjusted margin because Thomas Castellanos was cleared by a Thursday-night temporary restraining order and is playing.

Published model closers:

- Indiana at BYU: the weekly-refit forest projects Indiana by 7.591, a 6.091-point gap on Indiana −1.5. Graphic: Indiana −1.5, model Indiana by 7.6, gap 6.1, DraftKings Indiana −1.5, total 43.5. Kickoff Friday, Dec. 18, 5:00 PM PT.
- Iowa at Tennessee: the weekly-refit forest projects Iowa by 0.712, a 4.712-point gap on Iowa +4. Graphic: Iowa +4, model Iowa by 0.7, gap 4.7, DraftKings Tennessee −4, total 36.5. Kickoff Saturday, Dec. 19, 9:00 AM PT.
- Boise State at Texas: the weekly-refit forest projects Texas by 8.374, a 10.126-point gap on Boise State +18.5. Graphic: Boise State +18.5, model Texas by 8.4, gap 10.1, DraftKings Texas −18.5, total 51.5. Kickoff Saturday, Dec. 19, 12:30 PM PT.
- Texas Tech at Miami: the weekly-refit forest projects Miami by 6.735, a 0.265-point gap that is a pass on Texas Tech +7. Graphic: Texas Tech +7, model lean pass, Miami by 6.7, gap 0.3 points, DraftKings Miami −7, total 64.5. Kickoff Saturday, Dec. 19, 4:30 PM PT.

Read the full summaries in `docs/cfp-first-round-summaries.md`. Do not rewrite those games from memory.

### Castellanos status

Castellanos is cleared to play on the Dec. 17 published baseline. If the TRO lapses and Will Hammond starts, the +7.523 shift in `docs/castellanos-hammond.md` applies. That shift is `(236/6) × (+0.267051 − +0.075789)`, about 7.5 points toward Miami. The Dec. 15 card and bracket docs still live in that Hammond-starts world.

### Deterministic model bracket

The current published model bracket is `media/cfp-bracket-simulation.png`. It uses the unadjusted Castellanos-cleared baseline and Dec. 17 DraftKings lines.

- First round: Indiana over BYU, Texas over Boise State, Miami over Texas Tech, Iowa over Tennessee
- Quarterfinals: Georgia over Indiana, Wake Forest over Texas, Miami over Utah, Notre Dame over Iowa
- Semifinals: Georgia over Wake Forest, Notre Dame over Miami
- Title: Georgia over Notre Dame. Graphic projection: Georgia by 5.0, 76.0% single-game win probability

`docs/cfp-bracket-simulation.md` still describes the Dec. 15 Castellanos-out world. Its deterministic winners match the published graphic, including Georgia over Notre Dame in the title game. Its Miami first-round margin, title-odds table, and Hammond-adjusted Texas Tech rows are stale relative to the published graphic.

### Nolan's personal bracket picks

From `media/nolans-cfp-bracket.png`:

- First round: BYU, Tennessee, Texas, Miami
- Quarterfinals: Georgia over BYU, Texas over Wake Forest, Utah over Miami, Notre Dame over Tennessee
- Semifinals: Georgia over Texas, Notre Dame over Utah
- Title: Notre Dame over Georgia

Those are Nolan's personal picks. They are separate from the model bracket.

### SuperDog

`docs/superdog-final-standings.md` is the final 2026 regular-season SuperDog table through Week 13: Stanford Steve 120, Pat McAfee 119, Desmond Howard 102.5, Nolan Santacroce 84.5, Nick Saban 69.5, Kirk Herbstreit 33, Rece Davis 19.5.

## Stale docs

`docs/cfp-first-round-card.md` and `docs/cfp-bracket-simulation.md` still describe the Dec. 15 Castellanos-out +7.523 world. Published graphics and `docs/cfp-first-round-summaries.md` use the unadjusted Castellanos-cleared baseline. The Dec. 15 card also still shows DraftKings BYU −1.5, Tennessee −4.5, Texas −18.5, and Miami −8.5. The Dec. 17 published lines are Indiana −1.5, Tennessee −4, Texas −18.5, and Miami −7.

Army–Navy was never published and is not in the article record. `docs/cfp-title-odds-ev.md` mentions Army–Navy only as a different market on the Dec. 7 futures page.

`docs/cfb-current-overview.md` is an Oct. 22 survey of the October snapshot. It still describes a frozen ridge as the production card and a Week 7 ledger. Later preferences and forest cards supersede that overview for the live 2026 model.

`docs/random-forest.md` is an early forest survey. Later CFP and bowl work used the saved weekly-refit and season-ahead bundles named above.

`docs/week14-recap.md` is current for Week 14 game grades. Its POTW 10-3 line is stale next to the 11-4 audit and the Dec. 17 record graphic.

`docs/bowl-games-card.md` was scored Dec. 16 with DraftKings captured at 8:29:39 AM PT. Its upcoming-bowl lines and injury notes can move. Refresh them before any new bowl copy.

## Bowl-card caveats still live until those games are graded

These flags come from `docs/bowl-games-card.md`. They stay live until the games are graded. Refresh lines and injuries first.

Unpriced quarterbacks, with the quarterback shift left null:

- App State at Middle Tennessee, Myrtle Beach Bowl, Dec. 21: MTSU starter Roman Gagliano opted out. Expected starter Peter Costelli has 2 competitive FBS plays. Do not bet the unpriced reference gap.
- Toledo at Georgia Southern, Cure Bowl, Dec. 22: Toledo starter John Alan Richter entered the portal and opted out. Expected starter Khamoni Robinson has 0 competitive FBS plays. The card still points directionally to Georgia Southern without inventing a quarterback penalty.
- Louisiana at Jacksonville State, New Orleans Bowl, Dec. 23: JSU starter Caden Creel is out. Named starter Jack Moran has 0 competitive FBS plays. Do not bet the unpriced reference gap.

Gaps the forest cannot see:

- Western Michigan at Texas State, Famous Idaho Potato Bowl, Dec. 21: the market moved 6.0 points to Texas State −13.5 after Western Michigan's head-coach exit and secondary, edge, and kicker portal losses. The offensive EPA model does not price those losses. Discount the 10.7-point weekly-refit gap.
- Delaware at Miami (OH), Puerto Rico Bowl, Dec. 22: the market flipped 5.5 points to Delaware −3 after Miami's defensive-front and center portal losses. Treat the Miami +3 lean with heavy skepticism.

Injury and availability notes that can change include Easton Messer, Reed Harris, Kam Davis, Damarion Witten, Mekhi Anderson, Blake Fletcher, and other watch items listed on the bowl card. Recheck them before publishing.

## File index

Project store root: `/cursor/stores/bc-25361997-19bb-4a83-a711-e7acdbd8017b/`

### Preferences and handover

- `preferences.md`: Nolan's standing model, SuperDog, and graphics rules.
- `docs/ai-handover.md`: this paste-ready script.
- `notes.md`: pointer that Project tasks live in the task list.
- `notes.migrated.md`: pre-move notes pointer.
- `archived.md`: archived Project note.

### Method and model docs

- `docs/model-plan.md`: original season plan for winners, ATS, data sources, and walk-forward testing.
- `docs/cfb-current-overview.md`: Oct. 22 read-only survey of the Windows snapshot. Stale for the live late-season forest.
- `docs/random-forest.md`: early note on the original random forest and ridge cards.
- `docs/forest-vs-ridge.md`: 2022-2025 and 2026 forest-versus-ridge comparison.
- `docs/refit-test.md`: earlier refit-test notes.
- `docs/sayin-fahey.md`: Sayin and Fahey competitive-play EPA and the quarterback-shift formula.
- `docs/iamaleava-dieffenbach.md`: Iamaleava, Dieffenbach, and Madden competitive-play EPA.
- `docs/madden-baseline.md`: Madden baseline note. Standing Madden price remains the −0.287 rule in `preferences.md`.
- `docs/castellanos-hammond.md`: Castellanos and Hammond EPA, the +7.523 shift, and the reinstatement trigger.
- `docs/gameday-graphics.md`: older graphics pipeline notes from the Oct. 21 handover.

### Weekly cards, recaps, and dashboards

- `docs/week8-card.md`, `docs/week8-recap.md`, `docs/week8-dashboard.html`: Week 8 card, recap, and dashboard.
- `docs/week9-recap.md`, `docs/week9-rankings.csv`, `docs/week9-rankings.html`, `docs/week9-rankings-top25.csv`: Week 9 recap and rankings.
- `docs/week10-matchups.md`, `docs/week10-recap.md`, `docs/week10-dashboard.html`: Week 10 matchups, recap, and dashboard.
- `docs/week11-recap.md`, `docs/week11-dashboard.html`, `docs/week11-rankings.csv`, `docs/week11-rankings.html`, `docs/week11-rankings-top25.csv`: Week 11 recap, dashboard, and rankings. POTW line is stale.
- `docs/week12-recap.md`, `docs/week12-dashboard.html`: Week 12 recap and dashboard. POTW line is stale.
- `docs/week13-dashboard.html`: Week 13 dashboard.
- `docs/week14-card.md`: Week 14 championship card.
- `docs/week14-team-blurbs.md`: Week 14 team previews and the voice sample for Miami and Georgia.
- `docs/week14-recap.md`: Week 14 grades. POTW 10-3 is stale next to the 11-4 audit.

### SuperDog

- `docs/superdog-weeks-11-12.md`: Weeks 11 and 12 SuperDog notes.
- `docs/superdog-through-week-12.md`: SuperDog standings through Week 12.
- `docs/superdog-final-standings.md`: final 2026 SuperDog standings through Week 13.

### CFP and bowls

- `docs/cfp-first-round-summaries.md`: current published first-round game summaries and Dec. 17 DraftKings lines.
- `docs/cfp-first-round-card.md`: Dec. 15 first-round card. Stale Castellanos-out world.
- `docs/cfp-bracket-simulation.md`: Dec. 15 bracket simulation. Stale Castellanos-out world.
- `docs/cfp-title-odds-ev.md`: Dec. 7 title-odds versus model note.
- `docs/bowl-games-card.md`: Dec. 16 non-CFP bowl card, Dec. 15 retrospective, and live caveats.

### Internal working files

- `internal/potw-audit-weeks-0-14.md`: current POTW audit, 11-4.
- `internal/cfp-r1-readiness.md`: Dec. 6 CFP readiness check and official seeds.
- `internal/cfp-bracket-sim-data.json`: machine-readable Dec. 15 bracket simulation.
- `internal/cfp-title-odds-ev.json`: machine-readable Dec. 7 title-odds note.
- `internal/bowl-games-card.json`: machine-readable bowl card.
- `internal/bowl-optouts-dec15-22.md` and `internal/bowl-optouts-dec15-22.json`: Dec. 15 bowl opt-out EPA audit.

### Current graphics

- `media/model-record-through-bowls.png`: current article record through Week 14 plus the first 3 bowls, Dec. 17.
- `media/cfp-r1-indiana-byu.png`: published Indiana at BYU matchup card.
- `media/cfp-r1-iowa-tennessee.png`: published Iowa at Tennessee matchup card.
- `media/cfp-r1-boise-state-texas.png`: published Boise State at Texas matchup card.
- `media/cfp-r1-texas-tech-miami.png`: published Texas Tech at Miami matchup card, Castellanos cleared.
- `media/cfp-bracket-simulation.png`: published model CFP bracket, unadjusted Castellanos-cleared baseline.
- `media/nolans-cfp-bracket.png`: Nolan's personal CFP bracket.
- `media/pick-of-the-week-week-14.png`: Week 14 Pick of the Week graphic, Georgia Southern −2.5.
- `media/game-of-the-week-week-14.png`: Week 14 Game of the Week graphic, Georgia −9.5.
- `media/model-record-through-week-12.png`: earlier white-background record card used as a style reference.
- `media/superdog-standings-final.png`: final SuperDog standings graphic.

Older weekly graphics also sit in `media/`, including Week 9, Week 10, and Week 13 pick boards and SuperDog cards. Use them as style history. The current record and CFP graphics are the Dec. 17 set listed above.

## Open work to ask Nolan about before starting

Ask Nolan before you start any of this. Do not start it from this handover alone.

1. Grade the CFP first round and the bowls played since Dec. 17. Refresh results and the frozen issue-time lines first. Nothing after Dec. 17 is graded in this store.
2. Refresh the stale first-round card and bracket docs so they match the published Castellanos-cleared baseline, if he wants those files updated.
3. Ask whether he wants a new weekly card, bowl recap, or CFP follow-up, and whether he now has the Windows PC, R, the saved bundles, and a CFBD key.

Until he answers, keep the published Dec. 17 state as the last verified record.

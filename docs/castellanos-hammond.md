---
cursor:
  subagentId: "bc-39e52f87-b8e4-519e-9f97-bca08948007a"
---

# Thomas Castellanos and Will Hammond, 2026 CFP First Round

> **Correction, Dec. 22, 2026:** the win probabilities below are too high. They use a
> cross-validation error (σ ≈ 7) that was computed with copies of the same game in both
> training and test folds. A comparable forest misses by about 16.8 points on unseen
> seasons, which makes a 5-point favorite about 62%, not 76%. Projected margins, lines and
> graded results are unaffected. See `recalibrate_margin_sigma()` in `cfb_model_rebuild.R`.

Official `cfbfastR` EPA from `sportsdataverse/sportsdataverse-data` (`cfbfastR_cfb_pbp` release): `play_by_play_2026.parquet` (updated Monday, Dec. 14, 2026, 7:19:43 PM PT / `2026-12-15T03:19:43Z`) and `play_by_play_2025.parquet` (updated `2026-07-01T08:50:37Z`). All 13 Texas Tech 2026 games through the Week 14 Big 12 Championship vs. Utah are present (12 FBS-versus-FBS games plus Week 1 vs. FCS Abilene Christian).

The play definition matches `docs/sayin-fahey.md` and `docs/iamaleava-dieffenbach.md` exactly: FBS-versus-FBS competitive pass plays, sacks, and quarterback rushes (`pass == 1 | rush == 1 | sack == 1`), with penalty no-plays (`penalty_no_play == 1` or `NO PLAY` / `nullified`), clock kills (`kneel|spike|clock stop|end of game|end of half`), garbage time (`Q2 > 38`, `Q3 > 28`, `Q4+ > 22`), and non-finite EPA rows removed. Calibrating the exact same query on 2026 Weeks 1–12 reproduces every integer play count from the earlier quarterback notes: Julian Sayin `227` (`190/14/23`), Luke Fahey `156` (`134/7/15`), Nico Iamaleava `147` (`112/7/28`), Ty Dieffenbach `201` (`160/8/33`), and Madden Iamaleava `9` (`8/1/0`). No CFBD PPA was used or substituted for EPA. Neither `docs/cfp-first-round-card.md` nor the git repository was modified.

## Summary & Rule Check

- **Nolan's QB pricing rule applies (NOT a handful of snaps):** Will Hammond started the first half of Texas Tech's 2026 season and owns **209 competitive FBS plays across 6 full FBS games** in 2026 — larger than Ty Dieffenbach's 201-play sample and larger than Luke Fahey's 156-play sample — plus **118 competitive FBS plays across 5 FBS games** in 2025 (**327 combined**).
- **Exact Sayin/Fahey point shift (primary 6-start starter window, Weeks 9–14):**
  - Thomas Castellanos: **236 plays / 6 games = 39.333 plays/game**, **+0.2671 EPA/play** (`+0.267`).
  - Will Hammond (2026): **209 plays across 6 FBS games**, **+0.0758 EPA/play** (`+0.076`).
  - EPA gap: `+0.2671 − (+0.0758) = +0.1913 EPA/play`.
  - Uncapped signed shift: `39.3333 × 0.191262` = **+7.523 points toward Miami** (**7.5 points against Texas Tech**).
- **Live DraftKings line (Tuesday, Dec. 15, 2026, 12:26:03 PM PT; re-verified 12:33:37 PM PT):** **Miami −9.5 (−110)** / Texas Tech +9.5 (−110), O/U **61.5** (Over −105 / Under −115), Moneyline **Miami −375 / Texas Tech +295**. DraftKings moved **+2.5 points** toward Miami from Tuesday morning's **−7** (**+3.0 points** from the Dec. 6 open of **−6.5**, O/U **63.5**).
- **Updated CFP First Round margins for (10) Texas Tech at (7) Miami (Sat, Dec. 19, 2026, 4:30 PM PT):**
  - **Weekly-refit (primary):** `6.735 + 7.523` = **Miami by 14.258** → **4.758 gap** on **Miami −9.5** (was 0.235 pass at −6.5).
  - **Season-ahead (benchmark):** `6.683 + 7.523` = **Miami by 14.206** → **4.706 gap** on **Miami −9.5** (was 0.183 pass at −6.5).
  - Under every denominator and 2025/2026 sample sensitivity (`+4.45` to `+8.87` pts), both forests clear **Miami −9.5** and point to **Miami −9.5**.
- **Critical live caveat (legal uncertainty):** Castellanos is currently ineligible, not injured. Texas Tech and Castellanos's legal team are actively filing a new suit / emergency TRO to restore his eligibility before Saturday. If he is reinstated before kickoff, the forecast reverts to **Miami by 6.735**, which would make **Texas Tech +9.5** a **2.765-point** value play against the inflated number.

---

## 1. Breaking News & Depth Chart Verification (Dec. 15, 2026)

- **Ineligibility ruling:** On Tuesday, Dec. 15, 2026, the Kentucky Court of Appeals granted the NCAA's appeal and dissolved the Oct. 16 Jefferson Circuit Court temporary injunction that had kept **Thomas Castellanos** (5th-year senior; formerly called "Tommy," formally listed as Thomas Castellanos on Texas Tech's CFP game notes) and more than a dozen other Class of 2022 athletes eligible. Sources: [ESPN](https://www.espn.com/college-football/story/_/id/50791213/court-ruling-puts-status-texas-tech-qb-castellanos-question), [CBS Sports](https://www.cbssports.com/college-football/news/texas-tech-qb-thomas-castellanos-ineligible-cfp-miami/), [On3](https://www.on3.com/news/thomas-castellanos-seth-trimble-among-athletes-no-longer-eligible-ncaa-wins-appeal-in-lawsuit/).
- **Reinstatement effort:** Attorney Ryan Downton told ESPN, *"We are working on a plan to immediately restore their eligibility,"* and Texas Tech AD Kirby Hocutt stated the university is exploring *"any and every method to get him eligible before the trip to Miami."* On3 reported Castellanos is expected to file a new lawsuit in Texas ahead of Saturday's game.
- **Starter if Castellanos stays out — Will Hammond:** Redshirt sophomore / 3rd-year junior **Will Hammond** (`#15`, 6-2, 210) is the listed QB2 and expected starter. Hammond tore his ACL in Q2 against Oklahoma State on Oct. 25, 2025, was cleared right before 2026 fall camp, opened 2026 as Texas Tech's primary quarterback through Week 8 at Cincinnati (leading passing in all 7 games including Houston, where Castellanos drew the official start on an opening package), and was replaced full-time by Castellanos starting Week 9 vs. Arizona (Oct. 31). On Monday, Dec. 14, Hammond's agent told [ESPN](https://www.espn.com/college-football/story/_/id/50783138/texas-tech-qb-hammond-enter-transfer-portal-agent-says) he plans to enter the transfer portal, **but he remains with Texas Tech through the CFP**.
- **Texas Tech QB depth chart** (per official [Dec. 14 Texas Tech CFP Game Notes](https://texastech.com/documents/download/2026/12/14/2026_Texas_Tech_Game_Notes_-_GM14_-_Miami.pdf)):
  1. `#4` **Thomas Castellanos** (5-Sr.) — currently ineligible pending legal challenge
  2. `#15` **Will Hammond** (3-Jr.) — expected starter if Castellanos remains ineligible
  3. `#18` **Kirk Francis** (4-Sr.) — QB3 (1 pass attempt in 2026 PBP)
  4. `#10` **Lloyd Jones III** (2-So.) — QB4
- **Miami & other injury news check (Dec. 15, 2026):** No new major injury news broke today for either team. Miami QB1 **Darian Mensah** (Heisman finalist) is healthy and starting (`#5` Luke Nickel is QB2). Miami depth/practice notes from earlier in bowl prep list LT Jackson Cantwell (out in ACC championship), CB Romanas Frederique Jr. (doubtful/undecided), WR Joshua Moore (practicing/undecided), and TE Luka Gilbert (expected to play).

---

## 2. Official `cfbfastR` Competitive-Play EPA

### 2026 & 2025 Sample Summary

| Quarterback & Sample | Plays | Pass / Sack / Rush | FBS Games | Plays / Game | Total EPA | EPA / Play | Gap vs. Castellanos (6 Starts) |
|---|---:|---|---:|---:|---:|---:|---:|
| **Thomas Castellanos — 2026 full-time starts (Wks 9–14)** | **236** | **145 / 11 / 80** | **6** | **39.33** | **+63.024** | **+0.2671** | **—** |
| Thomas Castellanos — 2026 early cameos (Wks 2–4) | 9 | 2 / 0 / 7 | 3 | 3.00 | +0.039 | +0.0043 | — |
| **Thomas Castellanos — 2026 all competitive plays** | **245** | **147 / 11 / 87** | **9** | **27.22** | **+63.063** | **+0.2574** | — |
| **Will Hammond — 2026 all competitive plays (Wks 2–8)** | **209** | **172 / 12 / 25** | **6** | **34.83** | **+15.840** | **+0.0758** | **+0.1913** |
| Will Hammond — 2025 competitive plays (Wks 4–9) | 118 | 83 / 3 / 32 | 5 | 23.60 | −2.284 | −0.0194 | +0.2864 |
| **Will Hammond — 2025–2026 combined** | **327** | **255 / 15 / 57** | **11** | **29.73** | **+13.556** | **+0.0415** | **+0.2256** |

*Reference only (not used in formula):* Castellanos's 2025 competitive FBS sample at Florida State was 406 plays (`282/18/106`, 11 FBS games) at **+0.1560 EPA/play**.

### 2026 Game-by-Game Competitive Breakdown (Texas Tech)

Week 1 vs. Abilene Christian (W 33–10) is an FCS opponent and excluded by the FBS-versus-FBS definition (Hammond went 26-of-33 for 298 yds, 1 TD, 1 INT, 2 rushes). Week 6 was a bye. No Texas Tech 2026 game went to overtime, and 0 plays were dropped for missing EPA.

| Week | Opponent (Result) | Quarterback | Role | Plays | Pass / Sack / Rush | Total EPA | EPA / Play | Box Score (Pass / Rush) |
|---:|---|---|---|---:|---|---:|---:|---|
| 2 | at Oregon State (W 35–24) | Will Hammond | Starter | 34 | 27 / 5 / 2 | +0.961 | +0.028 | 20-27, 189 yds, 1 TD, 0 INT / 6-(-22) |
| 2 | at Oregon State (W 35–24) | Thomas Castellanos | Cameo | 6 | 1 / 0 / 5 | +4.304 | +0.717 | 1-1, 8 yds, 1 TD / 5-15, 1 TD |
| 3 | Houston (W 38–17) | Will Hammond | Primary QB | 32 | 27 / 1 / 4 | +12.048 | +0.376 | 17-27, 257 yds, 1 TD, 1 INT / 5-30 |
| 3 | Houston (W 38–17) | Thomas Castellanos | Opening pkg* | 2 | 1 / 0 / 1 | −2.132 | −1.066 | 0-1, 0 yds, 1 INT / 1-3, 1 TD |
| 4 | Sam Houston (W 49–14) | Will Hammond | Starter | 30 | 29 / 0 / 1 | −5.622 | −0.187 | 17-29, 224 yds, 1 TD, 3 INT / 2-36, 1 TD |
| 4 | Sam Houston (W 49–14) | Thomas Castellanos | Cameo | 1 | 0 / 0 / 1 | −2.133 | −2.133 | 1-2, 27 yds, 1 TD / 4-26 (5 snaps in Q4 garbage time) |
| 5 | at Colorado (W 20–10) | Will Hammond | Starter | 31 | 26 / 2 / 3 | −3.851 | −0.124 | 17-26, 134 yds, 1 TD, 0 INT / 5-7 |
| 7 | Arizona State (W 53–25) | Will Hammond | Starter | 32 | 26 / 0 / 6 | +13.138 | +0.411 | 18-26, 232 yds, 1 TD, 0 INT / 6-25, 1 TD |
| 7 | Arizona State (W 53–25) | Thomas Castellanos | Garbage time | 0 | 0 / 0 / 0 | — | — | 1-1, 10 yds / 5-21 (all Q4, up 53–25) |
| 8 | at Cincinnati (L 24–37) | Will Hammond | Starter | 50 | 37 / 4 / 9 | −0.833 | −0.017 | 24-37, 227 yds, 0 TD, 1 INT / 14-23 |
| 9 | Arizona (W 38–28) | Thomas Castellanos | **Starter** | 43 | 24 / 1 / 18 | +12.302 | +0.286 | 11-24, 144 yds, 2 TD, 0 INT / 19-117, 1 TD |
| 10 | West Virginia (W 55–41) | Thomas Castellanos | **Starter** | 49 | 27 / 3 / 19 | +23.379 | +0.477 | 18-27, 362 yds, 5 TD, 0 INT / 23-102 |
| 11 | at Oklahoma State (W 48–27) | Thomas Castellanos | **Starter** | 33 | 23 / 2 / 8 | +8.327 | +0.252 | 12-23, 263 yds, 4 TD, 0 INT / 11-38 |
| 12 | at Baylor (W 27–24) | Thomas Castellanos | **Starter** | 34 | 16 / 2 / 16 | −4.173 | −0.123 | 10-16, 171 yds, 1 TD, 2 INT / 18-92 |
| 13 | TCU (W 48–13) | Thomas Castellanos | **Starter** | 27 | 22 / 0 / 5 | +19.222 | +0.712 | 20-25, 374 yds, 3 TD, 0 INT / 7-9 |
| 14 | vs. Utah (Big 12 CG, L 33–34) | Thomas Castellanos | **Starter** | 50 | 33 / 3 / 14 | +3.967 | +0.079 | 17-33, 206 yds, 3 TD, 0 INT / 17-77 |

*\*Castellanos was credited with an official start vs. Houston on an opening package (2 plays), while Hammond took the remaining 32 competitive plays (17-of-27, 257 yds). Hammond also had 2 garbage-time passes in Weeks 11 and 13 (1-of-1 for 5 yds at Oklahoma State; 1-of-1 for 4 yds vs. TCU), neither in the competitive sample.*

### 2025 Game-by-Game Competitive Breakdown (Will Hammond)

In 2025, Hammond appeared in 8 games (2 starts: Week 8 at Arizona State and Week 9 vs. Oklahoma State, before tearing his ACL in Q2 vs. Oklahoma State). Three appearances had zero competitive FBS snaps: Week 1 vs. Arkansas-Pine Bluff (FCS: 9 passes, 1 rush) and garbage-time relief in Week 2 vs. Kent State (10 passes, 3 rushes) and Week 3 vs. Oregon State (5 passes, 3 rushes).

*Parser audit note:* In 2025 Week 9 vs. Oklahoma State, `cfbfastR`'s raw `passer_player_name` column contains malformed strings (`'o Huddle-Shotgun #15 W.Hammond'`, `'No Huddle-Shotgun #15 W.Hammond'`, `'W. Hammond'`) on 15 plays, and on two 2025 `Passing Touchdown` rows `completion_player` holds the receiver while `passer_player_name` holds `'Will Hammond'`. Matching across all structured QB columns plus `play_text` recovers all 118 competitive plays cleanly.

| Week | Opponent | Plays | Pass / Sack / Rush | Total EPA | EPA / Play |
|---:|---|---:|---|---:|---:|
| 4 | at Utah | 23 | 15 / 0 / 8 | +8.310 | +0.361 |
| 6 | at Houston | 1 | 0 / 0 / 1 | −0.756 | −0.756 |
| 7 | Kansas | 23 | 16 / 0 / 7 | −0.253 | −0.011 |
| 8 | at Arizona State (Start) | 52 | 37 / 2 / 13 | −5.488 | −0.106 |
| 9 | Oklahoma State (Start, ACL in Q2) | 19 | 15 / 1 / 3 | −4.097 | −0.216 |
| **Total** | **5 FBS games (2025)** | **118** | **83 / 3 / 32** | **−2.284** | **−0.0194** |

### Box-Score Reconciliation

- **Thomas Castellanos (2026 official Texas Tech game notes: 91-of-153 passing, 1,565 yds, 20 TD, 3 INT; 14 sacks; 110 rushes for 500 yds, 3 TD [= 96 non-sack rushes + 14 sacks]):**
  - **Passes:** `147` competitive + `6` garbage time (2 vs. Sam Houston Q4, 1 vs. Arizona State Q4, 3 vs. TCU Q4) = **153** — exact match to official box attempts. (2 end-of-half spikes — Wk 10 WVU Q2 00:02 and Wk 13 TCU Q2 00:03 — are also in PBP and removed by the clock-kill filter; NCAA credits spikes to team.)
  - **Sacks:** `11` competitive + `3` garbage time (1 vs. Arizona State Q4, 2 vs. TCU Q4) = **14** — exact match.
  - **Non-sack rushes:** `87` competitive + `6` garbage time + `3` clock kills (kneels vs. Arizona and Baylor) = **96** — exact match (`96 + 14 sacks = 110`).
  - *Note:* 2 `Fumble Recovery` rows with `rush = 0, pass = 0, sack = 0` (Wk 7 ASU own recovery in Q4 garbage time; Wk 11 Okla St lost rush fumble) stay outside the `pass|rush|sack == 1` gate, identical to how Nico Iamaleava's 3 `Fumble Recovery` rows are treated in `docs/iamaleava-dieffenbach.md`.
- **Will Hammond (2026 official Texas Tech game notes: 141-of-207 passing, 1,570 yds, 6 TD, 6 INT; 11 sacks; 40 rushes for 110 yds, 2 TD [= 29 non-sack rushes + 11 sacks]):**
  - **Passes:** `172` competitive + `33` FCS (Abilene Christian) + `2` garbage time (Wk 11 Okla St, Wk 13 TCU) = **207** — exact match.
  - **Non-sack rushes:** `25` competitive + `2` FCS (Abilene Christian) + `1` clock kill (Wk 3 Houston kneel) + `1` garbage time = **29** — exact match (`29 + 11 sacks = 40`).
  - **Sacks (`12` PBP vs. `11` box):** In Week 2 at Oregon State (Q3, 00:26), an original `−3` yd pass completion (`game_play_number = 143`, EPA `−1.281`) was overturned on replay to a strip-sack fumble recovered by Oregon State (`game_play_number = 123`, EPA `−4.676`), and ESPN's raw feed also retained a phantom `00:01` sack (`game_play_number = 122`, EPA `−1.024`). Keeping the unmodified official `cfbfastR` filter yields 209 plays (`+0.0758` EPA/play); removing those two ESPN replay-log duplicates would nudge Hammond to 207 plays (`+0.0877` EPA/play, changing the primary point shift by `−0.47` pts to `+7.05` pts).
- **Will Hammond (2025 official stats: 69-of-109 passing, 680 yds, 7 TD, 3 INT; 3 sacks; 43 rushes for 299 yds, 5 TD [= 40 non-sack rushes + 3 sacks]):**
  - **Passes:** `83` competitive + `9` FCS (UAPB) + `16` garbage time = **108** of 109 box attempts (1 non-competitive play outside standard flags).
  - **Sacks:** `3` competitive = **3** — exact match.
  - **Non-sack rushes:** `32` competitive + `1` FCS (UAPB) + `7` garbage time = **40** — exact match (`40 + 3 sacks = 43`).

---

## 3. Applying Nolan's QB Pricing Formula

Nolan's rule (`preferences.md`):

> *"(starter competitive plays / team FBS games played by starter) × (starter EPA/play − replacement EPA/play)"* — signed, uncapped, not shrunk. Apply when the replacement has a real competitive-play sample; do not price a handful of snaps.

Because Castellanos played **3 cameo games** (1 to 6 competitive plays each in Weeks 2–4) and **1 garbage-time-only appearance** (Week 7 vs. Arizona State) before taking over as Texas Tech's full-time starter in Weeks 9–14 (**6 consecutive full FBS starts**), the choice of denominator matters and is reported transparently below:

- **Primary specification (6 full-time starts, Weeks 9–14):** This is the exact structural analog to Julian Sayin (`227 / 7 = 32.43 plays/game`) and Ty Dieffenbach (`201 / 7 = 28.71 plays/game`), measuring the starter's actual starting-QB workload (`236 / 6 = 39.333 plays/game`) and starter EPA (`+0.2671`) against Hammond's 2026 competitive sample (`+0.0758` on 209 plays).
  - **Shift:** `(236 / 6) × (+0.267051 − +0.075789) = 39.3333 × 0.191262` = **+7.523 points toward Miami** (**7.5 points against Texas Tech**).

### Sensitivity Across Denominators & Hammond Samples

| Specification | Plays / Game | Starter EPA | Replacement EPA | EPA Gap | Point Shift (toward Miami) | Adj. Weekly-Refit Margin | Gap vs. DK −9.5 (Side) | Adj. Season-Ahead Margin | Gap vs. DK −9.5 (Side) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **Primary: 6 starts (`236/6`) vs. Hammond 2026 (`209`)** | **39.33** | **+0.2671** | **+0.0758** | **+0.1913** | **+7.523** | **Miami by 14.258** | **4.758 (Miami −9.5)** | **Miami by 14.206** | **4.706 (Miami −9.5)** |
| Full-season Castellanos EPA (`245`) × 6-start load (`236/6`) | 39.33 | +0.2574 | +0.0758 | +0.1816 | +7.143 | Miami by 13.878 | 4.378 (Miami −9.5) | Miami by 13.826 | 4.326 (Miami −9.5) |
| All 9 FBS games w/ comp snaps (`245/9`) vs. Hammond 2026 | 27.22 | +0.2574 | +0.0758 | +0.1816 | +4.944 | Miami by 11.679 | 2.179 (Miami −9.5) | Miami by 11.627 | 2.127 (Miami −9.5) |
| All 10 FBS games appeared in (`245/10`) vs. Hammond 2026 | 24.50 | +0.2574 | +0.0758 | +0.1816 | +4.449 | Miami by 11.184 | 1.684 (Miami −9.5) | Miami by 11.132 | 1.632 (Miami −9.5) |
| 6 starts (`236/6`) vs. Hammond 2025–26 combined (`327`) | 39.33 | +0.2671 | +0.0415 | +0.2256 | +8.873 | Miami by 15.608 | 6.108 (Miami −9.5) | Miami by 15.556 | 6.056 (Miami −9.5) |
| 9-game denom (`245/9`) vs. Hammond 2025–26 combined (`327`) | 27.22 | +0.2574 | +0.0415 | +0.2159 | +5.879 | Miami by 12.613 | 3.113 (Miami −9.5) | Miami by 12.561 | 3.061 (Miami −9.5) |
| 6 starts (`236/6`) vs. Hammond 2025 only (`118`) | 39.33 | +0.2671 | −0.0194 | +0.2864 | +11.265 | Miami by 17.999 | 8.499 (Miami −9.5) | Miami by 17.948 | 8.448 (Miami −9.5) |

*Feature-overlap note (no haircut applied):* In the post-Week-14 forest (`docs/cfp-first-round-card.md`), Texas Tech's last-6-game features (`off_epa_last6 = +0.1545`) are 100% Castellanos's 6 starts (Weeks 9–14), whereas Texas Tech's full-season averages (`avg_margin`, full-season Elo) already blend 6 Hammond FBS games, 1 Hammond FCS game, and 6 Castellanos FBS games. Per Nolan's rule, no ad-hoc shrinkage is applied to the raw formula; even if one viewed half of the season-long features as already Hammond-weighted, the shift would still sit near `+4` to `+5` pts — right where the 9-game denominator (`+4.94`) lands and still comfortably beyond DraftKings `−9.5`.

---

## 4. Live DraftKings Line & Market Reaction

- **Capture timestamp (America/Los_Angeles PT):** Tuesday, Dec. 15, 2026 at **12:26:03 PM PT** (`2026-12-15T20:26:03Z`), re-verified unchanged at **12:33:37 PM PT**.
- **Primary live feed:** ESPN Scoreboard API (Provider: DraftKings, ESPN Event `401874298`, DraftKings Event `35153369`) — `https://site.api.espn.com/apis/site/v2/sports/football/college-football/scoreboard?dates=20261219`
- **Cross-checks (100% sign-verified: Miami home favorite, Texas Tech away underdog):** [cfblines.com](https://cfblines.com/games/2026/postseason/texas-tech-at-miami), [Cleatz / The Odds API](https://cleatz.com/college-football/lines/), [SI Betting](https://www.si.com/betting/texas-tech-vs-miami-odds-shift-in-major-way-following-latest-tommy-castellanos-ruling), [ClutchPoints](https://clutchpoints.com/betting/cfp-news-miamis-odds-over-texas-tech-skyrocket-after-latest-ncaa-ruling).

| Book / Snapshot | Spread (Home = Miami) | Total (O/U) | Moneyline (TTU / MIA) | Note |
|---|---|---|---|---|
| DraftKings — Dec. 6 card open (`docs/cfp-first-round-card.md`) | **Miami −6.5** (`home -6.5`) | **63.5** | +200 / −245 (+205 / −250 cfblines) | Selection Sunday capture (7:17 PM PT) |
| DraftKings — Dec. 15 pre-ruling (11:15 AM PT / 2:15 PM ET) | **Miami −7** (`-112` / TTU `+7 -108`) | **64.5** | +225 / −278 | Pre-ruling drift (+0.5 pt toward Miami) |
| **DraftKings — Dec. 15 live (12:26 PM PT / 12:33 PM PT)** | **Miami −9.5 (`-110` / TTU `+9.5 -110`)** | **61.5 (`O -105 / U -115`)** | **+295 / −375** | **+2.5 pts post-ruling (+3.0 pts vs. open); total −3.0 from morning** |
| Market cross-check (FanDuel / Caesars / BetMGM, ~12:05–12:26 PM PT) | Miami −9.5 (BetMGM −9) | 61.5 | +275 to +300 / −350 to −390 | Game remained on board across major US books |

**Why DraftKings only moved 2.5–3.0 points:** The market is pricing a **blended probability** — a large downgrade if Hammond starts *discounted by* the meaningful chance that Castellanos obtains an emergency TRO / reinstatement before Saturday's 4:30 PM PT kickoff. If Castellanos is definitively ruled out by kickoff, the market could push higher toward Miami −10.5 to −12; if he is reinstated, the line should snap back toward Miami −6.5 / −7.

---

## 5. Updated CFP First Round & Bracket Simulation Impact

### First Round Card Impact — (10) Texas Tech at (7) Miami

| Model | Unadjusted Margin (`cfp-first-round-card.md`) | Unadjusted Gap vs. Open (−6.5) | QB Shift (Primary 6-Start) | Adjusted Margin (Hammond Starts) | Adjusted Gap vs. Live DK (−9.5) | ATS Side |
|---|---:|---:|---:|---:|---:|---|
| **Weekly-Refit (Primary)** | Miami by **6.735** | 0.235 (Miami −6.5, pass) | **+7.523** | **Miami by 14.258** | **4.758** | **Miami −9.5** |
| **Season-Ahead (Benchmark)** | Miami by **6.683** | 0.183 (Miami −6.5, pass) | **+7.523** | **Miami by 14.206** | **4.706** | **Miami −9.5** |

If applied (and assuming Castellanos remains ineligible), **Miami −9.5** jumps from the #4 pass on the CFP First Round card (0.235 gap) to a **4.758-point gap** — virtually tied with **Iowa +4** at Tennessee (4.712 gap) for the #3 edge behind **Boise State +20.5** (12.126) and **Indiana −1.5** (6.091).

### CFP 12-Team Bracket Simulation Impact (`docs/cfp-bracket-simulation.md`)

Re-running the exact analytical bracket math from `internal/cfp-bracket-sim-data.json` (`pnorm(margin / sigma)` with `sigma = 7.024651` weekly-refit and `6.666397` season-ahead, shifting Texas Tech's margin by `−7.523` pts in R1-C and all potential Texas Tech neutral-site games):

- **Deterministic bracket:** **Zero changes** (11 of 11 winners identical; Georgia still defeats Notre Dame for the national title in both models).
- **Primary weekly-refit advancement shifts (`+7.523` pt shift):**

| Team | Make QF (Base → Adj) | Make SF (Base → Adj) | Make Final (Base → Adj) | Win Title (Base → Adj) |
|---|---|---|---|---|
| **(7) Miami** | 83.1% → **97.9%** (+14.8 pp) | 54.8% → **64.6%** (+9.7 pp) | 16.6% → **19.5%** (+2.9 pp) | 1.74% → **2.05%** (+0.31 pp) |
| **(10) Texas Tech** | 16.9% → **2.1%** (−14.8 pp) | 6.1% → **0.2%** (−5.9 pp) | 1.3% → **0.0%** (−1.3 pp) | 0.07% → **0.00%** (−0.07 pp) |
| **(2) Utah** | 100.0% → 100.0% | 39.1% → **35.3%** (−3.8 pp) | 13.0% → **11.7%** (−1.3 pp) | 1.28% → **1.16%** (−0.13 pp) |
| **(1) Georgia** | 100.0% → 100.0% | 96.0% → 96.0% | 84.1% → 84.1% | 69.26% → **69.22%** (−0.04 pp) |
| **(3) Notre Dame** | 100.0% → 100.0% | 83.8% → 83.8% | 61.8% → **61.5%** (−0.3 pp) | 17.59% → **17.52%** (−0.08 pp) |
| **(4) Wake Forest** | 100.0% → 100.0% | 86.3% → 86.3% | 13.9% → 13.9% | 8.73% → **8.75%** (+0.02 pp) |

*Season-ahead benchmark moves in the exact same direction:* Miami Make QF `84.2% → 98.3%` (+14.2 pp), Make SF `46.7% → 54.5%` (+7.8 pp), Title `1.37% → 1.60%` (+0.23 pp); Texas Tech Make QF `15.8% → 1.7%`, Title `0.04% → 0.00%`; Utah Make SF `48.3% → 45.4%` (−3.0 pp); Georgia Title `76.72% → 76.81%`. (Under the smaller `+4.944` pt 9-game denominator shift, weekly-refit Miami Make QF moves `83.1% → 95.2%`, Make SF `54.8% → 62.8%`, Title `1.74% → 2.00%`.)

Bottom line for the bracket: Texas Tech's title equity drops from 0.1% to 0.0%, Miami becomes an overwhelming R1 favorite (97.9%) and gains nearly 10 percentage points of Fiesta Bowl semifinal equity (54.8% → 64.6%) at Utah's expense (39.1% → 35.3%), while top-of-bracket championship odds (Georgia, Notre Dame, Wake Forest) move by less than 0.1 pp.

---
cursor:
  subagentId: "bc-1d0dad87-1b1b-50f0-a4bc-27b852bbcc96"
---

# Non-CFP FBS Bowl Games Card (Dec. 16–23, 2026)

> **Correction, Dec. 22, 2026:** the win probabilities below are too high. They use a
> cross-validation error (σ ≈ 7) that was computed with copies of the same game in both
> training and test folds. A comparable forest misses by about 16.8 points on unseen
> seasons, which makes a 5-point favorite about 62%, not 76%. Projected margins, lines and
> graded results are unaffected. See `recalibrate_margin_sigma()` in `cfb_model_rebuild.R`.

*Scored Wednesday, Dec. 16, 2026 using Nolan's two already-fitted random forests (no retraining) merged with official `cfbfastR` competitive-play EPA opt-out audits and live DraftKings spreads captured at **8:29:39 AM PT** (`2026-12-16T16:29:39Z`). Covers the full 7-day upcoming non-CFP FBS slate (**12 games, Dec. 16–23, 2026**), followed by a retrospective check of Tuesday, Dec. 15's two completed bowls at the bottom. The 4 CFP First Round games (Dec. 18–19) are tracked separately on `docs/cfp-first-round-card.md`.*

## Run Metadata & Dec. 16 Breaking Updates

- **Primary model (weekly-refit forest, Week 10+ rule):** `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\forest_bundle_cfp_r1.rds` (`mtry = 8`, `ntree = 500`, CV RMSE $\sigma = 7.0247$; not retrained).
- **Benchmark model (season-ahead forest):** `C:\Users\nolan\Coding_Projects\cfb-week13-run\forest\forest_bundle_pre2026.rds` (`mtry = 8`, `ntree = 500`, CV RMSE $\sigma = 6.6664$; not retrained).
- **Snapshots & integrity:** `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\model_table_cfp_r1.rds` scored at `week = 16`, `game_phase = "in_season"`. All **28/28** bowl teams matched exactly (including `App State`, `Miami (OH)`, `Kennesaw State`, `Middle Tennessee`, `Florida Atlantic`, `UConn`, `Delaware`, `Jacksonville State`) with **0 NA features** and **0 duplicate game/snapshot joins**.
- **Neutral-site symmetry & true home site:** All 13 neutral-site bowls (`neutral_site = TRUE`) were scored in both `(home = A, away = B)` and `(home = B, away = A)` orientations to compute the strictly symmetrized home margin `(pred_AB − pred_BA) / 2` (eliminating `+1.5` to `+6.4` pts of residual home-slot bias). The **Boca Raton Bowl (UConn at Florida Atlantic)** is a true home game (`neutral_site = FALSE`, FAU home). All four Dec. 23 bowls are neutral sites (`neutral_site = TRUE`).
- **Opt-out EPA convention:** Official `cfbfastR` `play_by_play_2026` / `play_by_play_2025` competitive FBS-vs-FBS plays only (**zero CFBD PPA used**). Home Margin Shift = shift to `(home_score − away_score)` (negative hurts home / favors away; positive helps home / hurts away). Confirmed NEW NFL/portal opt-outs use downside-capped skill shifts (`≤ 0`) as primary alongside raw signed shifts. Per Nolan's rule (**do not price a handful of snaps**), backup QBs with tiny/zero competitive FBS samples stay explicitly **`UNPRICED QB` (`null`)**.
- **Breaking Dec. 16 updates:**
  1. **Toledo QB1 John Alan Richter (Cure Bowl, Dec. 22) entered the transfer portal at 8:00 AM PT today and opted out:** First-Team All-MAC starter (`402` comp plays, `50.6%` usage, `+0.153` EPA/play; 3,153 pass yds, 22 TD / 4 INT). Expected starter **Khamoni Robinson** has **0 competitive FBS plays** (`6` mop-up plays total, 2-of-6, 1 INT; 0 in 2025) $\rightarrow$ **UNPRICED BACKUP QB FLAG**. DraftKings immediately moved Georgia Southern 2.0 pts (`−7.5` $\rightarrow$ **`−9.5`**).
  2. **San Juan Bowl (tonight, Dec. 16):** DraftKings ticked 0.5 pt toward South Alabama (`FRES −4` $\rightarrow$ **`FRES −3.5`**, O/U `55.5` $\rightarrow$ `54.5`).
  3. **Full Wed., Dec. 23 slate added (4 bowls):** New Orleans Bowl (JSU QB1 **Caden Creel**, `71.4%` offensive usage, confirmed OUT Dec. 15 $\rightarrow$ backup **Jack Moran** has **0 comp FBS plays** $\rightarrow$ **UNPRICED BACKUP QB FLAG**; Louisiana loses RB JJ Garner `−1.46` & TE Caden Jensen `−0.19`), Armed Forces Bowl (UTSA at Air Force), Poinsettia Bowl (Stanford at Oregon State — both OSU QBs confirmed playing, 0 opt-outs), and Frisco Bowl (Liberty at New Mexico — 3 UNM coaches departed).

---

## 1. Upcoming Non-CFP FBS Bowls Card (Dec. 16–23, 2026 — 12 Games)

All margins are **Home Margin** (`home − away`; positive favors listed home team, negative favors away team). Live DraftKings lines captured **Wed., Dec. 16, 2026, 8:29:39 AM PT**. ATS Gap = `|margin + dk_home_spread|`.

| # | Kickoff (PT) | Bowl | Matchup (Away at Home) | Site | Baseline Margin (WK Primary / PRE) | Opt-Out Shift (Down / Raw) | Adjusted Margin (WK / PRE) | Live DK Spread (Open / Move) | O/U | ATS Gap & Lean (WK Primary / PRE) | Model Agree | Key Flags & Watch Items |
|---:|---|---|---|---|---:|---:|---:|---|---:|---|---|---|
| 1 | Wed Dec 16, 4:30 PM | San Juan Bowl | South Alabama at **Fresno State** | Neutral | `+5.30` / `+3.52` | `+0.00` (`+0.11`) | `+5.30` / `+3.52` | **FRES −3.5** (open `−6`, `+2.5` USA) | 54.5 | **1.80** FRES −3.5 / **0.02** FRES −3.5 | Agree (FRES) | Both Def/OL **HIGH** (Fresno OC fired + 3 DTs; USA RT+LG); watch WR J. Freeman |
| 2 | Fri Dec 18, 8:00 AM | Boca Raton Bowl | UConn at **Florida Atlantic** | **FAU Home** | `−1.59` / `+0.07` | `+0.00` (`+0.00`) | `−1.59` / `+0.07` | **CONN −2.5** (home `+2.5`, open `+3`, `−0.5` FAU) | 67.5 | **0.92** FAU +2.5 / **2.57** FAU +2.5 | Agree (FAU) | FAU Def/OL/HC **HIGH** (Kittley gone); UConn OC gone; Veltkamp & Messer playing (watch Messer `−2.09`) |
| 3 | Fri Dec 18, 11:30 AM | Gasparilla Bowl | Cincinnati at **Alabama** | Neutral | `+16.23` / `+19.30` | `−0.02` (`−0.02`) | `+16.21` / `+19.28` | **ALA −14** (open `−11.5`, `−2.5` ALA) | 54.5 | **2.21** ALA −14 / **5.28** ALA −14 | Agree (ALA) | Bama OC fired + CB Z. Brown out; Cincy HC fired (QB/RB/OL playing); watch EDGE Pierre/Thompkins |
| 4 | Mon Dec 21, 8:00 AM | Myrtle Beach Bowl | App State at **Middle Tennessee** | Neutral | `−2.90` / `−2.04` | **UNPRICED QB** *(non-QB `+1.34`)* | *Ref: `−1.56` / `−0.70`* *(QB unpriced)* | **APP −6** (home `+6`, open `+4`, `+2.0` APP) | 52.5 | *Ref: 4.44 / 5.30 MTSU +6* **(DO NOT BET BLIND)** | Agree *(unpriced QB)* | **UNPRICED QB (MTSU):** R. Gagliano (62.1% usg) OUT $\rightarrow$ P. Costelli (2p); APP WR1 Pickett (`−1.34`) |
| 5 | Mon Dec 21, 11:30 AM | Famous Idaho Potato Bowl | Western Michigan at **Texas State** | Neutral | `+3.44` / `+2.75` | `−0.63` (`+1.26`) | `+2.81` / `+2.12` | **TXST −13.5** (open `−7.5`, `−6.0` TXST) | 55.5 | **10.69** WMU +13.5 / **11.39** WMU +13.5 | Agree (WMU) | **MARKET MOVED +6.0 PTS:** WMU Def/HC **SEVERE** (HC + full secondary/K); TXST Def/OL **HIGH** (DC+LT+RG+2 WRs) |
| 6 | Tue Dec 22, 10:30 AM | Puerto Rico Bowl | Delaware at **Miami (OH)** | Neutral | `+1.32` / `+0.96` | `+0.00` (`+0.56`) | `+1.32` / `+0.96` | **DEL −3** (home `+3`, open `−2.5`, `+5.5` DEL) | 55.5 | **4.32** MIA +3 / **3.96** MIA +3 | Agree (MIA) | **MARKET FLIPPED 5.5 PTS:** Miami Def/OL **SEVERE** (All-MAC LB, C, top 2 DTs); DEL intact; watch WR Witten (`−1.26`) |
| 7 | Tue Dec 22, 2:00 PM | StaffDNA Cure Bowl | Toledo at **Georgia Southern** | Neutral | `+8.39` / `+8.55` | **UNPRICED QB** *(non-QB `+0.00`)* | *Ref: `+8.39` / `+8.55`* *(QB unpriced)* | **GASO −9.5** (open `−7.5`, `−2.0` GASO) | 53.5 | *Ref: 1.11 / 0.96 TOL +9.5* **$\rightarrow$ DIR: GASO −9.5** | Agree *(unpriced QB)* | **BREAKING DEC. 16 UNPRICED QB (TOL):** J.A. Richter (50.6% usg) OUT $\rightarrow$ K. Robinson (0p); watch RB C.J. Miller |
| 8 | Tue Dec 22, 5:30 PM | Independence Bowl | Arizona State at **Washington** | Neutral | `+8.91` / `+9.10` | `+0.00` (`−2.64`) | `+8.91` / `+9.10` | **WASH −6** (open `−4.5`, `−1.5` WASH) | 50.5 | **2.91** WASH −6 / **3.10** WASH −6 | Agree (WASH) | WASH **0 opt-outs**; ASU Def/OL **HIGH** + OC fired; **MEGA WATCH: WR1 Reed Harris (`+6.02` toward WASH if OUT)** |
| 9 | Wed Dec 23, 11:00 AM | New Orleans Bowl | Louisiana at **Jacksonville State** | Neutral | `−1.02` / `−1.41` | **UNPRICED QB** *(non-QB `+1.65`)* | *Ref: `+0.63` / `+0.24`* *(QB unpriced)* | **UL −2.5** (home `+2.5`, open `−1.5`, `+4.0` UL) | 50.5 | *Ref: 3.13 / 2.74 JSU +2.5* **(DO NOT BET BLIND)** | Agree *(unpriced QB)* | **UNPRICED QB (JSU):** C. Creel (71.4% usg!) OUT $\rightarrow$ J. Moran (0p); UL loses RB Garner (`−1.46`), TE Jensen (`−0.19`), CB+DC |
| 10 | Wed Dec 23, 2:30 PM | Armed Forces Bowl | UTSA at **Air Force** | Neutral | `+0.58` / `+2.56` | `+0.00` (`+0.00`) | `+0.58` / `+2.56` | **AF −8.5** (open `−7.5`, `−1.0` AF) | 53.5 | **7.92** UTSA +8.5 / **5.94** UTSA +8.5 | Agree (UTSA) | UTSA Def/OL/HC **HIGH** (HC gone, LT+RG+S+DE portal; QB McCown plays); AF OC gone + prior LB/RB injuries |
| 11 | Wed Dec 23, 4:30 PM | Poinsettia Bowl | Stanford at **Oregon State** | Neutral | `+8.08` / `+8.94` | `+0.00` (`+0.00`) | `+8.08` / `+8.94` | **ORST −2.5** (open `−1.5`, `−1.0` ORST) | 65.5 | **5.58** ORST −2.5 / **6.44** ORST −2.5 | Agree (ORST) | **CLEANEST EDGE:** 0 portal/NFL opt-outs either side; both OSU QBs (Atkinson & Murphy) playing; STAN DC fired |
| 12 | Wed Dec 23, 6:00 PM | Frisco Bowl | Liberty at **New Mexico** | Neutral | `−3.80` / `−4.50` | `+0.00` (`+0.00`) | `−3.80` / `−4.50` | **LIB −3** (home `+3`, open `+2.5`, `+0.5` LIB) | 44.5 | **0.80** LIB −3 / **1.50** LIB −3 | Agree (LIB) | UNM **SEVERE coaching exodus** (HC+OC+STC gone; starter QB Moga plays); **WATCH: LIB RB1 Kam Davis (`−3.74` if OUT)** |

### Card Reading Guide — Separating Clean Model Edges from Market-Moved & Unpriced-QB Traps

- **Side agreement:** **12 of 12** upcoming games agree between weekly-refit and season-ahead forests (**0 splits**).
- **Tier 1 — Cleanest Actionable Model Edges (baseline edge intact, low/balanced non-offensive noise):**
  1. **Oregon State −2.5** vs. Stanford (Poinsettia Bowl, Dec. 23) — **`5.58` WK / `6.44` PRE gap**. Zero portal or NFL opt-outs on either side; Oregon State confirmed both QBs (Braden Atkinson & Maalik Murphy) will play; Stanford fired DC Kris Richard.
  2. **UTSA +8.5** vs. Air Force (Armed Forces Bowl, Dec. 23) — **`7.92` WK / `5.94` PRE gap**. UTSA has HC/OL portal attrition, but QB1 Owen McCown is playing and Air Force has its own OC departure plus late-season injuries to LB Blake Fletcher, RB Rocco Conti, and FB/QB Kemper Hodges.
  3. **Washington −6** vs. Arizona State (Independence Bowl, Dec. 22) — **`2.91` WK / `3.10` PRE gap** with **asymmetric `+6.02`-point upside**. Washington expects zero opt-outs (`NONE`), ASU has `HIGH` portal/coaching attrition, and if projected 1st-round WR1 **Reed Harris** opts out, the Washington margin jumps to **+14.93 WK / +15.12 PRE** (`8.93`-pt gap!).
  4. **Alabama −14** vs. Cincinnati (Gasparilla Bowl, Dec. 18) — **`2.21` WK / `5.28` PRE gap**. Clean baseline advantage (`+16.21` WK / `+19.28` PRE) with minimal confirmed offensive EPA impact (`−0.02`).
- **Tier 2 — Directional Unpriced-QB Spot (Where Baseline Already Sits Right on the Spread):**
  - **Georgia Southern −9.5** vs. Toledo (Cure Bowl, Dec. 22): Even *with* First-Team All-MAC QB1 John Alan Richter, both forests already projected Georgia Southern by **+8.39 / +8.55**. Losing Richter (`50.6%` usage, `+0.153` EPA/play) today for a 0-competitive-play backup (Khamoni Robinson) — plus RB1 CJ Miller's MAC CG leg injury and LT Ibrahim Traore out — pushes true fair value well beyond `−9.5` even though we refuse to invent an arbitrary point penalty for 0 snaps.
- **Tier 3 — Large Model Gaps Driven by Market Pricing Non-Offensive Portal/Coaching Losses (Handle With Care):**
  - **Western Michigan +13.5** vs. Texas State (`10.69` / `11.39` gap): Market moved **6.0 pts** (`−7.5` $\rightarrow$ `−13.5`) for WMU's HC exit + entire secondary/EDGE/K portal exodus (`SEVERE`). Our offensive EPA model cannot price secondary/coaching losses, so do not take the 10.7-pt gap at face value — though Texas State's own DC firing, LT+RG portal departures, and WR losses suggest `−13.5` may still be an overreaction.
  - **Miami (OH) +3** vs. Delaware (`4.32` / `3.96` gap): Market flipped **5.5 pts** (`MIA −2.5` $\rightarrow$ `DEL −3`) for Miami's `SEVERE` front-seven/center exodus (All-MAC LB, C, top 2 DTs) against an intact Delaware roster. Most or all of the `+4.32` model gap is eaten by unpriced defensive/OL losses.
- **Tier 4 — Unpriced Backup-QB Caution Flags (`null` QB shift — DO NOT bet the unpriced-QB reference side blindly):**
  - **App State at Middle Tennessee** (`APP −6`): Reference gap shows MTSU `+6` by `4.44` / `5.30`, but omits MTSU QB1 Roman Gagliano (`62.1%` usage) $\rightarrow$ Peter Costelli (`2` comp plays).
  - **Louisiana at Jacksonville State** (`UL −2.5`): Reference gap shows JSU `+2.5` by `3.13` / `2.74`, but omits CUSA Offensive POY QB1 Caden Creel (`71.4%` of JSU's entire offense!) $\rightarrow$ Jack Moran (`0` comp plays).
- **Tier 5 — Small-Gap / Pass Tier:** Fresno State −3.5 (`1.80` / `0.02`), Florida Atlantic +2.5 (`0.92` / `2.57`), Liberty −3 (`0.80` / `1.50`, watch Kam Davis `−3.74`).

---

## 2. Neutral-Site Symmetry & Home-Slot Bias Audit (All 14 Bowls)

Every neutral-site game (`neutral_site = TRUE`) is scored in both orientations so `(pred_AB − pred_BA) / 2` eliminates the forest's residual home-slot bias `(pred_AB + pred_BA) / 2`.

| Game | Site Type | WK Official `pred_AB` | WK Flipped `pred_BA` | WK Home-Slot Bias | **WK Sym Margin** | PRE Official `pred_AB` | PRE Flipped `pred_BA` | PRE Home-Slot Bias | **PRE Sym Margin** |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| South Alabama at Fresno State | Neutral | `+8.852` | `−1.745` | `+3.553` | **`+5.299`** | `+6.015` | `−1.029` | `+2.493` | **`+3.522`** |
| UConn at Florida Atlantic | **FAU Home** | `−1.585` | — | — | **`−1.585`** | `+0.072` | — | — | **`+0.072`** |
| Cincinnati at Alabama | Neutral | `+19.056` | `−13.403` | `+2.826` | **`+16.230`** | `+23.034` | `−15.571` | `+3.731` | **`+19.303`** |
| App State at Middle Tennessee | Neutral | `+0.839` | `+6.646` | `+3.742` | **`−2.903`** | `+2.013` | `+6.086` | `+4.049` | **`−2.037`** |
| Western Michigan at Texas State | Neutral | `+6.160` | `−0.713` | `+2.723` | **`+3.437`** | `+5.907` | `+0.416` | `+3.161` | **`+2.745`** |
| Delaware at Miami (OH) | Neutral | `+4.817` | `+2.170` | `+3.494` | **`+1.324`** | `+3.799` | `+1.888` | `+2.843` | **`+0.956`** |
| Toledo at Georgia Southern | Neutral | `+9.925` | `−6.853` | `+1.536` | **`+8.389`** | `+10.851` | `−6.238` | `+2.307` | **`+8.545`** |
| Arizona State at Washington | Neutral | `+12.407` | `−5.417` | `+3.495` | **`+8.912`** | `+12.732` | `−5.470` | `+3.631` | **`+9.101`** |
| Louisiana at Jacksonville State | Neutral | `+1.786` | `+3.817` | `+2.802` | **`−1.016`** | `+1.453` | `+4.275` | `+2.864` | **`−1.411`** |
| UTSA at Air Force | Neutral | `+2.752` | `+1.591` | `+2.171` | **`+0.581`** | `+4.633` | `−0.483` | `+2.075` | **`+2.558`** |
| Stanford at Oregon State | Neutral | `+10.528` | `−5.635` | `+2.447` | **`+8.082`** | `+12.513` | `−5.359` | `+3.577` | **`+8.936`** |
| Liberty at New Mexico | Neutral | `−1.370` | `+6.226` | `+2.428` | **`−3.798`** | `−0.776` | `+8.216` | `+3.720` | **`−4.496`** |
| *Kennesaw State at Tulsa (Dec. 15)* | *Neutral* | *`+8.695`* | *`−3.359`* | *`+2.668`* | ***`+6.027`*** | *`+9.036`* | *`−4.932`* | *`+2.052`* | ***`+6.984`*** |
| *Buffalo at North Texas (Dec. 15)* | *Neutral* | *`+13.977`* | *`−1.248`* | *`+6.365`* | ***`+7.613`*** | *`+11.709`* | *`−0.222`* | *`+5.744`* | ***`+5.966`*** |

---

## 3. Game-by-Game Breakdowns (12 Upcoming Bowls, Dec. 16–23)

### 1. TransPerfect San Juan Bowl — South Alabama (7-5) at Fresno State (6-6)
- **Kickoff & Venue:** Wed, Dec 16, 4:30 PM PT (CBSSN) · Hiram Bithorn Stadium (San Juan, PR) · Neutral
- **Live DraftKings (Dec. 16, 8:29 AM PT):** **FRES −3.5** (open `−6`, moved `+2.5` pts toward South Alabama; down 0.5 pt from Dec. 15 `−4`), O/U **54.5** (open `55.5`), ML USA `+130` / FRES `−155`.
- **Forecast:** Base = Adj **Fresno State +5.299** (WK, 77.5% WP) / **+3.522** (PRE, 70.1% WP). ATS lean: **Fresno State −3.5** (`1.799` WK / `0.022` PRE). Driven by Fresno's Elo (`1522` vs `1353`) and SP+ prior (`+1.8` vs `−12.7`), partially offset by South Alabama's stronger late-season margin (`+8.33` L3 vs `−7.67`).
- **Opt-Out EPA & Qualitative Flags:** Confirmed new shift **`+0.00`** downside-capped (`+0.11` raw from Fresno WR Jahlil McClain, 32 plays, `+0.477` vs `+0.517`). Both teams are **HIGH** on Def/OL/Coaching: Fresno fired OC Josh Davis and lost 3 DTs (Martin Owusu 436 snaps, Mordecai Hines 366, Logan Goodspeed 287) + S Ethan Tierney (396) to the portal + CB Loyall Mouzon (615) injured; South Alabama lost starting RT Ethan Hubbard (816) & LG Jamal Siler (636) to the portal + CB Jaylen Moson & S Cole Blaylock injured.
- **Watch Items:** Fresno WR1 Josiah Freeman (103 plays, 32% target share; potential opt-out, raw `+0.43` / strict `−0.35`); South Alabama TE Rod Gibbs (listed Out on injury trackers vs. starting TE on Dec. 14 official bowl depth chart).

### 2. CURE Auto Insurance Boca Raton Bowl — UConn (7-5) at Florida Atlantic (8-4)
- **Kickoff & Venue:** Fri, Dec 18, 8:00 AM PT (ESPN) · Flagler Credit Union Stadium (Boca Raton, FL) · **True FAU Home (`neutral_site = FALSE`)**
- **Live DraftKings:** **CONN −2.5** (home `+2.5`, open `+3`, moved 0.5 pt toward FAU), O/U **67.5** (open `65.5`), ML CONN `−130` / FAU `+110`.
- **Forecast:** Base = Adj **UConn by 1.585** (`home −1.585` WK, 41.1% FAU WP) / **FAU by 0.072** (`home +0.072` PRE, 50.4% FAU WP). ATS lean: **Florida Atlantic +2.5** (`0.915` WK / `2.572` PRE). UConn holds the Elo (`1535` vs `1506`) and SP+ (`+5.1` vs `−8.7`) edge, while FAU's true home field (`6-0` at home) and hot `L6` offense (`+0.196` off EPA) keep it tight.
- **Opt-Out EPA & Qualitative Flags:** Confirmed new shift **`+0.00`**. Both QB1 Caden Veltkamp (`+0.275` EPA, 34 TDs) and AAC Offensive POY WR1 Easton Messer confirmed playing by interim HC Brett Dewhurst. FAU carries **HIGH** Def/OL/Coaching flags: HC/OC Zach Kittley left for UTSA (DC Dewhurst interim HC, QB coach Trent Vasey calling plays; EDGE/DB coaches dismissed), EDGE Josh Roberts (395 snaps) in portal, and prior injuries to RG Aiden Jones (629), LG Vincent Fiacable (575), LB Leon Hart (468), NT Blake Burris. UConn OC Nunzio Campanile was hired by Temple (HC Jason Candle calling plays) and UConn has prior injuries (LG Fred Johnson, S Braedyn Moore, TEs Xavier Watson/Matt Ragan).
- **Watch Items:** FAU WR1 **Easton Messer** (`−2.09` pts contingent if anything changes) and WRs Kelby Valsin / Dom Henry (potential portal watch).

### 3. Union Home Mortgage Gasparilla Bowl — Cincinnati (6-6) at Alabama (9-3)
- **Kickoff & Venue:** Fri, Dec 18, 11:30 AM PT (ESPN) · Raymond James Stadium (Tampa, FL) · Neutral
- **Live DraftKings:** **ALA −14** (open `−11.5`, moved 2.5 pts toward Alabama), O/U **54.5** (open `54.5`), ML CIN `+425` / ALA `−575`.
- **Forecast:** Base **Alabama +16.230** (WK) / **+19.303** (PRE); Adjusted **Alabama +16.210** (WK, 99.0% WP) / **+19.283** (PRE, 99.8% WP). ATS lean: **Alabama −14** (`2.210` WK / `5.283` PRE). Driven by a massive Elo chasm (`1942` vs `1389`), L3 margin (`+18.33` vs `−17.67`), and Alabama's defense (`−0.0649` def EPA allowed L6 vs `+0.1180`).
- **Opt-Out EPA & Qualitative Flags:** Confirmed new shift **`−0.02`** (Alabama WR Ryan Coleman-Williams NFL opt-out: 59 plays, `+0.535` vs remaining room `+0.531`; RB AK Dear & backup QB Austin Mack had 0 comp plays). Alabama also loses CB Zabien Brown (NFL opt-out, 700 snaps) and fired OC Ryan Grubb (QB coach Bryan Ellis interim OC). Cincinnati fired HC Scott Satterfield (OL coach Nic Cardwell interim HC, co-OC Pete Thomas calling plays), though the Cincinnati Enquirer confirmed QB1 JC French IV, RB1 Cole Tabb (`+0.480` EPA, 8.22 ypc), and starting OL are playing.
- **Watch Items:** Alabama EDGEs Yhonzae Pierre & Devan Thompkins (potential NFL opt-out watch; S Bray Hubbard confirmed playing); Cincinnati RB2 Gi'Bran Payne & CB Jacob Finley (missed final 2 games injured).

### 4. Myrtle Beach Bowl — App State (7-5) at Middle Tennessee (7-5)
- **Kickoff & Venue:** Mon, Dec 21, 8:00 AM PT (ESPN) · Brooks Stadium (Conway, SC) · Neutral
- **Live DraftKings:** **APP −6** (home `+6`, open `+4`, moved 2.0 pts toward App State), O/U **52.5** (open `53.5`), ML APP `−225` / MTSU `+185`.
- **Forecast:** Base **App State by 2.903** (`home −2.903` WK) / **2.037** (`home −2.037` PRE). Priced non-QB reference only (`+1.34` from App State WR1 Sam Pickett III portal departure): `home −1.563` WK / `−0.697` PRE.
- **UNPRICED BACKUP QB FLAG (Middle Tennessee):** Starting QB **Roman Gagliano** (`414` plays, **`62.1%` of MTSU's competitive offense**, `+0.0925` EPA/play) confirmed opting out via transfer portal. Expected starter **Peter Costelli** has only **2 competitive FBS plays** in 2026 (`0` in 2025; QB2 Rocco Williams `0`, QB3 Stanley Anderson-Lofton `4` in 2025). Per Nolan's rule, `qb_adjustment = null`. Do **not** bet the unpriced-QB reference gap (`MTSU +6` by `4.44` / `5.30`) — DraftKings only moved 2.0 pts on a 62.1%-usage QB loss, which may under-react.
- **Other Flags & Watch Items:** App State loses WR1 Sam Pickett III (`75` plays, `−1.34` pts) + prior season OL/LB injuries (`MODERATE`). Watch MTSU WR Cam'ron Lacy (potential portal watch).

### 5. Famous Idaho Potato Bowl — Western Michigan (8-4) at Texas State (7-5)
- **Kickoff & Venue:** Mon, Dec 21, 11:30 AM PT (ESPN) · Albertsons Stadium (Boise, ID) · Neutral
- **Live DraftKings:** **TXST −13.5** (open `−7.5`, **moved +6.0 pts toward Texas State**), O/U **55.5** (open `55.5`), ML WMU `+340` / TXST `−440`.
- **Forecast:** Base **Texas State +3.437** (WK) / **+2.745** (PRE); Adjusted **Texas State +2.807** (WK, 65.5% WP) / **+2.115** (PRE, 62.5% WP). ATS lean: **Western Michigan +13.5** (`10.693` WK / `11.385` PRE).
- **Opt-Out EPA & Market-Move Context:** Confirmed new offensive shift is **`−0.63`** downside-capped (`+1.26` raw signed — TXST WR Kylen Evans `−0.63`, TXST WR Chris Dawn Jr. `0.00` capped / `+2.86` raw, WMU RB Ofa/Lolo Mataele `0.00` capped / `+0.97` raw). **Critical context:** The 6.0-pt market move to `TXST −13.5` is pricing **WMU's SEVERE non-offensive portal & coaching exodus** — HC Lance Taylor left for Maryland (OC Walt Bell interim), and WMU lost its **entire starting secondary + top EDGE + All-MAC K** (NB Josh Franklin 713 snaps, S Joey Pope 680, EDGE Austin Alexander 510, S Daeh McCullough 423, S Micah Davis 303, K Dieter Kelly). However, **Texas State ALSO carries HIGH attrition** (fired DC Will Windham, lost LT Sully Burns 887, S Jayden Bradley 750, RG Justin DeLeon 412, DE Jo'Laison Landry 259, and top WRs Dawn & Evans, though QB1 Brad Jackson is confirmed playing). Our offensive model does not price WMU's secondary collapse, so discount the 10.7-pt raw gap — yet `−13.5` vs a `+2.8` model margin leaves substantial room for WMU +13.5 if the market over-corrected on one side of a two-way portal game.
- **Watch Items:** WMU EDGE Scoop Gardner & TXST C Mikel Udengwu (potential portal watch).

### 6. Sanders Grossman Law Puerto Rico Bowl — Delaware (6-6) at Miami (OH) (8-4)
- **Kickoff & Venue:** Tue, Dec 22, 10:30 AM PT (ESPN) · Juan Ramón Loubriel Stadium (Bayamón, PR) · Neutral
- **Live DraftKings:** **DEL −3** (home `+3`, open `−2.5`, **flipped 5.5 pts toward Delaware**), O/U **55.5** (open `55.5`), ML DEL `−142` / MIA `+120`.
- **Forecast:** Base = Adj **Miami (OH) +1.324** (WK, 57.5% WP) / **+0.956** (PRE, 55.7% WP). ATS lean: **Miami (OH) +3** (`4.324` WK / `3.956` PRE).
- **Opt-Out EPA & Market-Move Context:** Confirmed new offensive shift **`+0.00`** downside-capped (`+0.56` raw from Miami WR Braylon Isom, 47 plays, `+0.289` vs `+0.421`). QB Drew Bellisari (`+0.405` EPA in final 2 wins) is starting. **Critical context:** The 5.5-pt market flip from Miami `−2.5` to Delaware `−3` is driven entirely by **Miami (OH)'s SEVERE Def/OL portal exodus** — First-Team All-MAC LB Malcolm McCain (752 snaps), starting C Kris Manu (719), star DT Roosevelt Andrews III (525, 2nd nationally in IDL pressures), DT OJ Alexander (239), CB Kaleb Martin (245), S Jackson Pons (150) — against a **completely intact Delaware roster (0 opt-outs/portal)** led by QB Nick Minicucci (`+0.295` EPA). Treat the model's `+4.32` pt Miami +3 lean with heavy skepticism since the forest cannot see Miami's depleted defensive front and center.
- **Watch Items:** Miami (OH) WR **Damarion Witten** (missed finale injured, potential portal watch; **`−1.26` pts contingent**).

### 7. StaffDNA Cure Bowl — Toledo (11-2) at Georgia Southern (9-4)
- **Kickoff & Venue:** Tue, Dec 22, 2:00 PM PT (ESPN) · Acrisure Bounce House (Orlando, FL) · Neutral
- **Live DraftKings:** **GASO −9.5** (open `−7.5`; **JUST moved −2.0 pts toward Georgia Southern today**), O/U **53.5** (open `51.5`), ML TOL `+295` / GASO `−375`.
- **Forecast:** Base **Georgia Southern +8.389** (WK, 88.4% WP) / **+8.545** (PRE, 90.0% WP). Driven by Georgia Southern's scorching late-season surge (`+28.17` L6 margin, `+33.33` L3 margin, `−0.1269` def EPA allowed L6, Elo `1764` vs `1548`).
- **BREAKING DEC. 16 — UNPRICED BACKUP QB FLAG (Toledo):** First-Team All-MAC QB1 **John Alan Richter** (`402` comp plays, **`50.6%` usage**, `+0.153` EPA/play; 3,153 pass yds, 22 TD / 4 INT) announced transfer portal entry at 8:00 AM PT today and opted out of the Cure Bowl. Expected starter **Khamoni Robinson** has **0 competitive FBS plays** in 2026 (`6` mop-up plays total, 2-of-6, 1 INT; `0` in 2025; Walter Moses `0` comp plays, Jake DeHaan `0`). Per Nolan's rule, `qb_adjustment = null`.
- **Why This Still Points Directionally to Georgia Southern −9.5:** Even *with* Richter healthy, both forests were already within **1.0–1.1 points** of `−9.5` (`+8.39` / `+8.55`). Removing a 50.6%-usage All-MAC starter for a 0-competitive-snap backup — on top of Toledo missing LT Ibrahim Traore (458 snaps) and potentially RB1 CJ Miller (1,021 yds, carted off in MAC CG; `+0.31` toward GASO if out) against an intact Georgia Southern squad — strongly favors **Georgia Southern −9.5**.

### 8. Radiance Technologies Independence Bowl — Arizona State (6-6) at Washington (8-4)
- **Kickoff & Venue:** Tue, Dec 22, 5:30 PM PT (ESPN) · Independence Stadium (Shreveport, LA) · Neutral
- **Live DraftKings:** **WASH −6** (open `−4.5`, moved 1.5 pts toward Washington), O/U **50.5** (open `49.5`), ML ASU `+190` / WASH `−230`.
- **Forecast:** Base = Adj **Washington +8.912** (WK, 89.8% WP) / **+9.101** (PRE, 91.4% WP). ATS lean: **Washington −6** (`2.912` WK / `3.101` PRE). Driven by Elo (`1753` vs `1478`), SP+ prior (`+18.4` vs `+3.9`), and L3 margin (`+5.33` vs `−3.67`).
- **Opt-Out EPA & Qualitative Flags:** Confirmed new shift **`+0.00`** downside-capped (`−2.64` raw signed only because ASU WR2 Omarion Miller's `+0.040` EPA sits below WR1 Reed Harris's `+0.678`-anchored remaining room; TE AJ Ia & RB Jason Brown Jr. also capped at `0.00`). Washington has **NONE** Def/OL portal losses (HC Jedd Fisch expects zero opt-outs; QB1 Demond Williams Jr. expected to start), whereas ASU is **HIGH** (OC Marcus Arroyo fired; S Adrian Wilson 585 snaps, DE Albert Smith 5 sacks, 12+ reserve portal entries; CB Rodney Bimage injured; true freshman QB Jake Fette starting).
- **MEGA CONTINGENT WATCH ITEM:** Projected 1st-round NFL Draft pick **WR1 Reed Harris** (82 rec, 1,332 yds, 13 TDs; 105 comp plays, `15.7%` usage, `+0.6778` EPA vs `+0.0473` remaining WR room) practiced without helmet/pads Dec. 10 and remains undecided as of Dec. 16. **If Harris opts out:** confirmed shift swings **`+6.02` pts toward Washington** (strict `+6.90`), pushing Washington's projected margin to **`+14.93` WK / `+15.12` PRE** (`8.93`-pt edge on `WASH −6`)! Also watch ASU DT CJ Fite and Washington RB Quaid Carr (`−0.05`).

### 9. AWM New Orleans Bowl — Louisiana (9-3) at Jacksonville State (10-3)
- **Kickoff & Venue:** Wed, Dec 23, 11:00 AM PT (ESPN) · Caesars Superdome (New Orleans, LA) · Neutral
- **Live DraftKings:** **UL −2.5** (home `+2.5`, open `−1.5`, **flipped 4.0 pts toward Louisiana**), O/U **50.5** (open `51.5`), ML UL `−135` / JSU `+114`.
- **Forecast:** Base **Louisiana by 1.016** (`home −1.016` WK) / **1.411** (`home −1.411` PRE). Priced non-QB reference only (`+1.65` toward JSU from Louisiana portal losses): `home +0.634` WK / `+0.239` PRE.
- **UNPRICED BACKUP QB FLAG (Jacksonville State):** CUSA Offensive POY QB1 **Caden Creel** (`487` comp plays, **`71.4%` OF JSU's ENTIRE OFFENSE**, `40.6` plays/gm, `+0.195` EPA/play; 2,852 pass yds + 1,003 rush yds, 30 total TDs) confirmed **OUT** by HC Charles Kelly on Dec. 15. Named starter **Jack Moran** has **0 competitive FBS plays** in 2026 (`4` mop-up passes total; `0` in 2025; co-backup Kadyn Palmer has `0`). Per Nolan's rule, `qb_adjustment = null`.
- **Confirmed Louisiana Portal Offensive Losses (`cfbfastR` EPA):** RB **JJ Garner** (`93` plays: `11` tgt / `8` rec / `82` rush, `14.4%` usage, `+0.2279` vs remaining RB room `+0.0558` on 191p $\rightarrow$ **`−1.46` pts against Louisiana**); TE **Caden Jensen** (`24` tgt / `17` rec, `3.7%` usage, `+0.3590` vs remaining WR/TE `+0.2704` on 188p $\rightarrow$ **`−0.19` pts against Louisiana**). JSU portal WR DJ Vinson has `0` comp plays (`0.00`). Both defenses carry **HIGH** attrition: Louisiana lost DC Jim Salgado (to Temple), CB Brent Gordon Jr. (783 snaps), DT Ashton Wright (240); JSU lost DC Brian Williams (to Memphis) + prior injuries CB Tre'Quon Fagans (607), OT Cam Stancil (503), S Marc Woods, S Rob Billings IV.
- **Watch Items:** JSU WR **Deondre Johnson** (`61` comp targets, `+0.5835` vs `+0.2793` $\rightarrow$ **`−1.55` pts contingent** against JSU if portal); Louisiana WR Shelton Sampson Jr. (`29` targets, raw `+0.57` / capped `0.00`). Do **not** bet the unpriced-QB reference edge on JSU +2.5 given Creel's 71.4% usage loss.

### 10. Lockheed Martin Armed Forces Bowl — UTSA (11-2) at Air Force (9-3)
- **Kickoff & Venue:** Wed, Dec 23, 2:30 PM PT (ESPN) · Amon G. Carter Stadium (Fort Worth, TX) · Neutral
- **Live DraftKings:** **AF −8.5** (open `−7.5`, moved 1.0 pt toward Air Force), O/U **53.5** (open `53.5`), ML UTSA `+260` / AF `−325`.
- **Forecast:** Base = Adj **Air Force +0.581** (WK, 53.3% WP) / **+2.558** (PRE, 64.9% WP). ATS lean: **UTSA +8.5** (`7.919` WK / `5.942` PRE). Near-identical Elo (`1541` vs `1534`) while UTSA holds the SP+ edge (`+3.7` vs `−3.2`) and Air Force holds the L3 margin edge (`+15.67` vs `+3.00`).
- **Opt-Out EPA & Qualitative Flags:** Confirmed new offensive shift **`+0.00`** (Air Force portal WR Calix Lemp = `0` comp plays; UTSA QB1 Owen McCown [`427` plays, `+0.121` EPA] committed to playing). **UTSA Def/OL/Coaching: HIGH** — HC Jeff Traylor left for Baylor (DC Jess Loepp interim HC; OC Rick Bowie hired by Marshall, staying for bowl per Action Network), LT A'Marion Breland (829 snaps), RG Davion Hurth (537), S Cam Upshaw Jr. (319), DE Eddy Smith (251) in portal; prior WR injuries David Amador II (`81` plays, `+0.187` vs `+0.429` $\rightarrow$ raw `+1.64`) & DJ Allen (`36` plays, raw `+0.74`). **Air Force Def/OL/Coaching: MODERATE-HIGH** — OC Mike Thiessen left for San Jose State; prior injuries to LB Blake Fletcher (524 snaps, knee — status uncertain), RB Rocco Conti (536 snaps, `61` comp plays, raw `+0.31`), FB/QB Kemper Hodges (234 snaps, `112` plays, raw `−0.72`), DT Noah Daniels (266), and Wk 4 starter QB Liam Szarka (Evan Medders `+0.354` EPA starting). Mutual attrition preserves a very attractive **UTSA +8.5** edge.
- **Watch Items:** UTSA WR **Mekhi Anderson** (`55` plays, `+0.6474` vs `+0.3271` $\rightarrow$ **`−1.47` pts against UTSA** if portal), UTSA RB Will Henderson III (`206` plays, raw `+5.66` / capped `0.00`), Air Force LB Blake Fletcher.

### 11. San Diego County Credit Union Poinsettia Bowl — Stanford (7-5) at Oregon State (7-5)
- **Kickoff & Venue:** Wed, Dec 23, 4:30 PM PT (The CW) · Snapdragon Stadium (San Diego, CA) · Neutral
- **Live DraftKings:** **ORST −2.5** (open `−1.5`, moved 1.0 pt toward Oregon State), O/U **65.5** (open `65.5`), ML STAN `+114` / ORST `−135`.
- **Forecast:** Base = Adj **Oregon State +8.082** (WK, 87.5% WP) / **+8.936** (PRE, 91.0% WP). ATS lean: **Oregon State −2.5** (`5.582` WK / `6.436` PRE). Massive Elo (`1614` vs `1271`), full-season avg margin (`+10.25` vs `−10.00`), and L6 offensive EPA (`+0.1616` vs `+0.0752`) advantage for the Beavers.
- **Opt-Out EPA & Qualitative Flags — CLEANEST EDGE ON THE CARD:** **`+0.00`** confirmed opt-outs — **ZERO confirmed portal or NFL opt-outs on either roster!** Oregon State OC Mitch Dahlen confirmed Dec. 15 that **both** QBs **Braden Atkinson** (`354` plays, `+0.170` EPA, led FBS in passing before Wk 10 hand injury) and **Maalik Murphy** (`96` plays, `+0.580` EPA, 2-1 as late-season starter) will play, and both Atkinson and star WR Jesse Legree are returning in 2027. Stanford fired DC Kris Richard (LB/S coaches sharing interim DC) and is missing injured RG Simione Pale (505 snaps). Oregon State has prior injuries to LT Jacob Anderson, LB Dylan Layne, S Sailasa Vadrawale, WR Aaron Butler (`38` plays, raw `+1.93`).
- **Watch Items:** Stanford RB Micah Ford & OT Niki Prongos; Oregon State EDGE Takari Hickle (potential NFL opt-out watch).

### 12. Frisco Bowl — Liberty (11-2) at New Mexico (11-2)
- **Kickoff & Venue:** Wed, Dec 23, 6:00 PM PT (ESPN) · Ford Center At The Star (Frisco, TX) · Neutral
- **Live DraftKings:** **LIB −3** (home `+3`, open `+2.5`, moved 0.5 pt toward Liberty), O/U **44.5** (open `41.5`), ML LIB `−155` / UNM `+130`.
- **Forecast:** Base = Adj **Liberty by 3.798** (`home −3.798` WK, 70.6% LIB WP) / **4.496** (`home −4.496` PRE, 75.0% LIB WP). ATS lean: **Liberty −3** (`0.798` WK / `1.496` PRE). Liberty leads in Elo (`1793` vs `1724`), L6 margin (`+18.50` vs `+10.33`), and L6 offensive EPA (`+0.1070` vs `+0.0301`).
- **Opt-Out EPA & Qualitative Flags:** Confirmed new shift **`+0.00`**. New Mexico portal QB Toa Fa'avae (`203` plays, `−0.0225` EPA) was benched in November for **Luke Moga** (`149` plays, `+0.136` EPA, MWC Championship Offensive MVP), who is starting — not a starter loss. However, New Mexico faces a **SEVERE coaching exodus**: HC Jason Eck left for TCU, OC Luke Schleusner left for Minnesota, and STC Erik Link left for Indiana State (DC Spence Nowinsky interim HC), alongside prior injuries to MWC DPOY EDGE Darren Agu (486 snaps), OL Cole Millward (422), C Kaden Robnett (415), and RB Scottre Humphrey (`121` plays, raw `+0.97`). Liberty has 0 confirmed opt-outs (prior injuries CB Myke Gunn & LB Lorenzo Payne).
- **Watch Items:** Liberty RB1 **Kam Davis** (`142` comp plays, `21.9%` usage, `+0.3495` vs remaining RB room `+0.0338` $\rightarrow$ **`−3.74` pts against Liberty** if he sits after getting banged up in the CUSA Championship Game!).

---

## 4. Completed Dec. 15 Bowls — Retrospective Check (2 Games)

Clear separation from the upcoming slate: how the baseline and opt-out-adjusted projections performed against Tuesday's actual finals and closing DraftKings spreads.

| Bowl | Matchup (Away at Home) | Final Score (Actual Home Margin) | Closing DK Spread (Open) | Baseline Margin (WK / PRE) | Opt-Out Shift | Adjusted Margin (WK / PRE) | Baseline ATS (WK) | Opt-Out-Adj ATS (WK) | Notes |
|---|---|---|---:|---:|---:|---:|---|---|---|
| IS4S Salute to Veterans Bowl | Kennesaw State at **Tulsa** | **Tulsa 29, KSU 23** (`+6`) | **TLSA −3.5** (open `−6.5`) | **`+6.03`** / `+6.98` | `−8.00` | `−1.97` / `−1.02` | **WIN** (Tulsa −3.5, err `0.03`!) | **LOSS** (KSU +3.5, err `−7.97`) | Backup QB Dexter Williams II won MVP (17/31, 249 yds, 2 TD), throwing 31-yd GW TD w/ 14s left + 2-pt conv after KSU led 23–21 w/ 2:37 left. |
| Frisco Football Classic | Buffalo at **North Texas** | **UNT 44, Buffalo 35** (`+9`) | **UNT −13.5** (open `−11.5`) | **`+7.61`** / `+5.97` | `+0.00` | **`+7.61`** / `+5.97` | **WIN** (Buffalo +13.5, err `−1.39`) | **WIN** (Buffalo +13.5, err `−1.39`) | QB1 Tayven Jackson (331 yds, 2 TD, 3 INT) & RB1 Jahiem White (140+ yds, 80-yd TD) both played; Buffalo RB Messiah Burch had 0 carries. |

- **Tuesday Dec. 15 Retrospective Totals:**
  - **Baseline (unadjusted):** **2–0 SU**, **2–0 ATS** (weekly-refit MAE **`0.71` points** — `0.03` pt error on Tulsa, `1.39` pt error on North Texas!).
  - **Opt-out-adjusted:** **1–1 SU**, **1–1 ATS** — Buffalo +13.5 cashed cleanly by 4.5 pts, while Kennesaw State +3.5 led 23–21 with 2:37 left before Dexter Williams II (playing far above his `+0.0041` career EPA sample) engineered an 88-yard TD drive + 2-pt conversion with 14 seconds remaining against KSU's 12 penalties (121 yds).

---

## 5. Artifacts & Cross-References

- **Machine-readable JSON:** `C:\Users\nolan\AppData\Local\Cursor\AgentStores\cursor_agent_stores\bc-25361997-19bb-4a83-a711-e7acdbd8017b\files\internal\bowl-games-card.json`
- **Dec. 15 Opt-Out EPA Audit (Games 1–10):** `C:\Users\nolan\AppData\Local\Cursor\AgentStores\cursor_agent_stores\bc-25361997-19bb-4a83-a711-e7acdbd8017b\files\internal\bowl-optouts-dec15-22.md` & `bowl-optouts-dec15-22.json`
- **CFP First Round Card (Dec. 18–19, tracked separately):** `C:\Users\nolan\AppData\Local\Cursor\AgentStores\cursor_agent_stores\bc-25361997-19bb-4a83-a711-e7acdbd8017b\files\docs\cfp-first-round-card.md`
- **Local scoring scripts & CSV outputs (non-repo):**
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\score_bowls_dec15_23_2026.R`
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\audit_dec23_and_toledo_epa.R`
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\fetch_bowl_schedule_odds.py`
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\build_bowl_card_json.py`
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\bowl_games_card_dec15_23_2026.csv`
  - `C:\Users\nolan\Coding_Projects\cfb-cfp-r1-run\bowl_games_snapshots_dec15_23_2026.csv`

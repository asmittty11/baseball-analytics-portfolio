# Melbourne Baseball Performance Analysis — SQL Project 09

**SQLite · 2026–27 Victorian Summer Baseball League (VSBL) Premier Division 1 · Published portfolio case study**

## Business objective
Analyze Melbourne Baseball Club's cumulative batting and pitching performance using reproducible SQL, while reconciling individual player statistics with independent team totals. The case study is based on real, publicly shared club/source data, **not MLB employer data**.

## Snapshot, not a live feed
The **main analysis** is frozen at **December 6, 2026**: 14 official Melbourne games, 14 supplied player-stat batches, and a **6–7–1** record after the December 5 13–0 win against Cheltenham. The official 16-team ladder is dated December 6. This project does not automatically refresh. The originally completed **Week 8 12-game study** (through November 24, compiled November 25) is preserved separately in [`historical_12_game/`](historical_12_game/); its results are intentionally not the current season totals.

## Run in SQLite or DB Fiddle
1. Execute [`setup.sql`](setup.sql) in SQLite (or paste into DB Fiddle's schema editor).
2. Run [`batting_analysis.sql`](batting_analysis.sql), [`pitching_analysis.sql`](pitching_analysis.sql), and the checks in [`validation_checks.sql`](validation_checks.sql) separately.
3. Compare with [`expected_results.md`](expected_results.md). A standard-library [`verify.py`](verify.py) script is also included: `python verify.py`.

**Week 10 applied capstone:** [Melbourne Player Performance & Qualification](week10-capstone/README.md) — a coaching-oriented reuse of the frozen 14-game player snapshot, with batting-average/ERA/WHIP qualification reports, verified CSV outputs, and a documented coaching memo. This is a historical learning exercise, not a live dashboard update.

## Analysis and demonstrated skills
- Calculate AVG, SLG, and **estimated** OBP/OPS; exclude separate `TEAM TOTAL` rows from player aggregates.
- Convert baseball innings notation (`.1` = one out, `.2` = two outs) into integer outs before computing ERA and WHIP.
- Assign team-game-based qualification cutoffs: **28 PA for AVG** and **14 outs for ERA** at 14 official games. Qualifications are labels, not a substitute for sample-size judgment.
- Verify 15 individual batting lines and 10 pitching lines against separately reported team totals, including 289 total pitching outs.

## Verified results
The frozen source totals reconcile to **468 PA, 392 AB, 101 hits, 19 doubles, 3 triples, 7 HR, 59 walks, 95 strikeouts**. Pitcher totals reconcile to **96.1 IP (289 outs), 141 hits, 59 walks, 84 strikeouts and 87 earned runs**, yielding team **8.13 ERA** and **2.08 WHIP**. These are source-derived calculations, **not independent certifications of every historical game**.

## Caveats and provenance
Some historical plate-appearance/sacrifice-bunt records conflict and the Game 8 Perrett source remains provisional. HBP, SF and catcher's interference are incomplete historically; OBP/OPS are estimates. Unknown stolen-base fields remain `NULL`, not zero. This is cumulative data and cannot produce reliable pitch-by-pitch trends or innings splits. See [`DATA_NOTES.md`](DATA_NOTES.md) and [`SOURCE_MANIFEST.md`](SOURCE_MANIFEST.md).

## Authorship and learning context
The original Week 8 work was completed in a human/AI-assisted SQL learning program. An early total-bases multiplier error was corrected; the pitching-query draft was substantially AI-constructed. The 14-game refresh, validation framework, README, and packaging are AI-assisted transformations of the user's reviewed source statistics; no claim of independent authorship or production deployment is made.

**Publication:** This is a dated portfolio case study, not a production/live dashboard deployment.

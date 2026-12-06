# VSBL Data Quality & Import Validation — SQL Project 10

**SQLite · Source coverage · Exception detection · Import controls · 2026–27 Victorian Summer Baseball League (VSBL)**

## Objective
Build a reproducible **learning case study** demonstrating how a baseball operations analyst can audit incomplete player-game coverage, identify inconsistent source statistics, prevent duplicate box-score imports, and assign review priorities before scouting data are published. It combines source-backed cases from the Melbourne Baseball Club public repository with explicitly labeled historical replay and simulation scenarios. No private employer records are included.

## Four practical SQL modules
1. [`coverage_audit.sql`](coverage_audit.sql) — `LEFT JOIN` a **2026-12-02** official 16-team standings snapshot with 9 documented player-stat batch counts. Unknown counts stay `NULL`, not zero.
2. [`exception_report.sql`](exception_report.sql) — use a CTE and `CASE` to isolate historical numerical anomalies and missing sources (12 observations; 9 exceptions). *Two missing-box observations reflect the source state on December 2 and are not live status indicators.*
3. [`import_validation.sql`](import_validation.sql) — classify candidate game records against a **historical pre-Game13 import ledger**; distinguish rainouts, duplicates, missing boxes and stats-only imports. Candidate 5 is a **simulation**. This query never writes to a database.
4. [`readiness_report.sql`](readiness_report.sql) — combine coverage and QC issues for **eight selected teams**, aggregating only `resolution_status = 'OPEN'` and prioritizing unverified samples, proposed QC blockers, missing coverage and open reviews.

## Reproduce
1. Execute [`setup.sql`](setup.sql) once in SQLite or DB Fiddle (the SQL setup includes all four dated exercise tables).
2. Run each of the four SQL reports **separately**, then [`validation_checks.sql`](validation_checks.sql).
3. Compare with [`expected_results.md`](expected_results.md) or run `python verify.py` (Python 3 standard library, no network access).

## Verified teaching-snapshot results
- Coverage: **16 teams**, 9 `PARTIAL`, 7 `UNVERIFIED` as of the **Dec 2** fixture/player-data snapshot.
- Exceptions: **9** flagged records (6 mismatches, 1 invalid value, 2 source-missing observations) from the historical audit set.
- Import replay: **5** classified candidates, including `SKIP_DUPLICATE` for Nov 24 Malvern, `SKIP_NO_GAME` for the Nov 28 Werribee rainout, and `READY_STATS_ONLY` for the then-new Game 13 box *in the older replay ledger only*.
- Eight-team readiness snapshot: 2 `HOLD_QC`, 4 `PARTIAL`, 1 `REVIEW_QC`, 1 `UNVERIFIED`. Melbourne in that **Dec 4/5 training snapshot** had 13/13 batches but 2 open review warnings.

## Date and classification warnings
**As of the newer December 6 source, Melbourne has 14/14 player batches and a 6–7–1 record.** Do not report the 13-game Week 9 exercises as current league totals. The Dec 5 Cheltenham replay `SCHEDULED` event became a completed game in the newer source; its staged labels are intentionally frozen. Other team counts may also have advanced. See [`SOURCE_NOTES.md`](SOURCE_NOTES.md).

`BLOCK`, `REVIEW`, `OPEN`, `CLOSED`, and `HOLD_QC` in this case study are **training workflow proposals**, not official scorer decisions or proven deployment states. Count parity cannot certify historical scoring accuracy; `UNVERIFIED` does not mean zero games or zero data. Historical Malvern (9-game) and Fitzroy (11-game) run mismatches are not comparisons to current December 6 official season totals.

## Work provenance
These queries adapt the user's Week 9 work, graded **76/80 (95%)** across four days. Day 1: references; Day 2: AI coaching; Day 3: references; Day 4: AI coaching. The Day 3 fix treats `box_available=0` distinctly from `IS NULL`. The Day 4 fix counts only `resolution_status='OPEN'`. The final integrated SQL, tests and documentation were AI-assisted and independently executed in SQLite; this is a review-ready learning artifact, not production code or a deployed dashboard feature.

**Status:** Review-only. Neither the portfolio repository nor the live Melbourne dashboard has been changed.

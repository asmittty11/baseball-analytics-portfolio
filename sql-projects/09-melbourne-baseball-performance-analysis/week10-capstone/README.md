# Week 10 Capstone — Melbourne Player Performance & Qualification

**SQL | SQLite | Real Melbourne Baseball Club source snapshot | December 6, 2026**

A compact, reproducible coaching-oriented analysis extending [Melbourne Baseball Performance Analysis (Project 09)](../README.md). The case study uses a frozen set of 14 player-game batches from the 2026–27 VSBL Premier Division 1 season. It is a **training portfolio exercise**, not a live dashboard feature or an official club publication.

## Question

**Which Melbourne players merit attention based on the available batting/pitching rates, and how can sample-size qualifications prevent misleading rankings?**

Two small SQL reports answer the question using the same source season snapshot:

| Report | What it does | Rows |
| --- | --- | ---: |
| [Batting performance](batting_report.sql) | AVG, PA threshold, qualified-first sorting | 11 |
| [Pitching performance](pitching_report.sql) | Outs-based ERA/WHIP, qualification, qualified-first sorting | 10 |

## Key findings

- **9 qualified and 2 limited batters** appear among hitters with 20+ PA. **Joshua Hendricks** leads the qualified batting-average group at **.351** (13 H / 37 AB; 46 PA).
- **6 qualified and 4 limited pitchers** appear. **Angus Saggers** has the lowest ERA among the qualified pitchers (**3.12** in 8.2 IP), while **Taylor Perrett** has a much larger recorded workload (**30.1 IP**) and a better WHIP (**1.22 vs. 1.38**).
- The source has **15 batting records + 10 pitching records**, but **4 overlapping player names**, so there are **21 distinct names**, not 25 different players.

See the [coaching memo](coaching_memo.md) for interpretations, workload caveats, and a comparison of Perrett and Saggers. Rates are snapshot-specific and are not projections.

## Run locally

Use Python 3 (standard library only), a SQLite client, or DB Fiddle's SQLite mode:

1. Run [`setup.sql`](setup.sql) to create the batting/pitching tables and the provided innings-to-outs view.
2. Execute [`batting_report.sql`](batting_report.sql).
3. Execute [`pitching_report.sql`](pitching_report.sql).
4. Optionally run [`validation_checks.sql`](validation_checks.sql) for source totals, unique names, group counts, and the K/9 and BB/9 checks.
5. Compare the output with [`expected_outputs/batting_report.csv`](expected_outputs/batting_report.csv) and [`expected_outputs/pitching_report.csv`](expected_outputs/pitching_report.csv).

Automated self-check, from this directory:

```bash
python verify.py
```

This script runs both submitted queries in an in-memory SQLite database, compares their ordered outputs with the CSVs, and validates the frozen source totals and qualification counts.

## Methodology

- **Batting:** `ROUND(1.0 * hits / NULLIF(ab,0), 3)`; include players with `PA >= 20` and mark `QUALIFIED` at **28+ PA**.
- **Pitching:** First convert `.0`/`.1`/`.2` innings text into *outs* (e.g., `30.1 IP = 91 outs`), then use `ERA = 27*ER/outs`, `WHIP = 3*(H+BB)/outs`. `QUALIFIED` at **14+ outs**.
- Place qualified players before limited-sample players; rank batters by AVG descending and pitchers by ERA ascending.
- **The thresholds are analyst-defined for this dated exercise, not official VSBL qualification criteria.** The dataset is cumulative rather than a game-level or opponent-specific sample; [data limitations](DATA_NOTES.md) apply.

## Contents

```text
week10-capstone/
  README.md
  setup.sql
  batting_report.sql
  pitching_report.sql
  validation_checks.sql
  expected_outputs/
    batting_report.csv
    pitching_report.csv
    verification_checks.csv
  coaching_memo.md
  DATA_NOTES.md
  verify.py
```

## Learning provenance

The two analysis queries reproduce the **learner's submitted Week 10 Day 4 SQL** (graded **19/20** using **References**). Earlier training included AI coaching; the source setup, automated verification, and documentation/presentation were AI-assisted. This project demonstrates reproducible SQL and baseball-aware interpretation, not independent production deployment or a new certification. See the [parent Project 09](../README.md) for broader source reconciliation and earlier historical notes.

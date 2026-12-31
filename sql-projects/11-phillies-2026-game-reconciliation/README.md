# Philadelphia Phillies 2026 Game Results & Data Reconciliation

**SQL Portfolio Project | Intermediate–Advanced | SQLite**

## Project Overview

This project focuses on reconciling imported baseball game results against a historical reference dataset and analyzing the Philadelphia Phillies' performance during the opening portion of the 2026 MLB regular season.

The project simulates a hypothetical Data Operations Analyst assignment in which a newly imported game-results feed must be validated before its statistics can be distributed to Baseball Operations personnel.

**This is an independent, hypothetical portfolio project and was not performed as an official assignment for the Philadelphia Phillies, Major League Baseball, or any affiliated organization.**

All historical baseball information used in this project was obtained from publicly accessible sources available to the general public. No confidential, proprietary, internal, employee-only, or otherwise restricted MLB information was utilized.

The database contains 59 Phillies game results covering March 26 through May 31, 2026, along with a simulated import feed containing intentionally introduced data discrepancies.

The goal was to identify data-quality issues, validate imported information, and independently summarize the team's monthly performance.

## Dataset Structure

The SQLite database contains three related tables:

| Table | Description |
| --- | --- |
| `official_results` | Historical Phillies game results sourced from public records |
| `import_staging` | Simulated imported results containing intentionally introduced data defects |
| `opponents` | Reference table containing opponent team codes and names |

An important consideration was the April 30 doubleheader. Two separate games took place on the same date, meaning games needed to be identified individually rather than grouped by date alone.

## Project Objectives

### Deliverable A – Game Data Reconciliation

Developed a SQL exception report comparing the historical reference results against the simulated import feed.

The investigation covered:

- Missing imported game records.
- Duplicate staging game identifiers.
- Missing essential values, including scores.
- Score discrepancies between historical and imported records.
- Opponent mismatches and invalid opponent codes.
- Venue discrepancies.

**Key Findings**

The reconciliation process identified six affected game identifiers:

1. **Duplicate staging game ID:** Game 29 appeared in two separate staging records, indicating a duplicated imported game identifier requiring investigation.
2. **Score discrepancy:** Game 17 against the Chicago Cubs (CHC) contained a mismatch between the historical reference and imported scores.
3. **Missing score:** Game 36 against the Athletics (ATH) was missing the Phillies' score in the imported feed.
4. **Missing game record:** Game 42 against the Boston Red Sox (BOS) was absent from the staging dataset entirely.
5. **Opponent mismatch:** Game 47 had an imported opponent designation that differed from the historical record, which identified the Pittsburgh Pirates (PIT).
6. **Venue mismatch:** Game 55 against the San Diego Padres (SDP) had an incorrect venue designation. The historical reference identified the game as away, while the imported record identified it as home.

These exceptions demonstrate inconsistencies involving duplicate identifiers, incomplete records, incorrect scores, opponent information, and venue designations.

Each discrepancy would require investigation and correction against the authoritative historical reference before the hypothetical imported data could be reliably used for operational reporting.

**Implementation note:** The submitted SQL [exception report](sql/01-reconciliation.sql) filters for venue mismatches, but does not yet display a dedicated venue-issue label or both sets of compared values side by side. The findings above identify the underlying issues after reviewing the affected rows. A production-ready iteration would improve those diagnostics.

### Deliverable B – Monthly Performance Analysis

Created a monthly performance report using the historical game results.

The report summarizes:

- Total games played.
- Wins and losses.
- Winning percentage.
- Total runs scored.
- Total runs allowed.
- Monthly run differential.

The analysis uses conditional aggregation to calculate wins and losses based on the recorded scores.

Monthly results are grouped using SQLite's `strftime()` function and sorted chronologically.

**Monthly Results**

| Month | Games | Wins | Losses | Win % | Run Differential |
| --- | ---: | ---: | ---: | ---: | ---: |
| March 2026 | 5 | 2 | 3 | 40.0% | -14 |
| April 2026 | 26 | 10 | 16 | 38.5% | -31 |
| May 2026 | 28 | 18 | 10 | 64.3% | +19 |
| **Total** | **59** | **30** | **29** | **50.8%** | **-26** |

### Deliverable C – Business Interpretation

Reviewed the reconciliation findings and assessed their potential impact on reporting accuracy and Baseball Operations.

The analysis highlighted how duplicate records, missing scores, incorrect opponents, and inaccurate venue information could affect performance statistics and produce misleading reports.

A limitation of the analysis is the reporting period, which covers only 59 of the 162 games in a standard MLB regular season, approximately 36.4%.

These findings represent an early-season snapshot and should not be generalized to the Phillies' entire 2026 season.

## SQL Skills Demonstrated

This project provided practical experience with the following SQL concepts:

- `SELECT`, `WHERE`, and `ORDER BY`
- `LEFT JOIN` across related tables
- `CASE WHEN` conditional logic
- NULL identification and handling
- `GROUP BY` and `COUNT()`
- `SUM()` and conditional aggregation
- Correlated subqueries using `EXISTS`
- Combining exception reports using `UNION ALL`
- Date formatting using `strftime()`
- Calculated metrics using `ROUND()`
- Multi-table data reconciliation
- Duplicate identification and exception reporting
- Business-rule validation

## Tools Used

- **SQLite:** Database management and query execution.
- **SQL:** Data reconciliation, validation, aggregation, and statistical reporting.
- **GitHub:** Platform for portfolio documentation and reproducible project files.

## Data Sources & Limitations

The historical game results were compiled from publicly accessible records, including Baseball Almanac's 2026 Philadelphia Phillies schedule.

**Public source:** [Baseball Almanac — 2026 Philadelphia Phillies Schedule](https://www.baseball-almanac.com/teamstats/schedule.php?t=PHI&y=2026)

**Project Data Disclosure**

- This is a hypothetical, independently developed educational portfolio project.
- All historical baseball statistics were sourced from publicly accessible information.
- No internal MLB systems, employee-only databases, proprietary Statcast feeds, confidential materials, or employer-restricted information were accessed or used.
- The `import_staging` dataset is simulated, and its discrepancies were intentionally created for the exercise.
- The simulated dataset does not represent an actual production feed, operational incident, or known data-quality problem within MLB or the Philadelphia Phillies.
- The analysis covers March 26 through May 31, 2026, rather than the complete regular season.
- The sequential game identifiers and opponent lookup codes are exercise-local identifiers, not MLB-issued game or team IDs.

## Development Approach

The project combined independently developed SQL with targeted AI assistance during more advanced portions of the reconciliation assignment.

The monthly performance query was developed independently, with AI used for final review. The reconciliation query was independently initiated and expanded with AI assistance.

The project emphasized understanding the business requirements, executing queries against the provided SQLite database, reviewing output, and identifying areas for further improvement.

## Project Takeaways

This project helped develop my understanding of how SQL can be used beyond basic querying and reporting.

In particular, it demonstrated the importance of validating imported data against an authoritative reference before using that information for business reporting.

It also provided practical experience combining multiple SQL techniques to identify discrepancies, calculate performance metrics, and translate technical findings into meaningful business observations.

**The overall objective was not just to produce SQL queries, but to ensure the underlying data could be trusted before using it to support business decisions.**

## Reproducing the SQL Analysis

The project contains the [SQLite setup script](data/setup.sql), the [reconciliation query](sql/01-reconciliation.sql), the [monthly performance query](sql/02-monthly-performance.sql), and [detailed analyst findings](docs/analyst-findings.md).

From this project folder, with SQLite's command-line shell installed, run:

```bash
sqlite3 phillies_2026.db ".read data/setup.sql"
sqlite3 -header -column phillies_2026.db ".read sql/01-reconciliation.sql"
sqlite3 -header -column phillies_2026.db ".read sql/02-monthly-performance.sql"
```

The setup script recreates the three project tables, so use a new database file rather than an existing database containing important work.

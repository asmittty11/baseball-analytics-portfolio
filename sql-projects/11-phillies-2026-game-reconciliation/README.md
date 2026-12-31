# Philadelphia Phillies 2026 - Game Results & Data Reconciliation

**SQL Portfolio Case Study · SQLite · Intermediate–Advanced**

## Project Overview

This is an **independent, hypothetical Data Operations Analyst project**, not an official assignment or work product of the Philadelphia Phillies, Major League Baseball, or any affiliated employer.

The scenario: before sending results to a hypothetical baseball operations team, validate an imported game-results feed against a historical reference and create a monthly team-performance report. The project includes **59 Phillies games from March 26 through May 31, 2026**, rather than the full regular season.

**Data Disclosure:** All historical baseball information used here comes from **publicly accessible sources available to everyone**. No employee-only, confidential, proprietary, internal MLB systems, restricted Statcast feeds, or employer-owned datasets were accessed or used. The `import_staging` feed and its defects are **entirely simulated for this exercise**; they are not evidence of real MLB or Phillies production-data problems.

## Source, Scope and Dataset

- **Public reference:** [Baseball Almanac — 2026 Philadelphia Phillies schedule/results](https://www.baseball-almanac.com/teamstats/schedule.php?t=PHI&y=2026).
- **Historical period:** March 26–May 31, 2026 (59 of 162 scheduled games, about 36.4%).
- **Simulation:** `import_staging` is a deliberately modified, incomplete copy of the historical records.
- **Identifiers:** `game_no` is a sequential, exercise-local key; opponent codes are exercise-local lookup keys, **not official MLB IDs**.
- **Doubleheader:** April 30 contains two distinct games. Date alone is not a unique game identifier.

| Table | Purpose |
| --- | --- |
| `official_results` | Historical Phillies game scores, opponents, dates and home/away status |
| `import_staging` | Hypothetical incoming results with intentionally seeded errors |
| `opponents` | Team-code/name lookup |

## Objectives and Methods

### A. Source-To-Staging Reconciliation

Compare the historical reference with the simulated import to identify missing records, duplicate imported game identifiers, missing values and conflicts in scores, opponents or venues.

The submitted exception query uses `LEFT JOIN`, `CASE`, `EXISTS` and `UNION ALL` to find potential problems. The query is preserved in [sql/01-reconciliation.sql](sql/01-reconciliation.sql).

**Identified Exceptions:**

| Game # | Issue |
| ---: | --- |
| 17 | Imported score differs from the historical Cubs result |
| 29 | One game identifier appears in two staging rows |
| 36 | Missing Phillies score in the simulated feed (Athletics) |
| 42 | Entire Boston Red Sox game absent from staging |
| 47 | Imported opponent differs from the historical Pittsburgh Pirates record |
| 55 | Home/away venue differs for the San Diego Padres game |

**Query limitation:** The submitted exception report detects game 55 through its filter but does not give venue mismatches a distinct output label. It also describes a fully missing staging game with generic missing-field statuses. The findings table above includes manual interpretation of those rows; a production-ready next iteration would include explicit issue codes and both source and staging values side by side.

### B. Monthly Performance Reporting

Calculate games played, wins, losses, winning percentage (0–100), runs scored, runs allowed and run differential from the **historical reference** rather than the defective import. See [sql/02-monthly-performance.sql](sql/02-monthly-performance.sql).

| Month | Games | Wins | Losses | Win % | Runs for | Runs against | Run diff. |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2026-03 | 5 | 2 | 3 | 40.0 | 17 | 31 | -14 |
| 2026-04 | 26 | 10 | 16 | 38.5 | 101 | 132 | -31 |
| 2026-05 | 28 | 18 | 10 | 64.3 | 112 | 93 | +19 |
| **Total** | **59** | **30** | **29** | **50.8** | **230** | **256** | **-26** |

The total winning percentage is based on the 59 combined games, not an average of monthly percentages.

### C. Business Interpretation

Duplicate game records can inflate counts; missing or incorrect scores can distort records and run differential; opponent and venue errors can undermine matchup/home-away reporting. Issues should be reviewed against the source before the simulated feed is used for analysis.

See [docs/analyst-findings.md](docs/analyst-findings.md) for the detailed findings.

## Reproduce the Project

Requires [SQLite](https://www.sqlite.org/download.html) and its command-line shell. All project files are text; there is no dependency on an employer-owned system or prebuilt binary database.

From this project's directory:

```bash
sqlite3 phillies_2026.db ".read data/setup.sql"
sqlite3 -header -column phillies_2026.db ".read sql/01-reconciliation.sql"
sqlite3 -header -column phillies_2026.db ".read sql/02-monthly-performance.sql"
```

The setup script drops/recreates the three project tables and seeds the public-result snapshot plus the synthetic test errors. Running the setup **replaces those tables** in the selected database; use a new project database rather than an existing production database.

## SQL Skills Demonstrated

- `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `COUNT`, `SUM`
- `LEFT JOIN` and lookup-table validation
- `CASE WHEN`, missing-value checks and conditional aggregation
- Correlated `EXISTS` for duplicate detection
- `UNION ALL` for combining exception reports
- `strftime()` date grouping, `ROUND()` and calculated percentages
- Source-to-staging reconciliation, descriptive reporting and business interpretation

## Development Approach and Limitations

The first reconciliation query was independently initiated and expanded using AI assistance for more advanced portions. The monthly performance query was independently developed and AI-reviewed. SQL output and known simulation scenarios were inspected; AI involvement is disclosed rather than presenting the work as fully unassisted.

This is a **historical-data training exercise** using a **synthetic error feed**, not an audit of a real organization's operational systems. It covers only 59 early-season games, no player-level or pitch-level data, and should not be interpreted as a full-season performance conclusion.

**Takeaway:** Trustworthy reporting depends on verifying source completeness and consistency, not just obtaining a plausible aggregate result.

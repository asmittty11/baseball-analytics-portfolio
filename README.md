# Allan Smith
### Data Operations · Analytics · Quality Assurance

I work in baseball data operations, supporting live-game statistical accuracy, troubleshooting, and staff training. My portfolio focuses on turning messy or limited data into reliable reporting, clear quality checks, and tools that people can actually use.

**[Explore the Live Baseball Analytics Dashboard ↗](https://asmittty11.github.io/melbourne-baseball-dashboard/)** &nbsp; | &nbsp; **[View the Dashboard Repository](https://github.com/asmittty11/melbourne-baseball-dashboard)** &nbsp; | &nbsp; **[Connect on LinkedIn](https://www.linkedin.com/in/allan-smith-iii/)**

---

## Featured Project

### Melbourne Baseball Club — Season Analytics & Advance Scouting

**2026–27 season · VSBL Premier Division 1, Australia · Ongoing**

A live, browser-based analytics and scouting dashboard supporting Melbourne Baseball Club. I compile available player and team statistics, build opponent scouting profiles, and produce coaching-oriented reports as games are completed and data are published.

| Explore | What you'll find |
| :--- | :--- |
| **[Interactive Dashboard ↗](https://asmittty11.github.io/melbourne-baseball-dashboard/)** | Filterable batting and pitching data, team and player trends, league standings and comparisons |
| **[Scouting & Performance Reports](https://asmittty11.github.io/melbourne-baseball-dashboard/)** | Matchup-specific advance scouting PDFs, weekly tendencies, coaching notes and archived analyses |
| **[Source Code & Methodology](https://github.com/asmittty11/melbourne-baseball-dashboard)** | Structured JSON data, reporting scripts, quality checks, manual update workflow and publication history |
| **[Archived Weekly Tendencies (Nov 25)](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/text_reports/Melbourne_Weekly_Season_Tendencies_2026-11-25.md)** | Dated 12-game tendencies snapshot, source limits and coaching observations; refer to the dashboard for current games |

**How it works:** GameDay player lines and official standings are checked and compiled into cumulative datasets. The website presents sortable records and linked reports, while GitHub Actions publish updated PDFs. Individual player-stat coverage can differ from official completed games; estimates, missing data and source discrepancies are explicitly identified. The project is updated manually, not through a live league API.

---

## SQL & Data Analytics Projects

| Project | Focus | Skills demonstrated |
| :--- | :--- | :--- |
| **[2026 Phillies Game Reconciliation & Monthly Performance](sql-projects/11-phillies-2026-game-reconciliation/README.md)** | Hypothetical public-data Phillies results audit against simulated import defects | SQLite, LEFT JOIN, EXISTS, UNION ALL, QA reconciliation, conditional aggregation |
| **[Melbourne Baseball Performance Analysis](sql-projects/09-melbourne-baseball-performance-analysis/README.md)** | Dated VSBL batting/pitching case study with independently reconciled club totals | SQLite, baseball IP-to-outs, ERA/WHIP, qualification, QC |
| **[VSBL Data Quality & Import Validation](sql-projects/10-vsbl-data-quality-import-validation/README.md)** | Source coverage, exceptions, historical import replay and readiness triage | CTEs, LEFT JOIN, CASE, conditional aggregation, NULL handling |
| **[Baseball Data Quality & SLA Monitoring](sql-projects/07-baseball-data-quality-sla/README.md)** | QC completion, backlog, SLA tracking and operator accountability | SQLite, aggregations, conditional metrics, reporting |
| **[Baseball Operations QC Dashboard](sql-projects/06-baseball-operations-qc-dashboard/README.md)** | Findings by league, operator and team, including unresolved priorities | Joins, grouping, CASE expressions, data validation |
| **[Goldcomb Goods — E-commerce Analysis](sql-projects/08-goldcomb-goods-case-study/README.md)** | Customers, refunds, revenue reconciliation and monthly trends | Business analysis, SQL, reconciliation |
| **[Game Operations Reporting](sql-projects/02-game-operations-reporting/operations_reporting.sql)** | League-level game summaries | Filtering, GROUP BY, summary metrics |
| **[Data Quality Validation](sql-projects/03-data-quality-validation/quality_checks.sql)** | Missing values and duplicate detection | Quality checks, exception reporting |
| **[Relational Database Joins](sql-projects/04-relational-database-joins/joins.sql)** | Comparing matching and unmatched records | INNER JOIN, LEFT JOIN |
| **[Baseball Data Exploration](sql-projects/01-baseball-data-exploration/exploration.sql)** | Foundational record exploration | SELECT, WHERE, ORDER BY |

### Reproducing the SQL work

For projects 01–04, run [the demonstration schema](documentation/demo_schema.sql) in SQLite before executing the query files. Larger case studies contain their own setup or documentation. Projects 09–10 use dated Melbourne/VSBL source-backed snapshots and training replay cases; project 11 uses publicly accessible 2026 Phillies results with a clearly labeled simulated staging feed. Earlier exercises use synthetic or attributed learning data. No proprietary MLB data are published.

---

## What I'm Building Toward

My work brings together a finance background, real-time baseball operations experience, and ongoing training in SQL, reporting and business intelligence. The goal is practical, defensible analytics: accurate inputs, repeatable processes, and outputs that help coaches or operations teams make decisions.

**[Live Dashboard](https://asmittty11.github.io/melbourne-baseball-dashboard/)** · **[GitHub Source](https://github.com/asmittty11/melbourne-baseball-dashboard)** · **[LinkedIn](https://www.linkedin.com/in/allan-smith-iii/)**

<sub>Melbourne's project grows throughout the 2026–27 season as source data become available. It is an independent analytics/scouting resource, not an official live VSBL statistics feed. No proprietary employer data are published.</sub>

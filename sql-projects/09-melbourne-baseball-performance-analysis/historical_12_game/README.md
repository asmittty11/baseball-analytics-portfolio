# Melbourne Baseball Club — SQL Performance Analytics

**Portfolio draft · 2026–27 VSBL Premier Division 1 · Source cutoff: November 25, 2026**

A reproducible SQLite case study using real, publicly shared cumulative Melbourne Baseball Club batting and pitching statistics. The objective is to calculate useful player performance rates while demonstrating independent data-quality and reconciliation checks. This is a frozen teaching/portfolio snapshot, **not the current live-season leaderboard**.

## Original source and project

- [Melbourne Baseball Analytics & Scouting Dashboard](https://asmittty11.github.io/melbourne-baseball-dashboard/)
- [Original 12-game structured data snapshot](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_game12_snapshot.json)
- [Original source repository and reporting methodology](https://github.com/asmittty11/melbourne-baseball-dashboard)

The source identifies **12 official games and 12 supplied player-stat batches** through the November 24, 2026 Malvern game. The separate TEAM TOTAL is a comparison reference, not an additional player.

## Files

| File | Purpose |
| --- | --- |
| `setup.sql` | Creates and populates SQLite batting/pitching tables from the frozen public cumulative snapshot. |
| `batting_analysis.sql` | Calculates AVG and estimated OPS and labels AVG-qualified hitters. |
| `pitching_analysis.sql` | Converts baseball IP notation to outs, calculates ERA/WHIP, and flags ERA qualification. |
| `validation_checks.sql` | Reconciles individual counting totals with separately published team totals and checks IP notation. |
| `DATA_NOTES.md` | Methodology, known data caveats, and interpretation cautions. |

## Run locally / in DB Fiddle

Use **SQLite**. In the SQLite command-line interface, execute:

```text
.read setup.sql
.read batting_analysis.sql
.read pitching_analysis.sql
.read validation_checks.sql
```

In DB Fiddle, paste `setup.sql` into schema setup and paste each analysis/validation query into the query pane separately. No external database is required.

## Expected validation results

| Check | Expected |
| --- | --- |
| Batting | 15 player rows; 395 PA, 329 AB, 84 H, 15 2B, 2 3B, 7 HR, 49 BB, 77 SO; `PASS` |
| Pitching | 9 pitcher rows; 250 outs (83.1 IP), 127 H, 52 BB, 79 SO, 79 ER; `PASS` |
| Team ERA / WHIP | 8.53 ERA; 2.15 WHIP |
| Invalid IP remainder | 0 rows |

The computed team rates use combined counting statistics, **not averages of individual player rates**.

## What the analysis demonstrates

- Baseball-specific SQL calculations, including `CASE`, `NULLIF`, `ROUND`, and CTEs.
- Source reconciliation and avoiding double-counting separate TEAM TOTAL rows.
- Qualification flags for incomplete samples and cautious interpretation of estimated offensive rates.
- Applying query logic to a practical scouting/reporting workflow.

## Work provenance

This project was developed through a human/AI-assisted SQL learning workflow. The initial batting exercise contained a total-bases multiplier error, which was identified, corrected, and validated. The pitching query was substantially AI-constructed and checked against the published cumulative statistics. The validation checks and repository packaging are AI-assisted drafts intended for review and ongoing improvement. This is not presented as independently written production software.

**Status:** Draft for review; not yet published to the GitHub portfolio or deployed to the live Melbourne dashboard.

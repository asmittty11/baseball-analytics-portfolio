# Project 09 — Source rules and validation limits

## Snapshot identity
- Main dataset: `data/league_stats.json`, compiled **2026-12-06**, 14 supplied Melbourne player-game batches through **2026-12-05**. Official full-league ladder: `data/official_ladder_20261206.json`, dated **2026-12-06**.
- Historical learning baseline: `data/melbourne_game12_snapshot.json`, metadata `asOf=2026-11-25`, through November 24 game 12 (5-6-1, 12 official/12 player-stat batches).
- The main 14-game setup is frozen as of this review. Files hosted by the upstream repository may be updated later.

## Definitions
- Batting source rows include 15 players plus one standalone TEAM TOTAL. H includes extra-base hits; **total bases = H + 2B + 2×3B + 3×HR**, not H + 2×2B + 3×3B + 4×HR.
- AVG = H/AB; SLG=TB/AB; **estimated** OBP=(H+BB)/(AB+BB); estimated OPS=estimated OBP+SLG. Historical HBP, SF, CI fields are incomplete, so don't present these estimates as official OBP/OPS.
- Batting AVG qualification is two plate appearances per official team game: **28 PA** at 14 games. No extra asterisk is assigned to OPS.
- Source `SB` blanks and `·` placeholders mean unknown, stored as SQL NULL. Do not equate with verified zero. Original source batting-handedness blanks also remain SQL NULL.
- Baseball pitching innings `.1` and `.2` are **outs**, not decimal tenths. `96.1 IP` = **289 outs**. ERA = 27×ER/outs; WHIP = 3×(H+BB)/outs. Minimum ERA qualification: **14 outs** at 14 official games. Historical presentation used qualification asterisks for AVG and ERA only; this SQL reports qualification in separate columns.
- Team total rates must be derived from combined counting statistics, never averages of individual rounded rates. TEAM TOTAL is an independent comparison row and must not be double-counted.

## Known issues carried forward, not repaired
- Historical Game 8 Sandringham / Taylor Perrett pitching fields were interpreted provisionally without complete headers; verify against the headed original box.
- Player PA/sacrifice-bunt conflicts on historical Zak Skinner and Lennard Pietersz lines remain caveated. A source all-zero `Kent Ethan` row was not silently merged into William Kent.
- Team-level counting-stat reconciliation does **not** prove that player identities, scoring events or historical rate estimates are error-free.
- The current source data and calculations are based on public club-supplied/GameDay transcriptions, not an independently audited official league feed.
- No individual game scores were inferred or invented from cumulative totals. The December 5 Cheltenham result was already counted in the official ladder when the team batch was imported.

## Reproducibility
`setup.sql` embeds a source-dated snapshot for use without network access. `validation_checks.sql` makes PASS/FAIL checks explicit. The `historical_12_game` folder contains an earlier teaching snapshot; run it in a **separate SQLite database** because its table names intentionally overlap with the main analysis.

# Source notes and analytical boundaries

## Frozen source

- Parent SQL Project 09: [`../setup.sql`](../setup.sql), Git blob SHA `1eae10ec2cc7c9f3345af5f71907464fb7cfb815` at the time this capstone was prepared.
- Public Melbourne dashboard original: [`data/league_stats.json`](https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/league_stats.json), **compiled December 6, 2026** in the frozen parent Project 09 snapshot; Melbourne player-game data through **December 5**.
- Official record at the frozen snapshot: **6–7–1** after 14 games. This report does not track later updates to the official ladder or new games.
- Only **individual** batting/pitching player records were copied; `TEAM TOTAL` rows were intentionally excluded to avoid double-counting.
- The source is public/club-provided data, not proprietary MLB employer data.

## Calculations

- Batting `AVG = H / AB`, rounded to three decimals. Report filter: `PA >= 20`. Sample label `QUALIFIED` for `PA >= 28`; otherwise `LIMITED`.
- Pitching IP notation represents innings and *outs*: `.0` = 0 outs, `.1` = 1 out, `.2` = 2 outs. `30.1` means `91` outs, **not 30.1 decimal innings**.
- `ERA = 27 * ER / outs`; `WHIP = 3 * (H + BB) / outs`, both rounded to two decimals. `QUALIFIED` when `outs >= 14`; otherwise `LIMITED`.
- `K/9 = 27 * SO / outs`; `BB/9 = 27 * BB / outs` for the supplemental interpretation.
- These thresholds are **exercise conventions**, not official league or MLB qualification rules. A threshold does not remove all small-sample uncertainty.
- `NULLIF(denominator, 0)` guards rate calculations. Missing source values must not silently become zero.

## Limits

- Source totals and scorer decisions may contain historical inconsistencies. This exercise checks calculations and agreement with its frozen parent SQL project, not every individual game.
- Batting AVG alone excludes walks, HBPs, and extra-base impact; historical HBP/SF data are incomplete, so no full OBP/OPS conclusions are presented.
- The supplied pitcher view calculates outs from text IP; it is intentionally a provided learning scaffold, not part of the graded SQL construction.
- Both tables can include the same player. The 21 distinct names across these tables do not certify an official or complete roster.
- No live API, production dashboard changes, or automatic updates are part of this case study.

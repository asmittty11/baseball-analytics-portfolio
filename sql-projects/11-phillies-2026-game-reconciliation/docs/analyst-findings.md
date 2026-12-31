# Deliverable C - Reconciliation findings

The comparison of the historical `official_results` table against the **simulated** `import_staging` feed identified the following issues:

1. **Duplicate staging game ID:** Game 29 appeared in two separate staging records. This is **one duplicated identifier**, represented by two rows.
2. **Score discrepancy:** Game 17 against the Chicago Cubs (CHC) had different imported and historical scores.
3. **Missing score:** Game 36 against the Athletics (ATH) lacked a Phillies score in staging.
4. **Missing game record:** Game 42 against the Boston Red Sox (BOS) was absent from staging altogether.
5. **Opponent mismatch:** The opponent code for game 47 differed from the historical Pittsburgh Pirates (PIT) reference.
6. **Venue mismatch:** Game 55 against the San Diego Padres (SDP) was away in the reference data but home in the simulated import.

These errors could distort game counts, win-loss records, run differential, opponent-based reports, or venue splits. A production process should resolve each exception against the authoritative source before publishing derived metrics.

The report covers **March 26–May 31, 2026 only**: 59 games, or about **36.4%** of a 162-game MLB regular season. Neither its game-performance observations nor the deliberately introduced staging errors should be generalized to the full 2026 season or a real MLB system.

**Project status:** Hypothetical educational/portfolio exercise based solely on publicly accessible historical baseball information and simulated defects. It was not performed for MLB, the Phillies, or an employer; no restricted or employee-only source data were used.

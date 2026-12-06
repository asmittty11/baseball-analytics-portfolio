# Project 09 — Verified SQLite outputs

Results generated directly from the package's standalone `setup.sql` using Python `sqlite3` on 2026-12-06. The data is a **frozen 14-game snapshot**, not a live feed. Each full output is also saved under `expected_outputs/` as CSV for easy comparison.

## Batting performance (15 individual players; sorted by estimated OPS)

| player | pa | ab | hits | avg | estimated_obp | slg | estimated_ops | avg_qualification |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Joshua Hendricks | 46 | 37 | 13 | 0.351 | 0.442 | 0.784 | 1.226 | Qualified |
| Zak Skinner | 21 | 15 | 5 | 0.333 | 0.5 | 0.6 | 1.1 | Limited |
| Oscar Hargreaves | 49 | 42 | 14 | 0.333 | 0.429 | 0.381 | 0.81 | Qualified |
| Lennard Pietersz | 32 | 29 | 10 | 0.345 | 0.387 | 0.379 | 0.766 | Qualified |
| Blake Mitchell | 59 | 46 | 10 | 0.217 | 0.379 | 0.37 | 0.749 | Qualified |
| Ben Aslett | 30 | 21 | 5 | 0.238 | 0.36 | 0.381 | 0.741 | Qualified |
| Joey White | 3 | 3 | 1 | 0.333 | 0.333 | 0.333 | 0.667 | Limited |
| Lachlan Brennan | 27 | 24 | 6 | 0.25 | 0.333 | 0.333 | 0.667 | Limited |
| Lochlann O'Connor | 52 | 46 | 10 | 0.217 | 0.294 | 0.326 | 0.62 | Qualified |
| Wade Mcconnon | 52 | 43 | 10 | 0.233 | 0.327 | 0.256 | 0.582 | Qualified |
| Harvey Chinn | 47 | 43 | 10 | 0.233 | 0.298 | 0.279 | 0.577 | Qualified |
| William Kent | 46 | 40 | 7 | 0.175 | 0.267 | 0.25 | 0.517 | Qualified |
| Angus Saggers | 1 | 1 | 0 | 0.0 | 0.0 | 0.0 | 0.0 | Limited |
| Taylor Perrett | 2 | 1 | 0 | 0.0 | 0.0 | 0.0 | 0.0 | Limited |
| Zachary Dawes | 1 | 1 | 0 | 0.0 | 0.0 | 0.0 | 0.0 | Limited |

## Pitching performance (10 individual pitchers; qualified first, ERA ascending)

| player | ip | outs_recorded | era | whip | era_qualification |
| --- | --- | --- | --- | --- | --- |
| Angus Saggers | 8.2 | 26 | 3.12 | 1.38 | Qualified |
| Taylor Perrett | 30.1 | 91 | 4.15 | 1.22 | Qualified |
| Joey White | 24.1 | 73 | 7.4 | 2.1 | Qualified |
| Max Saggers | 9.2 | 29 | 12.1 | 2.9 | Qualified |
| Charles Chislett | 12.0 | 36 | 15.0 | 3.08 | Qualified |
| Simon Fitzmaurice | 6.1 | 19 | 15.63 | 2.84 | Qualified |
| Blake Mitchell | 0.2 | 2 | 0.0 | 1.5 | Limited |
| Kurtis Smith | 2.0 | 6 | 0.0 | 1.0 | Limited |
| Christian Caminiti | 1.1 | 4 | 20.25 | 3.75 | Limited |
| Henry Mcintyre | 1.0 | 3 | 27.0 | 9.0 | Limited |

## Independent reconciliations

### Check 1: Batting counting-stat reconciliation

| n_players | pa | ab | hits | doubles | triples | hr | bb | so | batting_reconciliation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 15 | 468 | 392 | 101 | 19 | 3 | 7 | 59 | 95 | PASS |

### Check 2: Pitching and team-rate reconciliation

| n_pitchers | n_outs | h | bb | so | er | team_era | team_whip | pitching_reconciliation |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 10 | 289 | 141 | 59 | 84 | 87 | 8.13 | 2.08 | PASS |

### Check 3: Invalid baseball innings notation

**0 rows returned** (expected).

### Check 4: Published-vs-calculated player ERA/WHIP discrepancies

**0 rows returned** (expected).

### Check 5: Official game/record snapshot consistency

| official_ladder_as_of | source_compiled_as_of | official_games | supplied_player_game_batches | wins | losses | ties | runs_for | runs_against | snapshot_metadata_check |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-12-06 | 2026-12-06 | 14 | 14 | 6 | 7 | 1 | 83 | 99 | PASS |

### Scope clarification

`PASS` certifies **internal agreement among these source-transcribed counting columns**, not the absence of all scoring/identity errors, official statistics status, or historical OBP/OPS incompleteness. Historical 12-game baseline has separate SQL and rates.

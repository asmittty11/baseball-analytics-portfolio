# Project 10 — Verified outputs for dated Week 9 cases

Each report was executed against the included `setup.sql` in SQLite on 2026-12-06. **These are frozen historical learning/test scenarios**, not continuously updated VSBL statistics. CSV copies are in `expected_outputs/`.

## Day 1 — 16-team coverage, official 2026-12-02 ladder

**16 rows**

| team | ladder_position | official_games | player_batches | missing_batches | coverage_pct | coverage_status |
| --- | --- | --- | --- | --- | --- | --- |
| Doncaster | 13 | 14 | 5 | 9 | 35.7 | PARTIAL |
| Moorabbin | 2 | 12 | 6 | 6 | 50.0 | PARTIAL |
| Sandringham | 7 | 12 | 6 | 6 | 50.0 | PARTIAL |
| Sunshine | 5 | 12 | 6 | 6 | 50.0 | PARTIAL |
| Waverley | 1 | 10 | 5 | 5 | 50.0 | PARTIAL |
| Malvern | 4 | 13 | 9 | 4 | 69.2 | PARTIAL |
| Werribee | 15 | 12 | 9 | 3 | 75.0 | PARTIAL |
| Fitzroy | 12 | 12 | 11 | 1 | 91.7 | PARTIAL |
| Melbourne | 10 | 13 | 12 | 1 | 92.3 | PARTIAL |
| Blackburn | 9 | 11 |  |  |  | UNVERIFIED |
| Cheltenham | 11 | 13 |  |  |  | UNVERIFIED |
| Essendon | 6 | 12 |  |  |  | UNVERIFIED |
| Geelong | 3 | 13 |  |  |  | UNVERIFIED |
| Newport Premier 1 First Nine | 8 | 13 |  |  |  | UNVERIFIED |
| Upwey FTG | 16 | 11 |  |  |  | UNVERIFIED |
| Williamstown | 14 | 13 |  |  |  | UNVERIFIED |

## Day 2 — historical QC exception log

**9 rows**

| check_id | team | source_window | metric | observed_value | reference_value | delta | exception_status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 6 | Malvern | Historical 9 games | Pitching runs vs official runs allowed | 28 | 23 | 5 | MISMATCH |
| 5 | Fitzroy | Historical 11 games | Pitching runs vs official runs allowed | 60 | 62 | -2 | MISMATCH |
| 8 | Werribee | Batch D Trent Pantalleresco | Earned runs vs runs allowed | 16 | 14 | 2 | INVALID_VALUE |
| 4 | Fitzroy | Historical 11 games | Batting runs vs official runs | 49 | 48 | 1 | MISMATCH |
| 7 | Werribee | Batch C Jimmy Bent | Hits vs listed hit types | 1 | 2 | -1 | MISMATCH |
| 9 | Werribee | Batch G Cooper Bishop-Worn | Plate appearances vs components | 5 | 6 | -1 | MISMATCH |
| 10 | Werribee | Batch G Tevz Gantar | Plate appearances vs components | 5 | 6 | -1 | MISMATCH |
| 12 | Fitzroy | Latest Melbourne game | Batting runs in missing box |  | 10 |  | SOURCE_MISSING |
| 11 | Melbourne | Latest Fitzroy game | Batting runs in missing box |  | 3 |  | SOURCE_MISSING |

## Day 3 — pre-Game13 ledger replay; Dec5 Cheltenham hypothetical candidate

**5 rows**

| candidate_id | game_date | opponent | event_status | official_result_counted | box_available | is_simulation | import_action |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 2026-12-01 | Fitzroy | COMPLETED | 1 | 1 | 0 | READY_STATS_ONLY |
| 2 | 2026-11-24 | Malvern | COMPLETED | 1 | 1 | 0 | SKIP_DUPLICATE |
| 3 | 2026-11-28 | Werribee | RAINOUT | 0 | 0 | 0 | SKIP_NO_GAME |
| 4 | 2026-12-05 | Cheltenham | SCHEDULED | 0 | 0 | 0 | WAIT_RESULT |
| 5 | 2026-12-05 | Cheltenham | COMPLETED | 1 | 0 | 1 | WAIT_BOX |

## Day 4 — selected eight-team historical readiness snapshot

**8 rows**

| team | official_games | player_batches | missing_batches | coverage_pct | open_blockers | open_reviews | review_status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Malvern | 13 | 9 | 4 | 69.2 | 1 | 0 | HOLD_QC |
| Werribee | 12 | 9 | 3 | 75.0 | 1 | 1 | HOLD_QC |
| Doncaster | 14 | 5 | 9 | 35.7 | 0 | 0 | PARTIAL |
| Waverley | 10 | 5 | 5 | 50.0 | 0 | 0 | PARTIAL |
| Cheltenham | 13 | 12 | 1 | 92.3 | 0 | 1 | PARTIAL |
| Fitzroy | 12 | 11 | 1 | 91.7 | 0 | 2 | PARTIAL |
| Melbourne | 13 | 13 | 0 | 100.0 | 0 | 2 | REVIEW_QC |
| Geelong | 13 |  |  |  | 0 | 0 | UNVERIFIED |

## Input and control checks

### Validation check 1

| dataset | observed_rows | expected_rows | status |
| --- | --- | --- | --- |
| Day 1 ladder | 16 | 16 | PASS |
| Day 1 coverage | 9 | 9 | PASS |
| Day 2 QC checks | 12 | 12 | PASS |
| Day 3 imported | 4 | 4 | PASS |
| Day 3 queue | 5 | 5 | PASS |
| Day 4 coverage | 8 | 8 | PASS |
| Day 4 QC issues | 9 | 9 | PASS |

### Validation check 2

**0 rows returned** (expected).

### Validation check 3

| team | closed_count |
| --- | --- |
| Cheltenham | 1 |

## As-of-date caution

- The Day 2 Melbourne Game13 `SOURCE_MISSING` observation reflects **Dec 2** only. The Melbourne player box was received **Dec 4**; the newest inspected data includes **Game14** on **Dec5**.
- Day 3's `READY_STATS_ONLY` for Game13 is correct **only in the replay ledger**; the real club source has imported Game13 and Game14.
- Day 4's Melbourne **13/13** is frozen from the **Dec 4/5 training snapshot**. As of the inspected Dec6 source, Melbourne is **14/14**, 6–7–1.
- Passing coverage/QC checks are not permission to overwrite the official ladder or release unchecked scouting statistics.

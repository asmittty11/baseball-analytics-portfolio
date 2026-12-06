# Project 10 — Dated source windows and limitations

## IMPORTANT: multiple historical snapshots, NOT one live database

| Module | Snapshot/window actually modeled | Training state | Later source status at 2026-12-06 inspection |
|---|---|---|---|
| Day 1 coverage | Official ladder **2026-12-02**; nine separately documented earlier player-stat sample counts | Melbourne 13 official games, 12 player batches; 16-team league | Melbourne **14** games and **14** player batches after Dec 5 Cheltenham win |
| Day 2 exceptions | Malvern historic **9 games**; Fitzroy historic **11 games**; Werribee specific numbered boxes; missing Game13 box **as of Dec 2** | 3 passing controls, 6 MISMATCH, 1 INVALID_VALUE, 2 SOURCE_MISSING | Melbourne Game13 player box received Dec 4; Fitzroy **opponent** box not inferred; Dec 2 missing states must not be interpreted as current |
| Day 3 import | PRE-Game13 Melbourne import ledger and pre-Dec5 staged fixtures | Candidate 1 Fitzroy ready in historical replay; Malvern already imported; Werribee rainout; Cheltenham candidate 5 **simulation only** | Fitzroy Game13 AND Cheltenham Game14 already imported; Cheltenham Dec5 now completed. Running this replay against current database would classify differently |
| Day 4 readiness | Full league official ladder **2026-12-02**, selected 8-club coverage and QC notes viewed **Dec 5** | Melbourne 13/13 and 2 `REVIEW` warnings; 1 Cheltenham CLOSED demonstration item | Not a current league-wide audit: Melbourne 14/14; 2026-12-06 official ladder changed for some teams |

## Specific source cautions
- **Melbourne:** The historical Game 8 provisional pitching interpretation and Game 12 sacrifice/PA caveats remain in the source notes; a matching number of boxes and games does not certify each underlying player row. By December 6, 14/14 supplied player-game batches were represented in the main source.
- **Malvern:** Pitcher-recorded R=28 versus historical nine-game official RA=23, a **+5** difference. Do not compare 28 against a later 13/14-game official RA.
- **Fitzroy:** At the historical 11-game window, batting runs 49 versus reference 48 (+1); pitching runs 60 versus reference 62 (-2). A later 12-game official ladder is a different scope. The opponent box for the new Melbourne game remained unavailable in checked source notes.
- **Werribee:** An individually supplied batch shows 16 ER and 14 R for a pitcher (logically inconsistent); another shows one hit but one single and one double. These are transcription/source QC warnings, not arbitrarily corrected data.
- **Cheltenham:** A 12-batch source for 13 official games in the Day 4 *frozen window*; PA inconsistencies flagged. The earlier 44-singles typo for Declan Croker was corrected to 4 and is included as a **CLOSED training issue** to demonstrate filtering.
- **Geelong:** `NULL` in the selected sample-coverage table signifies *unverified documentation*, not zero available game boxes.
- **Doncaster/Waverley:** No open QC issues in the limited nine-issue exercise means **no issues in this selected log**, not a complete clearance.

## Source and modeling policies
- Day 1 table: 16 actual official teams, nine documented coverage counts; not all teams have verified player-stat data counts.
- Day 2 table: 12 **source-backed comparison records**. Passing controls ensure the query does not merely classify everything as a failure. Historical Melbourne source-missing Game13 observation was true before the Dec4 import and is intentionally retained as a dated test.
- Day 3 queue: 4 known events and one hypothetical Cheltenham game state. `is_simulation=1` distinguishes the made-up *workflow condition*, not a fabricated real score.
- Day 4 severity (`BLOCK` vs `REVIEW`) and resolution (`OPEN` vs `CLOSED`) are analyst-assigned training classifications, not imported from a production review queue. `HOLD_QC` signals follow-up before certification, not wholesale invalidation of all a team's statistical records.
- Game-batch count coverage is not a count of verified individual player rows. Historical missing games affect representativeness even when source observations are transcribed accurately.
- This is read-only SQL training; it **does not actually stage, insert, modify, reconcile or publish game records**. A production importer requires stable fixture keys, idempotency/uniqueness constraints, same-game box reconciliation, approval logs, and rollback.
- Statistical labels do not imply affiliation with, endorsement by, or certification from the official VSBL scorer.

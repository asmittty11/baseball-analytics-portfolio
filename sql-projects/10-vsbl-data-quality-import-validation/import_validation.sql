-- Day 3: REPLAY of pre-Dec4 ledger (not the current live import state).
-- Dec 5 Cheltenham candidate 5 is SIMULATED. Day 3 correction:
-- box_available=0 is missing, distinct from IS NULL.
-- READY_STATS_ONLY is a pre-import review state, never an INSERT.
SELECT q.candidate_id,q.game_date,q.opponent,q.event_status,
       q.official_result_counted,q.box_available,q.is_simulation,
       CASE WHEN l.game_no IS NOT NULL THEN 'SKIP_DUPLICATE'
            WHEN q.event_status='RAINOUT' THEN 'SKIP_NO_GAME'
            WHEN q.event_status='SCHEDULED' THEN 'WAIT_RESULT'
            WHEN q.event_status='COMPLETED' AND q.box_available=0
              THEN 'WAIT_BOX'
            WHEN q.event_status='COMPLETED' AND q.box_available=1
                 AND q.official_result_counted=0 THEN 'REVIEW_OFFICIAL'
            WHEN q.event_status='COMPLETED' AND q.box_available=1
                 AND q.official_result_counted=1 THEN 'READY_STATS_ONLY'
            ELSE 'REVIEW' END AS import_action
FROM melbourne_import_queue_w9d3 AS q
LEFT JOIN melbourne_import_ledger_w9d3 AS l
  ON q.game_date=l.game_date AND q.opponent=l.opponent
ORDER BY q.candidate_id ASC;

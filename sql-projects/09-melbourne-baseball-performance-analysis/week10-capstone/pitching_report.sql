-- Week 10, Day 4: learner's submitted pitching query (References).
-- outs_recorded is supplied by the view in setup.sql; do not divide by IP text.
-- Qualify pitchers at >=14 outs (analyst-defined for this exercise).
SELECT player, ip, outs_recorded, ROUND((27.0 * earned_runs) / NULLIF(outs_recorded, 0), 2) AS era, ROUND((3.0 * (hits_allowed + walks)) / NULLIF(outs_recorded, 0), 2) AS whip, CASE WHEN outs_recorded >= 14 THEN 'QUALIFIED' ELSE 'LIMITED' END AS sample_status
FROM melbourne_pitching_outs_w10d4
ORDER BY CASE WHEN outs_recorded >= 14 THEN 1 ELSE 2 END ASC,
era ASC, player ASC;

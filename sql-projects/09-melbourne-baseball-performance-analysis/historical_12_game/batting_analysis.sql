-- Batting analysis from cumulative 2026-11-25 snapshot.
-- AVG = H / AB, SLG = [H + 2B + 2(3B) + 3(HR)] / AB.
-- Estimated OBP = (H + BB) / (AB + BB); historical HBP, SF and CI incomplete.
-- AVG qualification: >= 2 PA per 12 official Melbourne games => 24 PA.
-- Exclude independent TEAM TOTAL record to avoid double counting.
SELECT
  player, pa, ab, hits,
  ROUND(1.0 * hits / NULLIF(ab, 0), 3) AS avg,
  ROUND(
    1.0 * (hits + bb) / NULLIF(ab + bb, 0)
    + 1.0 * (hits + doubles + 2 * triples + 3 * hr) / NULLIF(ab, 0),
    3
  ) AS estimated_ops,
  CASE WHEN pa >= 24 THEN 'Qualified' ELSE 'Limited' END AS avg_qualification
FROM melbourne_batting
WHERE is_team_total = 0
ORDER BY estimated_ops DESC, player ASC;

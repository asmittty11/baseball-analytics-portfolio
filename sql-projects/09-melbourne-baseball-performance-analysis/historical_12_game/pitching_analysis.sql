-- IP uses baseball innings notation, not decimal fractions.
-- e.g., 25.1 IP = 25 innings and 1 out = 76 total outs.
-- ERA qualification: >= 1 out per 12 official team games => 12 outs.
WITH pitcher_stats AS (
  SELECT
    player, ip, h, bb, so, er,
    CAST(SUBSTR(ip, 1, INSTR(ip, '.') - 1) AS INTEGER) * 3
      + CAST(SUBSTR(ip, INSTR(ip, '.') + 1) AS INTEGER) AS outs_recorded
  FROM melbourne_pitching
  WHERE is_team_total = 0
)
SELECT
  player, ip, outs_recorded,
  ROUND(27.0 * er / NULLIF(outs_recorded, 0), 2) AS era,
  ROUND(3.0 * (h + bb) / NULLIF(outs_recorded, 0), 2) AS whip,
  CASE WHEN outs_recorded >= 12 THEN 'Qualified' ELSE 'Limited' END AS era_qualification
FROM pitcher_stats
ORDER BY era ASC, player ASC;

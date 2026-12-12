-- Week 10 Day 4: read-only independent validation, not part of the learner's two graded queries.
-- Check 1: source table record counts and source-reported totals.
SELECT
  (SELECT COUNT(*) FROM melbourne_batting_w10d4) AS batting_rows,
  (SELECT COUNT(*) FROM melbourne_pitching_w10d4) AS pitching_rows,
  (SELECT SUM(pa) FROM melbourne_batting_w10d4) AS batting_pa,
  (SELECT SUM(ab) FROM melbourne_batting_w10d4) AS batting_ab,
  (SELECT SUM(hits) FROM melbourne_batting_w10d4) AS batting_hits,
  (SELECT SUM(outs_recorded) FROM melbourne_pitching_outs_w10d4) AS pitching_outs,
  (SELECT SUM(hits_allowed) FROM melbourne_pitching_w10d4) AS hits_allowed,
  (SELECT SUM(walks) FROM melbourne_pitching_w10d4) AS walks_allowed,
  (SELECT SUM(earned_runs) FROM melbourne_pitching_w10d4) AS earned_runs;

-- Check 2: number of players appearing in each statistical source and together.
SELECT
  (SELECT COUNT(DISTINCT player) FROM melbourne_batting_w10d4) AS batting_players,
  (SELECT COUNT(DISTINCT player) FROM melbourne_pitching_w10d4) AS pitching_players,
  (SELECT COUNT(*) FROM melbourne_pitching_w10d4 AS p
      INNER JOIN melbourne_batting_w10d4 AS b ON p.player = b.player) AS players_in_both,
  (SELECT COUNT(*) FROM (
      SELECT player FROM melbourne_batting_w10d4
      UNION
      SELECT player FROM melbourne_pitching_w10d4)) AS unique_players;

-- Check 3: qualified vs limited player samples in the capstone's definitions.
SELECT 'batting' AS report,
       SUM(CASE WHEN pa >= 28 THEN 1 ELSE 0 END) AS qualified,
       SUM(CASE WHEN pa BETWEEN 20 AND 27 THEN 1 ELSE 0 END) AS limited,
       SUM(CASE WHEN pa >= 20 THEN 1 ELSE 0 END) AS reported
FROM melbourne_batting_w10d4
UNION ALL
SELECT 'pitching' AS report,
       SUM(CASE WHEN outs_recorded >= 14 THEN 1 ELSE 0 END) AS qualified,
       SUM(CASE WHEN outs_recorded < 14 THEN 1 ELSE 0 END) AS limited,
       COUNT(*) AS reported
FROM melbourne_pitching_outs_w10d4;

-- Check 4: strikeouts and walks per nine innings; arithmetic validation only.
SELECT player, ip, strikeouts, walks, outs_recorded,
       ROUND(27.0 * strikeouts / NULLIF(outs_recorded,0),2) AS k_per_9,
       ROUND(27.0 * walks / NULLIF(outs_recorded,0),2) AS bb_per_9
FROM melbourne_pitching_outs_w10d4
WHERE player IN ('Taylor Perrett', 'Angus Saggers', 'Max Saggers')
ORDER BY player ASC;

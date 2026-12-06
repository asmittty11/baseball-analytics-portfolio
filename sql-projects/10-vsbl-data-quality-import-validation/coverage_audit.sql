-- Day 1, 2026-12-02 frozen ladder and supplied coverage counts.
-- NULL means sample count NOT VERIFIED (do not coerce to 0).
SELECT l.team, l.ladder_position, l.official_games,
       c.player_batches,
       l.official_games-c.player_batches AS missing_batches,
       ROUND(100.0*c.player_batches/NULLIF(l.official_games,0),1) AS coverage_pct,
       CASE WHEN c.player_batches IS NULL THEN 'UNVERIFIED'
            WHEN c.player_batches>l.official_games THEN 'REVIEW'
            WHEN c.player_batches=l.official_games THEN 'COUNT MATCH'
            ELSE 'PARTIAL' END AS coverage_status
FROM vsbl_official_ladder_w9d1 AS l
LEFT JOIN vsbl_stat_coverage_w9d1 AS c ON l.team=c.team
ORDER BY missing_batches DESC,l.team ASC;

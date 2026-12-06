-- Day 4 final capstone: selected 8 teams, not all 16 VSBL clubs.
-- Only resolution_status = 'OPEN' contributes to unresolved counts.
-- BLOCK/REVIEW are PROPOSED learning-workflow priorities, not official rulings.
WITH issue_counts AS (
 SELECT team,
        SUM(CASE WHEN severity='BLOCK' AND resolution_status='OPEN'
                 THEN 1 ELSE 0 END) AS open_blockers,
        SUM(CASE WHEN severity='REVIEW' AND resolution_status='OPEN'
                 THEN 1 ELSE 0 END) AS open_reviews
 FROM vsbl_qc_issues_w9d4
 GROUP BY team
), coverage_metrics AS (
 SELECT c.team,c.official_games,c.player_batches,
        c.official_games-c.player_batches AS missing_batches,
        ROUND(100.0*c.player_batches/NULLIF(c.official_games,0),1) AS coverage_pct,
        COALESCE(i.open_blockers,0) AS open_blockers,
        COALESCE(i.open_reviews,0) AS open_reviews
 FROM vsbl_coverage_w9d4 AS c
 LEFT JOIN issue_counts AS i ON c.team=i.team
), readiness_report AS (
 SELECT *,
        CASE WHEN player_batches IS NULL THEN 'UNVERIFIED'
             WHEN open_blockers>=1 THEN 'HOLD_QC'
             WHEN missing_batches>0 THEN 'PARTIAL'
             WHEN open_reviews>=1 THEN 'REVIEW_QC'
             ELSE 'COUNT_MATCH' END AS review_status
 FROM coverage_metrics
)
SELECT team,official_games,player_batches,missing_batches,coverage_pct,
       open_blockers,open_reviews,review_status
FROM readiness_report
ORDER BY open_blockers DESC,missing_batches DESC,team ASC;

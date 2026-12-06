-- Project 09: batting rates, 14 official games -> qualified AVG >= 28 PA.
-- Estimated OBP=(H+BB)/(AB+BB); HBP, SF, CI not completely captured.
-- SLG total bases = H + 2B + 2*(3B) + 3*(HR).
-- OPS is estimated. Source SB blanks are NULL, not 0.
SELECT
    b.player, b.pa, b.ab, b.hits,
    ROUND(1.0*b.hits/NULLIF(b.ab,0),3) AS avg,
    ROUND(1.0*(b.hits+b.bb)/NULLIF(b.ab+b.bb,0),3) AS estimated_obp,
    ROUND(1.0*(b.hits+b.doubles+2*b.triples+3*b.hr)/NULLIF(b.ab,0),3) AS slg,
    ROUND(
      1.0*(b.hits+b.bb)/NULLIF(b.ab+b.bb,0)
      + 1.0*(b.hits+b.doubles+2*b.triples+3*b.hr)/NULLIF(b.ab,0),3
    ) AS estimated_ops,
    CASE WHEN b.pa >= (SELECT 2*official_games FROM snapshot_context)
         THEN 'Qualified' ELSE 'Limited' END AS avg_qualification
FROM melbourne_batting AS b
WHERE b.is_team_total=0
ORDER BY estimated_ops DESC, b.player ASC;

-- Project 09: baseball innings are TEXT; 30.1 = 30 innings + 1 out.
-- Outs = 3*whole innings + digit after decimal (allowed .0/.1/.2).
-- ERA = 27*ER/outs; WHIP = 3*(H+BB)/outs.
-- Team ERA qualification = 1 out per official game = 14 outs.
WITH pitcher_outs AS (
  SELECT player, ip, h, bb, so, er, published_era, published_whip,
         3*CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)
          + CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER) AS outs_recorded
  FROM melbourne_pitching
  WHERE is_team_total=0
)
SELECT player, ip, outs_recorded,
       ROUND(27.0*er/NULLIF(outs_recorded,0),2) AS era,
       ROUND(3.0*(h+bb)/NULLIF(outs_recorded,0),2) AS whip,
       CASE WHEN outs_recorded >= (SELECT official_games FROM snapshot_context)
            THEN 'Qualified' ELSE 'Limited' END AS era_qualification
FROM pitcher_outs
ORDER BY CASE WHEN outs_recorded >= (SELECT official_games FROM snapshot_context)
                  THEN 0 ELSE 1 END,
         era ASC, player ASC;

-- CHECK 1. Batting player counts must reconcile with independent TEAM TOTAL.
WITH players AS (
  SELECT COUNT(*) AS n_players, SUM(pa) AS pa, SUM(ab) AS ab,
         SUM(hits) AS hits, SUM(doubles) AS doubles,
         SUM(triples) AS triples, SUM(hr) AS hr, SUM(bb) AS bb,
         SUM(so) AS so
  FROM melbourne_batting WHERE is_team_total=0
), team AS (
  SELECT pa,ab,hits,doubles,triples,hr,bb,so
  FROM melbourne_batting WHERE is_team_total=1
)
SELECT p.*,
       CASE WHEN p.n_players=15 AND p.pa=t.pa AND p.ab=t.ab
             AND p.hits=t.hits AND p.doubles=t.doubles AND p.triples=t.triples
             AND p.hr=t.hr AND p.bb=t.bb AND p.so=t.so
            THEN 'PASS' ELSE 'FAIL' END AS batting_reconciliation
FROM players p CROSS JOIN team t;

-- CHECK 2. Pitching player totals vs TEAM TOTAL; recompute TEAM ERA and WHIP.
WITH outs AS (
  SELECT is_team_total, h,bb,so,er,
         3*CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)
          + CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER) AS n_outs
  FROM melbourne_pitching
), players AS (
  SELECT COUNT(*) n_pitchers, SUM(n_outs) n_outs,
         SUM(h) h, SUM(bb) bb, SUM(so) so, SUM(er) er
  FROM outs WHERE is_team_total=0
), team AS (
  SELECT n_outs, h, bb, so, er FROM outs WHERE is_team_total=1
)
SELECT p.n_pitchers, p.n_outs, p.h, p.bb, p.so, p.er,
       ROUND(27.0*p.er/NULLIF(p.n_outs,0),2) AS team_era,
       ROUND(3.0*(p.h+p.bb)/NULLIF(p.n_outs,0),2) AS team_whip,
       CASE WHEN p.n_pitchers=10 AND p.n_outs=t.n_outs
                  AND p.h=t.h AND p.bb=t.bb AND p.so=t.so AND p.er=t.er
                  AND ROUND(27.0*p.er/NULLIF(p.n_outs,0),2)=8.13
                  AND ROUND(3.0*(p.h+p.bb)/NULLIF(p.n_outs,0),2)=2.08
            THEN 'PASS' ELSE 'FAIL' END AS pitching_reconciliation
FROM players p CROSS JOIN team t;

-- CHECK 3. Invalid innings notation (zero rows expected).
SELECT player,ip FROM melbourne_pitching
WHERE is_team_total=0
  AND (INSTR(ip,'.')=0
    OR SUBSTR(ip,INSTR(ip,'.')+1) NOT IN ('0','1','2')
    OR (3*CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)
        + CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER))<=0);

-- CHECK 4. Published vs recomputed rounded player ERA / WHIP (zero rows expected).
WITH p AS (
 SELECT player,published_era,published_whip,h,bb,er,
        3*CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)
        +CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER) AS outs
 FROM melbourne_pitching WHERE is_team_total=0
)
SELECT player,published_era,published_whip,
       ROUND(27.0*er/NULLIF(outs,0),2) AS calculated_era,
       ROUND(3.0*(h+bb)/NULLIF(outs,0),2) AS calculated_whip
FROM p
WHERE ABS(ROUND(27.0*er/NULLIF(outs,0),2)-published_era)>0.01
   OR ABS(ROUND(3.0*(h+bb)/NULLIF(outs,0),2)-published_whip)>0.01;

-- CHECK 5. Counts and official record from the dated source metadata.
SELECT official_ladder_as_of,source_compiled_as_of,
       official_games,supplied_player_game_batches,
       wins,losses,ties,runs_for,runs_against,
       CASE WHEN official_games=14 AND supplied_player_game_batches=14
                 AND official_games=wins+losses+ties
                 AND wins=6 AND losses=7 AND ties=1
                 AND runs_for=83 AND runs_against=99
            THEN 'PASS' ELSE 'FAIL' END AS snapshot_metadata_check
FROM snapshot_context;

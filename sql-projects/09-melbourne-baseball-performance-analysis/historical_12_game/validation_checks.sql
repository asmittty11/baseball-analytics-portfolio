-- Validations are deliberately independent of individual player rate values.
-- Row counts and counting stats: one TEAM TOTAL row MUST NOT enter player sums.

-- CHECK 1: Batting counts must agree with the separately reported TEAM TOTAL.
WITH players AS (
  SELECT COUNT(*) AS n_players, SUM(pa) AS pa, SUM(ab) AS ab,
         SUM(hits) AS hits, SUM(doubles) AS doubles, SUM(triples) AS triples,
         SUM(hr) AS hr, SUM(bb) AS bb, SUM(so) AS so
  FROM melbourne_batting WHERE is_team_total = 0
), reported AS (
  SELECT pa,ab,hits,doubles,triples,hr,bb,so
  FROM melbourne_batting WHERE is_team_total = 1
)
SELECT p.n_players, p.pa, p.ab, p.hits, p.doubles, p.triples, p.hr, p.bb, p.so,
       CASE WHEN p.n_players = 15
         AND p.pa=r.pa AND p.ab=r.ab AND p.hits=r.hits
         AND p.doubles=r.doubles AND p.triples=r.triples
         AND p.hr=r.hr AND p.bb=r.bb AND p.so=r.so
       THEN 'PASS' ELSE 'FAIL' END AS batting_reconciliation
FROM players p CROSS JOIN reported r;

-- CHECK 2: Pitching counts and team ERA/WHIP recalculated from outs.
WITH raw AS (
  SELECT is_team_total, h, bb, so, er,
         CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)*3
         +CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER) AS outs
  FROM melbourne_pitching
), player_totals AS (
  SELECT COUNT(*) n_pitchers, SUM(outs) outs, SUM(h) h, SUM(bb) bb,
         SUM(so) so, SUM(er) er
  FROM raw WHERE is_team_total=0
), team_totals AS (
  SELECT outs,h,bb,so,er FROM raw WHERE is_team_total=1
)
SELECT p.n_pitchers,p.outs,p.h,p.bb,p.so,p.er,
       ROUND(27.0*p.er/NULLIF(p.outs,0),2) team_era,
       ROUND(3.0*(p.h+p.bb)/NULLIF(p.outs,0),2) team_whip,
       CASE WHEN p.n_pitchers=9 AND p.outs=t.outs AND p.h=t.h
         AND p.bb=t.bb AND p.so=t.so AND p.er=t.er
         AND ROUND(27.0*p.er/NULLIF(p.outs,0),2)=8.53
         AND ROUND(3.0*(p.h+p.bb)/NULLIF(p.outs,0),2)=2.15
       THEN 'PASS' ELSE 'FAIL' END AS pitching_reconciliation
FROM player_totals p CROSS JOIN team_totals t;

-- CHECK 3: Check for invalid baseball IP remainders or non-positive outs.
SELECT player,ip FROM melbourne_pitching
WHERE is_team_total=0
  AND (SUBSTR(ip,INSTR(ip,'.')+1) NOT IN ('0','1','2')
  OR (CAST(SUBSTR(ip,1,INSTR(ip,'.')-1) AS INTEGER)*3
      +CAST(SUBSTR(ip,INSTR(ip,'.')+1) AS INTEGER))<=0);
-- Expected: zero rows.

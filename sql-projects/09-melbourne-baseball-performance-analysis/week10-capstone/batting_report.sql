-- Week 10, Day 4: learner's submitted batting query (References).
-- Qualify batters at >=28 PA; report only batters with >=20 PA.
-- Qualifying group sorts first, then descending AVG, then alphabetical name.
SELECT player, pa, ab, hits, ROUND(
        hits * 1.0/ NULLIF(ab, 0),
        3
    )
AS batting_avg, CASE WHEN pa >= 28 THEN 'QUALIFIED' ELSE 'LIMITED' END AS sample_status
FROM melbourne_batting_w10d4
WHERE pa >= 20
ORDER BY CASE WHEN pa >= 28 THEN 1 ELSE 2 END ASC, batting_avg DESC, player ASC;

-- Day 2: 12 historic validation observations, 3 controls filtered out.
-- The two Dec 1 source-missing test records reproduce the state AS OF DEC 2;
-- Melbourne's player box arrived Dec 4 and is NOT missing in current data.
WITH evaluated AS (
  SELECT check_id,team,source_window,metric,
         observed_value,reference_value,
         observed_value-reference_value AS delta,
         CASE WHEN observed_value IS NULL THEN 'SOURCE_MISSING'
              WHEN comparison_rule='EQUAL' AND observed_value<>reference_value
                THEN 'MISMATCH'
              WHEN comparison_rule='LTE' AND observed_value>reference_value
                THEN 'INVALID_VALUE'
              ELSE 'PASS' END AS exception_status
  FROM vsbl_source_checks_w9d2
)
SELECT check_id,team,source_window,metric,observed_value,
       reference_value,delta,exception_status
FROM evaluated WHERE exception_status<>'PASS'
ORDER BY ABS(delta) DESC,team ASC,check_id ASC;

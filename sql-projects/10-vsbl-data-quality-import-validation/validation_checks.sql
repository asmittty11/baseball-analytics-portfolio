-- QC 1: Input table sizes (expected all PASS).
SELECT 'Day 1 ladder' AS dataset,COUNT(*) AS observed_rows,16 AS expected_rows,
       CASE WHEN COUNT(*)=16 THEN 'PASS' ELSE 'FAIL' END AS status
FROM vsbl_official_ladder_w9d1
UNION ALL SELECT 'Day 1 coverage',COUNT(*),9,
       CASE WHEN COUNT(*)=9 THEN 'PASS' ELSE 'FAIL' END
FROM vsbl_stat_coverage_w9d1
UNION ALL SELECT 'Day 2 QC checks',COUNT(*),12,
       CASE WHEN COUNT(*)=12 THEN 'PASS' ELSE 'FAIL' END
FROM vsbl_source_checks_w9d2
UNION ALL SELECT 'Day 3 imported',COUNT(*),4,
       CASE WHEN COUNT(*)=4 THEN 'PASS' ELSE 'FAIL' END
FROM melbourne_import_ledger_w9d3
UNION ALL SELECT 'Day 3 queue',COUNT(*),5,
       CASE WHEN COUNT(*)=5 THEN 'PASS' ELSE 'FAIL' END
FROM melbourne_import_queue_w9d3
UNION ALL SELECT 'Day 4 coverage',COUNT(*),8,
       CASE WHEN COUNT(*)=8 THEN 'PASS' ELSE 'FAIL' END
FROM vsbl_coverage_w9d4
UNION ALL SELECT 'Day 4 QC issues',COUNT(*),9,
       CASE WHEN COUNT(*)=9 THEN 'PASS' ELSE 'FAIL' END
FROM vsbl_qc_issues_w9d4;

-- QC 2: Day 2 numeric controls should PASS (0 anomalies).
SELECT check_id,team,observed_value,reference_value,comparison_rule
FROM vsbl_source_checks_w9d2
WHERE check_id IN (1,2,3)
 AND (observed_value IS NULL OR observed_value<>reference_value);

-- QC 3: Day 4 CLOSED issue should not contribute to any open count.
SELECT team,COUNT(*) AS closed_count
FROM vsbl_qc_issues_w9d4
WHERE resolution_status='CLOSED'
GROUP BY team;

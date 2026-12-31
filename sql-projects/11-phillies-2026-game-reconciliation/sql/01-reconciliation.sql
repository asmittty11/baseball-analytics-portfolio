-- Deliverable A: imported game-results reconciliation
-- Original submitted analysis. Historical reference = official_results.
-- Staging feed is simulated with intentionally introduced defects.
-- Note: some issue types (such as venue mismatch) are filtered here but not
-- assigned a dedicated human-readable issue label in this original submission.

SELECT
    'Official-to-Import Reconciliation' AS check_type,
    off.game_no,
    i.staging_row_id,
    off.opponent_code,
    i.venue,
    CASE
        WHEN i.opponent_code IS NULL
          OR i.venue IS NULL
          OR i.runs_for IS NULL
          OR i.runs_against IS NULL
        THEN 'Missing Value'
        ELSE 'Complete'
    END AS missing_values,
    CASE
        WHEN i.runs_for IS NULL
          OR i.runs_against IS NULL
        THEN 'Missing Score'
        WHEN off.runs_for <> i.runs_for
          OR off.runs_against <> i.runs_against
        THEN 'Score Mismatch'
        ELSE 'Scores Match'
    END AS score_differences,
    CASE
        WHEN off.opponent_code IS NULL
          OR i.opponent_code IS NULL
        THEN 'Missing Opponent'
        WHEN op.team_code IS NULL
        THEN 'Invalid Opponent Code'
        WHEN off.opponent_code <> i.opponent_code
        THEN 'Opponent Mismatch'
        ELSE 'Match'
    END AS opponent_check
FROM official_results AS off
LEFT JOIN import_staging AS i
    ON off.game_no = i.game_no
LEFT JOIN opponents AS op
    ON i.opponent_code = op.team_code
WHERE i.game_no IS NULL
   OR i.opponent_code IS NULL
   OR i.venue IS NULL
   OR i.runs_for IS NULL
   OR i.runs_against IS NULL
   OR (i.opponent_code IS NOT NULL AND op.team_code IS NULL)
   OR off.runs_for <> i.runs_for
   OR off.runs_against <> i.runs_against
   OR off.opponent_code <> i.opponent_code
   OR off.venue <> i.venue

UNION ALL

SELECT
    'Duplicate Staging Game ID' AS check_type,
    i.game_no,
    i.staging_row_id,
    i.opponent_code,
    i.venue,
    'N/A' AS missing_values,
    'N/A' AS score_differences,
    'Duplicate Game ID' AS opponent_check
FROM import_staging AS i
WHERE i.game_no IS NOT NULL
  AND EXISTS (
      SELECT 1
      FROM import_staging AS dup
      WHERE dup.game_no = i.game_no
        AND dup.staging_row_id <> i.staging_row_id
  )

UNION ALL

SELECT
    'Unrecognized Imported Game' AS check_type,
    i.game_no,
    i.staging_row_id,
    i.opponent_code,
    i.venue,
    'N/A' AS missing_values,
    'N/A' AS score_differences,
    'Not in Official Results' AS opponent_check
FROM import_staging AS i
LEFT JOIN official_results AS off
    ON i.game_no = off.game_no
WHERE off.game_no IS NULL

ORDER BY check_type, game_no, staging_row_id, opponent_code, venue;

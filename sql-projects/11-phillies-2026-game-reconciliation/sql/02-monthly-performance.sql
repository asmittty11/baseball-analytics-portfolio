-- Deliverable B: monthly Phillies performance using historical reference
-- Scope: 59 regular-season games, 2026-03-26 through 2026-05-31.
SELECT strftime('%Y-%m', of.game_date) AS month,
COUNT(*) AS games,
SUM(CASE WHEN of.runs_for > of.runs_against THEN 1 ELSE 0 END) AS wins,
SUM(CASE WHEN of.runs_for < of.runs_against THEN 1 ELSE 0 END) AS losses,
ROUND(
        100.0 * SUM(CASE WHEN of.runs_for > of.runs_against THEN 1 ELSE 0 END) / COUNT(*),
        1
    ) AS win_pct,
SUM(of.runs_for) AS runs_for,
SUM(of.runs_against) AS runs_against,
SUM(of.runs_for) - SUM(of.runs_against) AS run_diff
FROM official_results AS of
GROUP BY strftime('%Y-%m', of.game_date)
ORDER BY month ASC;

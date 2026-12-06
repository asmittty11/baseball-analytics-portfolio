-- Project 09: frozen Melbourne 14-game source, compiled Dec 6, 2026.
-- Latest player game Dec 5; official 16-team ladder snapshot Dec 6.
-- All data below are public cumulative source counts, NOT individual game observations.
-- A separate TEAM TOTAL is a reconciliation reference, never a player.
-- NULL for undocumented SB and batting handedness does not mean zero.
PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS melbourne_pitching;
DROP TABLE IF EXISTS melbourne_batting;
DROP TABLE IF EXISTS snapshot_context;

CREATE TABLE snapshot_context (
  season TEXT NOT NULL,
  source_compiled_as_of TEXT NOT NULL,
  latest_player_game TEXT NOT NULL,
  official_ladder_as_of TEXT NOT NULL,
  official_games INTEGER NOT NULL,
  supplied_player_game_batches INTEGER NOT NULL,
  wins INTEGER NOT NULL,
  losses INTEGER NOT NULL,
  ties INTEGER NOT NULL,
  runs_for INTEGER NOT NULL,
  runs_against INTEGER NOT NULL,
  source_path TEXT NOT NULL
);
INSERT INTO snapshot_context VALUES
('2026-27','2026-12-06','2026-12-05','2026-12-06',14,14,6,7,1,83,99,'data/league_stats.json');

CREATE TABLE melbourne_batting (
  player TEXT NOT NULL,
  bats TEXT,
  pa INTEGER NOT NULL,
  ab INTEGER NOT NULL,
  hits INTEGER NOT NULL,
  doubles INTEGER NOT NULL,
  triples INTEGER NOT NULL,
  hr INTEGER NOT NULL,
  bb INTEGER NOT NULL,
  so INTEGER NOT NULL,
  sb_documented INTEGER,
  is_team_total INTEGER NOT NULL CHECK (is_team_total IN (0,1))
);
INSERT INTO melbourne_batting (player, bats, pa, ab, hits, doubles, triples, hr, bb, so, sb_documented, is_team_total) VALUES
    ('Joshua Hendricks', 'R', 46, 37, 13, 4, 0, 4, 6, 3, NULL, 0),
    ('Zak Skinner', NULL, 21, 15, 5, 1, 0, 1, 5, 2, 2, 0),
    ('Oscar Hargreaves', NULL, 49, 42, 14, 2, 0, 0, 7, 12, NULL, 0),
    ('Lennard Pietersz', NULL, 32, 29, 10, 1, 0, 0, 2, 6, 1, 0),
    ('Blake Mitchell', NULL, 59, 46, 10, 3, 2, 0, 12, 8, 6, 0),
    ('Ben Aslett', 'L', 30, 21, 5, 0, 0, 1, 4, 3, NULL, 0),
    ('Joey White', 'R', 3, 3, 1, 0, 0, 0, 0, 1, NULL, 0),
    ('Lachlan Brennan', NULL, 27, 24, 6, 2, 0, 0, 3, 9, NULL, 0),
    ('Lochlann O''Connor', NULL, 52, 46, 10, 2, 0, 1, 5, 15, NULL, 0),
    ('Wade Mcconnon', NULL, 52, 43, 10, 1, 0, 0, 6, 10, NULL, 0),
    ('Harvey Chinn', NULL, 47, 43, 10, 2, 0, 0, 4, 12, 1, 0),
    ('William Kent', NULL, 46, 40, 7, 1, 1, 0, 5, 13, NULL, 0),
    ('Angus Saggers', NULL, 1, 1, 0, 0, 0, 0, 0, 1, NULL, 0),
    ('Taylor Perrett', 'R', 2, 1, 0, 0, 0, 0, 0, 0, NULL, 0),
    ('Zachary Dawes', NULL, 1, 1, 0, 0, 0, 0, 0, 0, NULL, 0),
    ('TEAM TOTAL', NULL, 468, 392, 101, 19, 3, 7, 59, 95, 10, 1);

CREATE TABLE melbourne_pitching (
  player TEXT NOT NULL,
  ip TEXT NOT NULL,
  h INTEGER NOT NULL,
  bb INTEGER NOT NULL,
  so INTEGER NOT NULL,
  er INTEGER NOT NULL,
  published_era REAL,
  published_whip REAL,
  is_team_total INTEGER NOT NULL CHECK (is_team_total IN (0,1))
);
INSERT INTO melbourne_pitching (player, ip, h, bb, so, er, published_era, published_whip, is_team_total) VALUES
    ('Blake Mitchell', '0.2', 1, 0, 1, 0, 0.0, 1.5, 0),
    ('Kurtis Smith', '2.0', 1, 1, 3, 0, 0.0, 1.0, 0),
    ('Angus Saggers', '8.2', 10, 2, 2, 3, 3.12, 1.38, 0),
    ('Taylor Perrett', '30.1', 32, 5, 35, 14, 4.15, 1.22, 0),
    ('Joey White', '24.1', 33, 18, 26, 20, 7.4, 2.1, 0),
    ('Max Saggers', '9.2', 23, 5, 7, 13, 12.1, 2.9, 0),
    ('Charles Chislett', '12.0', 19, 18, 5, 20, 15.0, 3.08, 0),
    ('Simon Fitzmaurice', '6.1', 15, 3, 5, 11, 15.63, 2.84, 0),
    ('Christian Caminiti', '1.1', 4, 1, 0, 3, 20.25, 3.75, 0),
    ('Henry Mcintyre', '1.0', 3, 6, 0, 3, 27.0, 9.0, 0),
    ('TEAM TOTAL', '96.1', 141, 59, 84, 87, 8.13, 2.08, 1);

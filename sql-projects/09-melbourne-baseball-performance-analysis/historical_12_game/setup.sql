-- Melbourne Baseball Club 2026-27, 12-game snapshot through 2026-11-25
-- See README.md for sources, methodology, qualification and data limitations.

-- Source: https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_game12_snapshot.json
-- Snapshot 2026-11-25; official games 12; player stat batches 12.
-- Historical HBP/SF/CI unavailable: OBP and OPS are estimates.
-- Empty bats/SB cells are UNKNOWN (never assume zero for undocumented steals).
-- This is cumulative player-level data, not game-by-game observations.

DROP TABLE IF EXISTS melbourne_batting;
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
    is_team_total INTEGER NOT NULL DEFAULT 0
);

INSERT INTO melbourne_batting VALUES ('Joshua Hendricks', 'R', 38, 29, 9, 2, 0, 4, 6, 3, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Joey White', 'R', 3, 3, 1, 0, 0, 0, 0, 1, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Lennard Pietersz', NULL, 24, 22, 7, 1, 0, 0, 1, 5, 1, 0);
INSERT INTO melbourne_batting VALUES ('William Kent', NULL, 38, 33, 7, 1, 1, 0, 4, 10, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Blake Mitchell', NULL, 50, 38, 9, 3, 1, 0, 11, 5, 6, 0);
INSERT INTO melbourne_batting VALUES ('Oscar Hargreaves', NULL, 41, 35, 12, 1, 0, 0, 6, 9, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Lochlann O''Connor', NULL, 44, 39, 8, 2, 0, 1, 4, 13, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Lachlan Brennan', NULL, 22, 20, 4, 2, 0, 0, 2, 7, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Wade Mcconnon', NULL, 44, 37, 10, 1, 0, 0, 4, 7, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Ben Aslett', 'L', 30, 21, 5, 0, 0, 1, 4, 3, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Harvey Chinn', NULL, 39, 36, 7, 1, 0, 0, 3, 11, 1, 0);
INSERT INTO melbourne_batting VALUES ('Zak Skinner', NULL, 18, 13, 5, 1, 0, 1, 4, 2, 2, 0);
INSERT INTO melbourne_batting VALUES ('Angus Saggers', NULL, 1, 1, 0, 0, 0, 0, 0, 1, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Taylor Perrett', 'R', 2, 1, 0, 0, 0, 0, 0, 0, NULL, 0);
INSERT INTO melbourne_batting VALUES ('Zachary Dawes', NULL, 1, 1, 0, 0, 0, 0, 0, 0, NULL, 0);
INSERT INTO melbourne_batting VALUES ('TEAM TOTAL', NULL, 395, 329, 84, 15, 2, 7, 49, 77, 10, 1);

-- Quick checks (optional: run separately)
-- SELECT COUNT(*) AS player_rows FROM melbourne_batting WHERE is_team_total = 0; -- 15
-- SELECT SUM(pa),SUM(ab),SUM(hits),SUM(doubles),SUM(triples),SUM(hr),SUM(bb),SUM(so) FROM melbourne_batting WHERE is_team_total = 0; -- 395,329,84,15,2,7,49,77

-- Week 8 Day 4: Melbourne Baseball Club pitching (12 supplied game-stat batches)
-- Source: https://github.com/asmittty11/melbourne-baseball-dashboard/blob/main/data/melbourne_game12_snapshot.json
-- Source cutoff: November 25, 2026. Data are cumulative, not individual appearances.
-- Source caveat: historical Sandringham game 8 / Perrett line remains provisional.
-- Baseball IP is stored as TEXT: "6.1" = 6 IP + 1 out, NOT 6.1 decimal innings.
-- The TEAM TOTAL is a reference row and must be excluded from player aggregates.

DROP TABLE IF EXISTS melbourne_pitching;

CREATE TABLE melbourne_pitching (
    player TEXT NOT NULL,
    ip TEXT NOT NULL,
    h INTEGER NOT NULL,
    bb INTEGER NOT NULL,
    so INTEGER NOT NULL,
    er INTEGER NOT NULL,
    published_era REAL,
    published_whip REAL,
    is_team_total INTEGER NOT NULL DEFAULT 0
);

INSERT INTO melbourne_pitching
(player, ip, h, bb, so, er, published_era, published_whip, is_team_total)
VALUES
    ('Simon Fitzmaurice', '6.1', 15, 3, 5, 11, 15.63, 2.84, 0),
    ('Angus Saggers', '7.2', 9, 1, 2, 3, 3.52, 1.30, 0),
    ('Taylor Perrett', '25.1', 32, 5, 33, 14, 4.97, 1.46, 0),
    ('Joey White', '22.1', 31, 16, 26, 19, 7.66, 2.10, 0),
    ('Max Saggers', '8.1', 18, 4, 7, 10, 10.80, 2.64, 0),
    ('Charles Chislett', '10.1', 14, 16, 5, 16, 13.94, 2.90, 0),
    ('Christian Caminiti', '1.1', 4, 1, 0, 3, 20.25, 3.75, 0),
    ('Henry Mcintyre', '1.0', 3, 6, 0, 3, 27.00, 9.00, 0),
    ('Blake Mitchell', '0.2', 1, 0, 1, 0, 0.00, 1.50, 0),
    ('TEAM TOTAL', '83.1', 127, 52, 79, 79, 8.53, 2.15, 1);


-- Week 10 Day 4: Melbourne Player Performance & Qualification Capstone.
-- SOURCE: Frozen December 6, 2026 cumulative 14-game snapshot.
-- Individual stats include player game completed on December 5, 2026.
-- Source copied from GitHub Portfolio Project 09 (see SOURCE_NOTES.md).
-- These rows are not live data; not season end totals.
-- TEAM TOTAL rows are intentionally excluded to avoid double counting.
DROP VIEW IF EXISTS melbourne_pitching_outs_w10d4;
DROP TABLE IF EXISTS melbourne_pitching_w10d4;
DROP TABLE IF EXISTS melbourne_batting_w10d4;

CREATE TABLE melbourne_batting_w10d4 (
    player TEXT PRIMARY KEY,
    pa INTEGER NOT NULL,
    ab INTEGER NOT NULL,
    hits INTEGER NOT NULL,
    bb INTEGER NOT NULL
);

INSERT INTO melbourne_batting_w10d4 (player, pa, ab, hits, bb) VALUES
    ('Joshua Hendricks',46,37,13,6),
    ('Zak Skinner',21,15,5,5),
    ('Oscar Hargreaves',49,42,14,7),
    ('Lennard Pietersz',32,29,10,2),
    ('Blake Mitchell',59,46,10,12),
    ('Ben Aslett',30,21,5,4),
    ('Joey White',3,3,1,0),
    ('Lachlan Brennan',27,24,6,3),
    ('Lochlann O''Connor',52,46,10,5),
    ('Wade Mcconnon',52,43,10,6),
    ('Harvey Chinn',47,43,10,4),
    ('William Kent',46,40,7,5),
    ('Angus Saggers',1,1,0,0),
    ('Taylor Perrett',2,1,0,0),
    ('Zachary Dawes',1,1,0,0);

CREATE TABLE melbourne_pitching_w10d4 (
    player TEXT PRIMARY KEY,
    ip TEXT NOT NULL,
    hits_allowed INTEGER NOT NULL,
    walks INTEGER NOT NULL,
    strikeouts INTEGER NOT NULL,
    earned_runs INTEGER NOT NULL
);

INSERT INTO melbourne_pitching_w10d4
    (player, ip, hits_allowed, walks, strikeouts, earned_runs) VALUES
    ('Blake Mitchell','0.2',1,0,1,0),
    ('Kurtis Smith','2.0',1,1,3,0),
    ('Angus Saggers','8.2',10,2,2,3),
    ('Taylor Perrett','30.1',32,5,35,14),
    ('Joey White','24.1',33,18,26,20),
    ('Max Saggers','9.2',23,5,7,13),
    ('Charles Chislett','12.0',19,18,5,20),
    ('Simon Fitzmaurice','6.1',15,3,5,11),
    ('Christian Caminiti','1.1',4,1,0,3),
    ('Henry Mcintyre','1.0',3,6,0,3);

-- Convenience VIEW: reuse Day 3 ERA/WHIP formulas without re-learning
-- substring arithmetic. Baseball '30.1' = 30 innings and one out = 91 outs.
CREATE VIEW melbourne_pitching_outs_w10d4 AS
SELECT
    player, ip, hits_allowed, walks, strikeouts, earned_runs,
    3 * CAST(SUBSTR(ip, 1, INSTR(ip, '.') - 1) AS INTEGER)
    + CAST(SUBSTR(ip, INSTR(ip, '.') + 1) AS INTEGER) AS outs_recorded
FROM melbourne_pitching_w10d4;

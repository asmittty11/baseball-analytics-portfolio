-- Week 9 projects: four independently frozen source-backed learning exercises.
-- This is not a current live VSBL database or deployable importer.
-- Sources are dated 2026-12-02 through 2026-12-05; see SOURCE_NOTES.md.


-- ------------------------------------------------------------------------
-- Day 1: dated 2026-12-02 16-team ladder and 9 documented sample counts
-- ------------------------------------------------------------------------
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS vsbl_stat_coverage_w9d1;
DROP TABLE IF EXISTS vsbl_official_ladder_w9d1;

CREATE TABLE vsbl_official_ladder_w9d1 (
    team TEXT PRIMARY KEY,
    ladder_position INTEGER NOT NULL,
    official_games INTEGER NOT NULL,
    official_w INTEGER NOT NULL,
    official_l INTEGER NOT NULL,
    official_d INTEGER NOT NULL,
    ladder_as_of TEXT NOT NULL
);

CREATE TABLE vsbl_stat_coverage_w9d1 (
    team TEXT PRIMARY KEY,
    player_batches INTEGER NOT NULL,
    coverage_note TEXT NOT NULL,
    FOREIGN KEY (team) REFERENCES vsbl_official_ladder_w9d1(team)
);

-- OFFICIAL VSBL LADDER SNAPSHOT: DECEMBER 2, 2026
INSERT INTO vsbl_official_ladder_w9d1 VALUES
('Waverley',1,10,10,0,0,'2026-12-02'),
('Moorabbin',2,12,10,1,1,'2026-12-02'),
('Geelong',3,13,10,2,1,'2026-12-02'),
('Malvern',4,13,9,4,0,'2026-12-02'),
('Sunshine',5,12,8,4,0,'2026-12-02'),
('Essendon',6,12,7,5,0,'2026-12-02'),
('Sandringham',7,12,6,6,0,'2026-12-02'),
('Newport Premier 1 First Nine',8,13,6,6,1,'2026-12-02'),
('Blackburn',9,11,4,5,2,'2026-12-02'),
('Melbourne',10,13,5,7,1,'2026-12-02'),
('Cheltenham',11,13,5,7,1,'2026-12-02'),
('Fitzroy',12,12,5,7,0,'2026-12-02'),
('Doncaster',13,14,5,8,1,'2026-12-02'),
('Williamstown',14,13,3,10,0,'2026-12-02'),
('Werribee',15,12,1,11,0,'2026-12-02'),
('Upwey FTG',16,11,0,11,0,'2026-12-02');

-- DOCUMENTED PLAYER-STAT GAME BATCHES. THESE DO NOT INCREASE
-- AUTOMATICALLY WHEN THE OFFICIAL LADDER CHANGES.
INSERT INTO vsbl_stat_coverage_w9d1 (team,player_batches,coverage_note) VALUES
('Melbourne',12,'12 batches through November 24'),
('Moorabbin',6,'6 available batches'),
('Malvern',9,'9 available batches'),
('Sunshine',6,'6 available batches'),
('Fitzroy',11,'11 available batches'),
('Werribee',9,'9 available batches'),
('Doncaster',5,'5 available batches'),
('Sandringham',6,'6 available batches'),
('Waverley',5,'5 available batches');

-- ------------------------------------------------------------------------
-- Day 2: historical source quality checks; 12 rows, three passing controls
-- ------------------------------------------------------------------------
DROP TABLE IF EXISTS vsbl_source_checks_w9d2;

CREATE TABLE vsbl_source_checks_w9d2 (
  check_id INTEGER PRIMARY KEY,
  team TEXT,
  source_window TEXT,
  metric TEXT,
  observed_value INTEGER,
  reference_value INTEGER,
  comparison_rule TEXT,
  reference_basis TEXT,
  source_path TEXT
);

INSERT INTO vsbl_source_checks_w9d2 VALUES
(1,'Melbourne','12-game sample','Batting hits vs team hits',84,84,'EQUAL','12-game batting total','melbourne_game12_snapshot.json'),
(2,'Melbourne','12-game sample','Batting runs vs official runs',67,67,'EQUAL','12-game historical comparison','melbourne_game12_snapshot.json'),
(3,'Malvern','Historical 9 games','Batting runs vs official runs',70,70,'EQUAL','9-game historical comparison','malvern_preliminary_nov24_2026.json'),
(4,'Fitzroy','Historical 11 games','Batting runs vs official runs',49,48,'EQUAL','11-game historical comparison','fitzroy_preliminary_dec01_2026.json'),
(5,'Fitzroy','Historical 11 games','Pitching runs vs official runs allowed',60,62,'EQUAL','11-game historical comparison','fitzroy_preliminary_dec01_2026.json'),
(6,'Malvern','Historical 9 games','Pitching runs vs official runs allowed',28,23,'EQUAL','9-game historical comparison','malvern_preliminary_nov24_2026.json'),
(7,'Werribee','Batch C Jimmy Bent','Hits vs listed hit types',1,2,'EQUAL','1 single plus 1 double','werribee_preliminary_nov28_2026.json'),
(8,'Werribee','Batch D Trent Pantalleresco','Earned runs vs runs allowed',16,14,'LTE','Earned runs cannot exceed runs','werribee_preliminary_nov28_2026.json'),
(9,'Werribee','Batch G Cooper Bishop-Worn','Plate appearances vs components',5,6,'EQUAL','5 AB plus 1 SAC','werribee_preliminary_nov28_2026.json'),
(10,'Werribee','Batch G Tevz Gantar','Plate appearances vs components',5,6,'EQUAL','3 AB plus 1 BB plus 1 SAC plus 1 HBP','werribee_preliminary_nov28_2026.json'),
(11,'Melbourne','Latest Fitzroy game','Batting runs in missing box',NULL,3,'EQUAL','Official score 3, box pending','official_ladder_20261202.json'),
(12,'Fitzroy','Latest Melbourne game','Batting runs in missing box',NULL,10,'EQUAL','Official score 10, box pending','official_ladder_20261202.json');

-- ------------------------------------------------------------------------
-- Day 3: frozen pre-Game13 import REPLAY (plus 1 clearly simulated outcome)
-- ------------------------------------------------------------------------
DROP TABLE IF EXISTS melbourne_import_queue_w9d3;
DROP TABLE IF EXISTS melbourne_import_ledger_w9d3;

CREATE TABLE melbourne_import_ledger_w9d3 (
    game_no INTEGER PRIMARY KEY,
    game_date TEXT NOT NULL,
    opponent TEXT NOT NULL,
    player_box_imported INTEGER NOT NULL
);

INSERT INTO melbourne_import_ledger_w9d3 VALUES
(9,'2026-11-14','Waverley',1),
(10,'2026-11-17','Moorabbin',1),
(11,'2026-11-21','Sunshine',1),
(12,'2026-11-24','Malvern',1);

CREATE TABLE melbourne_import_queue_w9d3 (
    candidate_id INTEGER PRIMARY KEY,
    game_date TEXT NOT NULL,
    opponent TEXT NOT NULL,
    event_status TEXT NOT NULL,
    official_result_counted INTEGER NOT NULL,
    box_available INTEGER NOT NULL,
    is_simulation INTEGER NOT NULL
);

INSERT INTO melbourne_import_queue_w9d3 VALUES
(1,'2026-12-01','Fitzroy','COMPLETED',1,1,0),
(2,'2026-11-24','Malvern','COMPLETED',1,1,0),
(3,'2026-11-28','Werribee','RAINOUT',0,0,0),
(4,'2026-12-05','Cheltenham','SCHEDULED',0,0,0),
(5,'2026-12-05','Cheltenham','COMPLETED',1,0,1);

-- ------------------------------------------------------------------------
-- Day 4: eight-team dated training readiness audit and nine issue records
-- ------------------------------------------------------------------------
DROP TABLE IF EXISTS vsbl_qc_issues_w9d4;
DROP TABLE IF EXISTS vsbl_coverage_w9d4;

CREATE TABLE vsbl_coverage_w9d4 (
  team TEXT PRIMARY KEY,
  official_games INTEGER NOT NULL,
  player_batches INTEGER,
  ladder_asof TEXT NOT NULL,
  source_path TEXT NOT NULL
);

INSERT INTO vsbl_coverage_w9d4 VALUES
('Melbourne',13,13,'2026-12-02','data/league_stats.json'),
('Cheltenham',13,12,'2026-12-02','data/cheltenham_preliminary_dec05_2026.json'),
('Fitzroy',12,11,'2026-12-02','data/fitzroy_preliminary_dec01_2026.json'),
('Malvern',13,9,'2026-12-02','data/malvern_preliminary_nov24_2026.json'),
('Werribee',12,9,'2026-12-02','data/werribee_preliminary_nov28_2026.json'),
('Doncaster',14,5,'2026-12-02','data/league_stats.json'),
('Waverley',10,5,'2026-12-02','data/league_stats.json'),
('Geelong',13,NULL,'2026-12-02','data/league_stats.json');

CREATE TABLE vsbl_qc_issues_w9d4 (
  issue_id INTEGER PRIMARY KEY,
  team TEXT NOT NULL,
  issue_summary TEXT NOT NULL,
  severity TEXT NOT NULL,
  resolution_status TEXT NOT NULL,
  source_window TEXT NOT NULL,
  FOREIGN KEY (team) REFERENCES vsbl_coverage_w9d4(team)
);

INSERT INTO vsbl_qc_issues_w9d4 VALUES
(1,'Melbourne','Game 8 scoring columns provisional','REVIEW','OPEN','Historical Game 8'),
(2,'Melbourne','Nov 24 plate appearance and sacrifice bunt conflict','REVIEW','OPEN','2026-11-24 Malvern game'),
(3,'Malvern','Pitching runs 28 vs historical official runs allowed 23','BLOCK','OPEN','Historical 9-game sample'),
(4,'Fitzroy','Batting runs 49 vs historical official runs 48','REVIEW','OPEN','Historical 11-game sample'),
(5,'Fitzroy','Pitching runs 60 vs historical official runs allowed 62','REVIEW','OPEN','Historical 11-game sample'),
(6,'Werribee','Trent Pantalleresco 16 earned runs vs 14 total runs','BLOCK','OPEN','Supplied batch D'),
(7,'Werribee','Jimmy Bent 1 hit vs 2 listed hit types','REVIEW','OPEN','Supplied batch C'),
(8,'Cheltenham','Source plate appearance inconsistencies remain','REVIEW','OPEN','12 supplied player game batches'),
(9,'Cheltenham','Declan Croker singles typo corrected from 44 to 4','REVIEW','CLOSED','12 supplied player game batches');

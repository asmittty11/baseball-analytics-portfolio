#!/usr/bin/env python3
"""Validate the frozen Week 10 capstone against its source counts and CSV exports.

Standard-library only. This is a reproducibility check, not scorer certification.
"""
import csv
from pathlib import Path
import sqlite3

HERE = Path(__file__).resolve().parent

def load_output(conn, sql_file):
    conn.row_factory = sqlite3.Row
    return [dict(row) for row in conn.execute((HERE/sql_file).read_text(encoding='utf-8'))]

def read_expected(name):
    with (HERE/'expected_outputs'/name).open(newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f))

def norm(v):
    return '' if v is None else str(v)

def compare_rows(title, rows, expected_file):
    expected=read_expected(expected_file)
    actual=[{k:norm(v) for k,v in row.items()} for row in rows]
    assert actual == expected, f'{title} does not match the checked CSV output'
    print(f'PASS {title}: {len(rows)} ordered rows exactly match expected_outputs/{expected_file}')

conn=sqlite3.connect(':memory:')
conn.executescript((HERE/'setup.sql').read_text(encoding='utf-8'))

basic=conn.execute("""SELECT
   (SELECT COUNT(*) FROM melbourne_batting_w10d4),
   (SELECT SUM(pa) FROM melbourne_batting_w10d4),
   (SELECT SUM(ab) FROM melbourne_batting_w10d4),
   (SELECT SUM(hits) FROM melbourne_batting_w10d4),
   (SELECT COUNT(*) FROM melbourne_pitching_w10d4),
   (SELECT SUM(outs_recorded) FROM melbourne_pitching_outs_w10d4),
   (SELECT SUM(hits_allowed) FROM melbourne_pitching_w10d4),
   (SELECT SUM(walks) FROM melbourne_pitching_w10d4),
   (SELECT SUM(earned_runs) FROM melbourne_pitching_w10d4)
""").fetchone()
assert basic == (15,468,392,101,10,289,141,59,87), f'Unexpected source totals: {basic}'
print('PASS source totals: 15 batters, 10 pitchers, 468 PA, 392 AB, 101 H, 289 outs, 141 H allowed, 59 BB, 87 ER')

bat=load_output(conn,'batting_report.sql')
pit=load_output(conn,'pitching_report.sql')
assert len(bat)==11 and [r['sample_status'] for r in bat].count('QUALIFIED')==9 and [r['sample_status'] for r in bat].count('LIMITED')==2
assert len(pit)==10 and [r['sample_status'] for r in pit].count('QUALIFIED')==6 and [r['sample_status'] for r in pit].count('LIMITED')==4
assert (bat[0]['player'],bat[0]['batting_avg'])==('Joshua Hendricks',0.351)
assert (pit[0]['player'],pit[0]['era'],pit[0]['whip'])==('Angus Saggers',3.12,1.38)
assert (pit[1]['player'],pit[1]['era'],pit[1]['whip'],pit[1]['outs_recorded'])==('Taylor Perrett',4.15,1.22,91)
compare_rows('batting report',bat,'batting_report.csv')
compare_rows('pitching report',pit,'pitching_report.csv')

bat_names={r[0] for r in conn.execute('SELECT player FROM melbourne_batting_w10d4')}
pit_names={r[0] for r in conn.execute('SELECT player FROM melbourne_pitching_w10d4')}
assert len(bat_names & pit_names)==4
assert len(bat_names | pit_names)==21
assert bat_names & pit_names=={'Blake Mitchell','Angus Saggers','Joey White','Taylor Perrett'}
print('PASS player identities: 4 shared names; 21 distinct names across batting/pitching')

rates=conn.execute("""SELECT player,ROUND(27.0*strikeouts/outs_recorded,2),ROUND(27.0*walks/outs_recorded,2)
FROM melbourne_pitching_outs_w10d4 WHERE player IN ('Taylor Perrett','Angus Saggers','Max Saggers')""").fetchall()
assert {r[0]:(r[1],r[2]) for r in rates}=={'Taylor Perrett':(10.38,1.48),'Angus Saggers':(2.08,2.08),'Max Saggers':(6.52,4.66)}
print('PASS memo supplemental rates: Perrett, Angus Saggers, Max Saggers')

checks_sql=(HERE/'validation_checks.sql').read_text(encoding='utf-8')
statements=[part.strip() for part in '\n'.join(line for line in checks_sql.splitlines() if not line.lstrip().startswith('--')).split(';') if part.strip()]
assert len(statements)==4, f'Expected four validation SELECT statements, got {len(statements)}'
check_rows=[]
for i,stmt in enumerate(statements,1):
    conn.row_factory=sqlite3.Row
    rows=[dict(r) for r in conn.execute(stmt)]
    assert rows, f'Validation statement {i} returned nothing'
    check_rows.append((i,rows))
with (HERE/'expected_outputs'/'verification_checks.csv').open(newline='',encoding='utf-8') as f:
    expected_checks=list(csv.DictReader(f))
found=[{'check':str(i),'row':str(n),**{k:norm(v) for k,v in r.items()}} for i,rows in check_rows for n,r in enumerate(rows,1)]
assert len(found)==len(expected_checks)
for a,e in zip(found,expected_checks):
    assert all(a.get(k,'')==v for k,v in e.items()), f'Validation CSV differs for check {a["check"]}, row {a["row"]}'
print(f'PASS additional validation: four checks, {len(found)} total result rows')
print('All checks passed. Snapshot is historically dated; no live dashboard used.')

#!/usr/bin/env python3
"""Offline SQLite verification; no GitHub or live dashboard writes."""
import csv, io, sqlite3
from pathlib import Path
from collections import Counter

BASE=Path(__file__).resolve().parent
REPORTS = ['batting_analysis.sql', 'pitching_analysis.sql']
EXPECTED_VALIDATION=5

def statements(s):
    b=''
    for line in s.splitlines(keepends=True):
        b+=line
        if sqlite3.complete_statement(b):
            if b.strip():
                yield b
            b=''
    if b.strip() and not b.lstrip().startswith('--'):
        raise ValueError('Unparsed SQL at end of file: '+b[:100])

def csv_of(cursor):
    s=io.StringIO(newline='')
    w=csv.writer(s,lineterminator='\n')
    w.writerow([c[0] for c in cursor.description])
    w.writerows(cursor.fetchall())
    return s.getvalue()

def main():
    conn=sqlite3.connect(':memory:')
    conn.executescript((BASE/'setup.sql').read_text(encoding='utf-8'))
    for report in REPORTS:
        c=conn.execute((BASE/report).read_text(encoding='utf-8'))
        actual=csv_of(c)
        expected=(BASE/'expected_outputs'/report.replace('.sql','.csv')).read_text(encoding='utf-8')
        assert actual==expected, f'FAIL: {report} differs from expected results'
        print('PASS: '+report)
    count=0
    for st in statements((BASE/'validation_checks.sql').read_text(encoding='utf-8')):
        count+=1
        c=conn.execute(st)
        actual=csv_of(c)
        expected=(BASE/'expected_outputs'/f'validation_check_{count}.csv').read_text(encoding='utf-8')
        assert actual==expected, f'FAIL: validation check {count}'
    assert count==EXPECTED_VALIDATION,(count,EXPECTED_VALIDATION)
    print('PASS: '+str(count)+' auxiliary validation queries')

    # Independent raw-number assertions and 12-game historic smoke test.
    row=conn.execute('SELECT pa,ab,hits,doubles,triples,hr,bb,so FROM melbourne_batting WHERE is_team_total=1').fetchone()
    assert row==(468,392,101,19,3,7,59,95)
    assert conn.execute('SELECT COUNT(*) FROM melbourne_pitching WHERE is_team_total=0').fetchone()[0]==10
    assert conn.execute('SELECT official_games FROM snapshot_context').fetchone()[0]==14
    hc=sqlite3.connect(':memory:')
    hc.executescript((BASE/'historical_12_game'/'setup.sql').read_text(encoding='utf-8'))
    assert hc.execute('SELECT SUM(hits),SUM(pa) FROM melbourne_batting WHERE is_team_total=0').fetchone()==(84,395)
    assert hc.execute('SELECT COUNT(*) FROM melbourne_pitching WHERE is_team_total=0').fetchone()[0]==9
    for report in ('batting_analysis.sql','pitching_analysis.sql'):
        hc.execute((BASE/'historical_12_game'/report).read_text(encoding='utf-8')).fetchall()
    checks=[]
    for stmt in statements((BASE/'historical_12_game'/'validation_checks.sql').read_text(encoding='utf-8')):
        checks.append(hc.execute(stmt).fetchall())
    assert len(checks)==3 and checks[0][0][-1]=='PASS' and checks[1][0][-1]=='PASS' and checks[2]==[]
    hc.close()
    print('PASS: archived 12-game Week8 baseline (15 batters; 9 pitchers)')
    conn.close()
    print('All verified; no external data or writes used.')

if __name__=='__main__':
    main()

#!/usr/bin/env python3
"""Offline SQLite verification; no GitHub or live dashboard writes."""
import csv, io, sqlite3
from pathlib import Path
from collections import Counter

BASE=Path(__file__).resolve().parent
REPORTS = ['coverage_audit.sql', 'exception_report.sql', 'import_validation.sql', 'readiness_report.sql']
EXPECTED_VALIDATION=3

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

    # Anchored result-count/label tests beyond matching CSV snapshots.
    def result(name):
        return conn.execute((BASE/name).read_text(encoding='utf-8')).fetchall()
    cov=result('coverage_audit.sql')
    assert len(cov)==16 and Counter(r[-1] for r in cov)=={'PARTIAL':9,'UNVERIFIED':7}
    ex=result('exception_report.sql')
    assert len(ex)==9 and Counter(r[-1] for r in ex)=={'MISMATCH':6,'INVALID_VALUE':1,'SOURCE_MISSING':2}
    im=result('import_validation.sql')
    assert [r[-1] for r in im]==['READY_STATS_ONLY','SKIP_DUPLICATE','SKIP_NO_GAME','WAIT_RESULT','WAIT_BOX']
    assert im[4][-2]==1  # simulated candidate 5
    rd=result('readiness_report.sql')
    assert len(rd)==8 and Counter(r[-1] for r in rd)=={'HOLD_QC':2,'PARTIAL':4,'REVIEW_QC':1,'UNVERIFIED':1}
    ml=[r for r in rd if r[0]=='Melbourne'][0]
    assert ml[1:]==(13,13,0,100.0,0,2,'REVIEW_QC')
    assert "resolution_status='OPEN'" in (BASE/'readiness_report.sql').read_text(encoding='utf-8')
    assert 'box_available=0' in (BASE/'import_validation.sql').read_text(encoding='utf-8')
    print('PASS: four known historical Week9 classifications')
    conn.close()
    print('All verified; no external data or writes used.')

if __name__=='__main__':
    main()

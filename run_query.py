import argparse,sqlite3
from pathlib import Path
ROOT=Path(__file__).resolve().parent
p=argparse.ArgumentParser();p.add_argument('number',type=int);a=p.parse_args()
files=sorted((ROOT/'solutions').glob(f'{a.number:02d}_*.sql'))
if not files: p.error('No such question')
with sqlite3.connect(':memory:') as conn:
    for filename in ['schema.sql','seed.sql']: conn.executescript((ROOT/filename).read_text())
    cursor=conn.execute(files[0].read_text()); print(' | '.join(c[0] for c in cursor.description))
    for row in cursor: print(' | '.join('NULL' if v is None else str(v) for v in row))

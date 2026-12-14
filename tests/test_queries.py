import json,sqlite3,unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class QueryTests(unittest.TestCase):
    def test_all_solutions(self):
        with sqlite3.connect(':memory:') as conn:
            conn.executescript((ROOT/'schema.sql').read_text())
            conn.executescript((ROOT/'seed.sql').read_text())
            expected=json.loads((ROOT/'expected.json').read_text())
            for name,rows in expected.items():
                with self.subTest(query=name):
                    actual=[list(row) for row in conn.execute((ROOT/'solutions'/f'{name}.sql').read_text())]
                    self.assertEqual(actual,rows)

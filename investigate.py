"""Print the four clues with the Python standard library. No network needed."""
import sqlite3
from pathlib import Path

root = Path(__file__).resolve().parent
db = sqlite3.connect((root / 'motel.sqlite').as_uri() + '?mode=ro', uri=True)
try:
    query = ''
    for line in (root / 'investigate.sql').read_text(encoding='utf-8').splitlines(True):
        query += line
        if sqlite3.complete_statement(query):
            results = db.execute(query)
            print(query.strip())
            print(' | '.join(column[0] for column in results.description))
            for row in results:
                print(' | '.join(map(str, row)))
            print()
            query = ''
finally:
    db.close()

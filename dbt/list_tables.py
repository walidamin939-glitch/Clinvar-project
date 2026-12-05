import os
import psycopg2
from dotenv import load_dotenv
from pathlib import Path

load_dotenv(Path("..") / ".env")

conn = psycopg2.connect(
    host=os.getenv("PG_HOST"),
    port=os.getenv("PG_PORT"),
    dbname=os.getenv("PG_DATABASE"),
    user=os.getenv("PG_USERNAME"),
    password=os.getenv("PG_PASSWORD")
)

cur = conn.cursor()

cur.execute("""
    SELECT table_name
    FROM information_schema.tables
    WHERE table_schema = 'genetic_variants'
      AND table_type = 'BASE TABLE'
    ORDER BY table_name;
""")

print("\nClinVar Tables:\n")
for row in cur.fetchall():
    print(row[0])

cur.close()
conn.close()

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
    SELECT table_name, column_name, data_type
    FROM information_schema.columns
    WHERE table_schema = 'genetic_variants'
    ORDER BY table_name, ordinal_position;
""")

current_table = None

for table, column, data_type in cur.fetchall():
    if table != current_table:
        current_table = table
        print(f"\n{'=' * 50}")
        print(f"TABLE: {table}")
        print(f"{'=' * 50}")

    print(f"  {column:<35} {data_type}")

cur.close()
conn.close()

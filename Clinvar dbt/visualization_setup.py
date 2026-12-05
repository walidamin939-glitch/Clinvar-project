
import os
from pathlib import Path

import yaml
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

# 1. Read dbt project configuration
project_path = Path(__file__).resolve().parent

with open(project_path / "dbt_project.yml", encoding="utf-8") as file:
    project_config = yaml.safe_load(file)

profile_name = project_config["profile"]

# 2. Read dbt profile
profile_path = Path.home() / ".dbt" / "profiles.yml"

with open(profile_path, encoding="utf-8") as file:
    profiles = yaml.safe_load(file)

profile = profiles[profile_name]
target_name = profile.get("target")
connection = profile["outputs"][target_name]

# 3. Resolve database password
password_config = connection["password"]

if "DBT_PG_PASSWORD" in password_config:
    password = os.environ.get("DBT_PG_PASSWORD")
else:
    password = password_config

if not password:
    raise ValueError("Database password was not found.")

# 4. Create PostgreSQL connection
url = URL.create(
    drivername="postgresql+psycopg2",
    username=connection["user"],
    password=password,
    host=connection["host"],
    port=connection["port"],
    database=connection["dbname"]
)

engine = create_engine(url)

# 5. Test connection
with engine.connect() as conn:
    result = conn.execute(text("""
        SELECT
            current_database() AS database_name,
            current_schema() AS current_schema,
            version() AS postgres_version
    """))

    info = result.fetchone()

    print("Connection successful!")
    print("Database:", info.database_name)
    print("Current schema:", info.current_schema)
    print("PostgreSQL:", info.postgres_version.split(",")[0])

# 6. Inspect Star Schema tables
tables = [
    "dim_variant",
    "dim_genes",
    "dim_conditions",
    "dim_population",
    "fact_allele_frequency"
]

print("\nSTAR SCHEMA TABLE COUNTS")
print("-" * 45)

for table in tables:
    query = text(f'SELECT COUNT(*) FROM star."{table}"')

    with engine.connect() as conn:
        count = conn.execute(query).scalar_one()

    print(f"{table:<30} {count:>10,}")

engine.dispose()


import pandas as pd
from sqlalchemy import create_engine, text
from pathlib import Path
import yaml
import os

# Load dbt profile
project_path = Path(__file__).resolve().parent

with open(project_path / "dbt_project.yml", encoding="utf-8") as file:
    project_config = yaml.safe_load(file)

with open(Path.home() / ".dbt" / "profiles.yml", encoding="utf-8") as file:
    profiles = yaml.safe_load(file)

profile = profiles[project_config["profile"]]
connection = profile["outputs"][profile["target"]]

password = os.environ.get("DBT_PG_PASSWORD")

if not password:
    raise ValueError("DBT_PG_PASSWORD is not set.")

engine = create_engine(
    "postgresql+psycopg2://",
    connect_args={
        "host": connection["host"],
        "port": connection["port"],
        "user": connection["user"],
        "password": password,
        "dbname": connection["dbname"]
    }
)

# Load Star Schema tables
tables = {
    "variants": "dim_variant",
    "genes": "dim_genes",
    "conditions": "dim_conditions",
    "populations": "dim_population",
    "frequencies": "fact_allele_frequency"
}

data = {}

for name, table in tables.items():
    data[name] = pd.read_sql(
        text(f'SELECT * FROM star."{table}"'),
        engine
    )

# Explore datasets
print("\nDATASET OVERVIEW")
print("=" * 60)

for name, df in data.items():
    print(f"\n{name.upper()}")
    print("-" * 40)
    print("Rows:", len(df))
    print("Columns:", len(df.columns))
    print("Column names:", df.columns.tolist())
    print("Missing values:", df.isnull().sum().sum())
    print("Duplicate rows:", df.duplicated().sum())

    print("\nSample records:")
    print(df.head(3).to_string(index=False))

engine.dispose()

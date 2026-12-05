
import os
from pathlib import Path

import pandas as pd
import plotly.express as px
from sqlalchemy import create_engine
import yaml

# =====================================
# 1. Database Connection
# =====================================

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

# =====================================
# 2. Load Variant Data
# =====================================

variants = pd.read_sql(
    'SELECT * FROM star."dim_variant"',
    engine
)

# =====================================
# 3. Output Folder
# =====================================

output_dir = project_path / "visualization_output"
output_dir.mkdir(exist_ok=True)

# =====================================
# 4. Clinical Significance
# =====================================

clinical_counts = (
    variants["standardized_significance"]
    .fillna("Unknown")
    .value_counts()
    .reset_index()
)

clinical_counts.columns = ["Clinical Significance", "Count"]

fig1 = px.bar(
    clinical_counts,
    x="Clinical Significance",
    y="Count",
    color="Clinical Significance",
    title="Distribution of Clinical Significance",
    text="Count"
)

fig1.update_layout(
    template="plotly_white",
    xaxis_title="Clinical Significance",
    yaxis_title="Number of Variants",
    showlegend=False
)

fig1.write_html(output_dir / "01_clinical_significance.html")

# =====================================
# 5. Variant Types
# =====================================

type_counts = (
    variants["variant_type"]
    .fillna("Unknown")
    .value_counts()
    .reset_index()
)

type_counts.columns = ["Variant Type", "Count"]

fig2 = px.pie(
    type_counts,
    names="Variant Type",
    values="Count",
    title="Distribution of Variant Types",
    hole=0.35
)

fig2.update_layout(template="plotly_white")

fig2.write_html(output_dir / "02_variant_types.html")

# =====================================
# 6. Review Status
# =====================================

review_counts = (
    variants["review_status"]
    .fillna("Unknown")
    .value_counts()
    .reset_index()
)

review_counts.columns = ["Review Status", "Count"]

fig3 = px.bar(
    review_counts,
    x="Count",
    y="Review Status",
    orientation="h",
    title="Distribution of Review Status",
    text="Count"
)

fig3.update_layout(
    template="plotly_white",
    xaxis_title="Number of Variants",
    yaxis_title="Review Status"
)

fig3.write_html(output_dir / "03_review_status.html")

# =====================================
# 7. Top 15 Genes by Variant Count
# =====================================

gene_counts = (
    variants["gene_symbol"]
    .fillna("Unknown")
    .value_counts()
    .head(15)
    .reset_index()
)

gene_counts.columns = ["Gene Symbol", "Variant Count"]

fig4 = px.bar(
    gene_counts,
    x="Variant Count",
    y="Gene Symbol",
    orientation="h",
    title="Top 15 Genes by Number of Variants",
    text="Variant Count"
)

fig4.update_layout(
    template="plotly_white",
    yaxis={"categoryorder": "total ascending"},
    xaxis_title="Number of Variants",
    yaxis_title="Gene"
)

fig4.write_html(output_dir / "04_top_genes.html")

# =====================================
# 8. Finish
# =====================================

engine.dispose()

print("\nVISUALIZATIONS CREATED SUCCESSFULLY")
print("-----------------------------------")

for file in sorted(output_dir.glob("*.html")):
    print(file.name)

print("\nOutput folder:", output_dir)

#%%
# 1. Libraries
import traceback
from pathlib import Path
import hashlib
import json
import os
import time
from datetime import datetime, timedelta, timezone

import requests
import psycopg2
from psycopg2.extras import execute_values
from dotenv import load_dotenv
from pathlib import Path

load_dotenv(Path(__file__).resolve().parent.parent / ".env")

#%%
# 2. Configuration
CLINVAR_QUERY = "cancer"
RECORD_INTERVAL = 1.0
REQUEST_DELAY = 1.2
UPDATE_CHECK_INTERVAL = 300
UPDATE_LOOKBACK_DAYS = 2
BATCH_SIZE = 10000
CHECKPOINT_EVERY = 20

PG_HOST = os.getenv("PG_HOST", "localhost")
PG_PORT = os.getenv("PG_PORT", "5432")
PG_DATABASE = os.getenv("PG_DATABASE", "depi_genomics")
PG_SCHEMA = os.getenv("PG_SCHEMA", "genetic_variants")
PG_USERNAME = os.getenv("PG_USERNAME", "postgres")
PG_PASSWORD = os.getenv("PG_PASSWORD", "")

ESEARCH_URL = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi"
ESUMMARY_URL = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi"
GENE_SUMMARY_URL = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi"
VARIATION_BASE_URL = "https://api.ncbi.nlm.nih.gov/variation/v0/beta/sequence"
ALFA_BASE_URL = "https://api.ncbi.nlm.nih.gov/variation/v0/interval"
FREQUENCY_METADATA_URL = "https://api.ncbi.nlm.nih.gov/variation/v0/metadata/frequency"

session = requests.Session()
session.headers.update({"User-Agent": "cancer-monitor/1.0"})
last_request_time = 0.0


#%%
# 3. PostgreSQL connection and schema
class CursorAdapter:
    """Preserve the notebook's execute(sql, arg1, arg2) calling style."""
    def __init__(self, cursor):
        self._cursor = cursor

    @staticmethod
    def _sql(sql):
        # The original notebook used SQL Server's '?' placeholders.
        return sql.replace("?", "%s")

    def execute(self, sql, *params):
        sql = self._sql(sql)
        if not params:
            self._cursor.execute(sql)
        elif len(params) == 1 and isinstance(params[0], (tuple, list)):
            self._cursor.execute(sql, tuple(params[0]))
        else:
            self._cursor.execute(sql, tuple(params))
        return self

    def executemany(self, sql, rows):
        self._cursor.executemany(self._sql(sql), rows)
        return self

    def __getattr__(self, name):
        return getattr(self._cursor, name)


class ConnectionAdapter:
    def __init__(self, connection):
        self._connection = connection

    def cursor(self):
        return CursorAdapter(self._connection.cursor())

    def commit(self):
        return self._connection.commit()

    def rollback(self):
        return self._connection.rollback()

    def close(self):
        return self._connection.close()

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc_value, tb):
        if exc_type is not None:
            self.rollback()
        self.close()

    def __getattr__(self, name):
        return getattr(self._connection, name)


def connect_db(autocommit=False):
    raw = psycopg2.connect(
        host=PG_HOST,
        port=PG_PORT,
        dbname=PG_DATABASE,
        user=PG_USERNAME,
        password=PG_PASSWORD,
    )
    raw.autocommit = autocommit
    return ConnectionAdapter(raw)


def sql_table(name):
    # Schema/table identifiers are quoted; values must still use parameters.
    safe_schema = PG_SCHEMA.replace('"', '""')
    safe_name = name.replace('"', '""')
    return f'"{safe_schema}"."{safe_name}"'


DDL = [
    f'CREATE SCHEMA IF NOT EXISTS "{PG_SCHEMA.replace(chr(34), chr(34)*2)}"',
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('clinvar_variants')} (
        clinvar_id VARCHAR(50) PRIMARY KEY,
        accession VARCHAR(100),
        variant_name VARCHAR(1000),
        variant_type VARCHAR(255),
        gene_symbol VARCHAR(255),
        protein_change VARCHAR(500),
        chromosome VARCHAR(100),
        position_grch38 BIGINT,
        stop_grch38 BIGINT,
        reference_allele VARCHAR(1000),
        alternate_allele VARCHAR(1000),
        canonical_spdi VARCHAR(2000),
        seq_id VARCHAR(255),
        position_spdi BIGINT,
        clinical_significance VARCHAR(1000),
        review_status VARCHAR(1000),
        last_checked TIMESTAMP,
        record_hash CHAR(64),
        raw_summary_json TEXT
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('genes')} (
        gene_id BIGINT PRIMARY KEY,
        gene_symbol VARCHAR(255),
        description VARCHAR(2000),
        status VARCHAR(255),
        currentid VARCHAR(100),
        chromosome VARCHAR(100),
        geneticsource VARCHAR(255),
        map_location VARCHAR(255),
        otheraliases TEXT,
        otherdesignations TEXT,
        nomenclaturesymbol VARCHAR(255),
        nomenclaturename VARCHAR(1000),
        nomenclaturestatus VARCHAR(255),
        mim TEXT,
        geneweight DOUBLE PRECISION,
        summary TEXT,
        organism VARCHAR(255),
        raw_gene_json TEXT
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('variant_genes')} (
        clinvar_id VARCHAR(50) NOT NULL REFERENCES {sql_table('clinvar_variants')}(clinvar_id),
        gene_id BIGINT NOT NULL REFERENCES {sql_table('genes')}(gene_id),
        PRIMARY KEY (clinvar_id, gene_id)
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('variant_conditions')} (
        clinvar_id VARCHAR(50) NOT NULL REFERENCES {sql_table('clinvar_variants')}(clinvar_id),
        condition_name VARCHAR(1000) NOT NULL,
        PRIMARY KEY (clinvar_id, condition_name)
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('populations')} (
        sample_id VARCHAR(100) PRIMARY KEY,
        population VARCHAR(500),
        parent_population VARCHAR(500)
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('alfa_frequencies')} (
        clinvar_id VARCHAR(50) NOT NULL REFERENCES {sql_table('clinvar_variants')}(clinvar_id),
        build_id VARCHAR(100),
        site_id VARCHAR(255) NOT NULL,
        reference_allele VARCHAR(1000),
        project_id VARCHAR(255) NOT NULL,
        sample_id VARCHAR(100) NOT NULL,
        allele VARCHAR(1000) NOT NULL,
        allele_count BIGINT,
        PRIMARY KEY (clinvar_id, site_id, project_id, sample_id, allele)
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('gene_genomic_locations')} (
        location_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
        gene_id BIGINT NOT NULL REFERENCES {sql_table('genes')}(gene_id),
        assembly VARCHAR(100),
        chromosome VARCHAR(100),
        genomic_accession VARCHAR(255),
        start_position BIGINT,
        end_position BIGINT,
        strand INT,
        raw_location_json TEXT
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('gene_mim')} (
        gene_id BIGINT NOT NULL REFERENCES {sql_table('genes')}(gene_id),
        mim_id VARCHAR(100) NOT NULL,
        PRIMARY KEY (gene_id, mim_id)
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('pipeline_queue')} (
        clinvar_uid VARCHAR(100) PRIMARY KEY,
        status VARCHAR(20) NOT NULL DEFAULT 'pending',
        attempts INT NOT NULL DEFAULT 0,
        added_at TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC'),
        updated_at TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC'),
        last_error TEXT
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('pipeline_events')} (
        event_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
        event_time TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC'),
        event_type VARCHAR(80) NOT NULL,
        record_id VARCHAR(100),
        details_json TEXT
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('pipeline_state')} (
        state_key VARCHAR(100) PRIMARY KEY,
        state_value TEXT,
        updated_at TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC')
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('sensor_readings')} (
        reading_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
        reading_time TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC'),
        sensor_id VARCHAR(100) NOT NULL,
        clinvar_variation_id VARCHAR(50) NOT NULL,
        gene_symbol VARCHAR(30) NOT NULL,
        variant_label VARCHAR(100) NOT NULL,
        signal_value DOUBLE PRECISION NOT NULL,
        threshold_value DOUBLE PRECISION NOT NULL,
        detected BOOLEAN NOT NULL,
        is_simulated BOOLEAN NOT NULL DEFAULT TRUE
    )
    """,
    f"""
    CREATE TABLE IF NOT EXISTS {sql_table('sensor_alerts')} (
        alert_id BIGINT GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
        alert_time TIMESTAMP NOT NULL DEFAULT (NOW() AT TIME ZONE 'UTC'),
        sensor_id VARCHAR(100) NOT NULL,
        clinvar_variation_id VARCHAR(50) NOT NULL,
        gene_symbol VARCHAR(30) NOT NULL,
        variant_label VARCHAR(100) NOT NULL,
        signal_value DOUBLE PRECISION NOT NULL,
        threshold_value DOUBLE PRECISION NOT NULL,
        alert_message VARCHAR(1000) NOT NULL,
        is_simulated BOOLEAN NOT NULL DEFAULT TRUE
    )
    """,
]

with connect_db() as conn:
    cur = conn.cursor()
    for statement in DDL:
        cur.execute(statement)
    conn.commit()

print(f"PostgreSQL database ready: {PG_DATABASE}; schema: {PG_SCHEMA}.")

def now_utc():
    return datetime.now(timezone.utc).replace(tzinfo=None)

def now_iso():
    return datetime.now(timezone.utc).isoformat()

def json_text(value):
    return json.dumps(value, ensure_ascii=False, default=str)

def fingerprint(data):
    return hashlib.sha256(
        json.dumps(data, sort_keys=True, ensure_ascii=False, default=str).encode("utf-8")
    ).hexdigest()

def log_event(event_type, record_id=None, details=None):
    with connect_db() as conn:
        conn.cursor().execute(
            f"INSERT INTO {sql_table('pipeline_events')}(event_type,record_id,details_json) VALUES (?,?,?)",
            (str(event_type), None if record_id is None else str(record_id), json_text(details or {}))
        )
        conn.commit()

def log_error(stage, record_id, error):
    log_event("ERROR:" + str(stage), record_id, {"error": str(error)})


def request_json(url, params=None, timeout=90):
    global last_request_time

    max_retries = 4
    retry_wait = 5

    for attempt in range(max_retries):
        # Respect the delay between API requests
        elapsed = time.monotonic() - last_request_time

        if elapsed < REQUEST_DELAY:
            time.sleep(REQUEST_DELAY - elapsed)

        response = None

        try:
            response = session.get(
                url,
                params=params,
                timeout=timeout
            )

            last_request_time = time.monotonic()

            # Retry only temporary server/rate-limit errors
            if response.status_code in (429, 500, 502, 503, 504):
                response.raise_for_status()

            response.raise_for_status()

            return response.json()

        except (
            requests.exceptions.Timeout,
            requests.exceptions.ConnectionError
        ) as e:
            last_request_time = time.monotonic()
            error = e

        except requests.exceptions.HTTPError as e:
            last_request_time = time.monotonic()

            if response is None or response.status_code not in (
                429, 500, 502, 503, 504
            ):
                raise

            error = e

        if attempt < max_retries - 1:
            wait = retry_wait * (2 ** attempt)

            print(
                f"API request failed (attempt {attempt + 1}/"
                f"{max_retries}): {error}. "
                f"Retrying in {wait} seconds..."
            )

            time.sleep(wait)

        else:
            raise error




def execute_many(cur, sql, rows):
    rows = list(rows)
    if rows:
        cur.executemany(sql, rows)

def get_existing_hash(clinvar_id):
    with connect_db() as conn:
        row = conn.cursor().execute(
            f"SELECT record_hash FROM {sql_table('clinvar_variants')} WHERE clinvar_id=?",
            str(clinvar_id)
        ).fetchone()
    return row[0] if row else None

def upsert_gene(cur, gene):
    gene_id = int(gene["gene_id"])
    values = (
        gene_id,
        gene.get("gene_symbol"), gene.get("description"), gene.get("status"),
        str(gene.get("currentid")) if gene.get("currentid") is not None else None,
        str(gene.get("chromosome")) if gene.get("chromosome") is not None else None,
        gene.get("geneticsource"), gene.get("map_location"),
        json_text(gene.get("otheraliases")) if gene.get("otheraliases") is not None else None,
        json_text(gene.get("otherdesignations")) if gene.get("otherdesignations") is not None else None,
        gene.get("nomenclaturesymbol"), gene.get("nomenclaturename"),
        gene.get("nomenclaturestatus"),
        json_text(gene.get("mim")) if gene.get("mim") is not None else None,
        float(gene["geneweight"]) if gene.get("geneweight") not in (None, "") else None,
        gene.get("summary"), gene.get("organism"), json_text(gene.get("_raw", {})),
    )
    cur.execute(f"""
        INSERT INTO {sql_table('genes')} (
            gene_id,gene_symbol,description,status,currentid,chromosome,geneticsource,
            map_location,otheraliases,otherdesignations,nomenclaturesymbol,
            nomenclaturename,nomenclaturestatus,mim,geneweight,summary,organism,raw_gene_json
        ) VALUES ({",".join(["%s"] * 18)})
        ON CONFLICT (gene_id) DO UPDATE SET
            gene_symbol=EXCLUDED.gene_symbol,
            description=EXCLUDED.description,
            status=EXCLUDED.status,
            currentid=EXCLUDED.currentid,
            chromosome=EXCLUDED.chromosome,
            geneticsource=EXCLUDED.geneticsource,
            map_location=EXCLUDED.map_location,
            otheraliases=EXCLUDED.otheraliases,
            otherdesignations=EXCLUDED.otherdesignations,
            nomenclaturesymbol=EXCLUDED.nomenclaturesymbol,
            nomenclaturename=EXCLUDED.nomenclaturename,
            nomenclaturestatus=EXCLUDED.nomenclaturestatus,
            mim=EXCLUDED.mim,
            geneweight=EXCLUDED.geneweight,
            summary=EXCLUDED.summary,
            organism=EXCLUDED.organism,
            raw_gene_json=EXCLUDED.raw_gene_json
    """, values)

def upsert_population(cur, sample_id, population, parent_population):
    cur.execute(f"""
        INSERT INTO {sql_table('populations')} (sample_id,population,parent_population)
        VALUES (%s,%s,%s)
        ON CONFLICT (sample_id) DO UPDATE SET
            population=EXCLUDED.population,
            parent_population=EXCLUDED.parent_population
    """, (str(sample_id), population, parent_population))

def write_variant_bundle(parsed, raw_record, gene_records, frequency_rows):
    clinvar_id = str(parsed["clinvar_id"])
    record_hash = fingerprint(raw_record)

    with connect_db() as conn:
        cur = conn.cursor()
        values = (
            clinvar_id,
            parsed.get("accession"), parsed.get("variant_name"), parsed.get("variant_type"),
            parsed.get("gene_symbol"), parsed.get("protein_change"), parsed.get("chromosome"),
            int(parsed["position_grch38"]) if str(parsed.get("position_grch38", "")).isdigit() else None,
            int(parsed["stop_grch38"]) if str(parsed.get("stop_grch38", "")).isdigit() else None,
            parsed.get("reference_allele"), parsed.get("alternate_allele"),
            parsed.get("canonical_spdi"), parsed.get("seq_id"), parsed.get("position_spdi"),
            parsed.get("clinical_significance"), parsed.get("review_status"),
            now_utc(), record_hash, json_text(raw_record),
        )
        cur.execute(f"""
            INSERT INTO {sql_table('clinvar_variants')} (
                clinvar_id,accession,variant_name,variant_type,gene_symbol,protein_change,
                chromosome,position_grch38,stop_grch38,reference_allele,alternate_allele,
                canonical_spdi,seq_id,position_spdi,clinical_significance,review_status,
                last_checked,record_hash,raw_summary_json
            ) VALUES ({",".join(["%s"] * 19)})
            ON CONFLICT (clinvar_id) DO UPDATE SET
                accession=EXCLUDED.accession,
                variant_name=EXCLUDED.variant_name,
                variant_type=EXCLUDED.variant_type,
                gene_symbol=EXCLUDED.gene_symbol,
                protein_change=EXCLUDED.protein_change,
                chromosome=EXCLUDED.chromosome,
                position_grch38=EXCLUDED.position_grch38,
                stop_grch38=EXCLUDED.stop_grch38,
                reference_allele=EXCLUDED.reference_allele,
                alternate_allele=EXCLUDED.alternate_allele,
                canonical_spdi=EXCLUDED.canonical_spdi,
                seq_id=EXCLUDED.seq_id,
                position_spdi=EXCLUDED.position_spdi,
                clinical_significance=EXCLUDED.clinical_significance,
                review_status=EXCLUDED.review_status,
                last_checked=EXCLUDED.last_checked,
                record_hash=EXCLUDED.record_hash,
                raw_summary_json=EXCLUDED.raw_summary_json
        """, values)

        # Replace this variant's dependent rows atomically.
        for child in ("variant_genes", "variant_conditions", "alfa_frequencies"):
            cur.execute(f"DELETE FROM {sql_table(child)} WHERE clinvar_id=%s", (clinvar_id,))

        # Refresh gene locations/MIM links to avoid duplicate rows on reprocessing.
        for gene_id, gene in gene_records.items():
            gene_id = int(gene_id)
            upsert_gene(cur, gene)
            cur.execute(
                f"INSERT INTO {sql_table('variant_genes')} (clinvar_id,gene_id) VALUES (%s,%s) "
                "ON CONFLICT DO NOTHING",
                (clinvar_id, gene_id),
            )

            cur.execute(f"DELETE FROM {sql_table('gene_genomic_locations')} WHERE gene_id=%s", (gene_id,))
            cur.execute(f"DELETE FROM {sql_table('gene_mim')} WHERE gene_id=%s", (gene_id,))

            genomic = gene.get("_raw", {}).get("genomicinfo") or []
            if isinstance(genomic, dict):
                genomic = [genomic]
            for loc in genomic:
                if not isinstance(loc, dict):
                    continue
                accession = loc.get("chraccver") or loc.get("chracc") or "unknown"
                start = loc.get("chrstart")
                end = loc.get("chrstop")
                strand = loc.get("chrstrand") if isinstance(loc.get("chrstrand"), int) else None
                cur.execute(f"""
                    INSERT INTO {sql_table('gene_genomic_locations')}
                      (gene_id,assembly,chromosome,genomic_accession,start_position,end_position,strand,raw_location_json)
                    VALUES (%s,%s,%s,%s,%s,%s,%s,%s)
                """, (gene_id, None, str(loc.get("chr")) if loc.get("chr") is not None else None,
                      accession, start, end, strand, json_text(loc)))

            mim_value = gene.get("_raw", {}).get("mim")
            mim_values = mim_value if isinstance(mim_value, list) else [mim_value]
            for mim_item in mim_values:
                if isinstance(mim_item, dict):
                    mim_id = mim_item.get("mim") or mim_item.get("mim_id") or mim_item.get("id")
                else:
                    mim_id = mim_item
                if mim_id not in (None, ""):
                    cur.execute(f"""
                        INSERT INTO {sql_table('gene_mim')}(gene_id,mim_id)
                        VALUES (%s,%s) ON CONFLICT DO NOTHING
                    """, (gene_id, str(mim_id)))

        execute_many(cur, f"""
            INSERT INTO {sql_table('variant_conditions')}(clinvar_id,condition_name)
            VALUES (%s,%s) ON CONFLICT DO NOTHING
        """, [(clinvar_id, str(x)) for x in sorted(set(parsed.get("conditions") or [])) if x])

        execute_many(cur, f"""
            INSERT INTO {sql_table('alfa_frequencies')}
            (clinvar_id,build_id,site_id,reference_allele,project_id,sample_id,allele,allele_count)
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s)
            ON CONFLICT DO NOTHING
        """, [
            (clinvar_id, str(r.get("build_id")) if r.get("build_id") is not None else None,
             str(r["site_id"]), r.get("ref"), str(r["project_id"]),
             str(r["sample_id"]), str(r["allele"]),
             int(r["allele_count"]) if str(r.get("allele_count", "")).isdigit() else None)
            for r in frequency_rows
        ])
        conn.commit()

    return record_hash

#%% md
# ## 5. NCBI extraction and normalization
#%%
def fetch_clinvar_ids(term=CLINVAR_QUERY, retstart=0, retmax=BATCH_SIZE,
                      mindate=None, maxdate=None):
    params = {"db":"clinvar","term":term,"retstart":retstart,
              "retmax":retmax,"retmode":"json"}
    if mindate and maxdate:
        params.update({"datetype":"mdat","mindate":mindate,"maxdate":maxdate})
    result = request_json(ESEARCH_URL, params=params).get("esearchresult", {})
    return [str(x) for x in result.get("idlist", [])], int(result.get("count", 0))

def fetch_all_clinvar_ids(mindate=None, maxdate=None):
    first, total = fetch_clinvar_ids(retstart=0, retmax=BATCH_SIZE,
                                     mindate=mindate, maxdate=maxdate)
    ids = list(first)
    for start in range(BATCH_SIZE, total, BATCH_SIZE):
        page, _ = fetch_clinvar_ids(retstart=start, retmax=BATCH_SIZE,
                                    mindate=mindate, maxdate=maxdate)
        ids.extend(page)
    return list(dict.fromkeys(ids))

def fetch_clinvar_summary(clinvar_id):
    data = request_json(ESUMMARY_URL, params={
        "db":"clinvar","id":str(clinvar_id),"retmode":"json"
    })
    record = data.get("result", {}).get(str(clinvar_id))
    if not isinstance(record, dict):
        raise ValueError(f"No ClinVar summary returned for {clinvar_id}")
    return record

def extract_conditions(record):
    germline = record.get("germline_classification") or {}
    if not isinstance(germline, dict):
        return []
    return sorted({
        t.get("trait_name") for t in germline.get("trait_set", [])
        if isinstance(t, dict) and t.get("trait_name")
    })

def parse_spdi(spdi):
    if not isinstance(spdi, str):
        return {}
    parts = spdi.split(":")
    if len(parts) != 4 or not parts[1].isdigit():
        return {}
    return {"seq_id":parts[0], "position_spdi":int(parts[1]),
            "deleted_sequence":parts[2], "inserted_sequence":parts[3]}

def parse_clinvar_record(clinvar_id, raw):
    variations = raw.get("variation_set") or []
    variation = next((v for v in variations if isinstance(v,dict) and v.get("canonical_spdi")), {})
    spdi = variation.get("canonical_spdi")
    spdi_fields = parse_spdi(spdi)
    locations = variation.get("variation_loc") or []
    location = next((x for x in locations if isinstance(x,dict)
                     and x.get("assembly_name")=="GRCh38" and x.get("status")=="current"), {})
    genes = raw.get("genes") or []
    gene_ids = sorted({str(g.get("geneid")) for g in genes
                       if isinstance(g,dict) and str(g.get("geneid","")).isdigit()
                       and str(g.get("geneid"))!="0"}, key=int)
    germline = raw.get("germline_classification") or {}
    if not isinstance(germline, dict):
        germline = {}
    return {
        "clinvar_id":str(raw.get("uid",clinvar_id)),
        "accession":raw.get("accession"),
        "variant_name":variation.get("variation_name") or raw.get("title"),
        "variant_type":variation.get("variant_type") or raw.get("obj_type"),
        "gene_symbol":raw.get("gene_sort"),
        "gene_ids":gene_ids,
        "protein_change":raw.get("protein_change"),
        "chromosome":location.get("chr"),
        "position_grch38":location.get("start"),
        "stop_grch38":location.get("stop"),
        "reference_allele":spdi_fields.get("deleted_sequence"),
        "alternate_allele":spdi_fields.get("inserted_sequence"),
        "canonical_spdi":spdi,
        "seq_id":spdi_fields.get("seq_id"),
        "position_spdi":spdi_fields.get("position_spdi"),
        "clinical_significance":germline.get("description"),
        "review_status":germline.get("review_status"),
        "conditions":extract_conditions(raw),
    }

GENE_COLUMNS = [
    "description","status","currentid","chromosome","geneticsource","map_location",
    "otheraliases","otherdesignations","nomenclaturesymbol","nomenclaturename",
    "nomenclaturestatus","mim","geneweight","summary","organism"
]

def fetch_gene_data(gene_ids):
    output = {}

    for gene_id in gene_ids:
        data = request_json(GENE_SUMMARY_URL, params={
            "db": "gene",
            "id": str(gene_id),
            "retmode": "json"
        })

        raw_gene = data.get("result", {}).get(str(gene_id))

        if not isinstance(raw_gene, dict) or raw_gene.get("error"):
            log_error("gene", gene_id, "No valid Gene summary returned")
            continue

        gene = {k: raw_gene.get(k) for k in GENE_COLUMNS}

        gene["gene_id"] = str(raw_gene.get("uid", gene_id))
        gene["gene_symbol"] = (
            raw_gene.get("nomenclaturesymbol") or raw_gene.get("name")
        )
        gene["map_location"] = raw_gene.get("maplocation")

        # Convert NCBI organism object to a SQL-compatible string
        organism = raw_gene.get("organism")

        if isinstance(organism, dict):
            gene["organism"] = (
                organism.get("scientificname")
                or organism.get("commonname")
                or json_text(organism)
            )
        elif organism is not None:
            gene["organism"] = str(organism)
        else:
            gene["organism"] = None

        gene["_raw"] = raw_gene
        output[str(gene_id)] = gene

    return output


def fetch_alfa_data(record):
    seq_id = record.get("seq_id")
    position = record.get("position_spdi")
    deleted = record.get("reference_allele")

    if seq_id is None or position is None or deleted is None:
        return {
            "build_id": None,
            "results": {}
        }

    length = max(len(str(deleted)), 1)

    url = (
        f"{ALFA_BASE_URL}/"
        f"{seq_id}:{position}:{length}/"
        "overlapping_frequency_records"
    )

    return request_json(url, timeout=90)


def flatten_alfa_response(clinvar_id, data):
    rows = []
    for site_id, site_data in (data.get("results") or {}).items():
        if not isinstance(site_data, dict):
            continue
        for project_id, project_data in (site_data.get("counts") or {}).items():
            if not isinstance(project_data, dict):
                continue
            for sample_id, allele_counts in (project_data.get("allele_counts") or {}).items():
                if not isinstance(allele_counts, dict):
                    continue
                for allele, count in allele_counts.items():
                    rows.append({
                        "clinvar_id":str(clinvar_id),"build_id":data.get("build_id"),
                        "site_id":site_id,"ref":site_data.get("ref"),
                        "project_id":project_id,"sample_id":sample_id,
                        "allele":allele,"allele_count":count
                    })
    return rows

#%% md
# ## 6. Population metadata → `populations`
# 
# The population metadata is loaded directly into PostgreSQL. The original metadata JSON is not saved as a local data file.
#%%
def load_population_metadata():
    response = request_json(FREQUENCY_METADATA_URL)
    rows = []

    def walk(populations, parent=None):
        for pop in populations or []:
            name = pop.get("name")
            sample_id = pop.get("biosample_id")
            if sample_id is not None:
                rows.append((str(sample_id), name, parent))
            walk(pop.get("subs", []), name)

    for dataset in response if isinstance(response, list) else []:
        walk(dataset.get("populations", []))

    with connect_db() as conn:
        cur = conn.cursor()
        for sample_id, name, parent in rows:
            upsert_population(cur, sample_id, name, parent)
        conn.commit()

    print(f"Loaded/updated {len(rows)} population rows.")
    return len(rows)

# Run once now; safe to rerun because sample_id is the primary key.
load_population_metadata()

#%% md
# ## 7. Process each ClinVar record and write it to SQL Server
#%%
def process_record(clinvar_id):
    raw = fetch_clinvar_summary(clinvar_id)
    parsed = parse_clinvar_record(clinvar_id, raw)
    new_hash = fingerprint(raw)
    old_hash = get_existing_hash(parsed["clinvar_id"])

    if old_hash == new_hash:
        return "UNCHANGED"

    genes = fetch_gene_data(parsed["gene_ids"])
    alfa = fetch_alfa_data(parsed)
    frequency_rows = flatten_alfa_response(parsed["clinvar_id"], alfa)

    # All related SQL writes occur in one transaction.
    write_variant_bundle(parsed, raw, genes, frequency_rows)

    status = "NEW_RECORD" if old_hash is None else "UPDATED_RECORD"
    log_event(status, parsed["clinvar_id"], {
        "gene_ids": parsed["gene_ids"],
        "has_spdi": bool(parsed.get("canonical_spdi")),
        "frequency_rows": len(frequency_rows)
    })
    return status

#%% md
# ## 8. Persistent queue and continuous monitoring
# 
# The queue, processed IDs, event logs and scientific records are stored in PostgreSQL.
#%%
# 8. SQL-backed queue, processed IDs, checkpoints and continuous monitoring
def sql_fetch_ids(sql, params=()):
    with connect_db() as conn:
        return [str(row[0]) for row in conn.cursor().execute(sql, params).fetchall()]

def load_processed_ids():
    return set(sql_fetch_ids(f"SELECT state_value FROM {sql_table('pipeline_state')} WHERE state_key LIKE 'processed:%'"))

def queue_add(ids):
    ids = list(dict.fromkeys(str(uid) for uid in ids))
    if not ids:
        return 0
    with connect_db() as conn:
        cur = conn.cursor()
        cur.executemany(f"""
            INSERT INTO {sql_table('pipeline_queue')}(clinvar_uid,status)
            VALUES (%s,'pending')
            ON CONFLICT (clinvar_uid) DO NOTHING
        """, [(uid,) for uid in ids])
        added = cur.rowcount
        conn.commit()
    return added


def queue_take():
    # SKIP LOCKED lets multiple workers claim different pending rows safely.
    with connect_db() as conn:
        cur = conn.cursor()
        row = cur.execute(f"""
            WITH candidate AS (
                SELECT clinvar_uid
                FROM {sql_table('pipeline_queue')}
                WHERE status='pending'
                ORDER BY added_at
                FOR UPDATE SKIP LOCKED
                LIMIT 1
            )
            UPDATE {sql_table('pipeline_queue')} AS q
            SET status='processing',
                attempts=q.attempts+1,
                updated_at=(NOW() AT TIME ZONE 'UTC')
            FROM candidate
            WHERE q.clinvar_uid=candidate.clinvar_uid
            RETURNING q.clinvar_uid
        """).fetchone()
        conn.commit()
        return str(row[0]) if row else None


def queue_finish(uid, status):
    with connect_db() as conn:
        cur = conn.cursor()
        cur.execute(f"""
            UPDATE {sql_table('pipeline_queue')}
            SET status='done',last_error=NULL,updated_at=(NOW() AT TIME ZONE 'UTC')
            WHERE clinvar_uid=%s
        """, (str(uid),))
        cur.execute(f"""
            INSERT INTO {sql_table('pipeline_state')}(state_key,state_value)
            VALUES (%s,%s)
            ON CONFLICT (state_key) DO UPDATE SET
                state_value=EXCLUDED.state_value,
                updated_at=(NOW() AT TIME ZONE 'UTC')
        """, ("processed:" + str(uid), str(uid)))
        conn.commit()


def queue_retry(uid, error):
    with connect_db() as conn:
        cur = conn.cursor()
        cur.execute(f"""
            UPDATE {sql_table('pipeline_queue')}
            SET status=CASE WHEN attempts >= 3 THEN 'failed' ELSE 'pending' END,
                last_error=%s,
                updated_at=(NOW() AT TIME ZONE 'UTC')
            WHERE clinvar_uid=%s
        """, (str(error), str(uid)))
        conn.commit()

def queue_count():
    with connect_db() as conn:
        row=conn.cursor().execute(f"SELECT COUNT(*) FROM {sql_table('pipeline_queue')} WHERE status='pending'").fetchone()
        return int(row[0])

def initialize_queue():
    with connect_db() as conn:
        count=conn.cursor().execute(f"SELECT COUNT(*) FROM {sql_table('pipeline_queue')}").fetchone()[0]
    if count:
        print(f"Resuming SQL queue: {queue_count()} pending.")
        return
    print("Starting initial ClinVar search...")
    ids=fetch_all_clinvar_ids()
    queue_add(ids)
    print(f"Found {len(ids)} ClinVar UIDs and inserted them into SQL queue.")


def monitor_loop():
    initialize_queue()
    last_update_check = time.monotonic()
    print("PostgreSQL ClinVar pipeline started. Press Ctrl+C to stop.")

    try:
        while True:
            if time.monotonic() - last_update_check >= UPDATE_CHECK_INTERVAL:
                today = datetime.now(timezone.utc).date()
                start_date = today - timedelta(days=UPDATE_LOOKBACK_DAYS)

                try:
                    ids = fetch_all_clinvar_ids(
                        mindate=start_date.isoformat(),
                        maxdate=today.isoformat()
                    )
                    added = queue_add(ids)
                    log_event(
                        "UPDATE_SEARCH",
                        "ALL",
                        {"found": len(ids), "insert_attempts": added}
                    )
                    print(f"[{now_iso()}] Update search: {len(ids)} IDs found.")
                    last_update_check = time.monotonic()

                except Exception as exc:
                    print("Update search failed:", exc)
                    traceback.print_exc()
                    log_error("update_search", "ALL", exc)

            uid = queue_take()

            if uid is None:
                time.sleep(2)
                continue

            started = time.monotonic()

            try:
                status = process_record(uid)
                queue_finish(uid, status)
                print(f"[{now_iso()}] {status}: {uid}")

            except Exception as exc:
                print(f"\nProcessing failed for {uid}: {exc}")
                traceback.print_exc()

                queue_retry(uid, exc)
                log_error("clinvar_processing", uid, exc)
                time.sleep(5)

            remaining = RECORD_INTERVAL - (time.monotonic() - started)
            if remaining > 0:
                time.sleep(remaining)

    except KeyboardInterrupt:
        print("\nStopping pipeline. SQL queue and checkpoints are already saved.")

#%% md
# ## 9. Verify PostgreSQL row counts
# 
# Run this after loading data (or while the pipeline is paused).
#%%
TABLES = [
    "clinvar_variants", "genes", "variant_genes", "variant_conditions",
    "alfa_frequencies", "populations", "gene_genomic_locations", "gene_mim",
    "pipeline_queue", "pipeline_events", "pipeline_state", "sensor_readings", "sensor_alerts"
]

with connect_db() as conn:
    cur = conn.cursor()
    for table in TABLES:
        count = cur.execute(f"SELECT COUNT(*) FROM {sql_table(table)}").fetchone()[0]
        print(f"{table:28s} {count:>12,}")

# When connection settings are correct and you are ready to start:
monitor_loop()

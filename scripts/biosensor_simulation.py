
import os
import time
import random
from datetime import datetime

import mssql_python
from dotenv import load_dotenv


# =========================================================
# 1. CONFIGURATION
# =========================================================

load_dotenv()

SQL_SERVER = os.getenv(
    "SQL_SERVER",
    r"DESKTOP-8VTE7C7\TOSHIBA"
)

SQL_DATABASE = os.getenv("SQL_DATABASE", "ClinVar")
SQL_SCHEMA = os.getenv("SQL_SCHEMA", "genetic_variants")

SQL_TRUSTED_CONNECTION = os.getenv(
    "SQL_TRUSTED_CONNECTION", "yes"
)

SQL_USERNAME = os.getenv("SQL_USERNAME", "")
SQL_PASSWORD = os.getenv("SQL_PASSWORD", "")

SQL_ENCRYPT = os.getenv("SQL_ENCRYPT", "yes")
SQL_TRUST_SERVER_CERTIFICATE = os.getenv(
    "SQL_TRUST_SERVER_CERTIFICATE", "yes"
)

SENSOR_ID = "SIM-BIOSENSOR-01"

THRESHOLD = 0.70

SAMPLE_INTERVAL = 10

VARIANT_PROBABILITY = 0.35

# Overlapping signal ranges simulate measurement errors.
POSITIVE_SIGNAL_RANGE = (0.55, 0.98)
NEGATIVE_SIGNAL_RANGE = (0.10, 0.82)


# =========================================================
# 2. TARGET VARIANTS
# =========================================================

PANEL = [
    {
        "gene": "BRAF",
        "variant": "V600E",
        "search_terms": ["V600E", "Val600Glu"]
    },
    {
        "gene": "KRAS",
        "variant": "G12D",
        "search_terms": ["G12D", "Gly12Asp"]
    },
    {
        "gene": "KRAS",
        "variant": "G12C",
        "search_terms": ["G12C", "Gly12Cys"]
    },
    {
        "gene": "EGFR",
        "variant": "L858R",
        "search_terms": ["L858R", "Leu858Arg"]
    },
    {
        "gene": "EGFR",
        "variant": "exon19del",
        "search_terms": [
            "exon19del",
            "exon 19 deletion",
            "E746_A750del"
        ]
    },
    {
        "gene": "PIK3CA",
        "variant": "H1047R",
        "search_terms": ["H1047R", "His1047Arg"]
    },
    {
        "gene": "TP53",
        "variant": "R248Q",
        "search_terms": ["R248Q", "Arg248Gln"]
    },
    {
        "gene": "TP53",
        "variant": "R273H",
        "search_terms": ["R273H", "Arg273His"]
    }
]


# =========================================================
# 3. DATABASE CONNECTION
# =========================================================

def make_connection_string():

    if SQL_TRUSTED_CONNECTION.lower() in (
        "yes", "true", "1"
    ):

        return (
            f"Server={SQL_SERVER};"
            f"Database={SQL_DATABASE};"
            "Trusted_Connection=yes;"
            f"Encrypt={SQL_ENCRYPT};"
            f"TrustServerCertificate={SQL_TRUST_SERVER_CERTIFICATE};"
        )

    return (
        f"Server={SQL_SERVER};"
        f"Database={SQL_DATABASE};"
        f"UID={SQL_USERNAME};"
        f"PWD={SQL_PASSWORD};"
        f"Encrypt={SQL_ENCRYPT};"
        f"TrustServerCertificate={SQL_TRUST_SERVER_CERTIFICATE};"
    )


def db():

    connection_string = make_connection_string()

    return mssql_python.connect(connection_string)


# =========================================================
# 4. FIND VARIANTS IN CLINVAR
# =========================================================

def find_clinvar_variant(cursor, target):

    gene = target["gene"]

    conditions = []
    parameters = [gene]

    for term in target["search_terms"]:

        conditions.append(
            "(protein_change LIKE ? OR variant_name LIKE ?)"
        )

        pattern = f"%{term}%"

        parameters.extend([pattern, pattern])

    search_condition = " OR ".join(conditions)

    query = f"""
    SELECT TOP 1
        clinvar_id,
        accession,
        gene_symbol,
        protein_change,
        variant_name
    FROM [{SQL_SCHEMA}].[clinvar_variants]
    WHERE gene_symbol = ?
      AND ({search_condition})
    ORDER BY clinvar_id DESC;
    """

    cursor.execute(query, tuple(parameters))

    return cursor.fetchone()


def load_panel():

    connection = db()
    cursor = connection.cursor()

    active_panel = []

    print("\nChecking ClinVar target variants...\n")

    try:

        for target in PANEL:

            row = find_clinvar_variant(cursor, target)

            if row is None:

                print(
                    f"NOT FOUND | "
                    f"{target['gene']} {target['variant']}"
                )

                continue

            # ClinVar accession is preferred.
            # ESummary UID is used only if accession is unavailable.
            clinvar_identifier = (
                str(row[1])
                if row[1] is not None
                else str(row[0])
            )

            active_panel.append({
                "gene": target["gene"],
                "variant": target["variant"],
                "clinvar_id": clinvar_identifier
            })

            print(
                f"FOUND | "
                f"{target['gene']} {target['variant']} | "
                f"ClinVar: {clinvar_identifier}"
            )

    finally:

        cursor.close()
        connection.close()

    return active_panel


# =========================================================
# 5. SIMULATE SAMPLE AND SENSOR SIGNAL
# =========================================================

def simulate_signal():

    # Synthetic ground truth:
    # Does this simulated sample contain the target variant?

    target_present = (
        random.random() < VARIANT_PROBABILITY
    )

    if target_present:

        signal = random.uniform(
            *POSITIVE_SIGNAL_RANGE
        )

    else:

        signal = random.uniform(
            *NEGATIVE_SIGNAL_RANGE
        )

    detected = signal >= THRESHOLD

    return {
        "target_present": target_present,
        "signal": round(signal, 4),
        "detected": detected
    }


# =========================================================
# 6. SAVE SENSOR READING
# =========================================================

def save_reading(cursor, target, result):

    query = f"""
    INSERT INTO [{SQL_SCHEMA}].[sensor_readings]
    (
        sensor_id,
        clinvar_variation_id,
        gene_symbol,
        variant_label,
        signal_value,
        threshold_value,
        detected,
        is_simulated
    )
    VALUES (?, ?, ?, ?, ?, ?, ?, ?);
    """

    cursor.execute(
        query,
        (
            SENSOR_ID,
            target["clinvar_id"],
            target["gene"],
            target["variant"],
            result["signal"],
            THRESHOLD,
            result["detected"],
            1
        )
    )


# =========================================================
# 7. SAVE ALERT
# =========================================================

def save_alert(cursor, target, result):

    alert_message = (
        f"Signal exceeded threshold for "
        f"{target['gene']} {target['variant']}"
    )

    query = f"""
    INSERT INTO [{SQL_SCHEMA}].[sensor_alerts]
    (
        sensor_id,
        clinvar_variation_id,
        gene_symbol,
        variant_label,
        signal_value,
        threshold_value,
        alert_message,
        is_simulated
    )
    VALUES (?, ?, ?, ?, ?, ?, ?, ?);
    """

    cursor.execute(
        query,
        (
            SENSOR_ID,
            target["clinvar_id"],
            target["gene"],
            target["variant"],
            result["signal"],
            THRESHOLD,
            alert_message,
            1
        )
    )


# =========================================================
# 8. SIMULATE ONE SENSOR CYCLE
# =========================================================

def simulate_once(active_panel):

    connection = db()
    cursor = connection.cursor()

    print("\n" + "=" * 65)
    print("BIOSENSOR SIMULATION")
    print(datetime.now())
    print("=" * 65)

    try:

        for target in active_panel:

            result = simulate_signal()

            save_reading(cursor, target, result)

            if result["detected"]:

                save_alert(cursor, target, result)

                status = "ALARM"

            else:

                status = "NO DETECTION"

            print(
                f"{target['gene']} | "
                f"{target['variant']} | "
                f"Signal={result['signal']:.3f} | "
                f"Threshold={THRESHOLD} | "
                f"Target present={result['target_present']} | "
                f"Result={status}"
            )

        connection.commit()

        print("\nAll readings saved successfully.")

    except Exception:

        connection.rollback()
        raise

    finally:

        cursor.close()
        connection.close()


# =========================================================
# 9. CONTINUOUS SIMULATION
# =========================================================

def run_forever():

    print("\nStarting Biosensor Simulator...")

    active_panel = load_panel()

    if not active_panel:

        print(
            "\nNo matching variants were found in ClinVar."
        )

        return

    print(
        f"\nActive targets: {len(active_panel)}"
    )

    print(
        f"Sensor ID: {SENSOR_ID}"
    )

    print(
        f"Threshold: {THRESHOLD}"
    )

    print(
        f"Interval: {SAMPLE_INTERVAL} seconds"
    )

    print("\nSimulation started. Press Ctrl+C to stop.")

    try:

        while True:

            simulate_once(active_panel)

            time.sleep(SAMPLE_INTERVAL)

    except KeyboardInterrupt:

        print("\nSimulation stopped by user.")


# =========================================================
# 10. MAIN
# =========================================================

if __name__ == "__main__":

    run_forever()

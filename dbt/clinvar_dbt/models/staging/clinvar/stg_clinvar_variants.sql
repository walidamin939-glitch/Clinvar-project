
SELECT
    NULLIF(TRIM(clinvar_id), '') AS clinvar_id,
    NULLIF(TRIM(accession), '') AS accession,
    NULLIF(TRIM(variant_name), '') AS variant_name,
    NULLIF(TRIM(variant_type), '') AS variant_type,
    NULLIF(TRIM(gene_symbol), '') AS gene_symbol,
    NULLIF(TRIM(protein_change), '') AS protein_change,
    NULLIF(TRIM(chromosome), '') AS chromosome,
    position_grch38,
    stop_grch38,
    reference_allele,
    alternate_allele,
    canonical_spdi,
    seq_id,
    position_spdi,
    clinical_significance,
    review_status,
    last_checked,
    record_hash,
    raw_summary_json

FROM {{ source('clinvar', 'clinvar_variants') }}

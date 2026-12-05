SELECT
    clinvar_id,
    accession,
    variant_name,
    variant_type,
    gene_symbol,
    protein_change,
    chromosome,
    position_grch38,
    stop_grch38,
    reference_allele,
    alternate_allele,
    clinical_significance,
    review_status,
    last_checked
FROM {{ ref('stg_clinvar_variants') }}

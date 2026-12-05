SELECT
    clinvar_id,
    accession,
    variant_name,
    gene_symbol,
    clinical_significance,
    condition_name
FROM {{ ref('int_variant_conditions') }}

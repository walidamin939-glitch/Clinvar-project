SELECT
    v.clinvar_id,
    v.accession,
    v.variant_name,
    v.gene_symbol,
    v.clinical_significance,
    vc.condition_name
FROM {{ ref('stg_clinvar_variants') }} v
LEFT JOIN {{ ref('stg_variant_conditions') }} vc
    ON v.clinvar_id = vc.clinvar_id

WITH variants AS (

    SELECT *
    FROM {{ ref('int_variants_enriched') }}

)

SELECT
   MD5(clinvar_id::TEXT) AS variant_key,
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
    standardized_significance,
    review_status,
    last_checked

FROM variants
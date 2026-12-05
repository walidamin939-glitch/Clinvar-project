SELECT
    TRIM(clinvar_id) AS clinvar_id,
    gene_id
FROM {{ source('clinvar', 'variant_genes') }}

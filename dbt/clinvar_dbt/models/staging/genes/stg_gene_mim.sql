SELECT
    gene_id,
    TRIM(mim_id) AS mim_id
FROM {{ source('clinvar', 'gene_mim') }}

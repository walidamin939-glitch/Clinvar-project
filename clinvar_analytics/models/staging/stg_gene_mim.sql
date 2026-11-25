SELECT *
FROM {{ source('genetic_variants', 'gene_mim') }}

SELECT *
FROM {{ source('genetic_variants', 'variant_genes') }}

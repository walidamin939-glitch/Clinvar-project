SELECT *
FROM {{ source('genetic_variants', 'clinvar_variants') }}
SELECT *
FROM {{ source('genetic_variants', 'genes') }}

SELECT *
FROM {{ source('genetic_variants', 'populations') }}

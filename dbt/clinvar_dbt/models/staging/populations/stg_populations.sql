SELECT
    TRIM(sample_id) AS sample_id,
    TRIM(population) AS population,
    TRIM(parent_population) AS parent_population
FROM {{ source('clinvar', 'populations') }}

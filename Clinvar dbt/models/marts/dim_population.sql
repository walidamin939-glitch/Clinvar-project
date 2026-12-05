SELECT
    MD5(sample_id::TEXT) AS population_key,
    sample_id,
    population,
    parent_population
FROM {{ ref('stg_populations') }}
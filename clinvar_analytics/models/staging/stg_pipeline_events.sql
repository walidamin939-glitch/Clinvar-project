SELECT *
FROM {{ source('genetic_variants', 'pipeline_events') }}

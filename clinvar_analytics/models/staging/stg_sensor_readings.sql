SELECT *
FROM {{ source('genetic_variants', 'sensor_readings') }}

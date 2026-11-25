{{ config(alias='dim_build') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY build_id)::int AS build_key,
    build_id
FROM (
    SELECT DISTINCT build_id
    FROM {{ ref('fact_alfa_frequencies') }}
) b
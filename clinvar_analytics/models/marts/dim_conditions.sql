
{{ config(materialized='table') }}

SELECT
    MD5(TRIM(condition_name)) AS condition_key,
    TRIM(condition_name) AS condition_name
FROM {{ ref('stg_variant_conditions') }}
WHERE
    condition_name IS NOT NULL
    AND TRIM(condition_name) <> ''
GROUP BY
    TRIM(condition_name)

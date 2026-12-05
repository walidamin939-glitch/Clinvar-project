SELECT
    TRIM(clinvar_id) AS clinvar_id,
    TRIM(condition_name) AS condition_name
FROM {{ source('clinvar', 'variant_conditions') }}

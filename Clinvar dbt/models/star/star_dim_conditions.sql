{{ config(alias='dim_conditions') }}

SELECT * FROM {{ ref('dim_conditions') }}
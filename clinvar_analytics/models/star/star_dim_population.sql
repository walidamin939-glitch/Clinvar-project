{{ config(alias='dim_population') }}

SELECT * FROM {{ ref('dim_population') }}
{{ config(alias='dim_variant') }}

SELECT * FROM {{ ref('dim_variants') }}
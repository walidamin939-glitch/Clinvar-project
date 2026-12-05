{{ config(alias='dim_genes') }}

SELECT * FROM {{ ref('dim_genes') }}
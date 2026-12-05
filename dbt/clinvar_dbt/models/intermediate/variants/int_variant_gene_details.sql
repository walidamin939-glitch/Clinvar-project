{{ config(materialized='table') }}

SELECT
    clinvar_id,
    sample_id,
    allele,
    allele_count,
    build_id,
    site_id,
    project_id,
    reference_allele
FROM {{ ref('stg_alfa_frequencies') }}
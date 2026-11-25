{{ config(
    alias='fact_allele_frequency',
    indexes=[
        {'columns': ['variant_key']},
        {'columns': ['population_key']},
        {'columns': ['gene_key']},
        {'columns': ['condition_key']}
    ]
) }}

WITH vg AS (
    SELECT
        clinvar_id,
        MIN(MD5(gene_id::TEXT)) AS gene_key
    FROM {{ ref('stg_variant_genes') }}
    WHERE gene_id IS NOT NULL
    GROUP BY clinvar_id
),
vc AS (
    SELECT
        clinvar_id,
        MIN(MD5(TRIM(condition_name))) AS condition_key
    FROM {{ ref('stg_variant_conditions') }}
    WHERE condition_name IS NOT NULL
      AND TRIM(condition_name) <> ''
    GROUP BY clinvar_id
)

SELECT
    ROW_NUMBER() OVER (ORDER BY f.frequency_key)::bigint AS fact_key,
    f.frequency_key,
    f.variant_key,
    f.population_key,
    vg.gene_key,
    vc.condition_key,
    f.site_id,
    f.project_id,
    f.sample_id,
    f.allele,
    f.allele_count
FROM {{ ref('fact_alfa_frequencies') }} f
JOIN {{ ref('star_dim_variant') }} v ON v.variant_key = f.variant_key
LEFT JOIN vg ON vg.clinvar_id = v.clinvar_id
LEFT JOIN vc ON vc.clinvar_id = v.clinvar_id

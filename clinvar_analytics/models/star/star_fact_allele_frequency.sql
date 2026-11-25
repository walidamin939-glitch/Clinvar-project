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
    SELECT variant_key, MIN(gene_key) AS gene_key
    FROM {{ ref('fact_variant_genes') }}
    GROUP BY variant_key
),
vc AS (
    SELECT variant_key, MIN(condition_key) AS condition_key
    FROM {{ ref('fact_variant_conditions') }}
    GROUP BY variant_key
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
LEFT JOIN vg ON vg.variant_key = f.variant_key
LEFT JOIN vc ON vc.variant_key = f.variant_key
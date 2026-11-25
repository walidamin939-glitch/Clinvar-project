
{{ config(materialized='table') }}

SELECT
    g.gene_id,
    TRIM(d.designation) AS designation
FROM {{ source('genetic_variants', 'genes') }} AS g
CROSS JOIN LATERAL
    UNNEST(STRING_TO_ARRAY(g.otherdesignations, '|')) AS d(designation)
WHERE
    g.otherdesignations IS NOT NULL
    AND TRIM(d.designation) <> ''

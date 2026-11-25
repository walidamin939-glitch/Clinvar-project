
{{ config(materialized='table') }}

SELECT
    g.gene_id,
    TRIM(a.alias) AS alias
FROM {{ source('genetic_variants', 'genes') }} AS g
CROSS JOIN LATERAL
    UNNEST(STRING_TO_ARRAY(g.otheraliases, ',')) AS a(alias)
WHERE
    g.otheraliases IS NOT NULL
    AND TRIM(a.alias) <> ''

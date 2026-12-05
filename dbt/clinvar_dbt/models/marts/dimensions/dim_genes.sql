SELECT
    gene_id,
    gene_symbol,
    description,
    status,
    chromosome,
    map_location,
    organism,
    mim,
    summary
FROM {{ ref('stg_genes') }}

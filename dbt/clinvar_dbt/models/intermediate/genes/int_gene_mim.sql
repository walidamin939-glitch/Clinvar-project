SELECT
    g.gene_id,
    g.gene_symbol,
    g.description,
    gm.mim_id
FROM {{ ref('stg_genes') }} g
LEFT JOIN {{ ref('stg_gene_mim') }} gm
    ON g.gene_id = gm.gene_id

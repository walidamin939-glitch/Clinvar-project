WITH genes AS (

    SELECT *
    FROM {{ ref('int_genes_enriched') }}

)

SELECT
    MD5(gene_id::TEXT) AS gene_key,

    gene_id,
    gene_symbol,
    description,
    status,
    gene_chromosome,
    map_location,
    otheraliases,
    summary,

    assembly,
    genomic_chromosome,
    genomic_accession,
    start_position,
    end_position,
    strand,

    mim_id

FROM genes
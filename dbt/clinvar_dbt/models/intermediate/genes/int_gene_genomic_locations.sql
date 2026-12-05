SELECT
    g.gene_id,
    g.gene_symbol,
    g.description,
    g.status,
    g.chromosome AS gene_chromosome,
    gl.location_id,
    gl.assembly,
    gl.genomic_accession,
    gl.start_position,
    gl.end_position,
    gl.strand
FROM {{ ref('stg_genes') }} g
LEFT JOIN {{ ref('stg_gene_genomic_locations') }} gl
    ON g.gene_id = gl.gene_id

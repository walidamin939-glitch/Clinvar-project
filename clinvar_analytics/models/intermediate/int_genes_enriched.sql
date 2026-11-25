WITH genes AS (

    SELECT *
    FROM {{ ref('stg_genes') }}

),

locations AS (

    SELECT
        gene_id,
        assembly,
        chromosome,
        genomic_accession,
        start_position,
        end_position,
        strand
    FROM {{ ref('stg_gene_genomic_locations') }}

),

mim AS (

    SELECT
        gene_id,
        mim_id
    FROM {{ ref('stg_gene_mim') }}

)

SELECT
    g.gene_id,
    g.gene_symbol,
    g.description,
    g.status,
    g.chromosome AS gene_chromosome,
    g.map_location,
    g.otheraliases,
    g.summary,

    l.assembly,
    l.chromosome AS genomic_chromosome,
    l.genomic_accession,
    l.start_position,
    l.end_position,
    l.strand,

    m.mim_id

FROM genes g

LEFT JOIN locations l
    ON g.gene_id = l.gene_id

LEFT JOIN mim m
    ON g.gene_id = m.gene_id
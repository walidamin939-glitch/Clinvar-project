SELECT *
FROM {{ source('genetic_variants', 'gene_genomic_locations') }}

SELECT
    location_id,
    gene_id,
    TRIM(assembly) AS assembly,
    TRIM(chromosome) AS chromosome,
    TRIM(genomic_accession) AS genomic_accession,
    start_position,
    end_position,
    strand,
    raw_location_json
FROM {{ source('clinvar', 'gene_genomic_locations') }}

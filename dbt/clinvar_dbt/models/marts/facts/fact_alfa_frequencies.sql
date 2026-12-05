SELECT
    clinvar_id,
    accession,
    gene_symbol,
    clinical_significance,
    build_id,
    site_id,
    project_id,
    sample_id,
    population,
    parent_population,
    allele,
    allele_count
FROM {{ ref('int_variant_alfa_frequencies') }}

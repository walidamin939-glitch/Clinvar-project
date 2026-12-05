SELECT
    TRIM(clinvar_id) AS clinvar_id,
    TRIM(build_id) AS build_id,
    TRIM(site_id) AS site_id,
    TRIM(reference_allele) AS reference_allele,
    TRIM(project_id) AS project_id,
    TRIM(sample_id) AS sample_id,
    TRIM(allele) AS allele,
    allele_count
FROM {{ source('clinvar', 'alfa_frequencies') }}

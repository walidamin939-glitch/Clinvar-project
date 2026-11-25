
WITH source AS (

    SELECT *
    FROM {{ ref('stg_clinvar_variants') }}

),

standardized AS (

    SELECT
        clinvar_id,
        accession,

        NULLIF(TRIM(variant_name), '') AS variant_name,

        INITCAP(TRIM(variant_type)) AS variant_type,

        UPPER(TRIM(gene_symbol)) AS gene_symbol,

        NULLIF(TRIM(protein_change), '') AS protein_change,

        UPPER(TRIM(chromosome)) AS chromosome,

        position_grch38,
        stop_grch38,

        UPPER(TRIM(reference_allele)) AS reference_allele,
        UPPER(TRIM(alternate_allele)) AS alternate_allele,

        TRIM(clinical_significance) AS clinical_significance,

        TRIM(review_status) AS review_status,

        last_checked

    FROM source

)

SELECT
    *,

    CASE
        WHEN LOWER(clinical_significance) = 'pathogenic'
            THEN 'Pathogenic'

        WHEN LOWER(clinical_significance) = 'likely pathogenic'
            THEN 'Likely Pathogenic'

        WHEN LOWER(clinical_significance) = 'benign'
            THEN 'Benign'

        WHEN LOWER(clinical_significance) = 'likely benign'
            THEN 'Likely Benign'

        WHEN LOWER(clinical_significance) = 'benign/likely benign'
            THEN 'Benign/Likely Benign'

        WHEN LOWER(clinical_significance) = 'uncertain significance'
            THEN 'Uncertain Significance'

        ELSE clinical_significance
    END AS standardized_significance

FROM standardized

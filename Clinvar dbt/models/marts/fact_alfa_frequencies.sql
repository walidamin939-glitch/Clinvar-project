SELECT
    MD5(
        CONCAT_WS(
            '|',
            a.clinvar_id,
          
            a.site_id,
            a.project_id,
            a.sample_id,
            a.allele
        )
    ) AS frequency_key,

    v.variant_key,
    p.population_key,

    a.clinvar_id,
    
    a.site_id,
    a.project_id,
    a.sample_id,
    a.allele,
    a.allele_count

FROM {{ ref('stg_alfa_frequencies') }} a

LEFT JOIN {{ ref('dim_variants') }} v
    ON a.clinvar_id = v.clinvar_id

LEFT JOIN {{ ref('dim_population') }} p
    ON a.sample_id = p.sample_id
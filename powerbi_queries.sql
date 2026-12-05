-- Run against the database configured in .env. Change schema if required.
-- 1) Main variant table
SELECT * FROM [genetic_variants].[clinvar_variants];

-- 2) Variant-to-gene relationship
SELECT v.clinvar_id,v.accession,v.variant_name,v.gene_symbol,vg.gene_id,g.gene_symbol AS linked_gene
FROM [genetic_variants].[clinvar_variants] v
LEFT JOIN [genetic_variants].[variant_genes] vg ON vg.clinvar_id=v.clinvar_id
LEFT JOIN [genetic_variants].[genes] g ON g.gene_id=vg.gene_id;

-- 3) Clinical significance summary (interpret germline/somatic context carefully)
SELECT clinical_significance,COUNT_BIG(*) AS variant_count
FROM [genetic_variants].[clinvar_variants]
GROUP BY clinical_significance ORDER BY variant_count DESC;

-- 4) Variants by gene
SELECT COALESCE(gene_symbol,'Unknown') AS gene_symbol,COUNT_BIG(*) AS variant_count
FROM [genetic_variants].[clinvar_variants]
GROUP BY gene_symbol ORDER BY variant_count DESC;

-- 5) ALFA frequency records
SELECT v.clinvar_id,v.gene_symbol,f.project_id,f.sample_id,f.allele,f.allele_count
FROM [genetic_variants].[alfa_frequencies] f
JOIN [genetic_variants].[clinvar_variants] v ON v.clinvar_id=f.clinvar_id;

-- 6) Simulated biosensor readings over time
SELECT reading_time,sensor_id,gene_symbol,variant_label,signal_value,threshold_value,detected,is_simulated
FROM [genetic_variants].[sensor_readings] WHERE is_simulated=1;

-- 7) Simulated alerts
SELECT alert_time,sensor_id,gene_symbol,variant_label,signal_value,threshold_value,alert_message
FROM [genetic_variants].[sensor_alerts] WHERE is_simulated=1 ORDER BY alert_time DESC;

-- 8) Pipeline event history
SELECT event_time,event_type,record_id,details_json
FROM [genetic_variants].[pipeline_events] ORDER BY event_time DESC;

-- 9) Queue status for monitoring
SELECT status,COUNT_BIG(*) AS records FROM [genetic_variants].[pipeline_queue] GROUP BY status;

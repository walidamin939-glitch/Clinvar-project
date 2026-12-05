SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'genetic_variants'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

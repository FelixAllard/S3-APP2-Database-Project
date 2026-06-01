-- ================================================================
-- 1. SCHÉMA RELATIONNEL — montrer les tables et leurs relations
-- ================================================================

-- Lister toutes les tables du schéma app
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'app'
ORDER BY table_name;

-- Lister toutes les colonnes, types, et contraintes NOT NULL
SELECT
    c.table_name,
    c.column_name,
    c.data_type,
    c.is_nullable,
    c.column_default
FROM information_schema.columns c
WHERE c.table_schema = 'app'
ORDER BY c.table_name, c.ordinal_position;

-- Lister toutes les clés primaires
SELECT
    tc.table_name,
    kcu.column_name,
    tc.constraint_type
FROM information_schema.table_constraints tc
         JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
                  AND tc.table_schema = kcu.table_schema
WHERE tc.table_schema = 'app'
  AND tc.constraint_type = 'PRIMARY KEY'
ORDER BY tc.table_name;

-- Lister toutes les clés étrangères (intégrité référentielle)
SELECT
    tc.table_name          AS table_source,
    kcu.column_name        AS colonne_fk,
    ccu.table_name         AS table_cible,
    ccu.column_name        AS colonne_pk
FROM information_schema.table_constraints tc
         JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
                  AND tc.table_schema = kcu.table_schema
         JOIN information_schema.constraint_column_usage ccu
              ON ccu.constraint_name = tc.constraint_name
                  AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_schema = 'app'
ORDER BY tc.table_name;

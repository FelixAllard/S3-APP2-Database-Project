
-- Compter les lignes dans chaque table
SELECT 'Campus'              AS table_name, COUNT(*) FROM app.Campus
UNION ALL
SELECT 'Faculte',                           COUNT(*) FROM app.Faculte
UNION ALL
SELECT 'Departement',                       COUNT(*) FROM app.Departement
UNION ALL
SELECT 'Pavillon',                          COUNT(*) FROM app.Pavillon
UNION ALL
SELECT 'FonctionLocal',                     COUNT(*) FROM app.FonctionLocal
UNION ALL
SELECT 'Caracteristique',                   COUNT(*) FROM app.Caracteristique
UNION ALL
SELECT 'Local',                             COUNT(*) FROM app.Local
UNION ALL
SELECT 'LocalCaracteristique',              COUNT(*) FROM app.LocalCaracteristique
UNION ALL
SELECT 'Statut',                            COUNT(*) FROM app.Statut
UNION ALL
SELECT 'Privilege',                         COUNT(*) FROM app.Privilege
UNION ALL
SELECT 'Statut_Privilege',                  COUNT(*) FROM app.Statut_Privilege
UNION ALL
SELECT 'Usager',                            COUNT(*) FROM app.Usager
UNION ALL
SELECT 'Usager_Statut',                     COUNT(*) FROM app.Usager_Statut
UNION ALL
SELECT 'RegleReservation',                  COUNT(*) FROM app.RegleReservation
UNION ALL
SELECT 'Reservation',                       COUNT(*) FROM app.Reservation
UNION ALL
SELECT 'JournalEvenement',                  COUNT(*) FROM app.JournalEvenement
ORDER BY table_name;

-- Montrer les indexes créés
SELECT
    indexname,
    tablename,
    indexdef
FROM pg_indexes
WHERE schemaname = 'app'
ORDER BY tablename, indexname;

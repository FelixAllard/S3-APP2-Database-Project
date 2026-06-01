-- Montrer les réservations existantes sur C1-3007 (id=19)
SELECT
    r.id_res,
    l.code_local,
    r.titre,
    r.debut_ts,
    r.fin_ts,
    r.cip
FROM app.Reservation r
         JOIN app.Local l ON l.id_local = r.id_local
WHERE l.code_local = 'C1-3007'
ORDER BY r.debut_ts;

-- DÉMONSTRATION : chevauchement direct (DOIT ÉCHOUER)
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local)
VALUES (
           '2026-06-01 09:00', '2026-06-01 11:00',
           'Conflit direct',
           'Doit échouer — chevauchement avec réservation existante',
           'bela2222',
           19  -- C1-3007
       );

-- DÉMONSTRATION : réservation adjacente (DOIT RÉUSSIR)
-- Commence exactement quand la précédente finit
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local)
VALUES (
           '2026-06-01 10:00', '2026-06-01 12:00',
           'Cours suivant',
           'Doit réussir — commence exactement à la fin de la précédente',
           'bela2222',
           19  -- C1-3007
       );

-- Vérifier le journal après les tentatives
SELECT
    j.cip,
    j.type_event,
    j.description,
    j.horodatage,
    j.cip
FROM app.JournalEvenement j
ORDER BY j.horodatage DESC
LIMIT 10;
-- Montrer la structure parent/enfant
SELECT
    parent.code_local   AS local_parent,
    parent.capacite     AS capacite_parent,
    enfant.code_local   AS sous_local,
    enfant.capacite     AS capacite_sous_local,
    fl.libelle          AS fonction
FROM app.Local parent
         JOIN app.Local enfant ON enfant.id_local_parent = parent.id_local
         JOIN app.FonctionLocal fl ON fl.code_fonction = parent.code_fonction
ORDER BY parent.code_local, enfant.code_local;

-- Montrer les réservations actuelles sur les cubicules
SELECT
    r.id_res,
    l.code_local,
    lp.code_local       AS local_parent,
    r.titre,
    r.debut_ts,
    r.fin_ts,
    r.cip
FROM app.Reservation r
         JOIN app.Local l  ON l.id_local = r.id_local
         LEFT JOIN app.Local lp ON lp.id_local = l.id_local_parent
WHERE l.id_local_parent IS NOT NULL
ORDER BY r.debut_ts;

-- DÉMONSTRATION : réserver un cubicule enfant (doit réussir)
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local)
VALUES (
           '2026-06-10 09:00', '2026-06-10 11:00',
           'Étude cubicule C',
           'Réservation valide sur un sous-local',
           'trem1234',
           50  -- C1-3035-C
       );

-- Echoue, parent sur enfant
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local)
VALUES (
           '2026-06-10 09:30', '2026-06-10 10:30',
           'Conflit parent',
           'Doit échouer — enfant déjà réservé',
           'gagn5678',
           13  -- C1-3035 (parent de C1-3035-C)
       );

-- TABLEAU sur cubicules — montre parent ET enfants
SELECT * FROM app.TABLEAU(
        '2026-06-10 08:00:00',
        '2026-06-10 18:00:00',
        '0121'
              );
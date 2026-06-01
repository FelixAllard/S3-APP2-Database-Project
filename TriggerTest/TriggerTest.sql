-- ✅ Should WORK
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, cip, id_local)
VALUES ('2026-06-01 08:00', '2026-06-01 10:00', 'Cours A', 'allf7777', 1);

-- Should Fail, Time Already Reserved
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, cip, id_local)
VALUES ('2026-06-01 09:00', '2026-06-01 11:00', 'Cours B', 'smij1234', 1);

-- Should Fail, Already Reserved parent
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, cip, id_local)
VALUES ('2026-06-01 08:00', '2026-06-01 10:00', 'Cubicule A', 'allf7777', 3);
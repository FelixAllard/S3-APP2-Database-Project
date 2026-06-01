
-- Auditoriums (0620) — exactement comme la figure C.1 du PDF
SELECT * FROM app.TABLEAU(
        '2026-06-01 08:00:00',
        '2026-06-01 18:00:00',
        '0620'
              );

-- Salles de classe (0110)
SELECT * FROM app.TABLEAU(
        '2026-06-01 08:00:00',
        '2026-06-01 18:00:00',
        '0110'
              );

-- Labos informatiques (0210)
SELECT * FROM app.TABLEAU(
        '2026-06-02 08:00:00',
        '2026-06-02 18:00:00',
        '0210'
              );
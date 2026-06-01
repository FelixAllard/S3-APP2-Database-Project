-- Auditoriums (0620) — seulement les plages occupées
SELECT * FROM app.TABLEAU(
        '2026-06-01 08:00:00',
        '2026-06-01 18:00:00',
        '0620'
              )
WHERE description IS NOT NULL;

-- Salles de classe (0110) — seulement les plages occupées
SELECT * FROM app.TABLEAU(
        '2026-06-01 08:00:00',
        '2026-06-01 18:00:00',
        '0110'
              )
WHERE description IS NOT NULL;

-- Labos informatiques (0210) — seulement les plages occupées
SELECT * FROM app.TABLEAU(
        '2026-06-02 08:00:00',
        '2026-06-02 18:00:00',
        '0210'
              )
WHERE description IS NOT NULL;
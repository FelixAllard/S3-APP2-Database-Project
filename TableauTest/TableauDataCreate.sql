SELECT generate_series(
               '2026-06-01 08:00'::TIMESTAMP,
               '2026-06-01 22:00'::TIMESTAMP,
               INTERVAL '15 minutes'
       ) AS slot_debut;
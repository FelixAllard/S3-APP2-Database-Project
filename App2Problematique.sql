SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

CREATE SCHEMA app;


ALTER SCHEMA app OWNER TO app_user;

SET default_tablespace = '';

SET default_table_access_method = heap;


CREATE TABLE app.Faculte (
    id_fac SERIAL PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE -- On veut une valeur unique non Nul
);

CREATE TABLE app.Departement (
    id_dep SERIAL PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE,
    id_fac INTEGER NOT NULL REFERENCES app.Faculte(id_fac) --FK vers id_fac
);

-- Faison le CAMPUS
CREATE TABLE app.Campus(
    id_campus SERIAL PRIMARY KEY,
    nom TEXT NOT NULL UNIQUE
);

CREATE TABLE app.Pavillon(
    id_pav SERIAL PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE, --For Example, D7, C1 and etc
    nom TEXT NOT NULL,
    id_campus INTEGER NOT NULL REFERENCES app.Campus(id_campus)
);
-- Local

CREATE TABLE app.FonctionLocal (
    code_fonction VARCHAR(10) PRIMARY KEY, -- Ex code : 0110, 0210 et etc
    libelle TEXT NOT NULL
);
CREATE TABLE app.Local (
    id_local SERIAL PRIMARY KEY,
    code_local VARCHAR(20) NOT NULL UNIQUE, -- EX : D7-2014
    capacite INTEGER NOT NULL DEFAULT 0 CHECK ( capacite >=0 ),
    id_pav INTEGER NOT NULL REFERENCES app.Pavillon(id_pav),
    code_fonction VARCHAR(10) NOT NULL  REFERENCES app.FonctionLocal(code_fonction),
    id_local_parent INTEGER REFERENCES app.Local(id_local) -- Relation recursive pour pouvoir avoir les cubicules
);
-- On lit souvent le pavillon du local
CREATE INDEX idx_local_pavillon ON app.Local(id_pav);
--Les parents sont souvent accèdé
CREATE INDEX idx_local_parent ON app.Local(id_local_parent);
-- Pas nescessaire pour le projet, mais on peut cherche un local par son nom facilement
CREATE INDEX idx_local_code_prefix ON app.Local(code_local varchar_pattern_ops);

CREATE TABLE app.Caracteristique(
    code_carac VARCHAR(20) PRIMARY KEY, -- ex : ORD_PC et autre
    libelle TEXT NOT NULL
);
CREATE TABLE app.LocalCaracteristique(
    id_local INTEGER REFERENCES app.Local(id_local) ON DELETE CASCADE,
    code_carac VARCHAR(20) REFERENCES  app.Caracteristique(code_carac) ON DELETE RESTRICT,
    quantite INTEGER NOT NULL DEFAULT 1 CHECK ( quantite > 0 ),
    PRIMARY KEY (id_local, code_carac)
);

-- Gestion des Usagers
CREATE TABLE app.Usager(
    cip VARCHAR(8) PRIMARY KEY, -- Ex ALLF7777
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    courriel TEXT NOT NULL UNIQUE,
    id_dep INTEGER NOT NULL REFERENCES app.Departement(id_dep)
);
--On va souvent chercher le departement donc l'indexer va aider
CREATE INDEX idx_usager_dep ON app.Usager(id_dep);

CREATE TABLE app.Statut (
    code_statut VARCHAR(20) PRIMARY KEY, -- ex ETu, ENS, ADM
    libelle TEXT NOT NULL,
    description TEXT
);
--Relation N:N entre usager et Statut
CREATE TABLE app.Usager_Statut(
    cip VARCHAR(8) REFERENCES app.Usager(cip) ON DELETE CASCADE,
    code_statut VARCHAR(20) REFERENCES app.Statut(code_statut) ON DELETE CASCADE,
    PRIMARY KEY (cip, code_statut)
);

CREATE TABLE app.Privilege(
    id_priv SERIAL PRIMARY KEY,
    libelle TEXT NOT NULL,
    description TEXT -- Pas besoin de description
);

-- Relation N:N entre Statut et Privileges
CREATE TABLE app.Statut_Privilege(
    code_statut VARCHAR(20) REFERENCES  app.Statut(code_statut) ON DELETE CASCADE,
    id_priv INTEGER REFERENCES app.Privilege(id_priv) ON DELETE CASCADE,
    PRIMARY KEY (code_statut, id_priv)
);
-- Reservation et regles
CREATE TABLE app.RegleReservation (
  id_regle SERIAL PRIMARY KEY,
  code_statut VARCHAR(20) NOT NULL REFERENCES app.Statut(code_statut),
  code_fonction VARCHAR(10) NOT NULL REFERENCES app.FonctionLocal(code_fonction),
  id_dep INTEGER REFERENCES app.Departement(id_dep), -- NULL si règle générale
  reservation_autorisee BOOLEAN NOT NULL DEFAULT TRUE,
  delai_max_heures INTEGER NOT NULL DEFAULT 24 CHECK (delai_max_heures >= 0),
  UNIQUE (code_statut, code_fonction, id_dep) -- Évite les règles conflictuelles
);


CREATE TABLE app.Reservation (
 id_res SERIAL PRIMARY KEY,
 debut_ts TIMESTAMP NOT NULL,
 fin_ts TIMESTAMP NOT NULL CHECK (fin_ts > debut_ts),
 titre TEXT NOT NULL,
 description TEXT,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 cip VARCHAR(8) NOT NULL REFERENCES app.Usager(cip),
 id_local INTEGER NOT NULL REFERENCES app.Local(id_local)
);
--Le local de la reservation doit être indexé / Le CIP de l'etudiant
CREATE INDEX idx_res_local ON app.Reservation(id_local);
CREATE INDEX idx_res_usager ON app.Reservation(cip);
-- INDEX DU TEMPS : Literalement le plus important
CREATE INDEX idx_res_debut ON app.Reservation(debut_ts);
CREATE INDEX idx_res_fin ON app.Reservation(fin_ts);

-- 6. Journal (Log)
CREATE TABLE app.JournalEvenement (
  id_event SERIAL PRIMARY KEY,
  horodatage TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  type_event VARCHAR(50) NOT NULL, -- ex: "CONNEXION", "SUPPRESSION_RES"
  description TEXT,
  source TEXT NOT NULL, -- ex: "SYSTEM", "USER_IP"
  cip VARCHAR(8) REFERENCES app.Usager(cip) ON DELETE SET NULL,
  id_res INTEGER -- Référence à la réservation (ou simple ID si supprimée)
);








---------------------------------- TRIGGER CREATION PART -----------------------------------------------
--Trigger 1
CREATE OR REPLACE FUNCTION app.verifier_chevauchement() -- Cree une nouvelle fonction
    RETURNS TRIGGER AS $$ -- Apparement delimiteur de text Postgres
BEGIN
    -- Vérifie si une réservation existe déjà pour ce local
    -- dans la même plage horaire
    IF EXISTS (
        SELECT 1 --On check si la table possede des donnees
        FROM app.Reservation
        WHERE id_local = NEW.id_local
          AND id_res != NEW.id_res  -- ignore la réservation actuelle si UPDATE
          AND (NEW.debut_ts, NEW.fin_ts) OVERLAPS (debut_ts, fin_ts)
    ) THEN
        RAISE EXCEPTION 'Ce local est déjà réservé pour cette plage horaire.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_chevauchement
    BEFORE INSERT OR UPDATE ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.verifier_chevauchement();

-- Trigger 2
CREATE OR REPLACE FUNCTION app.verifier_parent_reserve()
    RETURNS TRIGGER AS $$
BEGIN
    -- Vérifie si le local parent est déjà réservé
    IF EXISTS (
        SELECT 1
        FROM app.Reservation r
                 JOIN app.Local l ON l.id_local = NEW.id_local
        WHERE r.id_local = l.id_local_parent
          AND (NEW.debut_ts, NEW.fin_ts) OVERLAPS (r.debut_ts, r.fin_ts)
    ) THEN
        RAISE EXCEPTION 'Le local parent est déjà réservé pour cette plage horaire.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_parent_reserve
    BEFORE INSERT OR UPDATE ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.verifier_parent_reserve();


--Trigger 3
CREATE OR REPLACE FUNCTION app.verifier_enfant_reserve()
    RETURNS TRIGGER AS $$
BEGIN
    -- Vérifie si un sous-local est déjà réservé
    IF EXISTS (
        SELECT 1
        FROM app.Reservation r
                 JOIN app.Local l ON l.id_local_parent = NEW.id_local
        WHERE r.id_local = l.id_local
          AND (NEW.debut_ts, NEW.fin_ts) OVERLAPS (r.debut_ts, r.fin_ts)
    ) THEN
        RAISE EXCEPTION 'Un sous-local est déjà réservé pour cette plage horaire.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_enfant_reserve
    BEFORE INSERT OR UPDATE ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.verifier_enfant_reserve();


--trigger 4
CREATE OR REPLACE FUNCTION app.maj_updated_at()
    RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_updated_at
    BEFORE UPDATE ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.maj_updated_at();

--trigger 5
CREATE OR REPLACE FUNCTION app.journaliser_reservation()
    RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO app.JournalEvenement (type_event, description, source, cip, id_res)
        VALUES ('CREATION_RES', 'Nouvelle réservation créée', 'SYSTEM', NEW.cip, NEW.id_res);

    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO app.JournalEvenement (type_event, description, source, cip, id_res)
        VALUES ('MODIFICATION_RES', 'Réservation modifiée', 'SYSTEM', NEW.cip, NEW.id_res);

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO app.JournalEvenement (type_event, description, source, cip, id_res)
        VALUES ('SUPPRESSION_RES', 'Réservation supprimée', 'SYSTEM', OLD.cip, OLD.id_res);
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_journal
    AFTER INSERT OR UPDATE OR DELETE ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.journaliser_reservation();

--Trigger 6
CREATE OR REPLACE FUNCTION app.verifier_regle_reservation()
    RETURNS TRIGGER AS $$
DECLARE
    v_code_fonction VARCHAR(10);
    v_autorise BOOLEAN;
BEGIN
    -- Récupère la fonction du local
    SELECT code_fonction INTO v_code_fonction
    FROM app.Local WHERE id_local = NEW.id_local;

    -- Vérifie si l'usager a un statut autorisé pour ce type de local
    SELECT reservation_autorisee INTO v_autorise
    FROM app.RegleReservation rr
             JOIN app.Usager_Statut us ON us.code_statut = rr.code_statut
    WHERE us.cip = NEW.cip
      AND rr.code_fonction = v_code_fonction
    LIMIT 1;

    IF v_autorise IS NULL OR v_autorise = FALSE THEN
        RAISE EXCEPTION 'Cet usager n''est pas autorisé à réserver ce type de local.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_regle
    BEFORE INSERT ON app.Reservation
    FOR EACH ROW
EXECUTE FUNCTION app.verifier_regle_reservation();



-- SELECT * FROM vue_details_locaux WHERE nom_campus = 'Longueuil'; Par exemple
CREATE VIEW app.vue_details_locaux AS
SELECT
    l.id_local,
    l.code_local,
    l.capacite,
    fl.libelle         AS fonction,
    p.code             AS code_pavillon,
    p.nom              AS nom_pavillon,
    c.nom              AS nom_campus,
    lp.code_local      AS code_local_parent  -- NULL si pas de parent
FROM app.Local l
         JOIN app.FonctionLocal fl   ON l.code_fonction    = fl.code_fonction
         JOIN app.Pavillon p         ON l.id_pav           = p.id_pav
         JOIN app.Campus c           ON p.id_campus        = c.id_campus
         LEFT JOIN app.Local lp      ON l.id_local_parent  = lp.id_local;



-- VOIR LES RESSOURCES DU LOCAL
-- SELECT * FROM vue_inventaire_local WHERE code_local = 'D7-2014';
CREATE VIEW app.vue_inventaire_local AS
SELECT
    l.code_local,
    c.libelle   AS ressource,
    lc.quantite
FROM app.LocalCaracteristique lc
         JOIN app.Local          l ON lc.id_local   = l.id_local
         JOIN app.Caracteristique c ON lc.code_carac = c.code_carac
ORDER BY l.code_local, c.libelle;

--Get le locaux qui est mtn
--SELECT * FROM vue_locaux_occupes_maintenant;
CREATE VIEW app.vue_locaux_occupes_maintenant AS
SELECT
    l.code_local,
    r.titre         AS motif,
    r.debut_ts,
    r.fin_ts,
    u.cip,
    u.nom,
    u.prenom
FROM app.Reservation r
         JOIN app.Local  l ON r.id_local = l.id_local
         JOIN app.Usager u ON r.cip      = u.cip
WHERE CURRENT_TIMESTAMP BETWEEN r.debut_ts AND r.fin_ts;

--Get le locaux libre
-- Trouver une salle libre avec au moins 30 places
--SELECT * FROM vue_locaux_libres_maintenant WHERE capacite >= 30;
CREATE VIEW app.vue_locaux_libres_maintenant AS
SELECT
    l.code_local,
    l.capacite,
    fl.libelle  AS fonction,
    p.nom       AS pavillon,
    c.nom       AS campus
FROM app.Local l
         JOIN app.FonctionLocal fl ON l.code_fonction = fl.code_fonction
         JOIN app.Pavillon p       ON l.id_pav        = p.id_pav
         JOIN app.Campus c         ON p.id_campus     = c.id_campus
WHERE l.id_local NOT IN (
    SELECT id_local FROM app.Reservation
    WHERE CURRENT_TIMESTAMP BETWEEN debut_ts AND fin_ts
);
--Get tout les réservations
/*
-- Toutes les réservations d'un usager
SELECT * FROM vue_reservations_completes WHERE cip = 'abc12345';

-- Toutes les réservations d'un local
SELECT * FROM vue_reservations_completes WHERE code_local = 'D7-2014';
*/
CREATE VIEW app.vue_reservations_completes AS
SELECT
    r.id_res,
    r.titre,
    r.debut_ts,
    r.fin_ts,
    r.description,
    u.cip,
    u.nom           AS nom_usager,
    u.prenom        AS prenom_usager,
    l.code_local,
    fl.libelle      AS fonction_local,
    p.nom           AS pavillon,
    c.nom           AS campus
FROM app.Reservation r
         JOIN app.Usager        u  ON r.cip        = u.cip
         JOIN app.Local         l  ON r.id_local   = l.id_local
         JOIN app.FonctionLocal fl ON l.code_fonction = fl.code_fonction
         JOIN app.Pavillon      p  ON l.id_pav     = p.id_pav
         JOIN app.Campus        c  ON p.id_campus  = c.id_campus;

--SELECT * FROM vue_privileges_usager WHERE cip = 'abc12345';
CREATE VIEW app.vue_privileges_usager AS
SELECT
    u.cip,
    u.nom,
    u.prenom,
    s.libelle   AS statut,
    pr.libelle  AS privilege
FROM app.Usager u
         JOIN app.Usager_Statut   us ON u.cip            = us.cip
         JOIN app.Statut           s ON us.code_statut   = s.code_statut
         JOIN app.Statut_Privilege sp ON s.code_statut   = sp.code_statut
         JOIN app.Privilege       pr ON sp.id_priv       = pr.id_priv;


/*
-- Voir toutes les règles pour les étudiants
SELECT * FROM vue_regles_lisibles WHERE statut = 'Étudiant';
*/
CREATE VIEW app.vue_regles_lisibles AS
SELECT
    rr.id_regle,
    s.libelle       AS statut,
    fl.libelle      AS type_local,
    d.nom           AS departement,  -- NULL si règle générale
    rr.reservation_autorisee,
    rr.delai_max_heures
FROM app.RegleReservation rr
         JOIN app.Statut        s  ON rr.code_statut   = s.code_statut
         JOIN app.FonctionLocal fl ON rr.code_fonction = fl.code_fonction
         LEFT JOIN app.Departement d ON rr.id_dep      = d.id_dep;

/*
-- Les 10 derniers événements
SELECT * FROM vue_journal_lisible LIMIT 10;
*/
CREATE VIEW app.vue_journal_lisible AS
SELECT
    j.id_event,
    j.horodatage,
    j.type_event,
    j.description,
    j.source,
    u.nom       AS nom_usager,   -- NULL si action système
    u.prenom    AS prenom_usager,
    r.titre     AS titre_reservation  -- NULL si pas lié à une réservation
FROM app.JournalEvenement j
         LEFT JOIN app.Usager      u ON j.cip    = u.cip
         LEFT JOIN app.Reservation r ON j.id_res = r.id_res
ORDER BY j.horodatage DESC;

/*
-- Voir tous les cubicules d'une salle
SELECT * FROM vue_sous_locaux WHERE local_parent = 'D7-2014';
*/
CREATE VIEW app.vue_sous_locaux AS
SELECT
    lp.code_local   AS local_parent,
    lp.capacite     AS capacite_parent,
    le.code_local   AS sous_local,
    le.capacite     AS capacite_sous_local
FROM app.Local le
         JOIN app.Local lp ON le.id_local_parent = lp.id_local;



--TABLEAU TRIGGER
CREATE OR REPLACE FUNCTION app.TABLEAU(
    p_debut     TIMESTAMP,
    p_fin       TIMESTAMP,
    p_categorie VARCHAR(10)  -- code_fonction ex: '0620', '0110'
)
    RETURNS TABLE (
                      slot_debut   TIMESTAMP,
                      slot_fin     TIMESTAMP,
                      code_local   VARCHAR(20),
                      description  TEXT         -- NULL si libre, titre si occupé
                  )
AS $$
BEGIN
    RETURN QUERY

        -- Generate all 15-min slots × all locals in the category
        WITH slots AS (
            SELECT
                gs                              AS slot_debut,
                gs + INTERVAL '15 minutes'      AS slot_fin
            FROM generate_series(p_debut, p_fin - INTERVAL '15 minutes', INTERVAL '15 minutes') AS gs
        ),
             locaux_categorie AS (
                 -- All locals in the requested category
                 SELECT l.id_local, l.code_local, l.id_local_parent
                 FROM app.Local l
                 WHERE l.code_fonction = p_categorie
             ),
             grille AS (
                 -- Every combination of slot × local
                 SELECT
                     s.slot_debut,
                     s.slot_fin,
                     lc.id_local,
                     lc.code_local,
                     lc.id_local_parent
                 FROM slots s
                          CROSS JOIN locaux_categorie lc
             ),
             reservations_effectives AS (
                 -- Case 1 : Direct reservation on this local
                 SELECT r.id_local, r.debut_ts, r.fin_ts, r.titre
                 FROM app.Reservation r

                 UNION

                 -- Case 2 : Reservation on a child → parent appears reserved
                 SELECT
                     l_parent.id_local,
                     r.debut_ts,
                     r.fin_ts,
                     r.titre
                 FROM app.Reservation r
                          JOIN app.Local l_child  ON r.id_local          = l_child.id_local
                          JOIN app.Local l_parent ON l_child.id_local_parent = l_parent.id_local

                 UNION


                 SELECT
                     l_child.id_local,
                     r.debut_ts,
                     r.fin_ts,
                     r.titre
                 FROM app.Reservation r
                          JOIN app.Local l_parent ON r.id_local           = l_parent.id_local
                          JOIN app.Local l_child  ON l_child.id_local_parent = l_parent.id_local
             )


        SELECT
            g.slot_debut,
            g.slot_fin,
            g.code_local,
            re.titre AS description  -- NULL if no reservation overlaps
        FROM grille g
                 LEFT JOIN reservations_effectives re
                           ON  g.id_local = re.id_local
                               AND (g.slot_debut, g.slot_fin) OVERLAPS (re.debut_ts, re.fin_ts)
        ORDER BY g.slot_debut, g.code_local;

END;
$$ LANGUAGE plpgsql;


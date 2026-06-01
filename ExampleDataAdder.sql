-- =============================================================
-- CLEANUP (run only if you want a fresh start)
-- =============================================================
TRUNCATE TABLE
    app.JournalEvenement,
    app.Reservation,
    app.RegleReservation,
    app.Usager_Statut,
    app.Statut_Privilege,
    app.LocalCaracteristique,
    app.Usager,
    app.Privilege,
    app.Statut,
    app.Local,
    app.Caracteristique,
    app.FonctionLocal,
    app.Pavillon,
    app.Departement,
    app.Faculte,
    app.Campus
    RESTART IDENTITY CASCADE;


-- =============================================================
-- 1. FACULTE
-- =============================================================
INSERT INTO app.Faculte (nom) VALUES
    ('Faculté de génie');
-- id_fac = 1


-- =============================================================
-- 2. DEPARTEMENT
-- =============================================================
-- Exactly the 4 departments from the PDF Annexe A
INSERT INTO app.Departement (nom, id_fac) VALUES
                                              ('Génie électrique et génie informatique', 1),  -- id_dep = 1
                                              ('Génie mécanique',                         1),  -- id_dep = 2
                                              ('Génie chimique et biotechnologie',         1),  -- id_dep = 3
                                              ('Génie civil et du bâtiment',               1);  -- id_dep = 4


-- =============================================================
-- 3. CAMPUS
-- =============================================================
-- Exactly the 3 campuses from the PDF Annexe A
INSERT INTO app.Campus (nom) VALUES
                                 ('Campus Principal'),    -- id_campus = 1
                                 ('Campus de Longueuil'), -- id_campus = 2
                                 ('Campus de l''Ouest'),  -- id_campus = 3
                                 ('Campus de l''Est');    -- id_campus = 4


-- =============================================================
-- 4. PAVILLON
-- =============================================================
-- C1 = J.-Armand-Bombardier, C2 = Pavillon C2, D7 = Marie-Victorin
-- All from the PDF local list (Annexe B)
INSERT INTO app.Pavillon (code, nom, id_campus) VALUES
                                                    ('C1', 'J.-Armand-Bombardier', 1), -- id_pav = 1
                                                    ('C2', 'Pavillon C2',          1), -- id_pav = 2
                                                    ('D7', 'Marie-Victorin',       1); -- id_pav = 3


-- =============================================================
-- 5. FONCTION LOCAL
-- =============================================================
-- Complete list from PDF Annexe B
INSERT INTO app.FonctionLocal (code_fonction, libelle) VALUES
                                                           ('0110', 'Salle de classe générale'),
                                                           ('0111', 'Salle de classe spécialisée'),
                                                           ('0120', 'Salle de séminaire'),
                                                           ('0121', 'Cubicules'),
                                                           ('0210', 'Laboratoire informatique'),
                                                           ('0211', 'Laboratoire d''enseignement spécialisé'),
                                                           ('0212', 'Atelier'),
                                                           ('0213', 'Salle à dessin'),
                                                           ('0214', 'Atelier (civil)'),
                                                           ('0215', 'Salle de musique'),
                                                           ('0216', 'Atelier sur 2 étages conjoint avec autre local'),
                                                           ('0217', 'Salle de conférence'),
                                                           ('0372', 'Salle de réunion'),
                                                           ('0373', 'Salle d''entrevue et de tests'),
                                                           ('0510', 'Salle de lecture ou de consultation'),
                                                           ('0620', 'Auditorium'),
                                                           ('0625', 'Salle de concert'),
                                                           ('0640', 'Salle d''audience'),
                                                           ('0930', 'Salon du personnel'),
                                                           ('1030', 'Studio d''enregistrement'),
                                                           ('1260', 'Hall d''entrée');


-- =============================================================
-- 6. CARACTERISTIQUE
-- =============================================================
-- code_carac = VARCHAR(20), using the numeric codes from the PDF as strings
INSERT INTO app.Caracteristique (code_carac, libelle) VALUES
                                                          ('0',  'Connexion à Internet'),
                                                          ('1',  'Tables fixes en U et chaises mobiles'),
                                                          ('2',  'Monoplaces'),
                                                          ('3',  'Tables fixes et chaises fixes'),
                                                          ('6',  'Tables pour 2 ou plus et chaises mobiles'),
                                                          ('7',  'Tables mobiles et chaises mobiles'),
                                                          ('8',  'Tables hautes et chaises hautes'),
                                                          ('9',  'Tables fixes et chaises mobiles'),
                                                          ('11', 'Écran'),
                                                          ('14', 'Rétroprojecteur'),
                                                          ('15', 'Gradins'),
                                                          ('16', 'Fenêtres'),
                                                          ('17', '1 piano'),
                                                          ('18', '2 pianos'),
                                                          ('19', 'Autres instruments'),
                                                          ('20', 'Système de son'),
                                                          ('21', 'Salle réservée spéciale'),
                                                          ('22', 'Ordinateurs PC'),
                                                          ('23', 'Ordinateurs SUN pour génie électrique'),
                                                          ('24', 'Prise réseau multimédia'),
                                                          ('25', 'Ordinateurs oscillomètre et multimètre'),
                                                          ('26', 'Ordinateurs modélisation des structures'),
                                                          ('27', 'Ordinateurs PC supplémentaires'),
                                                          ('28', 'Équipement pour microélectronique'),
                                                          ('29', 'Équipement pour génie électrique'),
                                                          ('30', 'Ordinateurs et équipement pour mécatronique'),
                                                          ('31', 'Équipement métrologie'),
                                                          ('32', 'Équipement de machinerie'),
                                                          ('33', 'Équipement de géologie'),
                                                          ('34', 'Équipement pour la caractérisation'),
                                                          ('35', 'Équipement pour la thermodynamique'),
                                                          ('36', 'Équipement pour génie civil'),
                                                          ('37', 'Télévision'),
                                                          ('38', 'VHS'),
                                                          ('39', 'Hauts-parleurs'),
                                                          ('40', 'Micro'),
                                                          ('41', 'Magnétophone à cassette'),
                                                          ('42', 'Amplificateur audio'),
                                                          ('43', 'Local barré'),
                                                          ('44', 'Prise réseau');


-- =============================================================
-- 7. STATUT
-- =============================================================
-- Exactly the 4 statuses from the PDF Annexe A
INSERT INTO app.Statut (code_statut, libelle, description) VALUES
                                                               ('ETU', 'Étudiant',           'Membre étudiant de la Faculté'),
                                                               ('ENS', 'Enseignant',         'Membre enseignant de la Faculté'),
                                                               ('SOU', 'Personnel de soutien','Membre du personnel de soutien'),
                                                               ('ADM', 'Administrateur',     'Membre administrateur de la Faculté');


-- =============================================================
-- 8. PRIVILEGE
-- =============================================================
-- From the PDF Annexe A examples
INSERT INTO app.Privilege (libelle, description) VALUES
                                                     ('Peut consulter les réservations',             'Accès lecture seule'),                          -- id_priv = 1
                                                     ('Peut créer une réservation',                  'Accès création de réservation'),                -- id_priv = 2
                                                     ('Peut réserver plus de 24h à l''avance',       'Délai étendu de réservation'),                  -- id_priv = 3
                                                     ('Peut supprimer la réservation d''un autre',   'Accès suppression sur réservations tierces'),   -- id_priv = 4
                                                     ('Peut gérer les locaux',                       'Accès administration des locaux'),              -- id_priv = 5
                                                     ('Peut gérer les règles de réservation',        'Accès administration des règles');              -- id_priv = 6


-- =============================================================
-- 9. STATUT_PRIVILEGE
-- =============================================================
-- ETU : can see and create only
INSERT INTO app.Statut_Privilege (code_statut, id_priv) VALUES
                                                            ('ETU', 1), -- voir
                                                            ('ETU', 2); -- créer

-- ENS : can see, create, and reserve more than 24h ahead
INSERT INTO app.Statut_Privilege (code_statut, id_priv) VALUES
                                                            ('ENS', 1), -- voir
                                                            ('ENS', 2), -- créer
                                                            ('ENS', 3); -- réserver > 24h

-- SOU : can see and create
INSERT INTO app.Statut_Privilege (code_statut, id_priv) VALUES
                                                            ('SOU', 1), -- voir
                                                            ('SOU', 2); -- créer

-- ADM : all privileges
INSERT INTO app.Statut_Privilege (code_statut, id_priv) VALUES
                                                            ('ADM', 1), -- voir
                                                            ('ADM', 2), -- créer
                                                            ('ADM', 3), -- réserver > 24h
                                                            ('ADM', 4), -- supprimer réservation d'un autre
                                                            ('ADM', 5), -- gérer locaux
                                                            ('ADM', 6); -- gérer règles


-- =============================================================
-- 10. USAGER
-- =============================================================
-- 8 users, one per department combination, realistic CIPs
INSERT INTO app.Usager (cip, nom, prenom, courriel, id_dep) VALUES
                                                                ('trem1234', 'Tremblay',   'Alice',   'trem1234@usherbrooke.ca', 1), -- ETU, dep GEII
                                                                ('gagn5678', 'Gagnon',     'Marc',    'gagn5678@usherbrooke.ca', 2), -- ENS, dep GEM
                                                                ('fort9012', 'Fortin',     'Sarah',   'fort9012@usherbrooke.ca', 3), -- SOU, dep GCB
                                                                ('lavo3456', 'Lavoie',     'Julie',   'lavo3456@usherbrooke.ca', 4), -- ADM, dep GCB
                                                                ('royx1111', 'Roy',        'Xavier',  'royx1111@usherbrooke.ca', 1), -- ETU+SOU, dep GEII
                                                                ('bela2222', 'Bélanger',   'Anne',    'bela2222@usherbrooke.ca', 2), -- ENS, dep GEM
                                                                ('mora3333', 'Morin',      'Alex',    'mora3333@usherbrooke.ca', 1), -- ETU, dep GEII
                                                                ('desr4444', 'Desrochers', 'Nina',    'desr4444@usherbrooke.ca', 4); -- ADM, dep GCB


-- =============================================================
-- 11. USAGER_STATUT
-- =============================================================
-- Note: royx1111 has 2 statuses (ETU + SOU) to demonstrate multi-status
INSERT INTO app.Usager_Statut (cip, code_statut) VALUES
                                                     ('trem1234', 'ETU'),
                                                     ('gagn5678', 'ENS'),
                                                     ('fort9012', 'SOU'),
                                                     ('lavo3456', 'ADM'),
                                                     ('royx1111', 'ETU'),
                                                     ('royx1111', 'SOU'), -- multi-statut
                                                     ('bela2222', 'ENS'),
                                                     ('mora3333', 'ETU'),
                                                     ('desr4444', 'ADM');


-- =============================================================
-- 12. LOCAL (parents first, then children)
-- =============================================================
-- All locals from PDF Annexe B, in order
-- Pavillon C1 = id_pav 1, C2 = id_pav 2, D7 = id_pav 3

-- C1 Ateliers (0212)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-1007',  21, 1, '0212', NULL), -- id_local = 1
                                                                                         ('C1-2018',  10, 1, '0212', NULL), -- id_local = 2
                                                                                         ('C1-4018',  10, 1, '0212', NULL), -- id_local = 3
                                                                                         ('C1-4019',   8, 1, '0212', NULL); -- id_local = 4

-- C1 Labos spécialisés (0211)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-2055',  24, 1, '0211', NULL), -- id_local = 5
                                                                                         ('C1-3014',  25, 1, '0211', NULL), -- id_local = 6  (mécatronique)
                                                                                         ('C1-3018',  50, 1, '0211', NULL), -- id_local = 7
                                                                                         ('C1-3024',  50, 1, '0211', NULL), -- id_local = 8
                                                                                         ('C1-3010',  30, 1, '0211', NULL), -- id_local = 9  (VLSI)
                                                                                         ('C1-3027',  15, 1, '0211', NULL), -- id_local = 10 (petit labo élect)
                                                                                         ('C1-4030',  25, 1, '0211', NULL); -- id_local = 11 (photoélasticité)

-- C1 Labos informatiques (0210)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-3016',  50, 1, '0210', NULL), -- id_local = 12
                                                                                         ('C1-3035',  50, 1, '0210', NULL), -- id_local = 13 (PARENT des cubicules)
                                                                                         ('C1-3041',  50, 1, '0210', NULL), -- id_local = 14
                                                                                         ('C1-4021',  28, 1, '0210', NULL), -- id_local = 15
                                                                                         ('C1-4028',  14, 1, '0210', NULL), -- id_local = 16
                                                                                         ('C1-5026',  38, 1, '0210', NULL), -- id_local = 17
                                                                                         ('C1-5028',  50, 1, '0210', NULL); -- id_local = 18

-- C1 Auditoriums (0620)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-3007', 106, 1, '0620', NULL), -- id_local = 19
                                                                                         ('C1-4008', 106, 1, '0620', NULL), -- id_local = 20
                                                                                         ('C1-4016',  91, 1, '0620', NULL), -- id_local = 21
                                                                                         ('C1-4023', 108, 1, '0620', NULL), -- id_local = 22
                                                                                         ('C1-5001', 198, 1, '0620', NULL), -- id_local = 23
                                                                                         ('C1-5006', 110, 1, '0620', NULL); -- id_local = 24

-- C1 Salle spécialisée (0111)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
    ('C1-5009',  50, 1, '0111', NULL); -- id_local = 25

-- C1 Cubicules parent (0121)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
    ('C1-5012',  35, 1, '0121', NULL); -- id_local = 26 (PARENT des 8 cubicules)

-- C2 Locaux
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C2-0009',  100, 2, '0214', NULL), -- id_local = 27
                                                                                         ('C2-1004',   30, 2, '0212', NULL), -- id_local = 28
                                                                                         ('C2-1015',   40, 2, '0211', NULL), -- id_local = 29
                                                                                         ('C2-1042',   21, 2, '0211', NULL), -- id_local = 30
                                                                                         ('C2-2040',   40, 2, '0211', NULL), -- id_local = 31
                                                                                         ('C2-251-4',  10, 2, '0211', NULL); -- id_local = 32

-- D7 Locaux
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('D7-2018',  57, 3, '0111', NULL), -- id_local = 33
                                                                                         ('D7-3001',  35, 3, '0110', NULL), -- id_local = 34
                                                                                         ('D7-3002',  22, 3, '0110', NULL), -- id_local = 35
                                                                                         ('D7-3007',  54, 3, '0110', NULL), -- id_local = 36
                                                                                         ('D7-3009',  45, 3, '0110', NULL), -- id_local = 37
                                                                                         ('D7-3010',  21, 3, '0110', NULL), -- id_local = 38
                                                                                         ('D7-3011',  50, 3, '0110', NULL), -- id_local = 39
                                                                                         ('D7-3012',  54, 3, '0110', NULL), -- id_local = 40
                                                                                         ('D7-3013',  44, 3, '0110', NULL), -- id_local = 41
                                                                                         ('D7-3014',  40, 3, '0110', NULL), -- id_local = 42
                                                                                         ('D7-3015',  48, 3, '0110', NULL), -- id_local = 43
                                                                                         ('D7-3016', 125, 3, '0620', NULL), -- id_local = 44
                                                                                         ('D7-3017',  45, 3, '0110', NULL), -- id_local = 45
                                                                                         ('D7-3019',  48, 3, '0110', NULL), -- id_local = 46
                                                                                         ('D7-3020',  35, 3, '0110', NULL); -- id_local = 47

-- =============================================================
-- 13. SOUS-LOCAUX / CUBICULES
-- =============================================================
-- C1-3035 → 6 cubicules (id_local_parent = 13)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-3035-A', 8, 1, '0121', 13), -- id_local = 48
                                                                                         ('C1-3035-B', 8, 1, '0121', 13), -- id_local = 49
                                                                                         ('C1-3035-C', 8, 1, '0121', 13), -- id_local = 50
                                                                                         ('C1-3035-D', 8, 1, '0121', 13), -- id_local = 51
                                                                                         ('C1-3035-E', 8, 1, '0121', 13), -- id_local = 52
                                                                                         ('C1-3035-F', 8, 1, '0121', 13); -- id_local = 53

-- C1-5012 → 8 cubicules (id_local_parent = 26)
INSERT INTO app.Local (code_local, capacite, id_pav, code_fonction, id_local_parent) VALUES
                                                                                         ('C1-5012-1', 4, 1, '0121', 26), -- id_local = 54
                                                                                         ('C1-5012-2', 4, 1, '0121', 26), -- id_local = 55
                                                                                         ('C1-5012-3', 4, 1, '0121', 26), -- id_local = 56
                                                                                         ('C1-5012-4', 4, 1, '0121', 26), -- id_local = 57
                                                                                         ('C1-5012-5', 4, 1, '0121', 26), -- id_local = 58
                                                                                         ('C1-5012-6', 4, 1, '0121', 26), -- id_local = 59
                                                                                         ('C1-5012-7', 4, 1, '0121', 26), -- id_local = 60
                                                                                         ('C1-5012-8', 4, 1, '0121', 26); -- id_local = 61


-- =============================================================
-- 14. LOCAL CARACTERISTIQUE
-- =============================================================
-- Directly from PDF Annexe B characteristic lists

-- C1-3007 (id=19) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (19,'11',1),(19,'14',1),(19,'24',1),(19,'38',1),(19,'40',1);

-- C1-4008 (id=20) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (20,'11',1),(20,'14',1),(20,'24',1),(20,'38',1),(20,'40',1);

-- C1-4016 (id=21) : 11,14,40,24
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (21,'11',1),(21,'14',1),(21,'40',1),(21,'24',1);

-- C1-4023 (id=22) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (22,'11',1),(22,'14',1),(22,'24',1),(22,'38',1),(22,'40',1);

-- C1-5001 (id=23) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (23,'11',1),(23,'14',1),(23,'24',1),(23,'38',1),(23,'40',1);

-- C1-5006 (id=24) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (24,'11',1),(24,'14',1),(24,'24',1),(24,'38',1),(24,'40',1);

-- C1-5009 (id=25) : 11,14,24,38,40
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (25,'11',1),(25,'14',1),(25,'24',1),(25,'38',1),(25,'40',1);

-- C1-3035 (id=13) : 22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
    (13,'22',30);

-- C1-3041 (id=14) : 11,22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (14,'11',1),(14,'22',30);

-- C1-4021 (id=15) : 22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
    (15,'22',20);

-- C1-4028 (id=16) : 22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
    (16,'22',14);

-- C1-5026 (id=17) : 11,14,22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (17,'11',1),(17,'14',1),(17,'22',30);

-- C1-5028 (id=18) : 11,14,22
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (18,'11',1),(18,'14',1),(18,'22',40);

-- C1-3014 (id=6) : 30 (mécatronique)
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
    (6,'30',1);

-- C2-1004 (id=28) : 33
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
    (28,'33',1);

-- D7-2018 (id=33) : 7,11,14,43
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (33,'7',1),(33,'11',1),(33,'14',1),(33,'43',1);

-- D7-3001 (id=34) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (34,'2',35),(34,'11',1),(34,'14',1);

-- D7-3002 (id=35) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (35,'2',22),(35,'11',1),(35,'14',1);

-- D7-3007 (id=36) : 2,11
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (36,'2',54),(36,'11',1);

-- D7-3009 (id=37) : 2,11
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (37,'2',45),(37,'11',1);

-- D7-3010 (id=38) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (38,'2',21),(38,'11',1),(38,'14',1);

-- D7-3011 (id=39) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (39,'2',50),(39,'11',1),(39,'14',1);

-- D7-3012 (id=40) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (40,'2',54),(40,'11',1),(40,'14',1);

-- D7-3013 (id=41) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (41,'2',44),(41,'11',1),(41,'14',1);

-- D7-3014 (id=42) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (42,'2',40),(42,'11',1),(42,'14',1);

-- D7-3015 (id=43) : 2,11
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (43,'2',48),(43,'11',1);

-- D7-3016 (id=44) : 11,14,24,39,43
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (44,'11',1),(44,'14',1),(44,'24',1),(44,'39',1),(44,'43',1);

-- D7-3017 (id=45) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (45,'2',45),(45,'11',1),(45,'14',1);

-- D7-3019 (id=46) : 2,11,14
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (46,'2',48),(46,'11',1),(46,'14',1);

-- D7-3020 (id=47) : 2,11,14,16
INSERT INTO app.LocalCaracteristique (id_local, code_carac, quantite) VALUES
                                                                          (47,'2',35),(47,'11',1),(47,'14',1),(47,'16',1);


-- =============================================================
-- 15. REGLE RESERVATION
-- =============================================================
-- Based on PDF Annexe A rules
-- ETU : classrooms and cubicles only, max 24h ahead
INSERT INTO app.RegleReservation (code_statut, code_fonction, id_dep, reservation_autorisee, delai_max_heures) VALUES
                                                                                                                   ('ETU', '0110', NULL, TRUE,  24),
                                                                                                                   ('ETU', '0121', NULL, TRUE,  72),
                                                                                                                   ('ETU', '0210', NULL, TRUE,  24),
                                                                                                                   ('ETU', '0211', NULL, FALSE,  0),
                                                                                                                   ('ETU', '0212', NULL, FALSE,  0),
                                                                                                                   ('ETU', '0620', NULL, FALSE,  0);

-- ENS : broad access, up to 30 days ahead
INSERT INTO app.RegleReservation (code_statut, code_fonction, id_dep, reservation_autorisee, delai_max_heures) VALUES
                                                                                                                   ('ENS', '0110', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0111', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0121', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0210', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0211', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0212', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0214', NULL, TRUE, 720),
                                                                                                                   ('ENS', '0620', NULL, TRUE, 720);

-- SOU : operational access, up to 7 days ahead
INSERT INTO app.RegleReservation (code_statut, code_fonction, id_dep, reservation_autorisee, delai_max_heures) VALUES
                                                                                                                   ('SOU', '0110', NULL, TRUE, 168),
                                                                                                                   ('SOU', '0121', NULL, TRUE, 168),
                                                                                                                   ('SOU', '0210', NULL, TRUE, 168),
                                                                                                                   ('SOU', '0211', NULL, TRUE, 168),
                                                                                                                   ('SOU', '0212', NULL, TRUE, 168),
                                                                                                                   ('SOU', '0620', NULL, FALSE,  0);

-- ADM : full access, up to 60 days ahead
INSERT INTO app.RegleReservation (code_statut, code_fonction, id_dep, reservation_autorisee, delai_max_heures) VALUES
                                                                                                                   ('ADM', '0110', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0111', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0120', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0121', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0210', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0211', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0212', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0214', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0217', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0372', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0373', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0510', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0620', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '0930', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '1030', NULL, TRUE, 1440),
                                                                                                                   ('ADM', '1260', NULL, TRUE, 1440);


-- =============================================================
-- 16. RESERVATION
-- =============================================================
-- Spread across multiple days and local types
-- Designed to test: views, TABLEAU, triggers, journal

-- June 1 : Auditoriums (0620) - good for TABLEAU demo
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local) VALUES
                                                                                      ('2026-06-01 08:00', '2026-06-01 10:00', 'GEII - Cours magistral',       'Cours GEI 101',          'gagn5678', 19), -- C1-3007
                                                                                      ('2026-06-01 10:15', '2026-06-01 12:00', 'GEII - Salle de tutorat',      'Tutorat étudiant',       'bela2222', 20), -- C1-4008
                                                                                      ('2026-06-01 13:00', '2026-06-01 15:00', 'GEO - Présentation finale',    'Projet de session',      'lavo3456', 21), -- C1-4016
                                                                                      ('2026-06-01 08:30', '2026-06-01 11:30', 'GEOB - Conférence',            'Conférence annuelle',    'desr4444', 44); -- D7-3016

-- June 1 : Classrooms (0110) - good for TABLEAU demo
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local) VALUES
                                                                                      ('2026-06-01 08:00', '2026-06-01 09:30', 'Cours GCI 201',  'Génie civil intro',    'gagn5678', 34), -- D7-3001
                                                                                      ('2026-06-01 10:00', '2026-06-01 11:30', 'Cours GCI 202',  'Structures',           'bela2222', 35), -- D7-3002
                                                                                      ('2026-06-01 13:00', '2026-06-01 14:30', 'Cours GCI 301',  'Béton armé',           'gagn5678', 36); -- D7-3007

-- June 2 : Labs (0210)
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local) VALUES
                                                                                      ('2026-06-02 09:00', '2026-06-02 11:00', 'TP Informatique A', 'Exercices SQL',      'trem1234', 12), -- C1-3016
                                                                                      ('2026-06-02 13:00', '2026-06-02 15:00', 'TP Informatique B', 'Exercices réseaux',  'mora3333', 17); -- C1-5026

-- June 2 : Cubicules (0121) - tests parent/child trigger
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local) VALUES
                                                                                      ('2026-06-02 09:00', '2026-06-02 11:00', 'Étude équipe A', 'Travail de groupe', 'trem1234', 48), -- C1-3035-A (child of C1-3035)
                                                                                      ('2026-06-02 13:00', '2026-06-02 15:00', 'Étude équipe B', 'Travail de groupe', 'royx1111', 49); -- C1-3035-B (child of C1-3035)

-- June 3 : Mixed
INSERT INTO app.Reservation (debut_ts, fin_ts, titre, description, cip, id_local) VALUES
                                                                                      ('2026-06-03 08:00', '2026-06-03 10:00', 'Atelier mécanique',  'Travaux pratiques',  'fort9012', 6),  -- C1-3014
                                                                                      ('2026-06-03 10:15', '2026-06-03 12:00', 'Labo VLSI',          'Conception VLSI',    'gagn5678', 9),  -- C1-3010
                                                                                      ('2026-06-03 13:30', '2026-06-03 15:30', 'Cours D7',           'Salle générale',     'bela2222', 39), -- D7-3011
                                                                                      ('2026-06-03 15:45', '2026-06-03 17:00', 'Réunion admin',      'Réunion facultaire', 'lavo3456', 40); -- D7-3012
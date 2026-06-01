# Schéma Relationnel — Système de réservation de locaux

## Faculté de génie — Université de Sherbrooke

---

## Tables

### Faculte
**Faculte** = (<u>id_faculte</u> VARCHAR(255), nom VARCHAR(255))

### Departement
**Departement** = (<u>id_departement</u> VARCHAR(255), nom VARCHAR(255), #id_faculte → Faculte)

### Campus
**Campus** = (<u>id_campus</u> SERIAL, nom VARCHAR(255))

### Pavillion
**Pavillion** = (<u>id_pavillon</u> VARCHAR(255), nom VARCHAR(255), #id_campus → Campus)

### FonctionLocal
**FonctionLocal** = (<u>id_fonction</u> VARCHAR(255), fonction TEXT)

### LocalCaracteristiques
**LocalCaracteristiques** = (<u>id_caracteristiques</u> VARCHAR(255), caracteristiques TEXT)

### Local
**Local** = (<u>id_nom_du_local</u> VARCHAR(255), capacite INTEGER, notes TEXT, #id_local_parent → Local, #id_pavillon → Pavillion, #id_fonction → FonctionLocal)

### Possède_caractéristique
**Possède_caractéristique** = (<u>#id_nom_du_local</u> → Local, <u>#id_caracteristiques</u> → LocalCaracteristiques)

### Statut
**Statut** = (<u>id_statut</u> VARCHAR(255), description TEXT)

### Privilege
**Privilege** = (<u>id_privilege</u> SERIAL, nom VARCHAR(255), description TEXT)

### Statut_Privilege
**Statut_Privilege** = (<u>#id_statut</u> → Statut, <u>#id_privilege</u> → Privilege)

### Usager
**Usager** = (<u>cip</u> CHAR(8), nom VARCHAR(255), prenom VARCHAR(255), courriel VARCHAR(255), #id_departement → Departement)

### Possede_Statut
**Possede_Statut** = (<u>#cip</u> → Usager, <u>#id_statut</u> → Statut)

### RegleReservation
**RegleReservation** = (<u>id_regle</u> SERIAL, reservation_autorisee BOOLEAN, delai_avance_max INTERVAL, duree_max_bloquee INTERVAL, #id_statut → Statut, #id_departement → Departement, #id_fonction → FonctionLocal)

### Reservation
**Reservation** = (<u>id_reservation</u> SERIAL, date_heure_debut TIMESTAMP, date_heure_fin TIMESTAMP, description TEXT, created_at TIMESTAMP, updated_at TIMESTAMP, #id_nom_du_local → Local, #cip → Usager)

### JournalEvenement
**JournalEvenement** = (<u>id_evenement</u> SERIAL, moment TIMESTAMP, type_operation VARCHAR(255), description TEXT, #cip* → Usager)

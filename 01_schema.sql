-- Identification des etudiants possedant une carte de restauration.
Create table etudiants(
    id_etudiant NUMBER PRIMARY KEY,
    numero_carte VARCHAR2(20) NOT NULL UNIQUE,
    nom_etudiant VARCHAR2(50) NOT NULL,
    Filliere VARCHAR2(30) NOT NULL
);
-- Centralisation des trois types de repas et de leurs tarifs
CREATE TABLE types_repas(
    id_type NUMBER PRIMARY KEY,
    libelle VARCHAR2(30) NOT NULL UNIQUE,
    prix NUMBER(5,2) NOT NULL,
    CHECK(prix>0)
);
-- Planification quotidienne des repas, des menus et des quantites preparees
CREATE TABLE services_repas(
    id_service NUMBER PRIMARY KEY,
    id_type NUMBER NOT NULL,
    menu VARCHAR2(200),
    date_repas DATE NOT NULL,
    quantite_preparee NUMBER(5),

    FOREIGN KEY (id_type) REFERENCES types_repas(id_type),
    UNIQUE(date_repas,id_type),-- Un seul service par type de repas et par jour.

    check(quantite_preparee>=0),/* Une quantite NULL signifie que la preparation n'a pas encore ete renseignee*/
   
    check(date_repas=TRUNC(date_repas)) /*Supprime la possibilite d'enregistrer une heure dans la date du service*/

);
-- Gestion des horaires et des jours de fermeture du guichet physique
CREATE TABLE guichet(
    date_jour DATE PRIMARY KEY,
    statut VARCHAR(10) NOT NULL,
    heure_fermeture DATE,
    motif_fermeture varchar(100),
    CHECK(statut in ('ouvert','ferme')),
    check(date_jour=trunc(date_jour)),
-- Un guichet ouvert doit avoir une heure de fermeture.
-- Un guichet ferme ne possede pas cette information.
    check(
        (statut='ouvert' AND heure_fermeture IS NOT NULL)
        OR (statut='ferme'and heure_fermeture is null)
    )
);
-- Suivi des achats, des reservations et de l'utilisation des tickets
 /*Chaque ticket correspond a un droit a un repas.
Un etudiant peut acheter plusieurs tickets pour
le meme service, afin de beneficier de plusieurs
portions. Le couple id_etudiant et id_service
peut donc apparaitre plusieurs fois.
*/
 CREATE table tickets(
    id_ticket number PRIMARY KEY,
    id_etudiant number not null,
    id_service NUMBER not null,
    date_reservation date not null,
    canal varchar2(20) not null,
    statut varchar2(15) NOT NULL,
    date_consommation date,

    foreign key (id_etudiant) REFERENCES etudiants(id_etudiant),
    FOREIGN key(id_service) references services_repas(id_service),

CHECK(canal in('guichet','online')),
check(statut in('valide','annule')),
-- Un ticket annule ne peut pas etre utilise.
check(statut='valide'
or date_consommation is null),
-- Un ticket ne peut pas etre utilise avant son achat.
check(date_consommation>=date_reservation)
);
-- Definition des aliments inclus et des portions au choix pour chaque service
CREATE TABLE composition_repas (
    id_composition NUMBER PRIMARY KEY,
    id_service NUMBER NOT NULL,
    aliment VARCHAR2(50) NOT NULL,
    quantite_par_ticket NUMBER(4) NOT NULL,
    unite VARCHAR2(20) NOT NULL,
    groupe_choix VARCHAR2(30),/* NULL : aliment inclus dans le repas.
 Une valeur non NULL identifie un groupe de choix.
 Exemple : canette, yaourt ou eau*/

    FOREIGN KEY (id_service)
        REFERENCES services_repas(id_service),

    UNIQUE (id_service, aliment),

    CHECK (quantite_par_ticket > 0)
);

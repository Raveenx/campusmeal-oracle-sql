/*J'ai choisi de creer des donnees fictives inspirees
du fonctionnement du restaurant de l'INSEA.
La simulation concerne la semaine du 1er au 7 janvier 2027.
On considere que nous sommes le 5 janvier 2027 afin
de distinguer les repas passes et les repas futurs.
*/

/*
1. TYPES DE REPAS
On ajoute les trois repas proposes au restaurant
avec leurs prix en dirhams.
*/
INSERT INTO types_repas (id_type, libelle, prix)
VALUES
    (1, 'Petit-dejeuner', 1.00),
    (2, 'Dejeuner', 1.40),
    (3, 'Diner', 1.40);
/*
2. ETUDIANTS
J'ai choisi 12 etudiants fictifs de differentes filieres.
Les etudiants 11 et 12 n'ont pas de ticket pour pouvoir
tester plus tard les jointures externes.
*/
INSERT INTO etudiants (
    id_etudiant, numero_carte, nom_etudiant, filliere
)
VALUES
    (1, 'REST001', 'Etudiant 01', 'DS'),
    (2, 'REST002', 'Etudiant 02', 'DSE'),
    (3, 'REST003', 'Etudiant 03', 'AF'),
    (4, 'REST004', 'Etudiant 04', 'SDRO'),
    (5, 'REST005', 'Etudiant 05', 'EASBD'),
    (6, 'REST006', 'Etudiant 06', 'BDBD'),
    (7, 'REST007', 'Etudiant 07', 'DS'),
    (8, 'REST008', 'Etudiant 08', 'DSE'),
    (9, 'REST009', 'Etudiant 09', 'AF'),
    (10, 'REST010', 'Etudiant 10', 'SDRO'),
    (11, 'REST011', 'Etudiant 11', 'EASBD'),
    (12, 'REST012', 'Etudiant 12', 'BDBD');
/*
3. GUICHET
Le guichet ferme a 13h30 ou 14h selon le jour.
Il est ferme le dimanche et les jours feries,
meme si le restaurant reste ouvert.
J'ai ajoute ces cas pour voir l'utilite de la
reservation en ligne lorsque le guichet est ferme.
*/
INSERT INTO guichet (
    date_jour, statut, heure_fermeture, motif_fermeture
)
VALUES
    (DATE '2026-12-28', 'ouvert',
     TO_DATE('2026-12-28 13:30', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2026-12-29', 'ouvert',
     TO_DATE('2026-12-29 14:00', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2026-12-30', 'ouvert',
     TO_DATE('2026-12-30 13:30', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2026-12-31', 'ouvert',
     TO_DATE('2026-12-31 13:30', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2027-01-01', 'ferme', NULL, 'Jour ferie'),

    (DATE '2027-01-02', 'ouvert',
     TO_DATE('2027-01-02 14:00', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2027-01-03', 'ferme', NULL, 'Dimanche'),

    (DATE '2027-01-04', 'ouvert',
     TO_DATE('2027-01-04 14:00', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2027-01-05', 'ouvert',
     TO_DATE('2027-01-05 13:30', 'YYYY-MM-DD HH24:MI'), NULL),

    (DATE '2027-01-06', 'ouvert',
     TO_DATE('2027-01-06 14:00', 'YYYY-MM-DD HH24:MI'), NULL);
/*
4. SERVICES DE REPAS
On a trois repas par jour pendant sept jours.
Pour les repas futurs, on met NULL dans la quantite
preparee puisqu'elle n'est pas encore connue.

J'ai aussi laisse certains menus a NULL car parfois
on ne connait pas le menu a l'avance.

Les quantites sont petites car on simule seulement
un echantillon de 12 etudiants.
*/

INSERT INTO services_repas (
    id_service, id_type, menu, date_repas, quantite_preparee
)
VALUES
    /* 1er janvier */
    (1, 1, 'Pain et the', DATE '2027-01-01', 3),
    (2, 2, 'Poulet et riz', DATE '2027-01-01', 3),
    (3, 3, 'Sandwich et frites', DATE '2027-01-01', 4),

    /* 2 janvier */
    (4, 1, 'Pain et fromage', DATE '2027-01-02', 3),
    (5, 2, 'Couscous', DATE '2027-01-02', 4),
    (6, 3, 'Soupe et pain', DATE '2027-01-02', 2),

    /* 3 janvier */
    (7, 1, 'Oeuf et the', DATE '2027-01-03', 2),
    (8, 2, 'Lentilles et riz', DATE '2027-01-03', 4),
    (9, 3, 'Pates et salade', DATE '2027-01-03', 3),

    /* 4 janvier */
    (10, 1, 'Pain et lait', DATE '2027-01-04', 2),
    (11, 2, 'Poulet et legumes', DATE '2027-01-04', 3),
    (12, 3, 'Omelette et pain', DATE '2027-01-04', 2),

    /* Repas futurs a partir du 5 janvier */
    (13, 1, 'Pain et the', DATE '2027-01-05', NULL),
    (14, 2, 'Riz et poisson', DATE '2027-01-05', NULL),
    (15, 3, 'Sandwich et frites', DATE '2027-01-05', NULL),

    /* 6 janvier */
    (16, 1, 'Pain et fromage', DATE '2027-01-06', NULL),
    (17, 2, 'Tajine', DATE '2027-01-06', NULL),
    (18, 3, NULL, DATE '2027-01-06', NULL),

    /* 7 janvier : services sans reservation */
    (19, 1, 'Pain et lait', DATE '2027-01-07', NULL),
    (20, 2, NULL, DATE '2027-01-07', NULL),
    (21, 3, NULL, DATE '2027-01-07', NULL);


/*
5. TICKETS
J'ai cree 40 tickets pour representer plusieurs cas :
achat au guichet, achat en ligne, annulation et absence.
Un etudiant peut acheter plusieurs tickets pour le
meme repas.
Pour ajouter une heure a une date, on divise l'heure
par 24. Par exemple, 10/24 correspond a 10h.
*/

INSERT INTO tickets (
    id_ticket, id_etudiant, id_service, date_reservation,
    canal, statut, date_consommation
)
VALUES
    /* Repas du 1er janvier */
    (1, 1, 1, DATE '2026-12-31'+10/24, 'guichet', 'valide', DATE '2027-01-01'+8/24),
    (2, 2, 1, DATE '2026-12-31'+11/24, 'guichet', 'valide', DATE '2027-01-01'+8/24),
    (3, 3, 1, DATE '2026-12-31'+16/24, 'online', 'valide', NULL),

    (4, 1, 2, DATE '2026-12-31'+10/24, 'guichet', 'valide', DATE '2027-01-01'+12/24),
    (5, 4, 2, DATE '2026-12-31'+17/24, 'online', 'valide', DATE '2027-01-01'+12/24),

    /* Exemple d'un ticket annule */
    (6, 5, 2, DATE '2026-12-30'+10/24, 'guichet', 'annule', NULL),

    /* L'etudiant 1 a achete deux tickets pour le meme diner. */
    (7, 1, 3, DATE '2026-12-31'+18/24, 'online', 'valide', DATE '2027-01-01'+19/24),
    (8, 1, 3, DATE '2026-12-31'+18/24, 'online', 'valide', DATE '2027-01-01'+19/24),
    (9, 6, 3, DATE '2026-12-31'+11/24, 'guichet', 'valide', DATE '2027-01-01'+19/24),
    (10, 7, 3, DATE '2026-12-31'+19/24, 'online', 'valide', NULL),

    /*
    Plusieurs etudiants reservent en ligne le 1er janvier
    car le guichet est ferme ce jour-la.
    */
    (11, 2, 4, DATE '2027-01-01'+16/24, 'online', 'valide', DATE '2027-01-02'+8/24),
    (12, 3, 4, DATE '2027-01-01'+17/24, 'online', 'valide', NULL),
    (13, 4, 5, DATE '2027-01-01'+18/24, 'online', 'valide', DATE '2027-01-02'+12/24),
    (14, 5, 5, DATE '2026-12-31'+11/24, 'guichet', 'valide', DATE '2027-01-02'+12/24),
    (15, 6, 5, DATE '2027-01-01'+20/24, 'online', 'valide', NULL),
    (16, 7, 6, DATE '2027-01-01'+19/24, 'online', 'valide', DATE '2027-01-02'+19/24),
    (17, 8, 6, DATE '2026-12-31'+12/24, 'guichet', 'valide', DATE '2027-01-02'+19/24),

    /* Repas du dimanche */
    (18, 1, 7, DATE '2027-01-02'+10/24, 'guichet', 'valide', DATE '2027-01-03'+8/24),
    (19, 9, 7, DATE '2027-01-02'+16/24, 'online', 'valide', DATE '2027-01-03'+8/24),
    (20, 2, 8, DATE '2027-01-02'+11/24, 'guichet', 'valide', DATE '2027-01-03'+12/24),
    (21, 3, 8, DATE '2027-01-02'+17/24, 'online', 'valide', NULL),
    (22, 10, 8, DATE '2027-01-01'+18/24, 'online', 'valide', DATE '2027-01-03'+12/24),
    (23, 4, 9, DATE '2027-01-02'+11/24, 'guichet', 'valide', DATE '2027-01-03'+19/24),
    (24, 5, 9, DATE '2027-01-02'+18/24, 'online', 'valide', DATE '2027-01-03'+19/24),
    (25, 6, 9, DATE '2027-01-02'+19/24, 'online', 'annule', NULL),

    /*
    Reservations pour le lundi.
    Certains etudiants ont reserve le dimanche en ligne.
    */
    (26, 7, 10, DATE '2027-01-03'+10/24, 'online', 'valide', DATE '2027-01-04'+8/24),
    (27, 8, 11, DATE '2027-01-03'+12/24, 'online', 'valide', DATE '2027-01-04'+12/24),
    (28, 9, 11, DATE '2027-01-03'+16/24, 'online', 'valide', NULL),
    (29, 10, 12, DATE '2027-01-03'+18/24, 'online', 'valide', DATE '2027-01-04'+19/24),
    (30, 1, 12, DATE '2027-01-02'+10/24, 'guichet', 'valide', DATE '2027-01-04'+19/24),

    /*
    Les repas suivants sont futurs, donc leurs dates
    de consommation sont encore NULL.
    */
    (31, 2, 13, DATE '2027-01-04'+10/24, 'guichet', 'valide', NULL),
    (32, 3, 14, DATE '2027-01-04'+16/24, 'online', 'valide', NULL),
    (33, 4, 14, DATE '2027-01-04'+11/24, 'guichet', 'valide', NULL),
    (34, 5, 15, DATE '2027-01-04'+17/24, 'online', 'valide', NULL),
    (35, 5, 15, DATE '2027-01-04'+17/24, 'online', 'valide', NULL),
    (36, 6, 15, DATE '2027-01-03'+18/24, 'online', 'valide', NULL),
    (37, 7, 15, DATE '2027-01-04'+11/24, 'guichet', 'valide', NULL),
    (38, 8, 16, DATE '2027-01-04'+10/24, 'guichet', 'valide', NULL),
    (39, 9, 17, DATE '2027-01-04'+18/24, 'online', 'valide', NULL),
    (40, 10, 18, DATE '2027-01-04'+19/24, 'online', 'valide', NULL);


/*
6. COMPOSITION DES REPAS
Au restaurant, un ticket donne droit a une quantite
precise de chaque aliment.
Pour certains produits, on doit choisir
entre plusieurs possibilites.
Par exemple, une canette, un yaourt ou de l'eau.
J'ai utilise NULL pour les aliments inclus et OPTION
pour les aliments appartenant au meme groupe de choix.
*/

INSERT INTO composition_repas (
    id_composition, id_service, aliment,
    quantite_par_ticket, unite, groupe_choix
)
VALUES
    /* Diner du 1er janvier */
    (1, 3, 'Sandwich', 1, 'Piece', NULL),
    (2, 3, 'Frites', 1, 'Portion', NULL),
    (3, 3, 'Canette', 1, 'Piece', 'OPTION'),
    (4, 3, 'Yaourt', 1, 'Piece', 'OPTION'),
    (5, 3, 'Eau', 1, 'Bouteille', 'OPTION'),

    /* Diner du 2 janvier */
    (6, 6, 'Soupe', 1, 'Bol', NULL),
    (7, 6, 'Pain', 1, 'Piece', NULL),
    (8, 6, 'Canette', 1, 'Piece', 'OPTION'),
    (9, 6, 'Yaourt', 1, 'Piece', 'OPTION'),
    (10, 6, 'Eau', 1, 'Bouteille', 'OPTION'),

    /* Diner du 3 janvier */
    (11, 9, 'Pates', 1, 'Portion', NULL),
    (12, 9, 'Salade', 1, 'Portion', NULL),
    (13, 9, 'Canette', 1, 'Piece', 'OPTION'),
    (14, 9, 'Yaourt', 1, 'Piece', 'OPTION'),
    (15, 9, 'Eau', 1, 'Bouteille', 'OPTION'),

    /* Diner du 4 janvier */
    (16, 12, 'Omelette', 1, 'Portion', NULL),
    (17, 12, 'Pain', 1, 'Piece', NULL),
    (18, 12, 'Canette', 1, 'Piece', 'OPTION'),
    (19, 12, 'Yaourt', 1, 'Piece', 'OPTION'),
    (20, 12, 'Eau', 1, 'Bouteille', 'OPTION'),

    /* Diner du 5 janvier */
    (21, 15, 'Sandwich', 1, 'Piece', NULL),
    (22, 15, 'Frites', 1, 'Portion', NULL),
    (23, 15, 'Canette', 1, 'Piece', 'OPTION'),
    (24, 15, 'Yaourt', 1, 'Piece', 'OPTION'),
    (25, 15, 'Eau', 1, 'Bouteille', 'OPTION');
/* On valide les insertions effectuees. */

COMMIT;

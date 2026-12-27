/*Question 1 : Quels sont les menus prevus pour les
prochains jours, et quels sont leurs prix ?
J'utilise NVL pour afficher un message lorsque
le menu n'a pas encore ete communique.*/

SELECT TO_CHAR(s.date_repas, 'DD/MM/YYYY') AS jour,
       r.libelle AS type_repas,
       NVL(s.menu, 'Non communique') AS menu,
       r.prix
FROM services_repas s
JOIN types_repas r
ON s.id_type = r.id_type
WHERE s.date_repas >= DATE '2027-01-05'
ORDER BY s.date_repas, r.id_type;
/*Resultat : 9 services sont programmes, dont 3
pour lesquels le menu n'est pas encore communique.
Cette requete permet aux etudiants de consulter
les menus et les prix avant de reserver.*/

/*Question 2 : Quels etudiants possedent une carte
de restauration mais n'ont achete aucun ticket ?*/

SELECT e.id_etudiant,
       e.nom_etudiant,
       e.numero_carte
FROM etudiants e
LEFT JOIN tickets t
ON e.id_etudiant = t.id_etudiant
WHERE t.id_ticket IS NULL
ORDER BY e.id_etudiant;
/*Resultat : les etudiants 11 et 12 n'ont aucun ticket.
Le LEFT JOIN est necessaire car un INNER JOIN ne 
permettrait pas de retrouver ces etudiants.*/

/*Question 3 : Quels etudiants ont reserve plus
d'un ticket pour le meme service ?*/

SELECT e.nom_etudiant,
       TO_CHAR(s.date_repas, 'DD/MM/YYYY') AS jour,
       r.libelle AS type_repas,
       COUNT(t.id_ticket) AS nombre_tickets
FROM tickets t
JOIN etudiants e
ON t.id_etudiant = e.id_etudiant
JOIN services_repas s
ON t.id_service = s.id_service
JOIN types_repas r
ON s.id_type = r.id_type
WHERE t.statut = 'valide'
GROUP BY e.id_etudiant, e.nom_etudiant,
         s.id_service, s.date_repas, r.libelle
HAVING COUNT(t.id_ticket) > 1
ORDER BY nombre_tickets DESC, jour;
/*Resultat : deux etudiants ont reserve deux tickets
pour un meme diner.
Cela montre pourquoi il faut compter les tickets
et pas seulement le nombre d'etudiants.*/

/*Question 4 : Combien de tickets valides sont reserves
en ligne lorsque le guichet est inaccessible ?*/

SELECT CASE
           WHEN g.statut = 'ferme'
           THEN g.motif_fermeture
           ELSE 'Apres fermeture'
       END AS periode,
       COUNT(t.id_ticket) AS nombre_tickets
FROM tickets t
JOIN guichet g
ON TRUNC(t.date_reservation) = g.date_jour
WHERE t.canal = 'online'
AND t.statut = 'valide'
AND (
    g.statut = 'ferme'
    OR t.date_reservation >= g.heure_fermeture
)
GROUP BY g.statut, g.motif_fermeture
ORDER BY nombre_tickets DESC;
/*Resultat : 24 tickets valides ont ete reserves
en dehors des horaires du guichet.
Dans notre simulation, cela montre l'interet
de proposer une reservation en ligne.*/

/*Question 5 : Combien de repas faut-il prevoir
pour chaque service a partir du 5 janvier ?*/

SELECT s.id_service,
       TO_CHAR(s.date_repas, 'DD/MM/YYYY') AS jour,
       r.libelle AS type_repas,
       COUNT(t.id_ticket) AS repas_a_prevoir
FROM services_repas s
JOIN types_repas r
ON s.id_type = r.id_type
LEFT JOIN tickets t
ON s.id_service = t.id_service
AND t.statut = 'valide'
WHERE s.date_repas >= DATE '2027-01-05'
GROUP BY s.id_service, s.date_repas,
         r.id_type, r.libelle
ORDER BY s.date_repas, r.id_type;
/*Resultat : 10 tickets valides sont reserves
pour les prochains services.
Le diner du 5 janvier a le plus de reservations.
Les trois services du 7 janvier n'en ont encore aucune.*/

/*Question 6 : Pour les services deja termines,
quel type de repas a le plus fort taux de
tickets valides non utilises ?*/

SELECT r.libelle AS type_repas,
       COUNT(t.id_ticket) AS tickets_reserves,
       COUNT(t.date_consommation) AS tickets_utilises,
       COUNT(t.id_ticket) - COUNT(t.date_consommation)
           AS tickets_non_utilises,
       ROUND(
           100 * (COUNT(t.id_ticket)
                - COUNT(t.date_consommation))
           / NULLIF(COUNT(t.id_ticket), 0), 2
       ) AS taux_non_utilisation
FROM types_repas r
JOIN services_repas s
ON r.id_type = s.id_type
LEFT JOIN tickets t
ON s.id_service = t.id_service
AND t.statut = 'valide'
WHERE s.date_repas < DATE '2027-01-05'
GROUP BY r.libelle
ORDER BY taux_non_utilisation DESC NULLS LAST;
/*Resultat : dans notre simulation, le dejeuner
a le taux de tickets non utilises le plus eleve,
avec 30 pour cent.
Le responsable peut donc analyser les causes de
ces absences pour ameliorer la planification.*/

/*Question 7 : Quels services futurs ont un nombre
de reservations superieur a la moyenne des
reservations par service futur ?*/

SELECT s.id_service,
       TO_CHAR(s.date_repas, 'DD/MM/YYYY') AS jour,
       r.libelle AS type_repas,
       COUNT(t.id_ticket) AS nombre_tickets
FROM services_repas s
JOIN types_repas r
ON s.id_type = r.id_type
LEFT JOIN tickets t
ON s.id_service = t.id_service
AND t.statut = 'valide'
WHERE s.date_repas >= DATE '2027-01-05'
GROUP BY s.id_service, s.date_repas, r.libelle
HAVING COUNT(t.id_ticket) > (
    SELECT AVG(nb_tickets)
    FROM (
        SELECT COUNT(t2.id_ticket) AS nb_tickets
        FROM services_repas s2
        LEFT JOIN tickets t2
        ON s2.id_service = t2.id_service
        AND t2.statut = 'valide'
        WHERE s2.date_repas >= DATE '2027-01-05'
        GROUP BY s2.id_service
    )
)
ORDER BY nombre_tickets DESC;
/*Resultat : le diner et le dejeuner du 5 janvier
ont une demande superieure a la moyenne.
Le restaurant peut accorder une attention
particuliere a la preparation de ces services.*/

/*Question 8 : Combien de sandwichs, de portions
de frites et de produits au choix faut-il prevoir
pour le diner du 5 janvier ?*/

SELECT CASE
           WHEN c.groupe_choix IS NULL
           THEN c.aliment
           ELSE 'Choix ' || c.groupe_choix
       END AS element,
       COUNT(DISTINCT t.id_ticket)
       * MAX(c.quantite_par_ticket) AS quantite_maximale
FROM composition_repas c
LEFT JOIN tickets t
ON c.id_service = t.id_service
AND t.statut = 'valide'
WHERE c.id_service = 15
GROUP BY CASE
             WHEN c.groupe_choix IS NULL
             THEN c.aliment
             ELSE 'Choix ' || c.groupe_choix
         END
ORDER BY element;
/*Resultat : les quatre tickets donnent droit
a quatre sandwichs, quatre portions de frites
et quatre produits du groupe OPTION au total.
On ne compte pas chaque alternative separement
car l'etudiant choisit entre les produits.*/

/*Question 9 : Pour chaque service, quel est
l'ecart entre la quantite preparee et le nombre
de tickets utilises ?*/

SELECT s.id_service,
       TO_CHAR(s.date_repas, 'DD/MM/YYYY') AS jour,
       r.libelle AS type_repas,
       s.quantite_preparee,
       COUNT(t.date_consommation) AS tickets_utilises,
       s.quantite_preparee - COUNT(t.date_consommation)
           AS ecart
FROM services_repas s
JOIN types_repas r
ON s.id_type = r.id_type
LEFT JOIN tickets t
ON s.id_service = t.id_service
AND t.statut = 'valide'
GROUP BY s.id_service, s.date_repas,
         r.libelle, s.quantite_preparee
ORDER BY ecart DESC NULLS LAST, s.id_service;
/*Resultat : les services 4, 5, 8 et 11 ont
l'ecart le plus eleve, soit deux unites.
Les services futurs ont un ecart NULL car
leur quantite preparee n'est pas encore connue.*/

/*Question 10 : Combien de jours a l'avance
les etudiants reservent-ils leurs repas ?
On exclut les tickets annules.*/

SELECT s.date_repas - TRUNC(t.date_reservation)
           AS jours_avance,
       COUNT(t.id_ticket) AS nombre_tickets
FROM tickets t
JOIN services_repas s
ON t.id_service = s.id_service
WHERE NOT (t.statut = 'annule')
GROUP BY s.date_repas - TRUNC(t.date_reservation)
ORDER BY jours_avance;
/*Resultat : 30 tickets ont ete reserves un jour
avant le repas et 8 tickets deux jours avant.
Tous les tickets valides de notre simulation
respectent une reservation de 1 a 4 jours a l'avance.*/

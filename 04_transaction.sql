/*Situation :
Un etudiant a achete deux tickets pour le meme diner.
Il souhaite annuler un seul ticket, mais le responsable
annule les deux par erreur.

On utilise SAVEPOINT et ROLLBACK pour corriger cette
erreur et retrouver l'etat initial des tickets.*/

/* On affiche l'etat des tickets avant la modification. */
SELECT id_ticket, statut
FROM tickets
WHERE id_etudiant = 5 AND id_service = 15
ORDER BY id_ticket;
/* On cree un point de sauvegarde avant la modification. */
SAVEPOINT avant_annulation;
/* Le responsable annule accidentellement les deux tickets. */
UPDATE tickets
SET statut = 'annule'
WHERE id_etudiant = 5 AND id_service = 15;

/* On affiche les tickets pour verifier la modification. */
SELECT id_ticket, statut
FROM tickets
WHERE id_etudiant = 5 AND id_service = 15
ORDER BY id_ticket;

/* On remarque l'erreur et on revient au point de sauvegarde. */
ROLLBACK TO avant_annulation;

/* On verifie que les deux tickets sont de nouveau valides. */
SELECT id_ticket, statut
FROM tickets
WHERE id_etudiant = 5 AND id_service = 15
ORDER BY id_ticket;

/* On termine la transaction. */
COMMIT;

/*Resultat obtenu :
Avant UPDATE :
Ticket 34 : valide
Ticket 35 : valide

Apres UPDATE :
Ticket 34 : annule
Ticket 35 : annule

Apres ROLLBACK :
Ticket 34 : valide
Ticket 35 : valide

Cette transaction permet de corriger une annulation
effectuee par erreur sans perdre les reservations initiales.*/

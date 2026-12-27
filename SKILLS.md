# Les 12 compétences utilisées dans CampusMeal

Dans ce projet, j'ai utilisé les compétences suivantes
pour répondre aux différents problèmes liés à la gestion
des réservations et des repas du restaurant de l'INSEA.

| Compétence | Fichier et lignes | Pourquoi je l'ai utilisée |
|---|---|---|
| S1.1 | 01_schema.sql : 53-63 ; 03_queries.sql : 23-30 | Pour relier les étudiants à leurs tickets grâce aux clés et sélectionner les informations nécessaires. |
| S1.3 | 03_queries.sql : 201-220 | Pour comprendre pourquoi l'écart reste NULL lorsque la quantité préparée n'est pas encore connue. |
| S1.5 | 03_queries.sql : 71-76 et 232 | Pour combiner plusieurs conditions afin de retrouver les réservations effectuées lorsque le guichet est inaccessible et exclure les tickets annulés. |
| S1.6 | 03_queries.sql : 216 | Pour classer les services selon leur écart, du plus grand au plus petit, et placer les valeurs NULL à la fin. |
| S2.2 | 03_queries.sql : 115-119 et 226-233 | Pour arrondir le taux de non-utilisation des tickets et calculer le nombre de jours entre la réservation et le repas. |
| S2.3 | 02_data.sql : 52-78 ; 03_queries.sql : 6 | Pour convertir les dates et les heures de fermeture avec TO_DATE et afficher les dates dans un format plus lisible avec TO_CHAR. |
| S2.4 | 03_queries.sql : 8 et 118 | Pour remplacer les menus NULL par un message avec NVL et éviter une division par zéro avec NULLIF. |
| S2.5 | 03_queries.sql : 62-66 et 173-177 | Pour distinguer les motifs de fermeture du guichet et regrouper les produits entre lesquels un étudiant peut choisir. |
| S3.2 | 03_queries.sql : 26-29 et 91-96 | Pour conserver les étudiants sans ticket et les services sans réservation grâce au LEFT JOIN. |
| S4.2 | 03_queries.sql : 50-52 | Pour regrouper les tickets par étudiant et par service, puis garder uniquement les groupes contenant plus d'un ticket. |
| S5.1 | 03_queries.sql : 151-162 | Pour calculer la moyenne des réservations à l'aide d'une sous-requête et identifier les services dont la demande dépasse cette moyenne. |
| S6.4 | 04_transaction.sql : 15, 28 et 37 | Pour corriger une annulation accidentelle de deux tickets en utilisant SAVEPOINT, ROLLBACK et COMMIT. |

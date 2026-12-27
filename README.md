
# CampusMeal

## 1. Présentation du projet

CampusMeal est un projet de base de données réalisé avec Oracle SQL,
inspiré du fonctionnement du restaurant universitaire de l'INSEA.

L'objectif est de proposer un système de gestion des tickets de
restauration qui facilite la réservation des repas pour les étudiants
et aide les responsables du restaurant à prévoir les quantités à préparer.

## 2. Problématique

Actuellement, les étudiants doivent se déplacer au guichet pour acheter
leurs tickets de restauration à l'avance.

Cette méthode présente plusieurs inconvénients :

- Le guichet ferme vers 13h30 ou 14h.
- Les étudiants ne sont pas toujours disponibles pendant ces horaires.
- Il arrive que les étudiants oublient d'acheter leurs tickets.
- Le guichet est fermé le dimanche et les jours fériés, alors que
  le restaurant reste ouvert.
- Les menus ne sont pas toujours connus à l'avance.

En même temps, le restaurant a besoin de connaître le nombre de
réservations afin de prévoir les quantités de repas à préparer.

J'ai choisi ce sujet car il représente un problème que je rencontre
dans ma vie quotidienne à l'INSEA.

## 3. Solution proposée

La base de données CampusMeal permet de représenter un système
dans lequel les étudiants pourraient réserver leurs repas en ligne,
consulter les menus et retrouver leurs tickets.

Elle permet également au responsable du restaurant de :

- Connaître le nombre de tickets réservés pour chaque service.
- Identifier les tickets non utilisés.
- Comparer les quantités préparées et les tickets utilisés.
- Observer les réservations effectuées pendant la fermeture du guichet.
- Estimer les quantités de chaque aliment à prévoir.

Le projet concerne uniquement la base de données et non le
développement d'une application de réservation.

## 4. Règles de gestion

- Le restaurant propose trois repas par jour.
- Le petit-déjeuner coûte 1 DH.
- Le déjeuner et le dîner coûtent chacun 1,40 DH.
- Chaque étudiant possède une carte de restauration.
- Un étudiant peut acheter les tickets des repas de son choix.
- Les tickets peuvent être achetés jusqu'à quatre jours à l'avance.
- Un étudiant peut acheter plusieurs tickets pour le même service.
- Un ticket donne droit à des quantités précises d'aliments.
- Certains aliments sont proposés au choix.
- Chaque ticket possède un identifiant unique.

La réservation en ligne et l'annulation des tickets sont des
fonctionnalités proposées dans le cadre de ce projet.

## 5. Organisation de la base de données

La base contient six tables.

| Table | Rôle | Clé primaire |
|---|---|---|
| ETUDIANTS | Informations des étudiants et cartes de restauration | id_etudiant |
| TYPES_REPAS | Types de repas et tarifs | id_type |
| SERVICES_REPAS | Dates, menus et quantités préparées | id_service |
| GUICHET | Horaires et jours de fermeture | date_jour |
| TICKETS | Réservations et utilisation des tickets | id_ticket |
| COMPOSITION_REPAS | Aliments et portions autorisées par ticket | id_composition |

### Schéma relationnel

![Schéma relationnel de CampusMeal](schema_campusmeal.png)

La table GUICHET est utilisée avec la table TICKETS en comparant
la date de réservation avec la date du calendrier du guichet.
Cette relation n'est pas représentée par une clé étrangère.

## 6. Données utilisées

Les données sont entièrement fictives et inspirées du fonctionnement
du restaurant de l'INSEA.

La période simulée est du 1er au 7 janvier 2027, avec le 5 janvier
2027 comme date de référence.

| Table | Nombre de lignes |
|---|---:|
| ETUDIANTS | 12 |
| TYPES_REPAS | 3 |
| SERVICES_REPAS | 21 |
| GUICHET | 10 |
| TICKETS | 40 |
| COMPOSITION_REPAS | 25 |
| **Total** | **111** |

Certains étudiants ne possèdent aucun ticket et certains services
n'ont aucune réservation.

Des valeurs NULL sont également présentes pour tester les différentes
situations et montrer l'utilité des jointures externes.

## 7. Les dix questions du projet

1. Quels sont les menus des prochains jours et leurs prix ?
2. Quels étudiants n'ont acheté aucun ticket ?
3. Quels étudiants achètent plusieurs tickets pour le même repas ?
4. Combien de tickets sont réservés en ligne pendant la fermeture du guichet ?
5. Combien de repas faut-il prévoir pour chaque service futur ?
6. Quel type de repas possède le taux de tickets non utilisés le plus élevé ?
7. Quels services ont une demande supérieure à la moyenne ?
8. Combien de portions faut-il prévoir pour le dîner du 5 janvier ?
9. Quel est l'écart entre les repas préparés et les tickets utilisés ?
10. Combien de jours à l'avance les étudiants réservent-ils ?

## 8. Originalité du projet

L'idée ne consiste pas seulement à remplacer les tickets physiques
par des réservations en ligne.

J'ai également pris en compte le fait qu'un étudiant peut acheter
plusieurs tickets pour le même repas et choisir certains aliments.

Par exemple, pour un dîner composé d'un sandwich, de frites et
d'un produit au choix, quatre tickets donnent droit à :

- Quatre sandwichs.
- Quatre portions de frites.
- Quatre produits au choix au total.

Il ne faut donc pas prévoir quatre canettes, quatre yaourts et
quatre bouteilles d'eau comme si tous les produits étaient obligatoires.

Dans notre simulation, 24 tickets valides sont également réservés
en dehors des horaires du guichet. Ce résultat permet d'illustrer
l'intérêt potentiel d'un système de réservation en ligne.

## 9. Transactions

Une transaction a été ajoutée pour simuler une annulation accidentelle
de deux tickets appartenant au même étudiant.

L'utilisation de SAVEPOINT et ROLLBACK permet de revenir à l'état
initial sans conserver cette modification incorrecte.

## 10. Comment exécuter le projet ?

Le projet a été construit avec Oracle SQL en utilisant Oracle FreeSQL.

Les insertions multilignes nécessitent Oracle Database 23ai
ou une version ultérieure.

Sur un schéma vide, exécuter les fichiers dans l'ordre suivant :

1. `01_schema.sql` : création des tables et des contraintes.
2. `02_data.sql` : insertion des données fictives.
3. `03_queries.sql` : exécution des dix requêtes.
4. `04_transaction.sql` : test de la transaction.

Pour tester la transaction, les instructions doivent être exécutées
dans la même session, sans validation automatique intermédiaire.

## 11. Limites et améliorations possibles

Le projet utilise un petit échantillon de données fictives et
ne représente pas les statistiques réelles du restaurant de l'INSEA.

La base permet d'estimer les portions maximales autorisées,
mais ne permet pas de connaître précisément les aliments réellement
pris par chaque étudiant.

La limitation des réservations à quatre jours à l'avance est
étudiée dans les requêtes, mais n'est pas imposée automatiquement
par une contrainte de la base.

Une amélioration future serait de développer une application de
réservation en ligne et d'enregistrer les choix alimentaires réels.

## 12. Outils utilisés

- Oracle SQL
- Oracle FreeSQL
- GitHub

L'utilisation des outils d'intelligence artificielle est
documentée dans le fichier `AI.md`.

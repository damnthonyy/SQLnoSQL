# 📚 Projet de Rattrapage SQL & NoSQL

## 🎯 Objectifs du projet

Ce projet de rattrapage vise à démontrer la maîtrise des concepts fondamentaux de SQL et NoSQL à travers un système de gestion de bibliothèque. Les objectifs principaux sont :

- **Modélisation de base de données relationnelle** : Création d'un schéma normalisé avec tables, clés primaires et étrangères
- **Requêtes SQL avancées** : Maîtrise des JOIN, GROUP BY, HAVING, ORDER BY
- **Gestion des relations** : Compréhension des relations entre entités (Auteurs, Livres, Emprunteurs, Emprunts)
- **Pratique des opérations CRUD** : Insertion, sélection, mise à jour et suppression de données

## 📋 Description du projet

### Système de gestion de bibliothèque

Le projet implémente un système de gestion de bibliothèque simple comprenant :

- **Auteurs** : Informations sur les écrivains (nom, pays)
- **Livres** : Catalogue des ouvrages (titre, année de publication, genre)
- **Emprunteurs** : Utilisateurs de la bibliothèque (nom, email)
- **Emprunts** : Historique des prêts (dates d'emprunt et de retour)

### Structure de la base de données

```
Authors (author_id, name, country)
    ↓ (1:N)
Books (book_id, title, author_id, published_year, genre)
    ↓ (1:N)
Loans (loan_id, book_id, borrower_id, loan_date, return_date)
    ↑ (1:N)
Borrowers (borrower_id, name, email)
```

## 🚀 Comment exécuter le projet

### Prérequis

- Un système de gestion de base de données SQL (MySQL, PostgreSQL, SQLite, etc.)
- Un client SQL ou un outil de gestion de base de données

### Instructions d'exécution

1. **Créer une base de données** :
   ```sql
   CREATE DATABASE bibliotheque;
   USE bibliotheque; -- Pour MySQL
   ```

2. **Exécuter le script SQL** :
   - Ouvrir le fichier `rattrapage_sql.sql`
   - Exécuter toutes les commandes dans l'ordre :
     - Création des tables
     - Insertion des données d'exemple
     - Exécution des requêtes de démonstration

3. **Vérifier les résultats** :
   - Les tables sont créées avec les contraintes appropriées
   - Les données d'exemple sont insérées
   - Les requêtes retournent les résultats attendus

### Exemple d'exécution avec MySQL

```bash
mysql -u username -p < rattrapage_sql.sql
```

## 📊 Requêtes démontrées

Le projet inclut 5 requêtes SQL avancées qui illustrent :

1. **JOIN simple** : Association livres-auteurs
2. **GROUP BY** : Agrégation par auteur
3. **JOIN multiple + WHERE** : Filtrage des emprunts
4. **ORDER BY** : Tri des résultats
5. **GROUP BY + HAVING** : Filtrage des groupes

## 🎓 Concepts SQL abordés

- **DDL (Data Definition Language)** : CREATE TABLE, contraintes
- **DML (Data Manipulation Language)** : INSERT, SELECT
- **Relations** : Clés primaires et étrangères
- **Jointures** : INNER JOIN
- **Agrégation** : COUNT, GROUP BY, HAVING
- **Tri** : ORDER BY
- **Filtrage** : WHERE

## 📁 Structure du projet

```
Mahassadi_Antoine_SQL_noSQL/
├── README.md              # Ce fichier
└── rattrapage_sql.sql     # Script SQL principal
```

## 🔧 Extensions possibles

Pour aller plus loin, vous pourriez ajouter :

- **Vues (VIEWS)** : Création de vues pour simplifier les requêtes complexes
- **Procédures stockées** : Automatisation des opérations courantes
- **Index** : Optimisation des performances
- **Triggers** : Automatisation des mises à jour
- **Version NoSQL** : Migration vers MongoDB ou autre base NoSQL

## 👨‍💻 Auteur

**Antoine Mahassadi** - Projet de rattrapage SQL & NoSQL

---

*Ce projet démontre la compréhension des concepts fondamentaux des bases de données relationnelles et des requêtes SQL avancées.*

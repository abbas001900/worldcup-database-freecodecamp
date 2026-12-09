# World Cup Database - freeCodeCamp

Projet de base de données PostgreSQL réalisé dans le cadre du cursus **freeCodeCamp** (Relational Database Certification).  
Ce projet consiste à créer une base de données `worldcup` avec deux tables (`teams` et `games`), à y insérer les données de la Coupe du Monde depuis un fichier CSV, et à exécuter des requêtes analytiques.

## 📁 Structure du projet

```text
worldcup-database/
├── README.md
├── .gitignore
├── games.csv              # Données source des matchs (CSV)
├── expected_output.txt    # Résultat attendu pour les requêtes (référence)
├── sql/
│   └── sql_script.sql     # Schéma de la base de données (CREATE TABLE)
└── scripts/
    ├── main.sh            # Orchestrateur : crée la DB, les tables, insère les données et lance les requêtes
    ├── insert_data.sh     # Insertion des données CSV dans les tables teams et games
    └── queries.sh         # 10 requêtes analytiques sur la base de données
```

## 🗄️ Schéma de la base de données

### Table `teams`

| Colonne     | Type            | Contraintes           |
|-------------|-----------------|-----------------------|
| `team_id`   | SERIAL          | PRIMARY KEY           |
| `name`      | VARCHAR(50)     | UNIQUE NOT NULL       |

### Table `games`

| Colonne         | Type     | Contraintes                      |
|-----------------|----------|----------------------------------|
| `game_id`       | SERIAL   | PRIMARY KEY                      |
| `year`          | INT      | NOT NULL                         |
| `round`         | VARCHAR(50)| NOT NULL                        |
| `winner_id`     | INT      | NOT NULL, FK → teams(team_id)    |
| `opponent_id`   | INT      | NOT NULL, FK → teams(team_id)    |
| `winner_goals`  | INT      | NOT NULL                         |
| `opponent_goals`| INT      | NOT NULL                         |

## 🚀 Installation et utilisation

### Prérequis

- PostgreSQL installé et en cours d'exécution
- Utilisateur PostgreSQL `freecodecamp` créé avec les droits de création de base de données
- Accès en ligne de commande via `psql`

### Lancement complet

Depuis la racine du projet :

```bash
# Donner les droits d'exécution aux scripts
chmod +x scripts/main.sh scripts/insert_data.sh scripts/queries.sh

# Lancer l'orchestrateur complet
./scripts/main.sh
```

`main.sh` effectue les étapes suivantes dans l'ordre :
1. Supprime et recrée la base de données `worldcup` (propriétaire : `freecodecamp`)
2. Crée les tables `teams` et `games` via `sql/sql_script.sql`
3. Insère les données depuis `games.csv` via `scripts/insert_data.sh`
4. Exécute les 10 requêtes analytiques via `scripts/queries.sh`

### Utilisation étape par étape

Chaque script peut être exécuté indépendamment :

```bash
# 1. Créer la base et les tables
psql --username=postgres --dbname=postgres -c "DROP DATABASE IF EXISTS worldcup;"
psql --username=postgres --dbname=postgres -c "CREATE DATABASE worldcup OWNER freecodecamp;"
psql --username=freecodecamp --dbname=worldcup -f sql/sql_script.sql

# 2. Insérer les données
./scripts/insert_data.sh

# 3. Lancer les requêtes
./scripts/queries.sh
```

Pour tester sur la base de test (`worldcuptest`) :

```bash
./scripts/insert_data.sh test
```

## 📊 Résultats attendus des requêtes

Les requêtes dans `scripts/queries.sh` doivent produire les résultats suivants (référence : `expected_output.txt`) :

| Requête | Résultat attendu |
|---------|------------------|
| Total des buts des équipes gagnantes | 68 |
| Total des buts des deux équipes combinés | 90 |
| Moyenne de buts des équipes gagnantes | 2.1250000000000000 |
| Moyenne arrondie à 2 décimales | 2.13 |
| Moyenne de buts des deux équipes | 2.8125000000000000 |
| Plus de buts marqués dans un seul match par une équipe | 7 |
| Nombre de matchs où le vainqueur a marqué plus de 2 buts | 6 |
| Vainqueur du tournoi 2018 | France |
| Équipes ayant joué en Huitième de finale 2014 | 16 équipes (triées alphabétiquement) |
| Noms uniques des équipes gagnantes | 13 équipes (triées alphabétiquement) |
| Année et nom de tous les champions | 2014\|Germany, 2018\|France |
| Équipes commençant par 'Co' | Colombia, Costa Rica |

## 🧪 Tests

Les tests automatiques freeCodeCamp vérifient :
- L'existence de la base de données `worldcup`
- La présence des tables `teams` et `games` avec les bonnes colonnes et contraintes
- L'insertion correcte des 24 équipes et 32 matchs
- Les permissions d'exécution des scripts shell
- La correspondance des résultats des requêtes avec `expected_output.txt`

## 👤 Auteur

Projet réalisé dans le cadre de la certification **Relational Database** de [freeCodeCamp](https://www.freecodecamp.org/).
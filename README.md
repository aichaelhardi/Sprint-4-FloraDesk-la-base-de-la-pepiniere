# FloraDesk – Base de données

# Présentation du projet

FloraDesk est une pépinière qui souhaite améliorer la gestion de ses données.

Auparavant, les informations des plantes étaient stockées dans le navigateur. Cette solution n'est plus suffisante, car plusieurs employés doivent pouvoir consulter et modifier les mêmes données depuis différents postes.

L'objectif de ce projet est de créer une base de données relationnelle avec MySQL pour centraliser les informations et faciliter la gestion des plantes, des catégories, des fournisseurs, des clients et des commandes.

# Technologies utilisées

- **MySQL 8.4** : système de gestion de la base de données.
 **Docker** : permet d'exécuter MySQL dans un conteneur.
- **phpMyAdmin 5.2** : permet de consulter et gérer la base de données.
- **dbdiagram.io** : utilisé pour créer le diagramme ERD.

# Installation de l'environnement

# Prérequis

Avant de commencer, il faut installer :

- Docker Desktop
- Un navigateur web

### Démarrer les conteneurs

Ouvrir un terminal dans le dossier du projet et exécuter :

```bash
docker compose up -d
```

Cette commande démarre les services définis dans le fichier `docker-compose.yml`.

### Accéder à phpMyAdmin

Ouvrir le navigateur et accéder à :

```text
http://localhost:8080
```

Se connecter avec les identifiants définis dans le fichier `docker-compose.yml`.

### Préparer la base de données

Dans phpMyAdmin :

1. Cliquer sur « Nouvelle base de données ».
2. Saisir le nom `floradesk`.
3. Cliquer sur « Créer ».

La base de données est alors prête à recevoir les tables qui seront créées dans `schema.sql`.

## 4. Travail réalisé jusqu'à maintenant

### J1 – Analyse du brief

Lecture et compréhension du besoin de la pépinière.

Identification des informations à gérer :

- Les plantes et leurs stocks.
- Les catégories.
- Les fournisseurs.
- Les clients.
- Les commandes.

### J2 – Création du diagramme ERD

Création du diagramme ERD pour représenter les entités, les attributs, les relations et les cardinalités.

Le diagramme a été vérifié et corrigé après une comparaison en binôme.

### J3 – Modèle relationnel

Transformation du diagramme ERD en tables relationnelles.

La base contient 7 tables :

| Table | Rôle |
|---|---|
| `categorie` | Stocker les catégories des plantes. |
| `plante` | Stocker les informations des plantes. |
| `fournisseur` | Stocker les informations des fournisseurs. |
| `plante_fournisseur` | Relier les plantes aux fournisseurs et enregistrer le prix d'achat. |
| `client` | Stocker les informations des clients. |
| `commande` | Stocker les commandes des clients. |
| `ligne_commande` | Enregistrer les plantes, les quantités et les prix des commandes. |

## 5. Modèle des tables

### Table `categorie`

| Attribut | Type | Clé |
|---|---|---|
| id | INT | PK |
| nom | VARCHAR(100) | UNIQUE, NOT NULL |

### Table `plante`

| Attribut | Type | Clé |
|---|---|---|
| id | INT | PK |
| nom | VARCHAR(100) | |
| prix_vente | DECIMAL(10,2) | |
| stock | INT | |
| seuil_alerte | INT | |
| id_categorie | INT | FK |

### Table `fournisseur`

| Attribut | Type | Clé |
|---|---|---|
| id | INT | PK |
| nom | VARCHAR(100) | |
| ville | VARCHAR(100) | |
| telephone | VARCHAR(20) | |

### Table `plante_fournisseur`

| Attribut | Type | Clé |
|---|---|---|
| id_plante | INT | PK, FK |
| id_fournisseur | INT | PK, FK |
| prix_achat | DECIMAL(10,2) | |

Cette table permet de gérer la relation plusieurs-à-plusieurs entre les plantes et les fournisseurs.

### Table `client`

| Attribut | Type | Clé |
|---|---|---|
| id | INT | PK |
| nom | VARCHAR(100) | |
| ville | VARCHAR(100) | |
| telephone | VARCHAR(20) | |
| email | VARCHAR(150) | UNIQUE |

### Table `commande`

| Attribut | Type | Clé |
|---|---|---|
| id | INT | PK |
| date | DATE | |
| statut | VARCHAR(20) | |
| id_client | INT | FK |

### Table `ligne_commande`

| Attribut | Type | Clé |
|---|---|---|
| id_commande | INT | PK, FK |
| id_plante | INT | PK, FK |
| quantite | INT | |
| prix_unitaire | DECIMAL(10,2) | |

Cette table permet de gérer la relation plusieurs-à-plusieurs entre les commandes et les plantes.

**Remarque :** PK signifie clé primaire et FK signifie clé étrangère. Les deux tables de liaison possèdent une clé primaire composée de deux colonnes.

## 6. Relations entre les tables

- Une catégorie contient zéro ou plusieurs plantes. Une plante appartient à une seule catégorie (1-N).
- Un fournisseur fournit une ou plusieurs plantes. Une plante peut avoir plusieurs fournisseurs (N-N).
- Un client peut passer zéro ou plusieurs commandes. Une commande appartient à un seul client (1-N).
- Une commande contient une ou plusieurs plantes. Une plante peut être présente dans plusieurs commandes (N-N).

Les relations N-N sont représentées par les tables `plante_fournisseur` et `ligne_commande`.

## 7. Structure des fichiers du projet

```text
FloraDesk/
│
├── docs/
│   ├── erd.png
│   └── modele-relationnel.md
│
├── schema.sql
├── data.sql
├── requetes.sql
└── README.md
```

Description des fichiers :

- `docs/erd.png` : diagramme ERD du projet.
- `docs/modele-relationnel.md` : description des tables, des clés et des relations.
- `schema.sql` : création de la base de données, des tables et des contraintes.
- `data.sql` : insertion des données de test.
- `requetes.sql` : requêtes SQL pour consulter et analyser les données.
- `README.md` : présentation et documentation du projet.

## 8. Prochaines étapes

- **J4 :** créer les tables dans `schema.sql`, avec les clés primaires, les clés étrangères et les contraintes.
- **J5 :** ajouter les données de test dans `data.sql`, écrire les requêtes SQL demandées et terminer la documentation du projet.

## 9. Conclusion

La première partie du projet a permis d'analyser les besoins de FloraDesk, de créer le diagramme ERD et de construire le modèle relationnel composé de 7 tables.

La prochaine étape consiste à créer cette structure dans MySQL et à ajouter les données nécessaires pour tester la base de données.
# Modèle relationnel – FloraDesk


## 1. Présentation

Le modèle relationnel de FloraDesk contient 7 tables.
Il permet de gérer les plantes, les catégories,
les fournisseurs, les clients et les commandes.

## 2. Description des tables

### 2.1 Table categorie

 id : INT, clé primaire (PK), AUTO_INCREMENT.
 nom : VARCHAR(100), NOT NULL, UNIQUE.

### 2.2 Table plante

id : INT, PK, AUTO_INCREMENT.
nom : VARCHAR(100), NOT NULL.
 prix_vente : DECIMAL(10,2), NOT NULL.
 stock : INT, NOT NULL.
 seuil_alerte : INT, NOT NULL.
 id_categorie : INT, clé étrangère (FK), NOT NULL.

### 2.3 Table fournisseur

 id : INT, PK, AUTO_INCREMENT.
 nom : VARCHAR(100), NOT NULL.
 ville : VARCHAR(100), NOT NULL.
 telephone : VARCHAR(20), NOT NULL.

### 2.4 Table plante_fournisseur

 id_plante : INT, PK composée et FK.
 id_fournisseur : INT, PK composée et FK.
 prix_achat : DECIMAL(10,2), NOT NULL.

### 2.5 Table client

 id : INT, PK, AUTO_INCREMENT.
 nom : VARCHAR(100), NOT NULL.
 ville : VARCHAR(100), NOT NULL.
 telephone : VARCHAR(20), NOT NULL.
 email : VARCHAR(150), NOT NULL, UNIQUE.

### 2.6 Table commande

 id : INT, PK, AUTO_INCREMENT.
 date : DATE, NOT NULL.
 statut : VARCHAR(20), NOT NULL.
 id_client : INT, FK, NOT NULL.

### 2.7 Table ligne_commande

 id_commande : INT, PK composée et FK.
 id_plante : INT, PK composée et FK.
 quantite : INT, NOT NULL.
 prix_unitaire : DECIMAL(10,2), NOT NULL.

## 3. Relations entre les tables

 categorie et plante : relation 1-N.
 plante et fournisseur : relation N-N.
 client et commande : relation 1-N.
 commande et plante : relation N-N.

## 4. Justification des tables de liaison

### plante_fournisseur

Cette table permet de gérer la relation plusieurs-à-plusieurs
entre les plantes et les fournisseurs.
Le prix d'achat dépend du fournisseur et de la plante.

### ligne_commande

Cette table permet de gérer les plantes contenues dans chaque commande.
Elle conserve la quantité et le prix unitaire au moment de la commande.


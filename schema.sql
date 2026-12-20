
CREATE DATABASE IF NOT EXISTS floradesk;
USE floradesk;



-- 1. TABLE CATEGORIE
CREATE TABLE IF NOT EXISTS CATEGORIE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE
);



-- 2. TABLE FOURNISSEUR
CREATE TABLE IF NOT EXISTS FOURNISSEUR (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    ville VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);



-- 3. TABLE CLIENT
CREATE TABLE IF NOT EXISTS CLIENT (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    ville VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);



-- 4. TABLE PLANTE
CREATE TABLE IF NOT EXISTS PLANTE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    prix_vente DECIMAL(10,2) NOT NULL,
    quantite_stock INT NOT NULL,
    seuil_alerte INT NOT NULL,
    id_categorie INT NOT NULL,

    CONSTRAINT chk_prix_vente
        CHECK (prix_vente > 0),

    CONSTRAINT chk_quantite_stock
        CHECK (quantite_stock >= 0),

    CONSTRAINT chk_seuil_alerte
        CHECK (seuil_alerte >= 0),

    FOREIGN KEY (id_categorie)
        REFERENCES CATEGORIE(ID)
        ON DELETE RESTRICT
);



-- 5. TABLE FOURNISSEUR_PLANTE
CREATE TABLE IF NOT EXISTS FOURNISSEUR_PLANTE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    id_fournisseur INT NOT NULL,
    id_plante INT NOT NULL,
    prix_achat DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_prix_achat
        CHECK (prix_achat > 0),

    UNIQUE (id_fournisseur, id_plante),

    FOREIGN KEY (id_fournisseur)
        REFERENCES FOURNISSEUR(ID),

    FOREIGN KEY (id_plante)
        REFERENCES PLANTE(ID)
);



-- 6. TABLE COMMANDE
CREATE TABLE IF NOT EXISTS COMMANDE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    date_commande DATE NOT NULL,
    statut VARCHAR(20) NOT NULL,
    id_client INT NOT NULL,

    CONSTRAINT chk_statut
        CHECK (statut IN ('en attente', 'livrée', 'annulée')),

    FOREIGN KEY (id_client)
        REFERENCES CLIENT(ID)
);




-- 7. TABLE LIGNE_COMMANDE
CREATE TABLE IF NOT EXISTS LIGNE_COMMANDE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    id_commande INT NOT NULL,
    id_plante INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_quantite
        CHECK (quantite >= 1),

    CONSTRAINT chk_prix_unitaire
        CHECK (prix_unitaire > 0),

    FOREIGN KEY (id_commande)
        REFERENCES COMMANDE(ID),

    FOREIGN KEY (id_plante)
        REFERENCES PLANTE(ID)
);

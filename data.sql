
USE floradesk;


-- INSERTION DES CATEGORIES (5)

INSERT INTO CATEGORIE (nom) VALUES
('Plantes fleuries'),
('Plantes aromatiques'),
('Plantes grasses'),
('Arbres fruitiers'),
('Plantes vertes');



--  INSERTION DES FOURNISSEURS (4)

INSERT INTO FOURNISSEUR (nom, ville, phone) VALUES
('Green Maroc', 'Casablanca', '0612345678'),
('Jardin Atlas', 'Marrakech', '0623456789'),
('Flora Plus', 'Rabat', '0634567890'),
('Nature Garden', 'Agadir', '0645678901');



-- INSERTION DES CLIENTS (8)


INSERT INTO CLIENT (nom, ville, phone, email) VALUES
('Ahmed Benali', 'Casablanca', '0600000001', 'ahmed@gmail.com'),
('Sara Amrani', 'Rabat', '0600000002', 'sara@gmail.com'),
('Youssef Karim', 'Marrakech', '0600000003', 'youssef@gmail.com'),
('Salma Idrissi', 'Agadir', '0600000004', 'salma@gmail.com'),
('Omar Alaoui', 'Fes', '0600000005', 'omar@gmail.com'),
('Nadia Bennis', 'Casablanca', '0600000006', 'nadia@gmail.com'),
('Hamza Tazi', 'Tanger', '0600000007', 'hamza@gmail.com'),
('Imane Fassi', 'Rabat', '0600000008', 'imane@gmail.com');



--INSERTION DES PLANTES (15)


INSERT INTO PLANTE
(nom, prix_vente, quantite_stock, seuil_alerte, id_categorie)
VALUES
('Rose', 50.00, 20, 5, 1),
('Tulipe', 35.00, 12, 5, 1),
('Jasmin', 45.00, 3, 5, 1),
('Lavande', 40.00, 25, 5, 2),
('Menthe', 15.00, 50, 10, 2),
('Romarin', 20.00, 4, 5, 2),
('Aloe Vera', 60.00, 15, 5, 3),
('Cactus', 30.00, 30, 5, 3),
('Echeveria', 25.00, 2, 5, 3),
('Citronnier', 150.00, 10, 3, 4),
('Oranger', 180.00, 8, 3, 4),
('Olivier', 200.00, 6, 3, 4),
('Monstera', 120.00, 14, 5, 5),
('Ficus', 90.00, 18, 5, 5),
('Pothos', 55.00, 0, 5, 5);



--  FOURNISSEURS ET PLANTES
-- Prix d'achat de chaque fournisseur


INSERT INTO FOURNISSEUR_PLANTE
(id_fournisseur, id_plante, prix_achat)
VALUES
(1, 1, 25.00),
(2, 1, 22.00),
(1, 2, 18.00),
(3, 3, 28.00),
(2, 4, 20.00),
(3, 4, 19.00),
(1, 5, 7.00),
(4, 6, 10.00),
(2, 7, 35.00),
(4, 8, 15.00),
(1, 9, 12.00),
(3, 10, 90.00),
(2, 10, 85.00),
(4, 11, 110.00),
(3, 12, 130.00),
(1, 13, 70.00),
(2, 14, 50.00),
(4, 15, 30.00);



--  INSERTION DES COMMANDES (10)

INSERT INTO COMMANDE (date_commande, statut, id_client)
VALUES
('2026-12-01', 'livrée', 1),
('2026-12-02', 'livrée', 2),
('2026-12-03', 'en attente', 3),
('2026-12-04', 'livrée', 1),
('2026-12-05', 'annulée', 4),
('2026-12-06', 'livrée', 5),
('2026-12-07', 'en attente', 6),
('2026-12-08', 'livrée', 7),
('2026-12-09', 'livrée', 2),
('2026-12-10', 'en attente', 8);



-- INSERTION DES LIGNES DE COMMANDES



INSERT INTO LIGNE_COMMANDE
(id_commande, id_plante, quantite, prix_unitaire)
VALUES
(1, 1, 3, 50.00),
(1, 5, 5, 15.00),

(2, 2, 4, 35.00),
(2, 7, 2, 60.00),

(3, 4, 3, 40.00),
(3, 8, 2, 30.00),

(4, 10, 2, 150.00),
(4, 1, 2, 50.00),

(5, 3, 5, 45.00),

(6, 11, 2, 180.00),
(6, 12, 1, 200.00),

(7, 13, 2, 120.00),
(7, 14, 3, 90.00),

(8, 5, 10, 15.00),
(8, 6, 4, 20.00),

(9, 1, 5, 50.00),
(9, 7, 3, 60.00),

(10, 2, 2, 35.00),
(10, 15, 4, 55.00);

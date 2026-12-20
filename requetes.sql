
USE floradesk;

 --requ: Liste des plantes avec leur catégorie


SELECT PLANTE.nom, CATEGORIE.nom
FROM PLANTE
INNER JOIN CATEGORIE
ON PLANTE.id_categorie = CATEGORIE.ID
ORDER BY PLANTE.nom ASC;




 --requ: Plantes en stock critique


SELECT nom, quantite_stock, seuil_alerte
FROM PLANTE
WHERE quantite_stock <= seuil_alerte;




 --requ: Nombre de plantes par catégorie 


SELECT CATEGORIE.nom, COUNT(PLANTE.ID) AS nombre_plantes
FROM CATEGORIE
LEFT JOIN PLANTE
ON CATEGORIE.ID = PLANTE.id_categorie
GROUP BY CATEGORIE.ID, CATEGORIE.nom;




 --requ: Valeur du stock par catégorie



SELECT CATEGORIE.nom,
SUM(PLANTE.prix_vente * PLANTE.quantite_stock) AS valeur_stock
FROM CATEGORIE
LEFT JOIN PLANTE
ON CATEGORIE.ID = PLANTE.id_categorie
GROUP BY CATEGORIE.ID, CATEGORIE.nom;




 --requ: Plantes jamais commandées




SELECT PLANTE.nom
FROM PLANTE
LEFT JOIN LIGNE_COMMANDE
ON PLANTE.ID = LIGNE_COMMANDE.id_plante
WHERE LIGNE_COMMANDE.ID IS NULL;





 --requ: Clients qui n'ont jamais commandé



SELECT CLIENT.nom
FROM CLIENT
LEFT JOIN COMMANDE
ON CLIENT.ID = COMMANDE.id_client
WHERE COMMANDE.ID IS NULL;


 --requ: Détail de la commande numéro 1



SELECT PLANTE.nom,
LIGNE_COMMANDE.quantite,
LIGNE_COMMANDE.prix_unitaire,
(LIGNE_COMMANDE.quantite * LIGNE_COMMANDE.prix_unitaire) AS sous_total
FROM LIGNE_COMMANDE
INNER JOIN PLANTE
ON LIGNE_COMMANDE.id_plante = PLANTE.ID
WHERE LIGNE_COMMANDE.id_commande = 1;






 --requ:  Total de chaque commande




SELECT id_commande,
SUM(quantite * prix_unitaire) AS total_commande
FROM LIGNE_COMMANDE
GROUP BY id_commande;






 --requ: Chiffre d'affaires par ville (commandes livrées)




SELECT CLIENT.ville,
SUM(LIGNE_COMMANDE.quantite * LIGNE_COMMANDE.prix_unitaire) AS chiffre_affaires
FROM CLIENT
INNER JOIN COMMANDE
ON CLIENT.ID = COMMANDE.id_client
INNER JOIN LIGNE_COMMANDE
ON COMMANDE.ID = LIGNE_COMMANDE.id_commande
WHERE COMMANDE.statut = 'livrée'
GROUP BY CLIENT.ville;




 --requ:  Les 3 plantes les plus vendues



SELECT PLANTE.nom,
SUM(LIGNE_COMMANDE.quantite) AS quantite_vendue
FROM PLANTE
INNER JOIN LIGNE_COMMANDE
ON PLANTE.ID = LIGNE_COMMANDE.id_plante
INNER JOIN COMMANDE
ON LIGNE_COMMANDE.id_commande = COMMANDE.ID
WHERE COMMANDE.statut = 'livrée'
GROUP BY PLANTE.ID, PLANTE.nom
ORDER BY quantite_vendue DESC
LIMIT 3;




 --requ:  Fournisseur le moins cher pour chaque plante



SELECT PLANTE.nom,
FOURNISSEUR.nom,
FOURNISSEUR_PLANTE.prix_achat
FROM PLANTE
INNER JOIN FOURNISSEUR_PLANTE
ON PLANTE.ID = FOURNISSEUR_PLANTE.id_plante
INNER JOIN FOURNISSEUR
ON FOURNISSEUR.ID = FOURNISSEUR_PLANTE.id_fournisseur
WHERE FOURNISSEUR_PLANTE.prix_achat = (
    SELECT MIN(prix_achat)
    FROM FOURNISSEUR_PLANTE
    WHERE id_plante = PLANTE.ID
);




 --requ:  Marge de chaque plante




SELECT PLANTE.nom,
PLANTE.prix_vente,
MIN(FOURNISSEUR_PLANTE.prix_achat) AS prix_achat_minimum,
PLANTE.prix_vente - MIN(FOURNISSEUR_PLANTE.prix_achat) AS marge
FROM PLANTE
LEFT JOIN FOURNISSEUR_PLANTE
ON PLANTE.ID = FOURNISSEUR_PLANTE.id_plante
GROUP BY PLANTE.ID, PLANTE.nom, PLANTE.prix_vente;





 --requ: Client qui a dépensé le plus




SELECT CLIENT.nom,
SUM(LIGNE_COMMANDE.quantite * LIGNE_COMMANDE.prix_unitaire) AS total_depense
FROM CLIENT
INNER JOIN COMMANDE
ON CLIENT.ID = COMMANDE.id_client
INNER JOIN LIGNE_COMMANDE
ON COMMANDE.ID = LIGNE_COMMANDE.id_commande
WHERE COMMANDE.statut = 'livrée'
GROUP BY CLIENT.ID, CLIENT.nom
ORDER BY total_depense DESC
LIMIT 1;





 --requ:  Vue du stock critique



CREATE OR REPLACE VIEW vstockcritique AS
SELECT nom, quantite_stock, seuil_alerte
FROM PLANTE
WHERE quantite_stock <= seuil_alerte;






 --requ: Consulter la vue




SELECT * FROM vstockcritique;


 --requ: 15. INSERT, UPDATE et DELETE

 --requ: Ajouter une plante



INSERT INTO PLANTE
(nom, prix_vente, quantite_stock, seuil_alerte, id_categorie)
VALUES
('Orchidée', 85.00, 10, 3, 1);





 --requ: Modifier son prix
UPDATE PLANTE
SET prix_vente = 95.00
WHERE nom = 'Orchidée';




 --requ: Supprimer la plante
DELETE FROM PLANTE
WHERE nom = 'Orchidée';

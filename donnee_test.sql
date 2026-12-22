USE elegance_boutique;
SET FOREIGN_KEY_CHECKS=0;
TRUNCATE TABLE user;
TRUNCATE TABLE commande;
TRUNCATE TABLE categorie;
TRUNCATE TABLE produit;
TRUNCATE TABLE produit_taille;
TRUNCATE TABLE commande_ligne;
TRUNCATE TABLE produit_image;
SET FOREIGN_KEY_CHECKS=1;
INSERT INTO user
(nom_user, prenom_user, email, telephone, mot_de_passe, role)
VALUES 
('TEST', 'Projet', 'test@gmail.com', '+22900000001', '$2y$10$RI/H7uXFUYdd7qBzfFZ7sOAdv0CcsNleiBIoEn.Rqb1tsEuzbkcMa', 'client'),
('TESTE', 'Projet', 'test2@gmail.com', '+22900000002', '$2y$10$5wMZkD8slZUa/K/NjTf3o.y0TvcAGg2YPY.H8feng57BcuSk1U4EC', 'gerant');
INSERT INTO commande
(statut_commande, date_commande, id_user)
VALUES
('en_attente', '2026-12-02 14:30:00', 1);
INSERT INTO categorie 
(statut_categorie, nom_categorie)
VALUES
(TRUE, 'Robe'),
(TRUE, 'Chemise');
INSERT INTO produit
(nom_produit, statut_produit, description, prix,id_categorie)
VALUES
('robe droite', TRUE, 'Robe droite fleuri, manche courte et élégant.', 40000, 1),
('robe ovale', TRUE, 'robe jaune avec fente sur le coté', 30000,1),
('chemise homme', False, 'chemise blanche colle maho', 3000, 2);
INSERT  INTO produit_taille
(taille, stock, id_produit)
VALUES
('M',20, 1),
('M',10, 2);
INSERT INTO commande_ligne
(quantite, prix_unitaire, id_produit_taille, id_commande)
VALUES
(1, 40000, 1, 1),
(1, 30000, 2, 1);
INSERT INTO produit_image
(chemin_image, id_produit)
VALUES
('image/image1.jpg',3),
('image/image2.jpg',1),
('images/image1.png',2);
SELECT statut_produit FROM produit;
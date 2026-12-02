USE elegance_boutique;
SET FOREIGN_KEY_CHECKS=0;
DELETE FROM user;
DELETE FROM commande;
DELETE FROM categorie;
DELETE FROM produit;
DELETE FROM produit_taille;
DELETE FROM commande_ligne;
DELETE FROM produit_image;
SET FOREIGN_KEY_CHECKS=1;
INSERT INTO user
(id,nom_user, prenom_user, email, telephone, mot_de_passe, role)
VALUES 
('1','DANSSOU', 'Erick', 'danssouerick2@gmail.com', '+2290163374568', '#eri@k@', 'client'),
('2','COCO', 'Juliette', 'cocojuliette2@gmail.com', '+2290155884490', '|eleg@n#btique', 'gérant');
SELECT id FROM user WHERE email='danssouerick2@gmail.com';
INSERT INTO commande
(id,statut_commande, date_commande, id_user)
VALUES
('1','en attente', '02/12/2026', '1');
INSERT INTO categorie 
(id,statut_categorie, nom_categorie)
VALUES
('4','actif', 'Robe');
SELECT id FROM categorie WHERE nom_categorie='Robe';
INSERT INTO produit
(id,nom_produit, statut_produit, description, prix,id_categorie)
VALUES
('3','robe droite', 'actif', 'Robe droite fleuri, manche courte et élégant.', '40000', '4');
SELECT id FROM produit WHERE nom_produit='robe droite';
INSERT  INTO produit_taille
(id,taille, stock, id_produit)
VALUES
('2','M','20', '3'),
('3','L','25','3');
SELECT id FROM produit_taille WHERE id_produit='3';
SELECT id FROM commande WHERE id_user='1';
INSERT INTO commande_ligne
(id,quantite, prix_unitaire, id_produittaille, id_commande)
VALUES
('1','1', '40000', '2', '1');
SELECT id FROM produit WHERE nom_produit='robe droite';
INSERT INTO produit_image
(id,chemin_image, id_produit)
VALUES
('1','image/image1.jpg', '3');
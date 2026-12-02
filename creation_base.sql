USE elegance_boutique;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS produit_taille;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS categorie;
DROP TABLE IF EXISTS commande_ligne;
DROP TABLE IF EXISTS produit_image;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE user (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    nom_user VARCHAR (50) NOT NULL,
    prenom_user VARCHAR (50) NOT NULL,
    email VARCHAR (100) NOT NULL UNIQUE,
    telephone VARCHAR (20) NOT NULL UNIQUE, 
    mot_de_passe VARCHAR (250) NOT NULL UNIQUE,
    role ENUM('client', 'gérant') NOT NULL, 
    gerant_unique TINYINT
    AS (CASE WHEN role = 'gérant' THEN 1 ELSE NULL END) PERSISTENT,
    UNIQUE (gerant_unique)

);
CREATE TABLE commande (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    statut_commande ENUM('en attente', 'confirmé', 'livré', 'annulé'),
    date_commande DATETIME NOT NULL,
    id_user  INT,
    FOREIGN KEY (id_user) REFERENCES user(id)
);

CREATE TABLE categorie(
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    statut_categorie BOOLEAN DEFAULT true NOT NULL,
    nom_categorie VARCHAR(50) NOT NULL
);
CREATE TABLE produit (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nom_produit VARCHAR(50) NOT NULL,
    statut_produit BOOLEAN DEFAULT true NOT NULL,
    description TEXT(500) NOT NULL,
    prix INT(10) NOT NULL,
    CHECK (prix > 0),
    id_categorie INT,
    FOREIGN KEY (id_categorie) REFERENCES categorie(id)
);

CREATE TABLE produit_taille (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    taille VARCHAR (10) NOT NULL UNIQUE,
    stock INT(10) NOT NULL,
    CHECK (stock > 0),
    id_produit INT NOT NULL,
    CONSTRAINT unique_taille_par_produit
        UNIQUE (id_produit, taille),
    FOREIGN KEY (id_produit) REFERENCES produit(id)
);

CREATE TABLE commande_ligne (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    quantite INT(10) NOT NULL,
    CHECK (quantite >= 1),
    prix_unitaire INT (10) NOT NULL,
    CHECK (prix_unitaire > 0),
    id_produittaille INT,
    FOREIGN KEY (id_produittaille) REFERENCES produit_taille(id),
    id_commande INT,
    FOREIGN KEY (id_commande) REFERENCES commande(id)
);
CREATE TABLE produit_image(
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL UNIQUE,
    chemin_image VARCHAR(255) NOT NULL UNIQUE,
    id_produit INT,
    FOREIGN KEY (id_produit) REFERENCES produit(id)
)

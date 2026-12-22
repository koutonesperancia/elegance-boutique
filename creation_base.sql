CREATE DATABASE IF NOT EXISTS elegance_boutique
CHARACTER SET utf8mb4;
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
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    nom_user VARCHAR (50) NOT NULL,
    prenom_user VARCHAR (50) NOT NULL,
    email VARCHAR (100) NOT NULL UNIQUE,
    telephone VARCHAR (20) NOT NULL UNIQUE, 
    mot_de_passe VARCHAR (250) NOT NULL,
    role ENUM('client', 'gerant') NOT NULL, 
    gerant_unique TINYINT
    AS (CASE WHEN role = 'gerant' THEN 1 ELSE NULL END) STORED,
    UNIQUE (gerant_unique)
) ENGINE=InnoDB;
CREATE TABLE commande (
    id_commande INT PRIMARY KEY AUTO_INCREMENT,
    statut_commande ENUM('en_attente', 'confirmee', 'livree', 'annulee') NOT NULL DEFAULT 'en_attente',
    date_commande DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_user  INT NOT NULL,
    FOREIGN KEY (id_user) REFERENCES user(id_user)
) ENGINE=InnoDB;

CREATE TABLE categorie(
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,
    statut_categorie BOOLEAN DEFAULT TRUE NOT NULL,
    nom_categorie VARCHAR(50) UNIQUE NOT NULL
) ENGINE=InnoDB;
CREATE TABLE produit (
    id_produit INT PRIMARY KEY AUTO_INCREMENT,
    nom_produit VARCHAR(50) NOT NULL,
    statut_produit BOOLEAN DEFAULT TRUE NOT NULL,
    description TEXT(500) NOT NULL,
    prix INT(10) NOT NULL,
    CONSTRAINT chk_prix
    CHECK (prix > 0),
    id_categorie INT NOT NULL,
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
) ENGINE=InnoDB;

CREATE TABLE produit_taille (
    id_produit_taille INT PRIMARY KEY AUTO_INCREMENT,
    taille VARCHAR (10) NOT NULL,
    stock INT(10) NOT NULL,
    CONSTRAINT chk_stock_positif
        CHECK (stock >= 0),
    id_produit INT NOT NULL,
    CONSTRAINT unique_taille_par_produit
        UNIQUE (id_produit, taille),
    FOREIGN KEY (id_produit) REFERENCES produit(id_produit)
) ENGINE=InnoDB;

CREATE TABLE commande_ligne (
    id_commande_ligne INT PRIMARY KEY AUTO_INCREMENT,
    quantite INT(10) NOT NULL,
    CONSTRAINT chk_quantite
        CHECK (quantite >= 1),
    prix_unitaire INT (10) NOT NULL,
    CONSTRAINT chk_prix_unitaire
        CHECK (prix_unitaire > 0),
    id_produit_taille INT NOT NULL,
    FOREIGN KEY (id_produit_taille) REFERENCES produit_taille(id_produit_taille),
    id_commande INT NOT NULL,
    FOREIGN KEY (id_commande) REFERENCES commande(id_commande)
) ENGINE=InnoDB;
CREATE TABLE produit_image(
    id_produit_image INT PRIMARY KEY AUTO_INCREMENT,
    chemin_image VARCHAR(255) NOT NULL UNIQUE,
    id_produit INT NOT NULL,
    FOREIGN KEY (id_produit) REFERENCES produit(id_produit)
) ENGINE=InnoDB;

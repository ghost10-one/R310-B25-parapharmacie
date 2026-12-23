-- =====================================================================
-- R3.10 - Groupe B25 (MBOUP - AZZI - NKILI)
-- Client : Parapharmacie en ligne
-- Fichier : sql/01_schema.sql
-- Description : Création de la base et des 8 tables (InnoDB, utf8mb4)
-- =====================================================================

DROP DATABASE IF EXISTS parapharmacie;
CREATE DATABASE parapharmacie
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE parapharmacie;

-- ---------------------------------------------------------------------
-- 1. CATEGORIE
-- ---------------------------------------------------------------------
CREATE TABLE categorie (
  id_categorie INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom          VARCHAR(80)  NOT NULL,
  description  VARCHAR(255) NULL,
  CONSTRAINT uq_categorie_nom UNIQUE (nom)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 2. FOURNISSEUR (Laboratoires / Marques)
-- ---------------------------------------------------------------------
CREATE TABLE fournisseur (
  id_fournisseur INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom            VARCHAR(100) NOT NULL,
  email          VARCHAR(150) NOT NULL,
  telephone      VARCHAR(20)  NULL,
  pays           VARCHAR(60)  NOT NULL DEFAULT 'France',
  CONSTRAINT uq_fournisseur_nom   UNIQUE (nom),
  CONSTRAINT uq_fournisseur_email UNIQUE (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 3. PRODUIT
-- ---------------------------------------------------------------------
CREATE TABLE produit (
  id_produit     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference      VARCHAR(30)   NOT NULL,
  nom            VARCHAR(150)  NOT NULL,
  description    TEXT          NULL,
  prix_ht        DECIMAL(10,2) NOT NULL,
  tva            DECIMAL(4,2)  NOT NULL DEFAULT 20.00,
  stock          INT           NOT NULL DEFAULT 0,
  actif          BOOLEAN       NOT NULL DEFAULT TRUE,
  id_categorie   INT UNSIGNED  NOT NULL,
  id_fournisseur INT UNSIGNED  NOT NULL,
  CONSTRAINT uq_produit_reference UNIQUE (reference),
  CONSTRAINT chk_produit_prix_ht  CHECK (prix_ht >= 0),
  CONSTRAINT chk_produit_tva      CHECK (tva IN (5.50, 10.00, 20.00)),
  CONSTRAINT chk_produit_stock    CHECK (stock >= 0),
  CONSTRAINT fk_produit_categorie
    FOREIGN KEY (id_categorie) REFERENCES categorie (id_categorie)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_produit_fournisseur
    FOREIGN KEY (id_fournisseur) REFERENCES fournisseur (id_fournisseur)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Index explicite pour accélérer la recherche de produits par nom
CREATE INDEX idx_produit_nom ON produit (nom);

-- ---------------------------------------------------------------------
-- 4. CLIENT (Contient des données personnelles à protéger - RGPD)
-- ---------------------------------------------------------------------
CREATE TABLE client (
  id_client        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom              VARCHAR(80)  NOT NULL,
  prenom           VARCHAR(80)  NOT NULL,
  email            VARCHAR(150) NOT NULL,
  telephone        VARCHAR(20)  NULL,
  adresse          VARCHAR(200) NOT NULL,
  code_postal      CHAR(5)      NOT NULL,
  ville            VARCHAR(100) NOT NULL,
  date_inscription DATE         NOT NULL DEFAULT (CURRENT_DATE),
  CONSTRAINT uq_client_email UNIQUE (email),
  CONSTRAINT chk_client_cp   CHECK (REGEXP_LIKE(code_postal, '^[0-9]{5}$'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 5. COMMANDE (Historique d'achats du client)
-- ---------------------------------------------------------------------
CREATE TABLE commande (
  id_commande   INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference     VARCHAR(30)  NOT NULL,
  date_commande DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  statut        ENUM('en_attente','payee','preparee','expediee','livree','annulee')
                             NOT NULL DEFAULT 'en_attente',
  id_client     INT UNSIGNED NOT NULL,
  CONSTRAINT uq_commande_reference UNIQUE (reference),
  CONSTRAINT fk_commande_client
    FOREIGN KEY (id_client) REFERENCES client (id_client)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Index explicite pour filtrer/trier les commandes par date
CREATE INDEX idx_commande_date ON commande (date_commande);

-- ---------------------------------------------------------------------
-- 6. LIGNE_COMMANDE (Table d'association N:N : commande <-> produit)
-- ---------------------------------------------------------------------
CREATE TABLE ligne_commande (
  id_commande      INT UNSIGNED  NOT NULL,
  id_produit       INT UNSIGNED  NOT NULL,
  quantite         INT UNSIGNED  NOT NULL,
  prix_unitaire_ht DECIMAL(10,2) NOT NULL,
  tva_appliquee    DECIMAL(4,2)  NOT NULL DEFAULT 20.00,
  PRIMARY KEY (id_commande, id_produit),
  CONSTRAINT chk_ligne_quantite CHECK (quantite > 0),
  CONSTRAINT chk_ligne_prix     CHECK (prix_unitaire_ht >= 0),
  CONSTRAINT chk_ligne_tva      CHECK (tva_appliquee IN (5.50, 10.00, 20.00)),
  CONSTRAINT fk_ligne_commande
    FOREIGN KEY (id_commande) REFERENCES commande (id_commande)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ligne_produit
    FOREIGN KEY (id_produit) REFERENCES produit (id_produit)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 7. PAIEMENT (8e entité : suivi comptable des transactions)
-- ---------------------------------------------------------------------
CREATE TABLE paiement (
  id_paiement          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference_txn        VARCHAR(60)   NOT NULL,
  date_paiement        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  montant_ttc          DECIMAL(10,2) NOT NULL,
  mode_paiement        ENUM('cb','paypal','virement','apple_pay') NOT NULL,
  statut               ENUM('en_attente','valide','refuse','rembourse')
                                     NOT NULL DEFAULT 'en_attente',
  id_commande          INT UNSIGNED  NOT NULL,
  CONSTRAINT uq_paiement_txn     UNIQUE (reference_txn),
  CONSTRAINT chk_paiement_montant CHECK (montant_ttc > 0),
  CONSTRAINT fk_paiement_commande
    FOREIGN KEY (id_commande) REFERENCES commande (id_commande)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 8. LIVRAISON (Suivi logistique)
-- ---------------------------------------------------------------------
CREATE TABLE livraison (
  id_livraison     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  transporteur     VARCHAR(80)  NOT NULL,
  numero_suivi     VARCHAR(60)  NULL,
  statut           ENUM('en_preparation','expediee','en_transit','livree','probleme')
                                NOT NULL DEFAULT 'en_preparation',
  date_expedition  DATE         NULL,
  date_livraison   DATE         NULL,
  id_commande      INT UNSIGNED NOT NULL,
  CONSTRAINT uq_livraison_suivi UNIQUE (numero_suivi),
  CONSTRAINT chk_livraison_dates
    CHECK (date_livraison IS NULL OR (date_expedition IS NOT NULL AND date_livraison >= date_expedition)),
  CONSTRAINT fk_livraison_commande
    FOREIGN KEY (id_commande) REFERENCES commande (id_commande)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
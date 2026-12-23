-- =====================================================================
-- R3.10 - Groupe B25 (MBOUP - AZZI - NKILI)
-- Client : Parapharmacie en ligne
-- Fichier : sql/03_roles.sql
-- Description : Rôles métier, comptes restreints par IP et droits (S3/S4)
-- IMPORTANT : Remplacer <MDP_...> localement avant exécution (jamais sur Git)
-- =====================================================================

USE parapharmacie;

-- ---------------------------------------------------------------------
-- 1. CRÉATION DES RÔLES MÉTIER
-- ---------------------------------------------------------------------
CREATE ROLE IF NOT EXISTS 'r_catalogue';    -- Gestion du catalogue produits (pas d'accès aux clients/achats)
CREATE ROLE IF NOT EXISTS 'r_commandes';    -- Service client / commandes (accès complet métier)
CREATE ROLE IF NOT EXISTS 'r_logistique';   -- Préparation & livraisons (AUCUN accès à la table client -> vue S4)
CREATE ROLE IF NOT EXISTS 'r_direction';    -- Lecture globale pour pilotage et statistiques

-- ---------------------------------------------------------------------
-- 2. ATTRIBUTION DES PRIVILÈGES AUX RÔLES (jamais directement aux comptes)
-- ---------------------------------------------------------------------
-- r_catalogue : gère produits, catégories et fournisseurs uniquement
GRANT SELECT, INSERT, UPDATE ON parapharmacie.produit TO 'r_catalogue';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.categorie TO 'r_catalogue';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.fournisseur TO 'r_catalogue';

-- r_commandes : gère clients, commandes, lignes et paiements
GRANT SELECT, INSERT, UPDATE ON parapharmacie.client TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.commande TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE, DELETE ON parapharmacie.ligne_commande TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.paiement TO 'r_commandes';
GRANT SELECT ON parapharmacie.produit TO 'r_commandes';

-- r_logistique : voit les livraisons et la vue anonymisée (pas d'accès à client !)
GRANT SELECT, UPDATE ON parapharmacie.livraison TO 'r_logistique';
GRANT SELECT ON parapharmacie.v_commandes_logistique TO 'r_logistique';

-- r_direction : lecture seule sur toute la base
GRANT SELECT ON parapharmacie.* TO 'r_direction';

-- ---------------------------------------------------------------------
-- 3. CRÉATION DES COMPTES (aucun hôte '%', IP du poste client à adapter)
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'catalogue'@'192.168.56.1' IDENTIFIED BY '<MDP_CATALOGUE>' REQUIRE SSL;
GRANT 'r_catalogue' TO 'catalogue'@'192.168.56.1';
SET DEFAULT ROLE 'r_catalogue' TO 'catalogue'@'192.168.56.1';

CREATE USER IF NOT EXISTS 'commandes'@'192.168.56.1' IDENTIFIED BY '<MDP_COMMANDES>' REQUIRE SSL;
GRANT 'r_commandes' TO 'commandes'@'192.168.56.1';
SET DEFAULT ROLE 'r_commandes' TO 'commandes'@'192.168.56.1';

CREATE USER IF NOT EXISTS 'logistique'@'192.168.56.1' IDENTIFIED BY '<MDP_LOGISTIQUE>' REQUIRE SSL;
GRANT 'r_logistique' TO 'logistique'@'192.168.56.1';
SET DEFAULT ROLE 'r_logistique' TO 'logistique'@'192.168.56.1';

CREATE USER IF NOT EXISTS 'direction'@'192.168.56.1' IDENTIFIED BY '<MDP_DIRECTION>' REQUIRE SSL;
GRANT 'r_direction' TO 'direction'@'192.168.56.1';
SET DEFAULT ROLE 'r_direction' TO 'direction'@'192.168.56.1';

-- ---------------------------------------------------------------------
-- 4. COMPTE DE SAUVEGARDE (lecture seule, local uniquement)
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'backup'@'localhost' IDENTIFIED BY '<MDP_BACKUP>';
GRANT SELECT, SHOW VIEW, TRIGGER ON parapharmacie.* TO 'backup'@'localhost';

-- ---------------------------------------------------------------------
-- 5. COMPTE ENSEIGNANT (lecture seule, depuis le poste client)
-- ---------------------------------------------------------------------
CREATE USER IF NOT EXISTS 'david'@'192.168.56.1' IDENTIFIED BY '<MDP_DAVID>'
  WITH MAX_USER_CONNECTIONS 2 REQUIRE SSL;
GRANT SELECT ON parapharmacie.* TO 'david'@'192.168.56.1';

FLUSH PRIVILEGES;
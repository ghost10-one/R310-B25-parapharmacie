-- =====================================================================
-- R3.10 - Groupe B25 (MBOUP - AZZI - NKILI)
-- Client : Parapharmacie en ligne
-- Fichier : sql/03_roles.sql
-- Description : Rôles métier, comptes restreints par IP et droits (S3/S4)
-- IMPORTANT : Remplacer <MDP_...> localement avant exécution (jamais sur Git)
-- =====================================================================

USE parapharmacie;

-- 1. Rôles métier
CREATE ROLE IF NOT EXISTS 'r_catalogue';
CREATE ROLE IF NOT EXISTS 'r_commandes';
CREATE ROLE IF NOT EXISTS 'r_logistique';
CREATE ROLE IF NOT EXISTS 'r_direction';

-- 2. Droits attribués uniquement aux rôles (jamais directement aux comptes)
GRANT SELECT, INSERT, UPDATE ON parapharmacie.produit TO 'r_catalogue';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.categorie TO 'r_catalogue';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.fournisseur TO 'r_catalogue';

GRANT SELECT, INSERT, UPDATE ON parapharmacie.client TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.commande TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE, DELETE ON parapharmacie.ligne_commande TO 'r_commandes';
GRANT SELECT, INSERT, UPDATE ON parapharmacie.paiement TO 'r_commandes';
GRANT SELECT ON parapharmacie.produit TO 'r_commandes';

-- r_logistique : aucun accès direct à client, passe uniquement par la vue
GRANT SELECT, UPDATE ON parapharmacie.livraison TO 'r_logistique';
GRANT SELECT ON parapharmacie.v_commandes_logistique TO 'r_logistique';

GRANT SELECT ON parapharmacie.* TO 'r_direction';

-- 3. Comptes restreints par IP (aucun hôte '%')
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

-- 4. Compte de sauvegarde (lecture seule, local uniquement)
CREATE USER IF NOT EXISTS 'backup'@'localhost' IDENTIFIED BY '<MDP_BACKUP>';
GRANT SELECT, SHOW VIEW, TRIGGER ON parapharmacie.* TO 'backup'@'localhost';

-- 5. Compte enseignant (lecture seule, depuis le poste client)
CREATE USER IF NOT EXISTS 'david'@'192.168.56.1'
  IDENTIFIED BY '<MDP_DAVID>'
  REQUIRE SSL
  WITH MAX_USER_CONNECTIONS 2;
GRANT SELECT ON parapharmacie.* TO 'david'@'192.168.56.1';

FLUSH PRIVILEGES;
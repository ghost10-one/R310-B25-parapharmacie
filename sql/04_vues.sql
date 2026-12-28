-- =====================================================================
-- R3.10 - Groupe B25 (MBOUP - AZZI - NKILI)
-- Client : Parapharmacie en ligne
-- Fichier : sql/04_vues.sql
-- Description : Vues métier, dont la vue anonymisée pour la logistique (S4)
-- =====================================================================

USE parapharmacie;

-- ---------------------------------------------------------------------
-- 1. Vue logistique SANS données personnelles (Exigence S4 - RGPD)
-- Permet de préparer et suivre les colis sans voir le nom, prénom,
-- email, téléphone ou adresse exacte du client.
-- SQL SECURITY DEFINER : s'exécute avec les droits du créateur (root),
-- afin que r_logistique puisse lire la vue SANS aucun droit sur `client`
-- ou `commande`.
-- ---------------------------------------------------------------------
CREATE OR REPLACE
SQL SECURITY DEFINER
VIEW v_commandes_logistique AS
SELECT
  c.reference       AS reference_commande,
  c.date_commande,
  c.statut          AS statut_commande,
  cl.code_postal,
  cl.ville,
  l.transporteur,
  l.numero_suivi,
  l.statut          AS statut_livraison,
  l.date_expedition,
  l.date_livraison,
  COALESCE(SUM(lc.quantite), 0) AS nb_articles
FROM commande c
JOIN client cl         ON cl.id_client = c.id_client
LEFT JOIN livraison l  ON l.id_commande = c.id_commande
LEFT JOIN ligne_commande lc ON lc.id_commande = c.id_commande
GROUP BY
  c.id_commande, c.reference, c.date_commande, c.statut,
  cl.code_postal, cl.ville,
  l.transporteur, l.numero_suivi, l.statut, l.date_expedition, l.date_livraison;

-- ---------------------------------------------------------------------
-- 2. Vue catalogue public (pratique pour la démo / suivi des stocks)
-- ---------------------------------------------------------------------
CREATE OR REPLACE
SQL SECURITY INVOKER
VIEW v_catalogue_actif AS
SELECT
  p.reference,
  p.nom          AS produit,
  cat.nom        AS categorie,
  f.nom          AS fournisseur,
  p.prix_ht,
  p.tva,
  ROUND(p.prix_ht * (1 + p.tva / 100), 2) AS prix_ttc,
  p.stock
FROM produit p
JOIN categorie cat ON cat.id_categorie = p.id_categorie
JOIN fournisseur f ON f.id_fournisseur = p.id_fournisseur
WHERE p.actif = TRUE;

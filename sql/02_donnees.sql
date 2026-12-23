-- =====================================================================
-- R3.10 - Groupe B25 (MBOUP - AZZI - NKILI)
-- Client : Parapharmacie en ligne
-- Fichier : sql/02_donnees.sql
-- Description : Jeu de données entièrement fictif + comptage final
-- =====================================================================

USE parapharmacie;

-- ---------------------------------------------------------------------
-- 1. CATEGORIES (6 lignes)
-- ---------------------------------------------------------------------
INSERT INTO categorie (nom, description) VALUES
  ('Soins visage', 'Crèmes hydratantes, sérums, nettoyants et soins anti-âge'),
  ('Soins corps', 'Laits corporels, huiles, gommages et baumes réparateurs'),
  ('Hygiène', 'Gels douche, shampoings, déodorants et hygiène bucco-dentaire'),
  ('Compléments alimentaires', 'Vitamines, magnésium, probiotiques et phytothérapie'),
  ('Bébé & Maman', 'Soins pédiatriques, couches, laits infantiles et maternité'),
  ('Solaire', 'Protections SPF 30/50+, après-soleil et autobronzants');

-- ---------------------------------------------------------------------
-- 2. FOURNISSEURS (6 lignes)
-- ---------------------------------------------------------------------
INSERT INTO fournisseur (nom, email, telephone, pays) VALUES
  ('Laboratoire DermActive', 'contact@dermactive-demo.fr', '0140000001', 'France'),
  ('BioSante Lab', 'pro@biosante-demo.fr', '0140000002', 'France'),
  ('PureSkin Europe', 'orders@pureskin-demo.eu', '0240000003', 'Belgique'),
  ('NutriVita', 'b2b@nutrivita-demo.fr', '0340000004', 'France'),
  ('BebeDoux Pharma', 'service@bebedoux-demo.fr', '0440000005', 'France'),
  ('HelioCare Labs', 'export@heliocare-demo.es', '0540000006', 'Espagne');

-- ---------------------------------------------------------------------
-- 3. PRODUITS (45 lignes -> table principale >= 40)
-- ---------------------------------------------------------------------
INSERT INTO produit (reference, nom, description, prix_ht, tva, stock, actif, id_categorie, id_fournisseur) VALUES
  ('PARA-001', 'Crème Hydratante Intense 50ml', 'Hydratation 48h peaux sèches', 14.50, 20.00, 120, TRUE, 1, 1),
  ('PARA-002', 'Sérum Acide Hyaluronique 30ml', 'Repulpant et lissant', 22.00, 20.00, 85, TRUE, 1, 1),
  ('PARA-003', 'Gel Nettoyant Purifiant 200ml', 'Peaux mixtes à grasses', 9.90, 20.00, 150, TRUE, 1, 3),
  ('PARA-004', 'Eau Micellaire Douce 400ml', 'Démaquille sans rinçage', 8.50, 20.00, 200, TRUE, 1, 3),
  ('PARA-005', 'Contour des Yeux Anti-Cernes 15ml', 'Défatigant regard', 16.00, 20.00, 60, TRUE, 1, 1),
  ('PARA-006', 'Masque Argile Rose 75ml', 'Éclat peaux sensibles', 11.20, 20.00, 75, TRUE, 1, 2),
  ('PARA-007', 'Soin Nuit Régénérant 50ml', 'Réparation cellulaire nocturne', 24.50, 20.00, 40, TRUE, 1, 1),
  ('PARA-008', 'Baume à Lèvres Réparateur 15ml', 'Protection grand froid', 4.90, 20.00, 300, TRUE, 1, 2),
  ('PARA-009', 'Lait Corporel Nourrissant 400ml', 'Peaux sèches à très sèches', 12.80, 20.00, 110, TRUE, 2, 1),
  ('PARA-010', 'Huile Sèche Multi-Usages 100ml', 'Visage, corps et cheveux', 19.50, 20.00, 95, TRUE, 2, 2),
  ('PARA-011', 'Baume Relipidant Anti-Grattage 400ml', 'Peaux atopiques', 17.90, 20.00, 70, TRUE, 2, 1),
  ('PARA-012', 'Gommage Corps Sucre Coco 200g', 'Exfoliant doux', 13.40, 20.00, 65, TRUE, 2, 3),
  ('PARA-013', 'Crème Mains Réparatrice 75ml', 'Sans fini gras', 6.20, 20.00, 220, TRUE, 2, 2),
  ('PARA-014', 'Crème Pieds Secs Urée 10% 100ml', 'Anti-callosités', 8.90, 20.00, 90, TRUE, 2, 3),
  ('PARA-015', 'Lait Raffermissant Corps 200ml', 'Tonicité et élasticité', 15.60, 20.00, 50, TRUE, 2, 1),
  ('PARA-016', 'Gel Douche Surgras 1L', 'Sans savon, format familial', 9.50, 20.00, 180, TRUE, 3, 2),
  ('PARA-017', 'Shampoing Doux Usage Fréquent 400ml', 'Tous types de cheveux', 8.20, 20.00, 160, TRUE, 3, 3),
  ('PARA-018', 'Shampoing Anti-Pelliculaire 250ml', 'Apaise les démangeaisons', 10.90, 20.00, 80, TRUE, 3, 1),
  ('PARA-019', 'Déodorant Bille Peaux Sensibles 50ml', 'Sans alcool, 24h', 6.80, 20.00, 240, TRUE, 3, 3),
  ('PARA-020', 'Dentifrice Blancheur Douceur 75ml', 'Respecte l''émail', 4.50, 20.00, 260, TRUE, 3, 2),
  ('PARA-021', 'Bain de Bouche Purifiant 500ml', 'Haleine fraîche', 5.90, 20.00, 130, TRUE, 3, 2),
  ('PARA-022', 'Savon Intime Doux 250ml', 'pH physiologique', 7.40, 20.00, 140, TRUE, 3, 1),
  ('PARA-023', 'Gel Hydroalcoolique 100ml', 'Format poche', 2.90, 20.00, 400, TRUE, 3, 2),
  ('PARA-024', 'Magnésium Marin + B6 60 gélules', 'Fatigue et stress', 11.50, 5.50, 175, TRUE, 4, 4),
  ('PARA-025', 'Vitamine D3 2000 UI 30ml', 'Soutien immunitaire', 9.80, 5.50, 210, TRUE, 4, 4),
  ('PARA-026', 'Probiotiques Flore Intestinale 30 gélules', 'Équilibre digestif', 16.90, 5.50, 95, TRUE, 4, 4),
  ('PARA-027', 'Oméga 3 EPA/DHA 90 capsules', 'Cœur et cerveau', 18.40, 5.50, 88, TRUE, 4, 4),
  ('PARA-028', 'Complexe Multivitamines 60 comprimés', 'Vitalité quotidienne', 13.20, 5.50, 145, TRUE, 4, 4),
  ('PARA-029', 'Mélatonine Sommeil Rapide 30 comprimés', 'Aide à l''endormissement', 8.70, 5.50, 115, TRUE, 4, 4),
  ('PARA-030', 'Zinc Bisglycinate 60 gélules', 'Peau et immunité', 10.10, 5.50, 105, TRUE, 4, 4),
  ('PARA-031', 'Fer Doux + Vitamine C 60 gélules', 'Réduit la fatigue', 12.30, 5.50, 92, TRUE, 4, 4),
  ('PARA-032', 'Liniment Oléo-Calcaire 500ml', 'Change de bébé', 8.60, 20.00, 160, TRUE, 5, 5),
  ('PARA-033', 'Gel Lavant Bébé Corps & Cheveux 500ml', 'Ne pique pas les yeux', 7.90, 20.00, 170, TRUE, 5, 5),
  ('PARA-034', 'Crème pour le Change 100ml', 'Prévient les rougeurs', 6.50, 20.00, 190, TRUE, 5, 5),
  ('PARA-035', 'Eau Nettoyante Bébé 500ml', 'Sans rinçage', 7.20, 20.00, 140, TRUE, 5, 5),
  ('PARA-036', 'Huile Prévention Vergetures 100ml', 'Spécial maternité', 16.50, 20.00, 55, TRUE, 5, 5),
  ('PARA-037', 'Sérum Physiologique 40 unidoses', 'Hygiène nez et yeux', 3.40, 10.00, 320, TRUE, 5, 5),
  ('PARA-038', 'Thermomètre Frontal Sans Contact', 'Lecture en 1 seconde', 29.90, 20.00, 35, TRUE, 5, 5),
  ('PARA-039', 'Fluide Solaire Visage SPF50+ 50ml', 'Invisible, non comédogène', 14.90, 20.00, 125, TRUE, 6, 6),
  ('PARA-040', 'Spray Solaire Corps SPF50+ 200ml', 'Résistant à l''eau', 18.20, 20.00, 100, TRUE, 6, 6),
  ('PARA-041', 'Lait Solaire Enfants SPF50+ 200ml', 'Sans parfum', 17.50, 20.00, 85, TRUE, 6, 6),
  ('PARA-042', 'Brume Solaire SPF30 150ml', 'Application facile', 13.80, 20.00, 70, TRUE, 6, 6),
  ('PARA-043', 'Lait Après-Soleil Apaisant 200ml', 'À l''aloe vera', 11.40, 20.00, 90, TRUE, 6, 6),
  ('PARA-044', 'Stick Solaire Zones Sensibles SPF50+', 'Lèvres et cicatrices', 7.60, 20.00, 110, TRUE, 6, 6),
  ('PARA-045', 'Gelée Autobronzante Progressive 150ml', 'Hâle naturel', 15.20, 20.00, 45, TRUE, 6, 6);

-- ---------------------------------------------------------------------
-- 4. CLIENTS (25 lignes fictives)
-- ---------------------------------------------------------------------
INSERT INTO client (nom, prenom, email, telephone, adresse, code_postal, ville, date_inscription) VALUES
  ('Martin', 'Claire', 'claire.martin@example.test', '0600000001', '12 rue des Lilas', '42300', 'Roanne', '2026-01-10'),
  ('Bernard', 'Lucas', 'lucas.bernard@example.test', '0600000002', '5 avenue Jean Jaurès', '42000', 'Saint-Étienne', '2026-01-18'),
  ('Dubois', 'Emma', 'emma.dubois@example.test', '0600000003', '28 rue de la République', '69002', 'Lyon', '2026-02-02'),
  ('Thomas', 'Hugo', 'hugo.thomas@example.test', '0600000004', '3 impasse du Parc', '42300', 'Roanne', '2026-02-14'),
  ('Robert', 'Chloé', 'chloe.robert@example.test', '0600000005', '17 boulevard Carnot', '69001', 'Lyon', '2026-02-27'),
  ('Richard', 'Léo', 'leo.richard@example.test', '0600000006', '44 rue Victor Hugo', '42110', 'Feurs', '2026-03-05'),
  ('Petit', 'Léa', 'lea.petit@example.test', '0600000007', '9 place de l''Hôtel de Ville', '42000', 'Saint-Étienne', '2026-03-19'),
  ('Durand', 'Nathan', 'nathan.durand@example.test', '0600000008', '61 rue Garibaldi', '69006', 'Lyon', '2026-04-01'),
  ('Leroy', 'Manon', 'manon.leroy@example.test', '0600000009', '8 rue Pasteur', '42300', 'Roanne', '2026-04-12'),
  ('Moreau', 'Théo', 'theo.moreau@example.test', '0600000010', '22 chemin des Vignes', '42120', 'Le Coteau', '2026-04-28'),
  ('Simon', 'Camille', 'camille.simon@example.test', '0600000011', '14 rue Gambetta', '42000', 'Saint-Étienne', '2026-05-06'),
  ('Laurent', 'Enzo', 'enzo.laurent@example.test', '0600000012', '30 avenue Berthelot', '69007', 'Lyon', '2026-05-20'),
  ('Lefebvre', 'Inès', 'ines.lefebvre@example.test', '0600000013', '7 rue Molière', '42300', 'Roanne', '2026-06-03'),
  ('Michel', 'Gabriel', 'gabriel.michel@example.test', '0600000014', '53 rue de la Loire', '42110', 'Feurs', '2026-06-15'),
  ('Garcia', 'Sarah', 'sarah.garcia@example.test', '0600000015', '19 rue Jean Moulin', '42000', 'Saint-Étienne', '2026-07-02'),
  ('David', 'Raphaël', 'raphael.david@example.test', '0600000016', '2 place Bellecour', '69002', 'Lyon', '2026-07-18'),
  ('Bertrand', 'Juliette', 'juliette.bertrand@example.test', '0600000017', '36 rue Alsace-Lorraine', '42300', 'Roanne', '2026-08-04'),
  ('Roux', 'Louis', 'louis.roux@example.test', '0600000018', '11 rue du Commerce', '42120', 'Le Coteau', '2026-08-22'),
  ('Vincent', 'Zoé', 'zoe.vincent@example.test', '0600000019', '48 cours Vitton', '69006', 'Lyon', '2026-09-09'),
  ('Fournier', 'Arthur', 'arthur.fournier@example.test', '0600000020', '25 rue Michelet', '42000', 'Saint-Étienne', '2026-09-25'),
  ('Morel', 'Lina', 'lina.morel@example.test', '0600000021', '6 rue de la Gare', '42300', 'Roanne', '2026-10-08'),
  ('Girard', 'Adam', 'adam.girard@example.test', '0600000022', '15 rue de l''Égalité', '42110', 'Feurs', '2026-10-21'),
  ('Andre', 'Eva', 'eva.andre@example.test', '0600000023', '39 avenue Foch', '69006', 'Lyon', '2026-11-04'),
  ('Mercier', 'Noah', 'noah.mercier@example.test', '0600000024', '4 rue Voltaire', '42000', 'Saint-Étienne', '2026-11-19'),
  ('Dupont', 'Jade', 'jade.dupont@example.test', '0600000025', '21 rue de Charlieu', '42300', 'Roanne', '2026-12-02');

-- ---------------------------------------------------------------------
-- 5. COMMANDES (30 lignes)
-- ---------------------------------------------------------------------
INSERT INTO commande (reference, date_commande, statut, id_client) VALUES
  ('CMD-2026-0001', '2026-09-01 10:15:00', 'livree', 1),
  ('CMD-2026-0002', '2026-09-03 14:20:00', 'livree', 2),
  ('CMD-2026-0003', '2026-09-05 09:45:00', 'livree', 3),
  ('CMD-2026-0004', '2026-09-08 16:30:00', 'livree', 4),
  ('CMD-2026-0005', '2026-09-12 11:10:00', 'livree', 5),
  ('CMD-2026-0006', '2026-09-15 18:05:00', 'livree', 6),
  ('CMD-2026-0007', '2026-09-20 12:00:00', 'livree', 7),
  ('CMD-2026-0008', '2026-09-25 15:40:00', 'livree', 8),
  ('CMD-2026-0009', '2026-10-01 08:50:00', 'livree', 9),
  ('CMD-2026-0010', '2026-10-04 19:25:00', 'livree', 10),
  ('CMD-2026-0011', '2026-10-09 13:15:00', 'livree', 11),
  ('CMD-2026-0012', '2026-10-14 10:00:00', 'livree', 12),
  ('CMD-2026-0013', '2026-10-18 17:30:00', 'livree', 13),
  ('CMD-2026-0014', '2026-10-22 11:45:00', 'livree', 14),
  ('CMD-2026-0015', '2026-10-28 14:10:00', 'livree', 15),
  ('CMD-2026-0016', '2026-11-02 09:20:00', 'livree', 16),
  ('CMD-2026-0017', '2026-11-06 16:50:00', 'livree', 17),
  ('CMD-2026-0018', '2026-11-10 12:35:00', 'livree', 18),
  ('CMD-2026-0019', '2026-11-15 18:15:00', 'annulee', 19),
  ('CMD-2026-0020', '2026-11-19 10:40:00', 'livree', 20),
  ('CMD-2026-0021', '2026-11-24 15:05:00', 'livree', 1),
  ('CMD-2026-0022', '2026-11-28 11:30:00', 'expediee', 21),
  ('CMD-2026-0023', '2026-12-03 14:55:00', 'expediee', 22),
  ('CMD-2026-0024', '2026-12-07 09:10:00', 'expediee', 23),
  ('CMD-2026-0025', '2026-12-10 16:20:00', 'preparee', 24),
  ('CMD-2026-0026', '2026-12-13 13:45:00', 'preparee', 25),
  ('CMD-2026-0027', '2026-12-16 10:25:00', 'payee', 2),
  ('CMD-2026-0028', '2026-12-18 17:10:00', 'payee', 3),
  ('CMD-2026-0029', '2026-12-20 12:15:00', 'en_attente', 4),
  ('CMD-2026-0030', '2026-12-22 15:30:00', 'en_attente', 5);

-- ---------------------------------------------------------------------
-- 6. LIGNE_COMMANDE (60 lignes - table d'association N:N)
-- ---------------------------------------------------------------------
INSERT INTO ligne_commande (id_commande, id_produit, quantite, prix_unitaire_ht, tva_appliquee) VALUES
  (1, 1, 2, 14.50, 20.00), (1, 8, 1, 4.90, 20.00),
  (2, 24, 1, 11.50, 5.50), (2, 25, 2, 9.80, 5.50),
  (3, 2, 1, 22.00, 20.00), (3, 4, 1, 8.50, 20.00),
  (4, 16, 1, 9.50, 20.00), (4, 19, 2, 6.80, 20.00),
  (5, 39, 1, 14.90, 20.00), (5, 43, 1, 11.40, 20.00),
  (6, 32, 2, 8.60, 20.00), (6, 37, 1, 3.40, 10.00),
  (7, 9, 1, 12.80, 20.00), (7, 13, 2, 6.20, 20.00),
  (8, 26, 1, 16.90, 5.50), (8, 28, 1, 13.20, 5.50),
  (9, 3, 1, 9.90, 20.00), (9, 6, 1, 11.20, 20.00),
  (10, 17, 2, 8.20, 20.00), (10, 20, 2, 4.50, 20.00),
  (11, 10, 1, 19.50, 20.00), (11, 12, 1, 13.40, 20.00),
  (12, 27, 1, 18.40, 5.50), (12, 29, 1, 8.70, 5.50),
  (13, 33, 2, 7.90, 20.00), (13, 34, 1, 6.50, 20.00),
  (14, 40, 1, 18.20, 20.00), (14, 44, 1, 7.60, 20.00),
  (15, 5, 1, 16.00, 20.00), (15, 7, 1, 24.50, 20.00),
  (16, 18, 1, 10.90, 20.00), (16, 21, 1, 5.90, 20.00),
  (17, 30, 2, 10.10, 5.50), (17, 31, 1, 12.30, 5.50),
  (18, 11, 1, 17.90, 20.00), (18, 14, 1, 8.90, 20.00),
  (19, 38, 1, 29.90, 20.00), (19, 35, 1, 7.20, 20.00),
  (20, 1, 1, 14.50, 20.00), (20, 22, 1, 7.40, 20.00),
  (21, 2, 1, 22.00, 20.00), (21, 15, 1, 15.60, 20.00),
  (22, 23, 3, 2.90, 20.00), (22, 16, 1, 9.50, 20.00),
  (23, 36, 1, 16.50, 20.00), (23, 32, 1, 8.60, 20.00),
  (24, 41, 1, 17.50, 20.00), (24, 42, 1, 13.80, 20.00),
  (25, 24, 2, 11.50, 5.50), (25, 26, 1, 16.90, 5.50),
  (26, 4, 2, 8.50, 20.00), (26, 13, 1, 6.20, 20.00),
  (27, 45, 1, 15.20, 20.00), (27, 10, 1, 19.50, 20.00),
  (28, 37, 2, 3.40, 10.00), (28, 33, 1, 7.90, 20.00),
  (29, 7, 1, 24.50, 20.00), (29, 5, 1, 16.00, 20.00),
  (30, 19, 1, 6.80, 20.00), (30, 20, 2, 4.50, 20.00);

-- ---------------------------------------------------------------------
-- 7. PAIEMENTS (28 lignes)
-- ---------------------------------------------------------------------
INSERT INTO paiement (reference_txn, date_paiement, montant_ttc, mode_paiement, statut, id_commande) VALUES
  ('TXN-2026-0001', '2026-09-01 10:16:00', 40.68, 'cb', 'valide', 1),
  ('TXN-2026-0002', '2026-09-03 14:21:00', 32.81, 'paypal', 'valide', 2),
  ('TXN-2026-0003', '2026-09-05 09:46:00', 36.60, 'cb', 'valide', 3),
  ('TXN-2026-0004', '2026-09-08 16:31:00', 27.72, 'apple_pay', 'valide', 4),
  ('TXN-2026-0005', '2026-09-12 11:11:00', 31.56, 'cb', 'valide', 5),
  ('TXN-2026-0006', '2026-09-15 18:06:00', 24.38, 'cb', 'valide', 6),
  ('TXN-2026-0007', '2026-09-20 12:01:00', 30.24, 'virement', 'valide', 7),
  ('TXN-2026-0008', '2026-09-25 15:41:00', 31.76, 'cb', 'valide', 8),
  ('TXN-2026-0009', '2026-10-01 08:51:00', 25.32, 'paypal', 'valide', 9),
  ('TXN-2026-0010', '2026-10-04 19:26:00', 30.48, 'cb', 'valide', 10),
  ('TXN-2026-0011', '2026-10-09 13:16:00', 39.48, 'apple_pay', 'valide', 11),
  ('TXN-2026-0012', '2026-10-14 10:01:00', 28.59, 'cb', 'valide', 12),
  ('TXN-2026-0013', '2026-10-18 17:31:00', 26.76, 'cb', 'valide', 13),
  ('TXN-2026-0014', '2026-10-22 11:46:00', 30.96, 'paypal', 'valide', 14),
  ('TXN-2026-0015', '2026-10-28 14:11:00', 48.60, 'cb', 'valide', 15),
  ('TXN-2026-0016', '2026-11-02 09:21:00', 20.16, 'cb', 'valide', 16),
  ('TXN-2026-0017', '2026-11-06 16:51:00', 34.29, 'cb', 'valide', 17),
  ('TXN-2026-0018', '2026-11-10 12:36:00', 32.16, 'apple_pay', 'valide', 18),
  ('TXN-2026-0019', '2026-11-15 18:16:00', 44.52, 'cb', 'rembourse', 19),
  ('TXN-2026-0020', '2026-11-19 10:41:00', 26.28, 'cb', 'valide', 20),
  ('TXN-2026-0021', '2026-11-24 15:06:00', 45.12, 'paypal', 'valide', 21),
  ('TXN-2026-0022', '2026-11-28 11:31:00', 21.84, 'cb', 'valide', 22),
  ('TXN-2026-0023', '2026-12-03 14:56:00', 30.12, 'cb', 'valide', 23),
  ('TXN-2026-0024', '2026-12-07 09:11:00', 37.56, 'cb', 'valide', 24),
  ('TXN-2026-0025', '2026-12-10 16:21:00', 42.09, 'cb', 'valide', 25),
  ('TXN-2026-0026', '2026-12-13 13:46:00', 27.84, 'paypal', 'valide', 26),
  ('TXN-2026-0027', '2026-12-16 10:26:00', 41.64, 'cb', 'valide', 27),
  ('TXN-2026-0028', '2026-12-18 17:11:00', 16.96, 'apple_pay', 'valide', 28);

-- ---------------------------------------------------------------------
-- 8. LIVRAISONS (25 lignes)
-- ---------------------------------------------------------------------
INSERT INTO livraison (transporteur, numero_suivi, statut, date_expedition, date_livraison, id_commande) VALUES
  ('Colissimo', 'COL-2026-0001', 'livree', '2026-09-02', '2026-09-04', 1),
  ('Mondial Relay', 'MR-2026-0002', 'livree', '2026-09-04', '2026-09-07', 2),
  ('Colissimo', 'COL-2026-0003', 'livree', '2026-09-06', '2026-09-08', 3),
  ('Chronopost', 'CHR-2026-0004', 'livree', '2026-09-09', '2026-09-10', 4),
  ('Colissimo', 'COL-2026-0005', 'livree', '2026-09-13', '2026-09-15', 5),
  ('Mondial Relay', 'MR-2026-0006', 'livree', '2026-09-16', '2026-09-19', 6),
  ('Colissimo', 'COL-2026-0007', 'livree', '2026-09-21', '2026-09-23', 7),
  ('Chronopost', 'CHR-2026-0008', 'livree', '2026-09-26', '2026-09-27', 8),
  ('Colissimo', 'COL-2026-0009', 'livree', '2026-10-02', '2026-10-04', 9),
  ('Mondial Relay', 'MR-2026-0010', 'livree', '2026-10-05', '2026-10-08', 10),
  ('Colissimo', 'COL-2026-0011', 'livree', '2026-10-10', '2026-10-12', 11),
  ('Chronopost', 'CHR-2026-0012', 'livree', '2026-10-15', '2026-10-16', 12),
  ('Colissimo', 'COL-2026-0013', 'livree', '2026-10-19', '2026-10-21', 13),
  ('Mondial Relay', 'MR-2026-0014', 'livree', '2026-10-23', '2026-10-26', 14),
  ('Colissimo', 'COL-2026-0015', 'livree', '2026-10-29', '2026-10-31', 15),
  ('Chronopost', 'CHR-2026-0016', 'livree', '2026-11-03', '2026-11-04', 16),
  ('Colissimo', 'COL-2026-0017', 'livree', '2026-11-07', '2026-11-09', 17),
  ('Mondial Relay', 'MR-2026-0018', 'livree', '2026-11-11', '2026-11-14', 18),
  ('Colissimo', 'COL-2026-0020', 'livree', '2026-11-20', '2026-11-22', 20),
  ('Chronopost', 'CHR-2026-0021', 'livree', '2026-11-25', '2026-11-26', 21),
  ('Colissimo', 'COL-2026-0022', 'en_transit', '2026-11-29', NULL, 22),
  ('Mondial Relay', 'MR-2026-0023', 'expediee', '2026-12-04', NULL, 23),
  ('Colissimo', 'COL-2026-0024', 'en_transit', '2026-12-08', NULL, 24),
  ('Chronopost', 'CHR-2026-0025', 'en_preparation', NULL, NULL, 25),
  ('Colissimo', 'COL-2026-0026', 'en_preparation', NULL, NULL, 26);

-- ---------------------------------------------------------------------
-- COMPTAGE FINAL DES LIGNES (Exigence S2)
-- ---------------------------------------------------------------------
SELECT 'categorie' AS table_nom, COUNT(*) AS nb_lignes FROM categorie
UNION ALL SELECT 'fournisseur', COUNT(*) FROM fournisseur
UNION ALL SELECT 'produit', COUNT(*) FROM produit
UNION ALL SELECT 'client', COUNT(*) FROM client
UNION ALL SELECT 'commande', COUNT(*) FROM commande
UNION ALL SELECT 'ligne_commande', COUNT(*) FROM ligne_commande
UNION ALL SELECT 'paiement', COUNT(*) FROM paiement
UNION ALL SELECT 'livraison', COUNT(*) FROM livraison
UNION ALL SELECT 'TOTAL',
  (SELECT COUNT(*) FROM categorie) +
  (SELECT COUNT(*) FROM fournisseur) +
  (SELECT COUNT(*) FROM produit) +
  (SELECT COUNT(*) FROM client) +
  (SELECT COUNT(*) FROM commande) +
  (SELECT COUNT(*) FROM ligne_commande) +
  (SELECT COUNT(*) FROM paiement) +
  (SELECT COUNT(*) FROM livraison);
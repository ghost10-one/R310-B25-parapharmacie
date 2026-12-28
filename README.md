# R3.10 — Groupe B25 : Parapharmacie en ligne

## Membres du groupe (trinôme)
- **Aziz** (MBOUP / AZZI / NKILI) — *à compléter avec le prénom/nom exact*
- **Hala** — *à compléter avec le prénom/nom exact*
- **Arista** — *à compléter avec le prénom/nom exact*

## Client
**Parapharmacie en ligne** (client n°25)
- Base de données : `parapharmacie` (8 tables InnoDB, `utf8mb4`)
- Données personnelles protégées (RGPD) : coordonnées clients et historique d'achats

## Environnement technique
- **Développement** : Docker Compose avec `mysql:8.4`
- **Production / Soutenance** :
  - VM `bdd` : Ubuntu Server / Debian, MySQL 8.4 LTS (2 Go RAM)
  - VM `sauvegarde` : Debian / Ubuntu Server (1 Go RAM)
  - Poste client : MySQL Shell (`mysqlsh --sql`) / client `mysql`

## Plan d'adressage (à adapter selon l'hyperviseur)
| Machine | Rôle | Adresse IP (réseau privé) |
| :--- | :--- | :--- |
| VM `bdd` | Serveur MySQL 8.4 | `192.168.56.10/24` |
| VM `sauvegarde` | Stockage distant des sauvegardes | `192.168.56.20/24` |
| Poste client | Administration, tests et soutenance | `192.168.56.1/24` |

## Rôles et comptes (sans mot de passe)
| Compte | Hôte | Rôle / Droits |
| :--- | :--- | :--- |
| `catalogue` | `192.168.56.1` | `r_catalogue` (`produit`, `categorie`, `fournisseur`) |
| `commandes` | `192.168.56.1` | `r_commandes` (`client`, `commande`, `ligne_commande`, `paiement`, lecture `produit`) |
| `logistique` | `192.168.56.1` | `r_logistique` (`livraison` + vue `v_commandes_logistique`, aucun accès à `client`) |
| `direction` | `192.168.56.1` | `r_direction` (lecture seule sur toute la base) |
| `backup` | `localhost` | Lecture seule (`SELECT`, `SHOW VIEW`, `TRIGGER`) pour `mysqldump` |
| `david` | `192.168.56.1` | Lecture seule sur toute la base (2 connexions max) |

## Commandes pour tout réimporter
```bash
sudo mysql < sql/01_schema.sql
sudo mysql parapharmacie < sql/02_donnees.sql
sudo mysql parapharmacie < sql/04_vues.sql
# Remplacer les placeholders <MDP_...> localement avant d'exécuter :
sudo mysql parapharmacie < sql/03_roles.sql
# Procédure de restauration — Base `parapharmacie`

## 1. Se connecter à la VM `bdd`

```bash
ssh <utilisateur>@192.168.56.10
```

## 2. Identifier la dernière sauvegarde distante

Depuis la VM `bdd`, utiliser la clé SSH dédiée :

```bash
ssh -i /root/.ssh/id_ed25519_backup \
  backup_ssh@192.168.56.20 \
  "ls -t /var/backups/mysql/parapharmacie_*.sql.gz | head -1"
```

## 3. Copier la sauvegarde sur la VM `bdd`

Remplacer la date par celle affichée à l'étape précédente :

```bash
scp -i /root/.ssh/id_ed25519_backup \
  backup_ssh@192.168.56.20:/var/backups/mysql/parapharmacie_AAAA-MM-JJ_HHMM.sql.gz \
  /tmp/parapharmacie.sql.gz
```

## 4. Décompresser la sauvegarde

```bash
gunzip -c /tmp/parapharmacie.sql.gz > /tmp/parapharmacie.sql
```

## 5. Restaurer la base

Le compte `backup` ou un compte administrateur temporaire peut être utilisé :

```bash
mysql --defaults-extra-file=/root/.my-backup.cnf < /tmp/parapharmacie.sql
```

La sauvegarde doit avoir été créée avec `--databases parapharmacie`.

## 6. Vérifier les comptages restaurés

```bash
mysql --defaults-extra-file=/root/.my-backup.cnf parapharmacie -e "
SELECT 'categorie' AS table_name, COUNT(*) AS lignes FROM categorie
UNION ALL SELECT 'fournisseur', COUNT(*) FROM fournisseur
UNION ALL SELECT 'produit', COUNT(*) FROM produit
UNION ALL SELECT 'client', COUNT(*) FROM client
UNION ALL SELECT 'commande', COUNT(*) FROM commande
UNION ALL SELECT 'ligne_commande', COUNT(*) FROM ligne_commande
UNION ALL SELECT 'paiement', COUNT(*) FROM paiement
UNION ALL SELECT 'livraison', COUNT(*) FROM livraison;
"
```

Résultats attendus :

- `categorie` : 6
- `fournisseur` : 6
- `produit` : 45
- `client` : 25
- `commande` : 30
- `ligne_commande` : 60
- `paiement` : 28
- `livraison` : 25

## 7. Vérifier les rôles et comptes

```bash
mysql --defaults-extra-file=/root/.my-backup.cnf -e "
SHOW DATABASES;
USE parapharmacie;
SHOW TABLES;
SELECT User, Host FROM mysql.user
WHERE User IN ('catalogue', 'commandes', 'logistique',
               'direction', 'backup', 'david');
"
```

Les comptes métier doivent avoir l'hôte `192.168.56.1`, sauf `backup`,
qui doit être limité à `localhost`. Aucun compte projet ne doit avoir
l'hôte `%`.

## 8. Vérifier les vues et les droits

```bash
mysql --defaults-extra-file=/root/.my-backup.cnf parapharmacie -e "
SHOW FULL TABLES;
SHOW GRANTS FOR 'r_logistique';
SHOW GRANTS FOR 'r_direction';
"
```

Vérifier notamment que `r_logistique` peut lire
`v_commandes_logistique` mais ne possède aucun droit direct sur `client`.

## 9. Nettoyer les fichiers temporaires

```bash
rm -f /tmp/parapharmacie.sql.gz /tmp/parapharmacie.sql
```

Ne jamais copier de clé privée, de fichier `.my.cnf` ou de mot de passe
dans le dépôt Git.
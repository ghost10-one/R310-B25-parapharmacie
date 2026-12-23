# Procédure de restauration — Base `parapharmacie`

1. **Récupérer la dernière sauvegarde depuis la VM `sauvegarde`** (depuis la VM `bdd`) :
   ```bash
   scp backup_ssh@192.168.56.20:/var/backups/mysql/parapharmacie_AAAA-MM-JJ_HHMM.sql.gz /tmp/
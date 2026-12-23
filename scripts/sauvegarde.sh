---

## Partie Arista (branche `Arista`)

### 1. Fichier `scripts/sauvegarde.sh`
```bash
#!/bin/bash
# =====================================================================
# R3.10 - Groupe B25 (Parapharmacie en ligne)
# Fichier : scripts/sauvegarde.sh
# Description : Sauvegarde quotidienne de la base parapharmacie,
#               rotation 7 jours et copie SSH vers la VM sauvegarde
# =====================================================================
set -euo pipefail
umask 077

DEST="/var/backups/mysql"
FICHIER="$DEST/parapharmacie_$(date +%F_%H%M).sql.gz"
REMOTE_USER="backup_ssh"
REMOTE_HOST="192.168.56.20"   # À adapter avec l'IP de la VM sauvegarde
REMOTE_DIR="/var/backups/mysql"
SSH_KEY="/root/.ssh/id_ed25519_backup"

mkdir -p "$DEST"

# Sauvegarde cohérente sans bloquer InnoDB (identifiants protégés)
mysqldump --defaults-extra-file=/root/.my-backup.cnf \
  --single-transaction --no-tablespaces --databases parapharmacie \
  | gzip > "$FICHIER"

# Envoi automatique vers la VM sauvegarde par SSH avec clé dédiée
scp -i "$SSH_KEY" -o BatchMode=yes "$FICHIER" "${REMOTE_USER}@${REMOTE_HOST}:${REMOTE_DIR}/"

# Rotation : supprime les sauvegardes locales de plus de 7 jours
find "$DEST" -name 'parapharmacie_*.sql.gz' -mtime +7 -delete

logger -t sauvegarde-parapharmacie "OK : $FICHIER envoye vers $REMOTE_HOST"

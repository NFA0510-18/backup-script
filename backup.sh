#!/bin/bash
# Backup script
# Author: Nicola Fernando

SOURCE_DIR="$HOME/backup-script/test-data"
BACKUP_DIR="$HOME/backups"
DATE=$(date '+%Y-%m-%d_%H-%M_%S')
FILE_NAME="backup-$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/$FILE_NAME" -C "$SOURCE_DIR" .

echo "Done! New backup: $BACKUP_DIR/$FILE_NAME"
echo "$(date '+%Y-%m-%d %H:%M') - Created $FILE_NAME" >> "$BACKUP_DIR/backup.log"
# Keep only the newest 5 backups
ls -1t "$BACKUP_DIR"/backup-*.tar.gz | tail -n +6 | xargs -r rm --

#!/bin/bash

# ==============================
# Backup Script
# ==============================

# Source and destination
SOURCE_DIR="/home/user/data"
BACKUP_DIR="/home/user/backups"

# Timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup file name
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create backup directory if not exists
mkdir -p "$BACKUP_DIR"

# Check if source exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory does not exist!"
  exit 1
fi

# Create backup
tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

# Check if backup successful
if [ $? -eq 0 ]; then
  echo "Backup successful: $BACKUP_FILE"
else
  echo "Backup failed!"
  exit 1
fi

# Optional: delete old backups (older than 7 days)
find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -exec rm -f {} \;

echo "Old backups cleaned up."

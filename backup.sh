#!/bin/bash

# Load configuration
source config.conf

# Create backup filename with timestamp
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$DATE.tar.gz"

# Create directories if they don't exist
mkdir -p "$BACKUP_DIR"
mkdir -p logs

# Create compressed backup
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR"

# Save log
echo "[$DATE] Backup Created: $BACKUP_NAME" >> "$LOG_FILE"

echo "=================================="
echo " Linux Backup Automation"
echo "=================================="
echo "Backup Successful!"
echo "Backup File: $BACKUP_NAME"

echo ""
echo "Available Backups:"
ls -lh "$BACKUP_DIR"
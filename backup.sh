#!/bin/bash

# Source folder 
SRC="/home/bhuvi/ml_project"

# Backup folder
DEST="/home/bhuvi/backups"

# Number of days to keep old backups
KEEP_DAYS=10

# Timestamp format
TIME=$(date +"%Y%m%d_%H%M%S")

# Archive name
ARCHIVE_NAME="ml_project_backup_$TIME.tar.gz"

# Create compressed archive in /tmp
tar -czf /tmp/$ARCHIVE_NAME -C "$SRC" .

# Move the archive to backup folder
mv /tmp/$ARCHIVE_NAME "$DEST"

echo "Backup created: $DEST/$ARCHIVE_NAME"

# Cleanup files older than 10 days
find "$DEST" -name "ml_project_backup_*.tar.gz" -mtime +$KEEP_DAYS -delete

echo "Old backups cleaned."

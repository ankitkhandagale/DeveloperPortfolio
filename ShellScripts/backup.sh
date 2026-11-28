#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

FILENAME="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" \
-C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

    echo "Backup successful!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $FILENAME" \
    >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed!"

    echo "$TIMESTAMP - FAILED" \
    >> "$BACKUP_DIR/backup.log"

    exit 1
fi

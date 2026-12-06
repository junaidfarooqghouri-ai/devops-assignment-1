#!/bin/bash

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

mkdir -p "$DEST" || exit 1

BACKUP="$DEST/linux-$TIMESTAMP.tar.gz"

if tar -czf "$BACKUP" -C "$HOME/assignment" linux; then
    echo "Backup created successfully."
    echo "Backup location: $BACKUP"
else
    echo "ERROR: Backup failed."
    exit 1
fi

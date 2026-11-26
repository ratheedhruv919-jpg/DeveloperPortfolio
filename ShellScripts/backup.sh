#!/usr/bin/env bash
# Author: Dhruv Rathee
# Description: Creates a compressed backup archive of a target folder and logs the result.

set -euo pipefail

if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory '$SOURCE_DIR' does not exist." >&2
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

PARENT_DIR=$(dirname "$SOURCE_DIR")
TARGET_BASENAME=$(basename "$SOURCE_DIR")

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$TARGET_BASENAME"; then
    SIZE_HUMAN=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Backup created successfully: $ARCHIVE_PATH (Size: $SIZE_HUMAN)"
    echo "[$TIMESTAMP] SUCCESS: Created $ARCHIVE_NAME ($SIZE_HUMAN) from $SOURCE_DIR" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive." >&2
    echo "[$TIMESTAMP] FAILURE: Could not archive $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi

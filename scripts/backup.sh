
#!/bin/bash

set -Eeuo pipefail

# Load configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/config.sh"

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$AUTOMATION_LOG"
}

# Check source directory
if [ ! -d "$SOURCE_DIR" ]; then
    log "ERROR: Source directory not found: $SOURCE_DIR"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Generate timestamp
DATE=$(date '+%Y-%m-%d_%H-%M-%S')

# Backup filename
BACKUP_FILE="$BACKUP_DIR/${BACKUP_PREFIX}_${DATE}.tar.gz"

# Create temporary backup
TEMP_FILE="${BACKUP_FILE}.tmp"

log "Starting server backup..."

# Create compressed backup
if tar -czf "$TEMP_FILE" \
    -C "$(dirname "$SOURCE_DIR")" \
    "$(basename "$SOURCE_DIR")"; then

    # Verify archive
    if tar -tzf "$TEMP_FILE" > /dev/null; then
        mv "$TEMP_FILE" "$BACKUP_FILE"
        log "SUCCESS: Backup completed: $BACKUP_FILE"
    else
        rm -f "$TEMP_FILE"
        log "ERROR: Backup verification failed"
        exit 1
    fi

else
    rm -f "$TEMP_FILE"
    log "ERROR: Backup failed"
    exit 1
fi

# Remove old backups
find "$BACKUP_DIR" \
    -type f \
    -name "${BACKUP_PREFIX}_*.tar.gz" \
    -mtime +"$BACKUP_RETENTION_DAYS" \
    -print \
    -delete

log "Backup process completed"


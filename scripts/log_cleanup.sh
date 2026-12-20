
#!/bin/bash

set -Eeuo pipefail

# Load configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/config.sh"

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$AUTOMATION_LOG"
}

log "Starting log cleanup..."

# Check log directory
if [ ! -d "$LOG_DIR" ]; then
    log "ERROR: Log directory not found: $LOG_DIR"
    exit 1
fi

# Find and delete old application logs
find "$LOG_DIR" \
    -type f \
    -name "*.log" \
    -mtime +"$LOG_RETENTION_DAYS" \
    -print \
    -delete >> "$AUTOMATION_LOG"

log "SUCCESS: Old application logs cleanup completed"


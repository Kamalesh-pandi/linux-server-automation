
#!/bin/bash

set -Eeuo pipefail

# Load configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config/config.sh"

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$AUTOMATION_LOG"
}

log "Starting disk monitoring..."

# Get disk usage percentage
USAGE=$(df -P "$MONITOR_PATH" | awk 'NR==2 {
    gsub("%", "", $5);
    print $5
}')

# Check whether disk usage was obtained
if ! [[ "$USAGE" =~ ^[0-9]+$ ]]; then
    log "ERROR: Unable to read disk usage"
    exit 1
fi

log "Current disk usage: $USAGE%"

# Compare disk usage with threshold
if [ "$USAGE" -ge "$DISK_THRESHOLD" ]; then

    log "WARNING: Disk usage is above threshold!"

else

    log "SUCCESS: Disk usage is normal"

fi

log "Disk monitoring completed"


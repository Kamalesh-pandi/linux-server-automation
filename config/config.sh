
#!/bin/bash

# Project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Application directory
SOURCE_DIR="$PROJECT_DIR/sample-app"

# Backup directory
BACKUP_DIR="$PROJECT_DIR/backups"

# Application log directory
LOG_DIR="$PROJECT_DIR/sample-app"

# Automation log file
AUTOMATION_LOG="$PROJECT_DIR/logs/automation.log"

# Backup retention period in days
BACKUP_RETENTION_DAYS=7

# Log retention period in days
LOG_RETENTION_DAYS=7

# Disk usage warning threshold
DISK_THRESHOLD=80

# Disk partition to monitor
MONITOR_PATH="/"

# Backup filename prefix
BACKUP_PREFIX="server_backup"


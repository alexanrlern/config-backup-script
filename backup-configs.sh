#!/bin/bash

# Backup Script for System Configs
# Created by: Your Name
# Date: $(date)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Backup directory
BACKUP_DIR="/tmp/config-backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_PATH="$BACKUP_DIR/backup_$TIMESTAMP"

# Config files to backup
CONFIG_FILES=(
    "/etc/hosts"
    "/etc/resolv.conf"
    "$HOME/.bashrc"
)

echo -e "${YELLOW}Starting config backup...${NC}"

# Create backup directory
mkdir -p "$BACKUP_PATH"

# Backup each config file
for config_file in "${CONFIG_FILES[@]}"; do
    if [ -f "$config_file" ]; then
        cp "$config_file" "$BACKUP_PATH/"
        echo -e "${GREEN}✓ Backed up: $config_file${NC}"
    else
        echo -e "${RED}✗ File not found: $config_file${NC}"
    fi
done

# Create backup info file
echo "Backup created: $(date)" > "$BACKUP_PATH/backup-info.txt"
echo "Backup location: $BACKUP_PATH" >> "$BACKUP_PATH/backup-info.txt"

echo -e "${GREEN}Backup completed! Files saved to: $BACKUP_PATH${NC}"
ls -la "$BACKUP_PATH"

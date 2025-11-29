#!/bin/bash

set -e

YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

BACKUP_DIR="./backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p $BACKUP_DIR

echo -e "${YELLOW}Starting backup to: $BACKUP_DIR${NC}"

# Backup MySQL
echo -e "${YELLOW}Backing up MySQL...${NC}"
docker-compose exec -T mysql8 mysqldump -u root -p${MYSQL_ROOT_PASSWORD} --all-databases > $BACKUP_DIR/mysql_backup.sql

# Backup MongoDB
echo -e "${YELLOW}Backing up MongoDB...${NC}"
docker-compose exec -T mongodb6 mongodump --out /tmp/mongodump
docker-compose cp mongodb6:/tmp/mongodump $BACKUP_DIR/mongodb_backup

echo -e "${GREEN}Backup complete: $BACKUP_DIR${NC}"
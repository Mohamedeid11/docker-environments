#!/bin/bash

set -e

echo "======================================"
echo "Initializing Docker Environment"
echo "======================================"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${YELLOW}Creating .env from .env.example...${NC}"
    cp .env.example .env
    echo -e "${GREEN}.env created. Please update with your values!${NC}"
fi

# Create necessary directories
echo -e "${YELLOW}Creating volume directories...${NC}"
mkdir -p volumes/mysql-data
mkdir -p volumes/mongodb-data
mkdir -p volumes/redis-data
mkdir -p volumes/phpmyadmin-sessions
mkdir -p logs/nginx
mkdir -p logs/php
mkdir -p logs/mysql
mkdir -p logs/mongodb
mkdir -p logs/redis

# Create projects directory
mkdir -p projects

# Add host entries
if ! grep -q "newspublish7.local" /etc/hosts; then
    echo -e "${YELLOW}Adding localhost entries to /etc/hosts...${NC}"
    echo "127.0.0.1 newspublish7.local" | sudo tee -a /etc/hosts > /dev/null
    echo "127.0.0.1 cmsportal.local" | sudo tee -a /etc/hosts > /dev/null
    echo "127.0.0.1 projectA.local" | sudo tee -a /etc/hosts > /dev/null
    echo "127.0.0.1 projectB.local" | sudo tee -a /etc/hosts > /dev/null
    echo "127.0.0.1 phpmyadmin.local" | sudo tee -a /etc/hosts > /dev/null
    echo -e "${GREEN}Hosts entries added!${NC}"
fi

echo -e "${GREEN}======================================"
echo "Initialization Complete!"
echo "======================================${NC}"
echo ""
echo "Next steps:"
echo "1. Update .env with your values"
echo "2. Run: ./scripts/build.sh"
echo "3. Run: ./scripts/start.sh"
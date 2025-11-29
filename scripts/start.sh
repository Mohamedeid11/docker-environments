#!/bin/bash

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}======================================"
echo "Starting Docker Containers"
echo "======================================${NC}"

ENVIRONMENT=${1:-dev}

if [ "$ENVIRONMENT" = "prod" ]; then
    echo -e "${YELLOW}Starting in PRODUCTION mode...${NC}"
    docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
else
    echo -e "${YELLOW}Starting in DEVELOPMENT mode...${NC}"
    docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d
fi

echo ""
echo -e "${GREEN}Waiting for services to be healthy...${NC}"
sleep 10

# Check health
echo ""
echo -e "${GREEN}======================================"
echo "Service Status"
echo "======================================${NC}"

docker-compose ps

echo ""
echo -e "${GREEN}Services are ready! Access them at:${NC}"
echo "  Nginx: http://localhost"
echo "  newspublish7: http://newspublish7.local"
echo "  projectA: http://projectA.local"
echo "  projectB: http://projectB.local"
echo "  phpMyAdmin: http://phpmyadmin.local"
echo "  MySQL: localhost:3306"
echo "  MongoDB: localhost:27017"
echo "  Redis: localhost:6379"
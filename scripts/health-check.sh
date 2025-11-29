#!/bin/bash

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}======================================"
echo "Health Check Report"
echo "======================================${NC}"

# Function to check service
check_service() {
    local service=$1
    local port=$2
    
    if docker-compose ps $service | grep -q "Up"; then
        echo -e "${GREEN}✓ $service${NC} - Running"
    else
        echo -e "${RED}✗ $service${NC} - Not Running"
    fi
}

check_service "nginx" "80"
check_service "php74-fpm" "9000"
check_service "php81-fpm" "9000"
check_service "php83-fpm" "9000"
check_service "mysql8" "3306"
check_service "mongodb6" "27017"
check_service "redis7" "6379"
check_service "phpmyadmin" "80"
check_service "node14-build" ""
check_service "node18-build" ""
check_service "node20-build" ""

echo ""
echo -e "${GREEN}======================================"
echo "Resource Usage"
echo "======================================${NC}"

docker-compose stats --no-stream

echo ""
echo -e "${GREEN}View logs with: docker-compose logs -f [service_name]${NC}"
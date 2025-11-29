#!/bin/bash

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}======================================"
echo "Building Docker Images"
echo "======================================${NC}"

# Load environment
if [ ! -f .env ]; then
    echo -e "${RED}Error: .env file not found!${NC}"
    exit 1
fi

# Build all images
echo -e "${YELLOW}Building PHP 7.4...${NC}"
docker-compose build php74-fpm

echo -e "${YELLOW}Building PHP 8.1...${NC}"
docker-compose build php81-fpm

echo -e "${YELLOW}Building PHP 8.3...${NC}"
docker-compose build php83-fpm

echo -e "${YELLOW}Building Node 14...${NC}"
docker-compose build node14-build

echo -e "${YELLOW}Building Node 18...${NC}"
docker-compose build node18-build

echo -e "${YELLOW}Building Node 20...${NC}"
docker-compose build node20-build

echo -e "${YELLOW}Building MySQL 8...${NC}"
docker-compose build mysql8

echo -e "${YELLOW}Building MongoDB 6...${NC}"
docker-compose build mongodb6

echo -e "${YELLOW}Building Redis 7...${NC}"
docker-compose build redis7

echo -e "${YELLOW}Building Nginx...${NC}"
docker-compose build nginx

echo -e "${YELLOW}Building phpMyAdmin...${NC}"
docker-compose build phpmyadmin

echo -e "${GREEN}======================================"
echo "Build Complete!"
echo "======================================${NC}"
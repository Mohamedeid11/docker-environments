#!/bin/bash

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}======================================"
echo "Stopping Docker Containers"
echo "======================================${NC}"

docker-compose down

echo -e "${GREEN}All containers stopped!${NC}"
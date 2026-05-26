#!/bin/bash
# Script to the container state into a new image
set -e

# Configuration (matches your docker-compose.yml and .env)
CONTAINER_NAME="hsr_humble_docker"
NEW_IMAGE_NAME="docker-hsr_humble_docker:latest"
WS_DIR="/hsr_ws"

echo "======================================================"
echo "  HSR Docker Dependency Freezer"
echo "======================================================"

if [ ! "$(docker ps -q -f name=^/${CONTAINER_NAME}$)" ]; then
    echo "Error: Container '$CONTAINER_NAME' is not running."
    echo "Please start your workspace first:"
    echo "  docker compose -f docker/docker-compose.yml up -d"
    exit 1
fi


echo "-> [2/2] Freezing state to image: $NEW_IMAGE_NAME..."
docker commit "$CONTAINER_NAME" "$NEW_IMAGE_NAME"

echo "======================================================"
echo "  SUCCESS: Image '$NEW_IMAGE_NAME' created!"
echo "======================================================"
echo ""
echo "To use this image automatically in the future, update"
echo "your 'docker/docker-compose.yml' like this:"
echo ""
echo "services:"
echo "  hsr_humble_docker:"
echo "    image: $NEW_IMAGE_NAME"
echo "    # build: ... (comment out the build section)"
echo ""

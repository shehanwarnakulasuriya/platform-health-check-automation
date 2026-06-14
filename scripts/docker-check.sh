#!/bin/bash

echo "===== Docker Health Check ====="
echo ""

echo "Running containers:"
docker ps

echo ""
echo "All containers:"
docker ps -a

echo ""
echo "Docker images:"
docker images

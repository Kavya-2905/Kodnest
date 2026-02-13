#!/usr/bin/env bash
# Reset local stack: down then up
set -e
cd "$(dirname "$0")/../.."
docker-compose -f docker-compose.local.yml down
docker-compose -f docker-compose.local.yml up -d

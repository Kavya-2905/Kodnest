#!/usr/bin/env bash
# Stop local stack
set -e
cd "$(dirname "$0")/../.."
docker-compose -f docker-compose.local.yml down

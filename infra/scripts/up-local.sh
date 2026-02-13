#!/usr/bin/env bash
# Start local stack: Postgres, Redis, Mailpit
set -e
cd "$(dirname "$0")/../.."
docker-compose -f docker-compose.local.yml up -d

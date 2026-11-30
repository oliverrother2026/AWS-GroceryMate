#!/bin/sh
set -eu

echo "Starting GroceryMate database initialization"

psql -X \
  --no-password \
  --set=ON_ERROR_STOP=1 \
  --single-transaction \
  -c '\getenv app_password APP_DB_PASSWORD' \
  -f /seed/seed.sql \
  -f /seed/permissions.sql

echo "Database initialization completed successfully"

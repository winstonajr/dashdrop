#!/bin/sh
set -eu

mkdir -p /app/data/uploads

if [ ! -f /app/data/dashdrop.db ]; then
  sqlite3 /app/data/dashdrop.db < /app/migrations/000001_create_files_table.up.sql
fi

ln -sf /app/data/dashdrop.db /app/dashdrop.db
rm -rf /app/uploads
ln -sf /app/data/uploads /app/uploads

chown -R dashdrop:dashdrop /app/data

exec su-exec dashdrop "$@"

#!/bin/bash

set -e

echo "Creating replication slot..."

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    SELECT pg_create_physical_replication_slot('standby_slot');
EOSQL

echo "Replication slot created successfully!"

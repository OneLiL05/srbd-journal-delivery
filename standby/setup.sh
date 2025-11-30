#!/bin/bash

set -e

echo "Waiting for primary database to be ready..."
until PGPASSWORD=postgres pg_isready -h primary-postgres -p 5432 -U postgres; do
  sleep 2
done

echo "Primary database is ready. Setting up standby..."

rm -rf ${PGDATA}/*

PGPASSWORD=postgres pg_basebackup -h primary-postgres -D ${PGDATA} -U postgres -v -P -X stream -c fast

touch ${PGDATA}/standby.signal

cat >> ${PGDATA}/postgresql.auto.conf <<EOF
primary_conninfo = 'host=primary-postgres port=5432 user=postgres password=postgres application_name=standby1'
primary_slot_name = 'standby_slot'
restore_command = 'cp /var/lib/postgresql/archive/%f %p'
archive_cleanup_command = 'pg_archivecleanup /var/lib/postgresql/archive %r'
hot_standby = on
wal_retrieve_retry_interval = 5s
EOF

cat >> ${PGDATA}/postgresql.conf <<EOF
hot_standby = on
max_standby_streaming_delay = 30s
wal_receiver_status_interval = 10s
hot_standby_feedback = on
EOF

echo "Standby setup completed"

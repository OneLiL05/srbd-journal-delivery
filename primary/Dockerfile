FROM postgres:17

COPY primary/postgresql.conf /etc/postgresql/postgresql.conf
COPY primary/pg_hba.conf /etc/postgresql/pg_hba.conf
COPY seed.sql /docker-entrypoint-initdb.d/seed.sql
COPY primary/setup.sh /docker-entrypoint-initdb.d/setup.sh

ENV POSTGRES_INITDB_ARGS="-c config_file=/etc/postgresql/postgresql.conf"

RUN mkdir -p /var/lib/postgresql/archive && \
  chown -R postgres:postgres /var/lib/postgresql/archive && \
  chmod +x /docker-entrypoint-initdb.d/setup.sh

CMD ["postgres", "-c", "config_file=/etc/postgresql/postgresql.conf", "-c", "hba_file=/etc/postgresql/pg_hba.conf"]

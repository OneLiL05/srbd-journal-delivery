FROM postgres:17

COPY setup.sh /usr/local/bin/setup.sh

RUN chmod +x /usr/local/bin/setup.sh && \
    mkdir -p /var/lib/postgresql/archive && \
    chown -R postgres:postgres /var/lib/postgresql/archive

USER postgres

CMD ["/bin/bash", "-c", "/usr/local/bin/setup.sh && exec postgres"]

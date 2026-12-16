FROM mongo:8.0.3 AS production-stage
COPY --chmod=0777 ../../fixtures/initial-seed/initial-db-seed.sh /docker-entrypoint-initdb.d/initial-db-seed.sh
COPY ../../fixtures/initial-seed/ /tmp/fixtures/initial-seed/

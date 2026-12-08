#!/bin/bash
set -e

psql -v ON_ERROR_STOP=1 \
  -v radarbe_password="$RADARBE_DB_PASSWORD" \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
CREATE USER radarbe PASSWORD :'radarbe_password';
CREATE DATABASE radarbe OWNER radarbe;
REVOKE CONNECT ON DATABASE radarbe FROM PUBLIC;
SQL

psql -v ON_ERROR_STOP=1 \
  -v cve_ingestor_password="$CVE_INGESTOR_DB_PASSWORD" \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
CREATE USER cve_ingestor PASSWORD :'cve_ingestor_password';
CREATE DATABASE cve_ingestor OWNER cve_ingestor;
REVOKE CONNECT ON DATABASE cve_ingestor FROM PUBLIC;
SQL

psql -v ON_ERROR_STOP=1 \
  -v keycloak_password="$KEYCLOAK_DB_PASSWORD" \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
CREATE USER keycloak PASSWORD :'keycloak_password';
CREATE DATABASE keycloak OWNER keycloak;
REVOKE CONNECT ON DATABASE keycloak FROM PUBLIC;
SQL
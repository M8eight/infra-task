#!/bin/bash
set -e

create_db() {
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
    -v db="$1" -v usr="$2" -v pwd="$3" <<'EOSQL'
CREATE USER :"usr" WITH PASSWORD :'pwd';
CREATE DATABASE :"db" OWNER :"usr";
GRANT CONNECT ON DATABASE :"db" TO :"usr";
REVOKE CONNECT ON DATABASE :"db" FROM PUBLIC;
EOSQL
}

create_db converter_db         converter_user         "$CONVERTER_DB_PASSWORD"
create_db flow_manager_db      flow_manager_user      "$FLOW_MANAGER_DB_PASSWORD"
create_db keycloak_db          keycloak_user          "$KEYCLOAK_DB_PASSWORD"
create_db subscription_db      subscription_user      "$SUBSCRIPTION_DB_PASSWORD"
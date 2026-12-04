#!/usr/bin/env bash
# Demo-setup: maakt .env (eenmalig, interne secrets willekeurig) en start de stack.
# Infrahub maakt bij de eerste start zelf user admin/admin aan.
set -euo pipefail
cd "$(dirname "$0")"
uuid() { uuidgen | tr '[:upper:]' '[:lower:]'; }
rnd()  { openssl rand -hex 16; }

if [[ ! -f .env ]]; then
  sed -e "s/^INFRAHUB_INITIAL_ADMIN_TOKEN=.*/INFRAHUB_INITIAL_ADMIN_TOKEN=$(uuid)/" \
      -e "s/^INFRAHUB_INITIAL_AGENT_TOKEN=.*/INFRAHUB_INITIAL_AGENT_TOKEN=$(uuid)/" \
      -e "s/^INFRAHUB_SECURITY_SECRET_KEY=.*/INFRAHUB_SECURITY_SECRET_KEY=$(uuid)/" \
      -e "s/^INFRAHUB_DB_PASSWORD=.*/INFRAHUB_DB_PASSWORD=$(rnd)/" \
      -e "s/^INFRAHUB_BROKER_PASSWORD=.*/INFRAHUB_BROKER_PASSWORD=$(rnd)/" \
      -e "s/^INFRAHUB_TASKMANAGER_DB_PASSWORD=.*/INFRAHUB_TASKMANAGER_DB_PASSWORD=$(rnd)/" \
      .env.example > .env
  chmod 600 .env
  echo ".env aangemaakt"
fi

docker compose up -d --wait --wait-timeout 600
echo "Infrahub: https://infrahub-server.infrahub.orb.local  of  http://localhost:8001  (admin / admin)"

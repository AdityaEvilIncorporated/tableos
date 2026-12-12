#!/bin/bash
# Local acceptance run per docs/RUNTIME.md: fresh DB "app", migrate, seed, build, start, run playwright.
# One-time setup: service postgresql start; postgres password "postgres"; role tableos_app/tableos_app (LOGIN NOSUPERUSER NOBYPASSRLS).
# usage: scripts/local-accept.sh [playwright filter...]   NOBUILD=1 to skip build
set -e
cd "$(dirname "$0")/.."
source "$(dirname "$0")/local-env.sh"
PGPASSWORD=postgres psql -q -h 127.0.0.1 -U postgres -c "DROP DATABASE IF EXISTS $DB WITH (FORCE)" -c "CREATE DATABASE $DB" postgres
PGPASSWORD=postgres psql -q -h 127.0.0.1 -U postgres -d $DB -c "CREATE SCHEMA IF NOT EXISTS app; GRANT CONNECT ON DATABASE $DB TO tableos_app; GRANT USAGE ON SCHEMA app TO tableos_app; ALTER DEFAULT PRIVILEGES IN SCHEMA app GRANT SELECT,INSERT,UPDATE,DELETE ON TABLES TO tableos_app; ALTER DEFAULT PRIVILEGES IN SCHEMA app GRANT USAGE,SELECT ON SEQUENCES TO tableos_app; ALTER DEFAULT PRIVILEGES IN SCHEMA app GRANT EXECUTE ON FUNCTIONS TO tableos_app;"
npm run -s db:migrate >/tmp/migrate.log 2>&1 || { cat /tmp/migrate.log; exit 1; }
npm run -s db:seed >/tmp/seed.log 2>&1 || { cat /tmp/seed.log; exit 1; }
[ -n "$NOBUILD" ] || npm run -s build >/tmp/build.log 2>&1 || { tail -30 /tmp/build.log; exit 1; }
node dist/server/index.js >/tmp/server.log 2>&1 &
SP=$!
trap "kill $SP 2>/dev/null" EXIT
for i in $(seq 60); do curl -sf http://127.0.0.1:$PORT/health >/dev/null && curl -sf http://localhost:$PORT/health >/dev/null && break; sleep 0.5; done
npx playwright test -c scripts/playwright.local.config.ts --reporter=line "$@" || { echo "--- server log tail"; tail -20 /tmp/server.log; exit 1; }

# source me
export PORT=${PORT:-3100} TZ=UTC NODE_ENV=test PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 ELECTRON_SKIP_BINARY_DOWNLOAD=1
export DB=${DB:-app}
export DATABASE_URL=postgres://postgres:postgres@127.0.0.1:5432/$DB ADMIN_DATABASE_URL=postgres://postgres:postgres@127.0.0.1:5432/$DB
export APP_DATABASE_URL=postgres://tableos_app:tableos_app@127.0.0.1:5432/$DB
export BETTER_AUTH_SECRET=$(openssl rand -hex 32) BETTER_AUTH_URL=http://localhost:$PORT

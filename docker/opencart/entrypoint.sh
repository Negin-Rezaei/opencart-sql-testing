#!/bin/sh
# Installs OpenCart on the first start only, then starts the web server.
set -e
cd /var/www/html

if ! grep -q DB_DATABASE config.php; then
  # The installer drops existing tables, so never run it on a database that has data.
  tables=$(php -r '
    $db = new mysqli(getenv("DB_HOST"), getenv("DB_USER"), getenv("DB_PASS"), getenv("DB_NAME"));
    echo $db->query("SHOW TABLES LIKE \"oc\\_%\"")->num_rows;')
  if [ "$tables" != "0" ]; then
    echo "Database already has $tables OpenCart tables; refusing to reinstall over them." >&2
    echo "To start again from zero (deletes all practice data): docker compose down -v" >&2
    exit 1
  fi

  su -s /bin/sh www-data -c 'php install/cli_install.php install \
    --username "$ADMIN_USER" --password "$ADMIN_PASS" --email "$ADMIN_EMAIL" \
    --http_server "$SHOP_URL" --language en-gb --db_driver mysqli \
    --db_hostname "$DB_HOST" --db_username "$DB_USER" --db_password "$DB_PASS" \
    --db_database "$DB_NAME" --db_port 3306 --db_prefix oc_'

  grep -q DB_DATABASE config.php || { echo "OpenCart install failed." >&2; exit 1; }
  rm -rf install
fi

exec docker-php-entrypoint "$@"

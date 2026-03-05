#!/bin/sh
set -e

mysql -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" <<SQL
UPDATE wp_options SET option_value='${WP_HOME:-http://localhost:8080}' WHERE option_name='home';
UPDATE wp_options SET option_value='${WP_SITEURL:-http://localhost:8080}' WHERE option_name='siteurl';
SQL

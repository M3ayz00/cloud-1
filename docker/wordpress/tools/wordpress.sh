#!/bin/bash
set -eu

WP_PATH=/var/www/wordpress
WP_CLI=/usr/local/bin/wp

mkdir -p "${WP_PATH}" /run/php
chown -R www-data:www-data "${WP_PATH}"
chmod 755 "${WP_PATH}"

if [ ! -x "${WP_CLI}" ]; then
    curl -fsSL -o /tmp/wp-cli.phar \
        https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
    chmod +x /tmp/wp-cli.phar
    mv /tmp/wp-cli.phar "${WP_CLI}"
fi

cd "${WP_PATH}"

echo "Waiting for MariaDB to be ready..."
until mysql -h "${WORDPRESS_DB_HOST}" \
            -u "${WORDPRESS_DB_USER}" \
            -p"${WORDPRESS_DB_PASSWORD}" \
            -e "SHOW DATABASES;" &>/dev/null; do
    echo "MariaDB is not ready yet..."
    sleep 5
done

if [ ! -f "${WP_PATH}/wp-config.php" ]; then
    echo "Installing WordPress..."
    wp core download --allow-root

    wp config create --allow-root \
        --dbname="${WORDPRESS_DB_NAME}" \
        --dbuser="${WORDPRESS_DB_USER}" \
        --dbpass="${WORDPRESS_DB_PASSWORD}" \
        --dbhost="${WORDPRESS_DB_HOST}"

    wp core install --allow-root \
        --url="${SITE_URL}" \
        --title="${SITE_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}"

    wp user create --allow-root \
        "${WP_USER}" "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASSWORD}" \
        --role=author

    chown -R www-data:www-data "${WP_PATH}"
else
    echo "WordPress already installed, skipping setup."
fi

exec php-fpm7.4 -F

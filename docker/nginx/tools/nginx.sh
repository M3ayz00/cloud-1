#!/bin/bash
set -eu

CERT=/etc/nginx/ssl/server.crt
CERT_KEY=/etc/nginx/ssl/server.key

if [ ! -f "${CERT}" ] || [ ! -f "${CERT_KEY}" ]; then
    mkdir -p /etc/nginx/ssl
    openssl req -x509 -nodes -days 365 \
        -newkey rsa:2048 \
        -keyout "${CERT_KEY}" \
        -out "${CERT}" \
        -subj "/CN=cloud1"
fi

mkdir -p /var/www/wordpress /var/run/nginx
chown -R www-data:www-data /var/www/wordpress

sed -e "s|__CERT__|${CERT}|g" \
    -e "s|__CERT_KEY__|${CERT_KEY}|g" \
    /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

exec nginx -g "daemon off;"

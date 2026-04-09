#!/bin/bash
set -e

WP_DIR=/var/www/html
mkdir -p $WP_DIR

echo "waiting for mariadb..."
while ! mysqladmin ping -h mariadb \
    -u ${MYSQL_USER} \
    -p${MYSQL_PASSWORD} \
    --silent 2>/dev/null; do
    sleep 2
done
echo "mariadb is ready!"

if [ ! -f "$WP_DIR/wp-config.php" ]; then

    wp core download \
        --path=$WP_DIR \
        --allow-root

    wp config create \
        --path=$WP_DIR \
        --dbname=${MYSQL_DATABASE} \
        --dbuser=${MYSQL_USER} \
        --dbpass=${MYSQL_PASSWORD} \
        --dbhost=mariadb:3306 \
        --allow-root

    wp core install \
        --path=$WP_DIR \
        --url=${WP_URL} \
        --title="${WP_TITLE}" \
        --admin_user=${WP_ADMIN_USER} \
        --admin_password=${WP_ADMIN_PASSWORD} \
        --admin_email=${WP_ADMIN_EMAIL} \
        --skip-email \
        --allow-root

    wp user create ${WP_USER} ${WP_USER_EMAIL} \
        --role=author \
        --user_pass=${WP_USER_PASSWORD} \
        --path=$WP_DIR \
        --allow-root

    # install and configure redis cache
    wp plugin install redis-cache \
        --activate \
        --path=$WP_DIR \
        --allow-root

    wp config set WP_REDIS_HOST redis \
        --path=$WP_DIR \
        --allow-root

    wp config set WP_REDIS_PORT 6379 \
        --raw \
        --path=$WP_DIR \
        --allow-root

    wp redis enable \
        --path=$WP_DIR \
        --allow-root

    echo "wordpress setup complete!"
fi

PHP_FPM=$(find /usr/sbin -name "php-fpm*" | head -1)

sed -i 's|listen = /run/php/php.*-fpm.sock|listen = 9000|g' \
    /etc/php/*/fpm/pool.d/www.conf

sed -i 's|;listen.owner = www-data|listen.owner = www-data|g' \
    /etc/php/*/fpm/pool.d/www.conf

sed -i 's|;listen.group = www-data|listen.group = www-data|g' \
    /etc/php/*/fpm/pool.d/www.conf

exec $PHP_FPM -F

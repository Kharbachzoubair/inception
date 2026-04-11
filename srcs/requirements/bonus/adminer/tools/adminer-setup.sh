#!/bin/bash
set -e

# get php version
PHP_VERSION=$(php -r "echo PHP_MAJOR_VERSION.'.'.PHP_MINOR_VERSION;")

# fix php-fpm pool config
cat > /etc/php/${PHP_VERSION}/fpm/pool.d/www.conf << 'POOL'
[www]
user = www-data
group = www-data
listen = 0.0.0.0:8080
listen.owner = www-data
listen.group = www-data
pm = dynamic
pm.max_children = 5
pm.start_servers = 2
pm.min_spare_servers = 1
pm.max_spare_servers = 3
POOL

# create required directories
mkdir -p /run/php
mkdir -p /var/www/html

# verify adminer exists
ls -la /var/www/html/adminer.php

PHP_FPM=$(find /usr/sbin -name "php-fpm*" | head -1)
echo "Starting $PHP_FPM..."

exec $PHP_FPM -F

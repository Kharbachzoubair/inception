#!/bin/bash
set -e

sed -i 's|listen = /run/php/php.*-fpm.sock|listen = 8080|g' \
    /etc/php/*/fpm/pool.d/www.conf

PHP_FPM=$(find /usr/sbin -name "php-fpm*" | head -1)

exec $PHP_FPM -F

#!/bin/bash
set -ex

# Initialize database if directory is empty
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# Start MariaDB in background to configure it
mysqld_safe --datadir=/var/lib/mysql &

# Wait for MariaDB to wake up
until mysqladmin ping --silent; do
    sleep 1
done

# Check if the root password has already been set
# If this fails, it means we can still log in without a password (fresh install)
if ! mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" status >/dev/null 2>&1; then
mysql -u root << EOF
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF
fi

# Shut down the background process safely
mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown

# Start MariaDB as PID 1 (Foreground)
exec mysqld_safe --user=mysql --bind-address=0.0.0.0
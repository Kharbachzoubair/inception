#!/bin/bash
set -e

echo "Starting MariaDB setup..."

# check if already initialized by looking for wordpress database files
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then

    echo "First time setup: Configuring database and users..."

    # initialize data directory
    mysql_install_db --user=mysql --datadir=/var/lib/mysql > /dev/null 2>&1

    # start mariadb temporarily
    mysqld_safe --skip-networking &
    MYSQL_PID=$!
    sleep 5

    # setup database and users
    mysql -u root << EOSQL
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOSQL

    echo "Database setup complete!"

    # shutdown temporary instance
    mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown
    sleep 3

else
    echo "Database already exists, skipping setup..."
fi

# start permanently as PID 1
exec mysqld_safe --user=mysql

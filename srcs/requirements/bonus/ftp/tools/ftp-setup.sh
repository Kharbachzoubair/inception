#!/bin/bash
set -e

# create ftp user
if ! id -u ${FTP_USER} > /dev/null 2>&1; then
    useradd -m -d /var/www/html ${FTP_USER}
    echo "${FTP_USER}:${FTP_PASSWORD}" | chpasswd
fi

# fix permissions
chown -R ${FTP_USER}:${FTP_USER} /var/www/html

mkdir -p /var/run/vsftpd/empty

exec vsftpd /etc/vsftpd.conf

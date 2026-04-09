FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Use -p to create the parent directory if it's missing
RUN mkdir -p /var/www/html && \
    wget -q https://www.adminer.org/latest.php -O /var/www/html/adminer.php

# Make sure the web user owns the file
RUN chown -R www-data:www-data /var/www/html

EXPOSE 8080

# Your setup script
COPY tools/adminer-setup.sh /usr/local/bin/adminer-setup.sh
RUN chmod +x /usr/local/bin/adminer-setup.sh

ENTRYPOINT ["/usr/local/bin/adminer-setup.sh"]
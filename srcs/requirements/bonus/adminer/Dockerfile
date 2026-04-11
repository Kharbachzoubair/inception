FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/html

RUN wget -q https://www.adminer.org/latest.php \
    -O /var/www/html/adminer.php

RUN chmod 755 /var/www/html/adminer.php

COPY tools/adminer-setup.sh /usr/local/bin/adminer-setup.sh
RUN chmod +x /usr/local/bin/adminer-setup.sh

EXPOSE 8080

ENTRYPOINT ["/usr/local/bin/adminer-setup.sh"]

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    nginx \
    && rm -rf /var/lib/apt/lists/*

COPY conf/website.conf /etc/nginx/sites-available/default
COPY tools/index.html /var/www/website/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

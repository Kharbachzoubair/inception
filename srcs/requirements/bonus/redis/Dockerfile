FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    redis-server \
    && rm -rf /var/lib/apt/lists/*

COPY conf/redis.conf /etc/redis/redis.conf
COPY tools/redis-setup.sh /usr/local/bin/redis-setup.sh
RUN chmod +x /usr/local/bin/redis-setup.sh

EXPOSE 6379

ENTRYPOINT ["/usr/local/bin/redis-setup.sh"]
CMD ["redis-server", "--protected-mode", "no"]

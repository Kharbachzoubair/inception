# DEV_DOC.md

## Developer Documentation

This document explains how developers can **set up, build, run, and manage** the project infrastructure.

---

# 1. Environment Setup

## Prerequisites

Before building the project, ensure the following tools are installed on your system:

* **Docker**
* **Docker Compose**
* **Make**
* **Linux environment** (native Linux or a Virtual Machine)

Verify the installation:

```bash
docker --version
docker compose version
make --version
```

Expected result: each command should return the installed version.

---

# 2. Domain Configuration

The project uses a local domain that must resolve to `127.0.0.1`.

Edit the hosts file:

```bash
sudo nano /etc/hosts
```

Add the following line:

```
127.0.0.1 <login>.42.fr
```

Example:

```
127.0.0.1 zkharbac.42.fr
```

This allows NGINX to serve the website through the configured domain.

---

# 3. Required Directories

Persistent data is stored on the host machine under:

```
/home/<login>/data/
```

Create the required directories:

```bash
mkdir -p /home/<login>/data/mariadb
mkdir -p /home/<login>/data/wordpress
mkdir -p /home/<login>/data/backups
```

These directories will store:

* database files
* WordPress content
* database backups

This ensures data **survives container restarts or removal**.

---

# 4. Environment Variables

Sensitive configuration values are stored in:

```
srcs/.env
```

This file contains credentials and configuration values for the services.

Example `.env` file:

```
DOMAIN_NAME=<login>.42.fr

MYSQL_DATABASE=wordpress
MYSQL_USER=wpuser
MYSQL_PASSWORD=strongpassword
MYSQL_ROOT_PASSWORD=rootpassword
MYSQL_HOST=mariadb

WORDPRESS_ADMIN_USER=manager
WORDPRESS_ADMIN_PASSWORD=adminpassword
WORDPRESS_ADMIN_EMAIL=admin@example.com

WORDPRESS_USER=wp_user
WORDPRESS_PASSWORD=userpassword
WORDPRESS_EMAIL=user@example.com

FTP_USER=ftpuser
FTP_PASSWORD=ftppassword
```

Important:

* Secrets are **not hardcoded in Dockerfiles**
* Docker Compose loads variables from `.env` automatically.

---

# 5. Project Services

The infrastructure is composed of several containers:

| Service         | Role                                            |
| --------------- | ----------------------------------------------- |
| **nginx**       | Reverse proxy and HTTPS entry point             |
| **wordpress**   | WordPress application running with PHP-FPM      |
| **mariadb**     | Database used by WordPress                      |
| **redis**       | WordPress object cache (bonus)                  |
| **ftp**         | FTP server for managing WordPress files (bonus) |
| **adminer**     | Web database management interface (bonus)       |
| **static-site** | Static website (bonus)                          | 
| **Portainer**   | Visual management UI for Docker containers      | 

All containers communicate through a **Docker bridge network**.

---

# 6. Build and Launch the Project

From the root of the repository run:

```bash
make
```

or

```bash
make up
```

This command will:

1. build all Docker images
2. create Docker volumes
3. create the Docker network
4. start all containers using Docker Compose

The infrastructure will then be accessible through:

```
https://<login>.42.fr
```

---

# 7. Stop the Project

To stop and remove running containers:

```bash
make down
```

Volumes and persistent data remain intact.

---

# 8. Rebuild the Project

To rebuild everything:

```bash
make re
```

This command:

1. stops containers
2. rebuilds images
3. restarts the infrastructure

---

# 9. Container Management

## List Running Containers

```bash
docker compose -f srcs/docker-compose.yml ps
```

---

## View Container Logs

```bash
docker compose -f srcs/docker-compose.yml logs <service>
```

Examples:

```bash
docker compose -f srcs/docker-compose.yml logs nginx
docker compose -f srcs/docker-compose.yml logs wordpress
docker compose -f srcs/docker-compose.yml logs mariadb
```

Logs are useful for debugging startup problems.

---

## Access a Container Shell

```bash
docker exec -it <container_name> sh
```

Example:

```bash
docker exec -it mariadb sh
```

This allows inspection of files or manual troubleshooting inside containers.

---

# 10. Volume Management

## List Docker Volumes

```bash
docker volume ls
```

---

## Inspect a Volume

```bash
docker volume inspect <volume_name>
```

Example:

```bash
docker volume inspect mariadb_data
```

# 12. Host Storage Location

All persistent data is stored on the host machine under:

```
/home/<login>/data/
```

Example:

```
/home/zkharbac/data/mariadb
/home/zkharbac/data/wordpress
/home/zkharbac/data/portainer
```

This allows:

* data persistence
* manual inspection
* easier backup or migration.

---

# 13. Network Architecture

All services communicate through the **`inception` Docker bridge network**.

Internal service ports:

| Service             | Port               |
| ------------------- | ------------------ |
| NGINX               | 443                |
| WordPress (PHP-FPM) | 9000               |
| MariaDB             | 3306               |
| Redis               | 6379               |
| Adminer             | 8080               |
| Static Website      | 80                 |
| FTP                 | 21 + passive ports |


All other services remain isolated inside the Docker network.

---

# 14. Cleaning the Environment

## Remove Containers

```bash
make down
```

Stops and removes containers.

---

## Full Cleanup

```bash
make fclean
```

This removes:

* containers
* images
* volumes
* persistent host data

Warning:

This operation **permanently deletes all stored data**.


# USER_DOC.md

# User Documentation

This document explains how a user or administrator can **run the project, access the services, and verify that the infrastructure is working correctly**.

---

# 1. Services Provided

This infrastructure deploys a complete **WordPress environment using Docker containers**.

The stack includes the following services:

| Service                    | Description                                 |
| -------------------------- | ------------------------------------------- |
| **NGINX**                  | HTTPS reverse proxy (public entry point)    |
| **WordPress + PHP-FPM**    | Dynamic website application                 |
| **MariaDB**                | Database used by WordPress                  |
| **Redis** (bonus)          | WordPress caching system                    |
| **Adminer** (bonus)        | Web interface for database management       |
| **FTP Server** (bonus)     | Remote access for uploading WordPress files |
| **Static Website** (bonus) | Simple static HTML site                     |
| **Portainer** (choice)     | Visual management UI for Docker containers  |

All services run in **separate Docker containers** connected through the internal **`inception_network` Docker network**.

---

# 2. Domain Configuration

Before starting the project, the domain must point to `127.0.0.1`.

Edit the hosts file:

```bash
sudo nano /etc/hosts
```

Add the following line:

```
127.0.0.1 zkharbac.42.fr
```

This allows your browser to access the website through the configured domain.

---

# 3. Start the Project

From the project root directory run:

```bash
make
```

or

```bash
make up
```

This command will:

* build Docker images
* create Docker volumes
* start all containers

---

# 4. Stop the Project

To stop and remove the running containers:

```bash
make down
```

Volumes and persistent data will remain stored.

---

# 5. Restart the Project

To rebuild and restart everything:

```bash
make re
```

This command stops the containers, rebuilds the images, and launches the infrastructure again.

---

# 6. Access the Website

Open a browser and visit:

```
127.0.0.1 zkharbac.42.fr
```

You should see the WordPress website served through **NGINX with HTTPS**.

---

# 7. Access the WordPress Administration Panel

Open:

```
127.0.0.1 zkharbac.42.fr/wp-admin
```

Log in using the administrator credentials defined in the `.env` file.

---

# 8. Access Adminer (Database Interface)

Adminer provides a web interface to inspect and manage the MariaDB database.

Open:

```
https://zkharbac.42.fr/adminer
```

Use the following connection settings:

| Setting  | Value                                 |
| -------- | ------------------------------------- |
| System   | MySQL                                 |
| Server   | `mariadb`                             |
| Username | value of `MYSQL_USER` from `.env`     |
| Password | value of `MYSQL_PASSWORD` from `.env` |
| Database | `wordpress`                           |

---

# 9. FTP Access (Bonus)

You can upload WordPress files using an FTP client.

Connection settings:

| Setting  | Value                             |
| -------- | --------------------------------- |
| Host     | localhost                         |
| User     | value of `FTP_USER` in `.env`     |
| Password | value of `FTP_PASSWORD` in `.env` |

Uploaded files appear inside the WordPress directory.

---

# 10. Location of Credentials

All credentials and sensitive configuration values are stored in:

```
srcs/.env
```

This file contains:

* database credentials
* WordPress administrator credentials
* FTP credentials

Passwords are **not hardcoded in Dockerfiles** for security reasons.

---

# 11. Verify That Services Are Running

To check if all services are running:

```bash
docker compose ps
```

or:

```bash
make ps
```

All containers should show the status **Up**.

---

# 12. Check Service Logs

Logs can be used to troubleshoot problems.

```bash
docker compose logs <service_name>
```

Examples:

```bash
docker compose logs nginx
docker compose logs wordpress
docker compose logs mariadb
```

---


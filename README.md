*This project has been created as part of the 42 curriculum by zkharbac.*

# Inception

## Description
This project sets up a small infrastructure using Docker Compose inside a Virtual Machine. It consists of multiple services including NGINX, WordPress, and MariaDB, all running in dedicated containers.

### Design Choices

#### Virtual Machines vs Docker
- Virtual Machines virtualize entire hardware including OS, making them heavy and slow to start
- Docker containers share the host OS kernel, making them lightweight and fast
- We use Docker for services and a VM as the required environment

#### Secrets vs Environment Variables
- Environment variables are visible in docker inspect and container environment
- Docker secrets are mounted as tmpfs files in /run/secrets, more secure
- We use .env for configuration and secrets files for sensitive data

#### Docker Network vs Host Network
- Host network gives container direct access to host networking (no isolation)
- Docker network creates isolated bridge network between containers
- We use bridge network for security and isolation

#### Docker Volumes vs Bind Mounts
- Bind mounts depend on host filesystem structure
- Named volumes are managed by Docker and more portable
- We use named volumes with specific host paths as required by subject

## Instructions

### Prerequisites
- Virtual Machine with Linux
- Docker and Docker Compose installed
- Make installed

### Installation
```bash
git clone https://github.com/zkharbac/inception
cd inception
make
```

### Usage
```bash
make        # start everything
make down   # stop everything
make clean  # stop and remove containers
make fclean # full reset
make re     # rebuild everything
make status # show running containers
make logs   # show logs
```

## Resources

### Documentation
- Docker official docs: https://docs.docker.com
- NGINX docs: https://nginx.org/en/docs
- WordPress CLI: https://wp-cli.org
- MariaDB docs: https://mariadb.com/kb/en

### AI Usage
AI was used to:
- Help understand Docker networking concepts
- Debug container startup issues
- Generate boilerplate configuration files
- All generated code was reviewed and tested personally

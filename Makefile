LOGIN = zkharbac
DATA_PATH = /home/$(LOGIN)/data
COMPOSE_FILE = srcs/docker-compose.yml

all: setup
	cd srcs && docker compose up -d --build

setup:
	sudo mkdir -p $(DATA_PATH)/wordpress
	sudo mkdir -p $(DATA_PATH)/mariadb
	sudo mkdir -p $(DATA_PATH)/portainer
	sudo chown -R $(LOGIN):$(LOGIN) $(DATA_PATH)

down:
	cd srcs && docker compose down

clean: down
	docker system prune -af
	sudo rm -rf $(DATA_PATH)/wordpress
	sudo rm -rf $(DATA_PATH)/mariadb
	sudo rm -rf $(DATA_PATH)/portainer

fclean: clean
	docker volume rm $$(docker volume ls -q) 2>/dev/null || true
	docker network rm $$(docker network ls -q) 2>/dev/null || true

re: fclean all

status:
	docker ps

logs:
	cd srcs && docker compose logs -f

.PHONY: all setup down clean fclean re status logs
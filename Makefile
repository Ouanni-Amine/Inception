DOCKER_COMPOSE=docker compose -f ./srcs/docker-compose.yml

all: up

up:
	@mkdir -p $(HOME)/data/WordPress/
	@mkdir -p $(HOME)/data/MariaDB/
	@$(DOCKER_COMPOSE) up -d --build

down:
	@$(DOCKER_COMPOSE) down

stop:
	@$(DOCKER_COMPOSE) stop

start:
	@$(DOCKER_COMPOSE) start

status:
	@$(DOCKER_COMPOSE) ps -a

clean:
	@$(DOCKER_COMPOSE) down -v --rmi all

fclean: clean
	@sudo rm -rf $(HOME)/data/WordPress/
	@sudo rm -rf $(HOME)/data/MariaDB/
	@docker buildx prune -f

re: clean up
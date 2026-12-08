COMPOSE = docker compose --env-file .env -f infra/docker-compose.yml
.PHONY: check up down

check:
	@$(COMPOSE) config --quiet && echo "docker compose file is valid"
up:
	@$(COMPOSE) up --build -d
down:
	@$(COMPOSE) down
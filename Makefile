DOCKER_COMPOSE_FILE=./docker/compose.yml
ENV_FILE=./.env
ENV_FILE_TEST=./.env.test.local

start-database:
	@echo "Starting database..."
	docker compose -f $(DOCKER_COMPOSE_FILE) --env-file $(ENV_FILE) up database -d
	@echo "Database is running"

stop-database:
	@echo "Stopping database..."
	docker compose -f $(DOCKER_COMPOSE_FILE) down database
	@echo "Database is stopped"

# Makefile for Docker Compose Environment Management

.PHONY: help dev prod stop clean logs build-dev build-prod restart-dev restart-prod ps

# Default target - shows help
help:
	@echo "========================================="
	@echo "Docker Compose Management Commands"
	@echo "========================================="
	@echo "make dev          - Start development environment"
	@echo "make prod         - Start production environment"
	@echo "make stop         - Stop all containers"
	@echo "make clean        - Stop containers and remove volumes"
	@echo "make logs         - View logs (all services)"
	@echo "make logs-f       - Follow logs in real-time"
	@echo "make build-dev    - Rebuild and start dev environment"
	@echo "make build-prod   - Rebuild and start prod environment"
	@echo "make restart-dev  - Restart development environment"
	@echo "make restart-prod - Restart production environment"
	@echo "make ps           - Show running containers"
	@echo "make shell-backend - Access backend container shell"
	@echo "make shell-frontend - Access frontend container shell"
	@echo "make shell-db     - Access PostgreSQL shell"
	@echo "========================================="

# Start development environment
dev:
	@echo "🚀 Starting development environment..."
	docker-compose --env-file .env.dev up -d
	@echo "✅ Development environment started!"
	@echo "Frontend: http://localhost:5500"
	@echo "Backend: http://localhost:5000"

# Start production environment
prod:
	@echo "🚀 Starting production environment..."
	docker-compose --env-file .env.prod up -d
	@echo "✅ Production environment started!"

# Stop all containers
stop:
	@echo "🛑 Stopping containers..."
	docker-compose down
	@echo "✅ Containers stopped!"

# Stop containers and remove volumes
clean:
	@echo "🧹 Cleaning up containers and volumes..."
	docker-compose down -v
	@echo "✅ Cleanup complete!"

# View logs
logs:
	docker-compose logs

# Follow logs in real-time
logs-f:
	docker-compose logs -f

# Rebuild and start development
build-dev:
	@echo "🔨 Rebuilding development environment..."
	docker-compose --env-file .env.dev up -d --build
	@echo "✅ Development environment rebuilt!"

# Rebuild and start production
build-prod:
	@echo "🔨 Rebuilding production environment..."
	docker-compose --env-file .env.prod up -d --build
	@echo "✅ Production environment rebuilt!"

# Restart development
restart-dev:
	@echo "🔄 Restarting development environment..."
	docker-compose --env-file .env.dev restart
	@echo "✅ Development environment restarted!"

# Restart production
restart-prod:
	@echo "🔄 Restarting production environment..."
	docker-compose --env-file .env.prod restart
	@echo "✅ Production environment restarted!"

# Show running containers
ps:
	docker-compose ps

# Access backend container shell
shell-backend:
	docker exec -it express-backend sh

# Access frontend container shell
shell-frontend:
	docker exec -it react-frontend sh

# Access PostgreSQL shell
shell-db:
	docker exec -it postgres-db psql -U admin -d monapp
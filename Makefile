.DEFAULT_GOAL := help
PROJECT_NAME ?= MyReactNativeApp

.PHONY: help init build up down logs shell clean

help:
	@echo "🐳 React Native Docker Commands:"
	@echo "  init           Initialize new React Native project"
	@echo "  build          Build Docker image"
	@echo "  up             Start development environment"
	@echo "  down           Stop containers"
	@echo "  shell          Open container shell"
	@echo "  logs           Show container logs"
	@echo "  clean          Clean Docker resources"
	@echo ""
	@echo "Usage: make init PROJECT_NAME=EcommerceApp"

init:
	@echo "🚀 Initializing React Native project: $(PROJECT_NAME)"
	@if [ -d "$(PROJECT_NAME)" ]; then \
		echo "❌ Directory $(PROJECT_NAME) already exists!"; \
		exit 1; \
	fi
	npx react-native init $(PROJECT_NAME) --template react-native-template-typescript
	cd $(PROJECT_NAME) && \
		cp ../Dockerfile . && \
		cp ../docker-compose.yml . && \
		cp ../.dockerignore . && \
		cp ../Makefile . && \
		mkdir -p scripts && \
		cp -r ../scripts/* scripts/ 2>/dev/null || true && \
		cp -r ../configs/* . 2>/dev/null || true
	@echo "✅ Project $(PROJECT_NAME) ready!"

build:
	@echo "🐳 Building Docker image for: $(PROJECT_NAME)"
	PROJECT_NAME=$(PROJECT_NAME) docker-compose build

up:
	@echo "🚀 Starting development environment"
	PROJECT_NAME=$(PROJECT_NAME) docker-compose up -d
	@echo "📱 Metro: http://localhost:8081"

down:
	PROJECT_NAME=$(PROJECT_NAME) docker-compose down

logs:
	PROJECT_NAME=$(PROJECT_NAME) docker-compose logs -f react-native-dev

shell:
	PROJECT_NAME=$(PROJECT_NAME) docker-compose exec react-native-dev bash

clean:
	PROJECT_NAME=$(PROJECT_NAME) docker-compose down -v
	docker system prune -f
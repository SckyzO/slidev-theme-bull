.PHONY: up up-dark up-light build export update down clean logs help

SLIDES_FILE ?= slides.md

.DEFAULT_GOAL := up

help: ## Affiche cette aide / Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

up: ## Lance la présentation → http://localhost:3030
	docker compose up -d dev

up-dark: ## Lance en mode sombre forcé
	COLOR_SCHEMA=dark docker compose up -d dev

up-light: ## Lance en mode clair forcé
	COLOR_SCHEMA=light docker compose up -d dev

build: ## Build la SPA statique dans ./dist
	docker compose run --rm --no-deps dev sh -c "npm run build"

export: ## Exporte PDF + PPTX dans ./output/
	SLIDES_FILE=$(SLIDES_FILE) docker compose --profile export run --rm export

update: ## Met à jour les dépendances npm (régénère package-lock.json)
	docker compose --profile update run --rm update-deps

down: ## Arrête les containers
	docker compose down

clean: ## Supprime les containers + volumes node_modules
	docker compose down -v

logs: ## Affiche les logs en temps réel
	docker compose logs -f dev

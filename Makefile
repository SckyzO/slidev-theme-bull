.PHONY: dev dev-bg build export update stop clean logs help

SLIDES_FILE ?= slides.md

help: ## Affiche cette aide / Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

dev: ## Démarre le serveur de présentation → http://localhost:3031
	docker compose up dev

dev-bg: ## Démarre en arrière-plan (detached)
	docker compose up -d dev

build: ## Build la SPA statique dans ./dist
	docker compose run --rm --no-deps dev sh -c "npm run build"

export: ## Exporte PDF + PPTX dans ./output/
	SLIDES_FILE=$(SLIDES_FILE) docker compose --profile export run --rm export

update: ## Met à jour les dépendances npm (régénère package-lock.json)
	docker compose --profile update run --rm update-deps

stop: ## Arrête les containers
	docker compose down

clean: ## Supprime les containers + volumes node_modules
	docker compose down -v

logs: ## Affiche les logs en temps réel
	docker compose logs -f dev

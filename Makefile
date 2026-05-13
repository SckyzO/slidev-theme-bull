.PHONY: up up-dark up-light fun pro layouts rackscope ext build export update down clean logs help

SLIDES_FILE ?= slides.md

.DEFAULT_GOAL := up

help: ## Affiche cette aide
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

up: ## Lance slides.md → http://localhost:3030
	docker compose up -d slidev

up-dark: ## Lance en mode sombre forcé
	COLOR_SCHEMA=dark docker compose up -d slidev

up-light: ## Lance en mode clair forcé
	COLOR_SCHEMA=light docker compose up -d slidev

training: ## Lance training_monitoring_fr.md (formation monitoring JUPITER, fichier local gitignored)
	SLIDES_FILE=training_monitoring_fr.md docker compose up -d slidev

ext: ## Lance un fichier externe : EXT_FILE=/chemin/fichier.md make ext
	EXT_FILE=$(EXT_FILE) SLIDES_FILE=ext.md docker compose up -d slidev

fun: ## Lance examples/fun.md (démo Star Wars / Matrix / LOTR)
	SLIDES_FILE=examples/fun.md docker compose up -d slidev

pro: ## Lance examples/pro.md (démo tech / observabilité)
	SLIDES_FILE=examples/pro.md docker compose up -d slidev

layouts: ## Lance examples/layouts.md (référence complète des layouts)
	SLIDES_FILE=examples/layouts.md docker compose up -d slidev

rackscope: ## Lance rackscope.md (présentation Rackscope)
	SLIDES_FILE=rackscope.md docker compose up -d slidev

build: ## Build la SPA statique dans ./dist
	docker compose run --rm --no-deps slidev sh -c "npm run build"

export: ## Exporte PDF + PPTX dans ./output/  [EXT_FILE=/chemin/fichier.md make export]
	EXT_FILE=$(EXT_FILE) SLIDES_FILE=$(if $(EXT_FILE),ext.md,$(SLIDES_FILE)) docker compose --profile export run --rm --build export

update: ## Met à jour les dépendances npm (régénère package-lock.json)
	docker compose --profile update run --rm update-deps

down: ## Arrête les containers
	docker compose down

clean: ## Arrête les containers + supprime les volumes node_modules
	docker compose down -v

logs: ## Affiche les logs en temps réel
	docker compose logs -f slidev

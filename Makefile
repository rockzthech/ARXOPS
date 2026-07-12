.DEFAULT_GOAL := help

.PHONY: help bootstrap up down logs build test lint format-check migrate revision

help:
	@echo "ARXOPS engineering commands"
	@echo "  bootstrap    Copy .env.example to .env if it does not exist"
	@echo "  up           Start the complete local platform"
	@echo "  down         Stop local platform containers"
	@echo "  logs         Follow platform logs"
	@echo "  build        Build all service images"
	@echo "  test         Run backend and frontend tests in containers"
	@echo "  lint         Run static checks in containers"
	@echo "  format-check Verify backend formatting"
	@echo "  migrate      Apply database migrations"

bootstrap:
	@if [ ! -f .env ]; then cp .env.example .env; fi

up:
	docker compose up --build -d

down:
	docker compose down

logs:
	docker compose logs -f

build:
	docker compose build

test:
	docker compose run --rm backend pytest
	docker compose run --rm frontend npm run test

lint:
	docker compose run --rm backend ruff check .
	docker compose run --rm frontend npm run lint

format-check:
	docker compose run --rm backend ruff format --check .

migrate:
	docker compose run --rm backend alembic upgrade head

revision:
	@test -n "$(MESSAGE)" || (echo "Set MESSAGE='description'"; exit 1)
	docker compose run --rm backend alembic revision --autogenerate -m "$(MESSAGE)"

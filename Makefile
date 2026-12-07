SHELL := /bin/bash
.DEFAULT_GOAL := help

UV ?= uv
UV_RUN = $(UV) run
UV_SYNC_FLAGS = $(if $(wildcard uv.lock),--frozen)

.PHONY: help install lint format fix test

help:
	@echo "Targets:"
	@echo "  install  Sync dependencies and install pre-commit hooks"
	@echo "  lint     Check code with Ruff"
	@echo "  format   Format code with Ruff"
	@echo "  fix      Apply Ruff lint fixes"
	@echo "  test     Run pytest"

install:
	$(UV) sync $(UV_SYNC_FLAGS)
	$(UV) tool run pre-commit install --config ./.pre-commit-config.yaml

lint:
	$(UV_RUN) ruff check .

format:
	$(UV_RUN) ruff format .

fix:
	$(UV_RUN) ruff check --fix .

test:
	$(UV_RUN) pytest
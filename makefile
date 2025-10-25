SHELL := /bin/bash -euo pipefail
export ROOT_DIR := $(shell dirname $(realpath $(lastword $(MAKEFILE_LIST))))

export PROJECT ?= srfi_153

export USER_UID := $(shell id -u)
export USER_GID := $(shell id -g)

DOCKER_COMPOSE_FILE := ./compose.yaml

DOCKER_COMPOSE_CMD := docker compose

export GIT_SHORT_COMMIT := $(shell git rev-parse --short HEAD 2>/dev/null)$(shell git diff-index --quiet HEAD -- || echo '-dirty')

DOCKER_BUILD_ARGS = \
    --build-arg USER_UID='$(USER_UID)' \
    --build-arg USER_GID='$(USER_GID)' \
    --build-arg GIT_COMMIT='$(GIT_SHORT_COMMIT)' \
    --build-arg GIT_COMMIT_DATE='$(or $(shell git show -s --date=iso8601 --format=%ci), no_git)' \
    --build-arg PROJECT='$(PROJECT)' \
    --build-arg IMAGE_NAME='$(PROJECT)' \
    --build-arg BUILD_DATE='$(shell date --iso-8601=seconds)'

ifndef DOCKER_RUN_CMD
    DOCKER_RUN_CMD := /usr/bin/dumb-init -- bash
endif

SCHEME ?= chezscheme
AKKU ?= akku
AKKU_RUN ?= source .akku/env && $(SCHEME)

.PHONY: all dev up down run shell build deps check test format format_yaml format_json


all: dev check build test format

dev:
	cp -rf ./other/git/hooks/* ./.git/hooks/

up:
	$(DOCKER_COMPOSE_CMD) --file $(DOCKER_COMPOSE_FILE) up --detach

down:
	$(DOCKER_COMPOSE_CMD) --file $(DOCKER_COMPOSE_FILE) down --remove-orphans

run:
	$(DOCKER_COMPOSE_CMD) \
        --file $(DOCKER_COMPOSE_FILE) \
        run \
        --rm \
        srfi_153 \
        $(DOCKER_RUN_CMD)

build:
	$(DOCKER_COMPOSE_CMD) --file $(DOCKER_COMPOSE_FILE) build $(DOCKER_BUILD_ARGS)

deps:
	$(AKKU) update
	$(AKKU) lock
	$(AKKU) install

check: deps
	$(AKKU) exec -- $(SCHEME) --script $(ROOT_DIR)/tests/test-srfi-153.sps

test: test_local test_docker

test_local:
	$(AKKU_RUN) --script $(ROOT_DIR)/tests/test-srfi-153.sps

test_docker:
	DOCKER_RUN_CMD='bash -lc '"'"'set -euo pipefail; akku update && akku lock && akku install && akku exec -- chezscheme --script tests/test-srfi-153.sps'"'"' make run

format: format_yaml format_json

format_yaml:
	find $(ROOT_DIR) \( -iname '*.yml' -o -iname '*.yaml' -o -iname '.yamlfmt' \) -type f -print0 | xargs -0 -n 100 -- yamlfmt

format_json:
	find . -iname '*.json' -print0 | parallel --null --max-args 1 -- 'python3 -m json.tool --sort-keys {} | sponge {}'

#  --- }}}

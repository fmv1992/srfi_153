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
AKKU ?= cd ./srfi_153 && akku
AKKU_RUN ?= cd ./srfi_153 && .akku/env $(SCHEME)

.PHONY: all dev up down run shell build deps check test format format_yaml format_json

# Core actions. --- {{{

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

shell:
	$(AKKU_RUN)

build:
	$(DOCKER_COMPOSE_CMD) --file $(DOCKER_COMPOSE_FILE) build $(DOCKER_BUILD_ARGS)

deps:
	$(AKKU) update
	$(AKKU) add chez-srfi
	$(AKKU) lock
	$(AKKU) install

check: deps
	$(AKKU_RUN) --script $(ROOT_DIR)/srfi_153/tests/test-srfi-153.sps

test: test_local test_docker

test_local:
	find $(ROOT_DIR)/srfi_153/tests -type f -iname '*.sps' -print0 \
        | sort --zero-terminated \
        | parallel \
            --no-run-if-empty \
            --no-run-if-empty \
            --null \
            --group \
            --keep-order \
            --halt never \
            --jobs $$(nproc) \
            --max-args 1 \
            -- \
            ' \
            echo "-------------------------------------------------------------------------------" ; \
            $(AKKU_RUN) --script {} 2>&1 ; \
            exit_code="$$?" ; \
            if (( 0 != $$exit_code )); then echo {} | colorize --color red ; fi ; \
            echo "-------------------------------------------------------------------------------" ; \
            exit "$${exit_code}" \
            '

test_docker:
	DOCKER_RUN_CMD='bash -lc '"'"'set -euo pipefail; akku update && akku lock && akku install && $(AKKU_RUN) --script srfi_153/tests/test-srfi-153.sps'"'"' ' make run

format: format_yaml format_json format_scheme

format_yaml:
	find $(ROOT_DIR) \( -iname '*.yml' -o -iname '*.yaml' -o -iname '.yamlfmt' \) -type f -print0 | xargs -0 -n 100 -- yamlfmt

format_json:
	find . -iname '*.json' -print0 | parallel --null --max-args 1 -- 'python3 -m json.tool --sort-keys {} | sponge {}'

format_scheme:
	@find . -type f \( -iname '*.scm' -o -iname '*.ss' -o -iname '*.sls' -o -iname '*.sps' -o -iname '*.sch' -o -iname '*.rkt' \) -print0 \
        | grep --null --null-data --extended-regexp --invert-match 'akku' \
        | parallel \
            --no-run-if-empty \
            --null \
            --group \
            --keep-order \
            --jobs $$(nproc) \
            --max-args 1 \
            -- \
            ' \
            cljfmt fix \
                --align-form-columns=false \
                --align-map-columns=false \
                --ansi=true \
                --indentation=true \
                --indent-line-comments=false \
                --insert-missing-whitespace=true \
                --parallel=false \
                --remove-consecutive-blank-lines=true \
                --remove-multiple-non-indenting-spaces=false \
                --remove-surrounding-whitespace=true \
                --remove-trailing-whitespace=true \
                --sort-ns-references=false \
                --split-keypairs-over-multiple-lines=false \
                --function-arguments-indentation=community \
                {} \
            '

#  --- }}}

# `documenta` actions. --- {{{

# --- Documentá --------------------------------------------------------------

# Location helpers
GUILE_SRC_DIR       := $(ROOT_DIR)/srfi_153
AKKU_LIB_DIR        := $(GUILE_SRC_DIR)/.akku/lib
DOCUMENTA_WRAPPER   := $(GUILE_SRC_DIR)/guile-srfi-153.scm
DOCUMENTA_DEST      := $(ROOT_DIR)/doc/api

.PHONY: documenta documenta-clean

documenta:
	mkdir -p "$(DOCUMENTA_DEST)"
	# Make Guile see your sources + vendored Akku deps
	env GUILE_LOAD_PATH="$(GUILE_SRC_DIR):$(AKKU_LIB_DIR):$(ROOT_DIR):$${GUILE_LOAD_PATH}" \
	 GUILE_LOAD_COMPILED_PATH="$(AKKU_LIB_DIR):$${GUILE_LOAD_COMPILED_PATH}" \
	 LANG="$${LANG:-C.UTF-8}" \
	  documenta api "$(DOCUMENTA_WRAPPER)" --destination "$(DOCUMENTA_DEST)"
	echo "✓ API docs written to $(DOCUMENTA_DEST)"

documenta-clean:
	@rm -rf "$(DOCUMENTA_DEST)"

#  --- }}}

.FORCE:

# vim: set filetype=make fileformat=unix nowrap spell spelllang=en,cdenglish01: 

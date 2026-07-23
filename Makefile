.PHONY: help up down restart logs reload shell test stats

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

up: ## Start the HAProxy stack
	docker compose up -d

down: ## Stop the HAProxy stack
	docker compose down

restart: ## Recreate and restart the stack
	docker compose up -d --force-recreate

logs: ## Follow HAProxy logs
	docker compose logs -f haproxy

reload: ## Graceful reload (applies config changes without dropping connections)
	docker compose kill -s HUP haproxy

shell: ## Open a shell inside the HAProxy container
	docker compose exec haproxy /bin/bash

test: ## Validate HAProxy config syntax
	docker compose exec haproxy haproxy -c -f /usr/local/etc/haproxy/haproxy.cfg

stats: ## Live container resource usage
	docker stats haproxy haproxy-httpbin

.PHONY: up down bash logs stop build composer-install test

up:
	docker compose up -d

down:
	docker compose down --remove-orphans

bash:
	docker compose exec php-fpm bash

logs:
	docker compose logs -f

stop:
	docker compose stop

build:
	docker compose build --no-cache

composer-install:
	docker compose exec php-fpm composer install

test:
    @echo "No tests yet..."
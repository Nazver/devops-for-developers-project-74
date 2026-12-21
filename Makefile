setup:
	cp -n .env.example .env
	docker compose run --rm app make setup

start:
	docker compose up

down:
	docker compose down

ci:
	cp -n .env.example .env
	@docker compose -p blog-test -f docker-compose.yml up --build --abort-on-container-exit --exit-code-from app; status=$$?; docker compose -p blog-test -f docker-compose.yml down -v; exit $$status

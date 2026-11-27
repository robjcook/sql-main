# Thin wrappers around docker compose. psql runs inside the container, so no
# local Postgres install is needed.
PSQL = docker compose exec -T db psql -U postgres -d bookmarks -v ON_ERROR_STOP=1

.PHONY: up down reset psql phase1 bulk

up:      ## start Postgres and wait until it is healthy
	docker compose up -d --wait

down:    ## stop Postgres (data is kept)
	docker compose down

reset:   ## wipe the volume and re-run db/init/*.sql from scratch
	docker compose down -v
	docker compose up -d --wait

psql:    ## interactive psql shell (use `docker compose exec` directly for a TTY)
	docker compose exec db psql -U postgres -d bookmarks

phase1:  ## run every Phase 1 query in order
	@for f in queries/phase-1/*.sql; do echo "\n=== $$f ==="; $(PSQL) -f - < $$f; done

bulk:    ## add 1,000 synthetic bookmarks
	$(PSQL) -f - < scripts/bulk_bookmarks.sql

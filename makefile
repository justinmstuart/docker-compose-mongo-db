start:
	docker compose up -d

stop:
	docker compose stop

down:
	docker compose down

clean:
	$(MAKE) down && rm -rf ./db-data

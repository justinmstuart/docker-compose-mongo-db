# Docker Compose MongoDB

![Docker](https://img.shields.io/badge/docker-blue?logo=docker&logoColor=white)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)


This project uses Docker Compose to set up a MongoDB database.

## Prerequisites

- Docker
- Docker Compose (v2, using `docker compose`)

## Makefile Commands

### `make start`
Start the Docker container in the background.

### `make stop`
Stops the Docker container.

### `make down`
Removes the Docker containers.

### `make clean`
Removes docker container and deletes the db-data directory.

## Connecting to DB

Host name/address: 127.0.0.1
Port: 27017

## .env

Create `.env` file in root of project.

```env
# Docker Container
MONGO_CONTAINER_NAME=your_container_name

# DB
MONGO_INITDB_ROOT_USERNAME=your_username
MONGO_INITDB_ROOT_PASSWORD=your_password
```

## Maintenance

Dependabot is configured in `.github/dependabot.yml` for GitHub Actions updates and Docker Compose image tags. It opens weekly version-update PRs for the MongoDB image pinned in `docker-compose.yml` (`mongo:8.0`). Dependabot does not support security updates for the `docker-compose` ecosystem, so watch MongoDB security advisories and bump the pinned tag manually when a security release requires it. Verify any image change with `make clean && make start` and a query against the seeded `test_db.users` collection.

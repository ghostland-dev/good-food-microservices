# Getting started

## Requirements

- Docker with Compose v2
- About 4 GB of free memory for the full stack

## Run everything

```bash
git clone https://github.com/ghostland-dev/good-food-microservices.git
cd good-food-microservices
cp .env.example .env
docker compose up --build
```

`.env` holds the database and RabbitMQ credentials:

| Variable | Used by |
|----------|---------|
| `CLIENT_DB_USER`, `CLIENT_DB_PASSWORD`, `CLIENT_DB_NAME` | `client-db`, `client-service` |
| `FRANCHISE_DB_USER`, `FRANCHISE_DB_PASSWORD`, `FRANCHISE_DB_NAME` | `franchise-db`, `franchise-service` |
| `RABBITMQ_USER`, `RABBITMQ_PASSWORD` | `rabbitmq`, `catalogue-service` |

## Endpoints

Everything goes through the gateway on port 8000.

| URL | Service |
|-----|---------|
| http://localhost:8000 | Web app |
| http://localhost:8000/api/client/customers | Client service |
| http://localhost:8000/api/franchise/api/franchise | Franchise service |
| http://localhost:8000/api/franchise/ | Franchise service Swagger UI |
| http://localhost:8000/api/catalogue/ | Catalogue service (HTTP health) |
| http://localhost:8000/rabbitmq/ | RabbitMQ management UI |

```bash
curl -X POST http://localhost:8000/api/franchise/api/franchise \
  -H 'Content-Type: application/json' \
  -d '{"name":"Good Food Rouen","address":"1 place du Vieux-Marché, Rouen","owner":"Jane Doe"}'

curl http://localhost:8000/api/franchise/api/franchise
```

## Optional tools

Adminer, a web database client, is in the `tools` profile:

```bash
docker compose --profile tools up -d adminer   # http://localhost:8080
```

## Work on one service

Each service folder has its own README with local development commands:

- `app-web/README.md`
- `catalogue-service/README.md`
- `client-service/README.md`
- `franchise-service/README.md`

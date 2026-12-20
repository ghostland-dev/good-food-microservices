# Client service

Express + TypeORM microservice that manages Good Food customers, their addresses and roles, stored in PostgreSQL. Part of the [Good Food platform](../README.md).

## Endpoints

Through the gateway, prefix each path with `/api/client`.

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/customers` | List customers |
| `GET` | `/customers/:id` | Get a customer |
| `POST` | `/customers` | Create a customer |
| `PUT` | `/customers/:id` | Update a customer |
| `DELETE` | `/customers/:id` | Delete a customer |
| `GET`, `POST` | `/addresses` | List or create addresses |
| `GET`, `PUT`, `DELETE` | `/addresses/:id` | Read, update or delete an address |
| `GET`, `POST` | `/roles` | List or create roles |
| `GET`, `PUT`, `DELETE` | `/roles/:id` | Read, update or delete a role |

Request bodies are validated with class-validator DTOs.

## Run locally

```bash
cp .env.example .env   # DATABASE_HOST, DATABASE_PORT, DATABASE_USER, DATABASE_PASSWORD, DATABASE_NAME, PORT
npm ci
npm run dev            # http://localhost:3000
```

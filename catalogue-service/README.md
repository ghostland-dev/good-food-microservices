# Catalogue service

NestJS microservice for restaurants, menus and products. Part of the [Good Food platform](../README.md).

It runs as a hybrid application: an HTTP server on port 3000, plus a RabbitMQ consumer on the `catalogue_queue` queue. Other services call it with message patterns.

| Message pattern | Payload |
|-----------------|---------|
| `createRestaurant`, `findAllRestaurants`, `findOneRestaurant`, `updateRestaurant`, `removeRestaurant` | Restaurant DTO or id |
| `createMenu`, `findAllMenus`, `findOneMenu`, `updateMenu`, `removeMenu` | Menu DTO or id |
| `createProduct`, `findAllProducts`, `findOneProduct`, `updateProduct`, `removeProduct` | Product DTO or id |

> **Status:** the message handlers and DTOs are in place, but the services still return placeholder responses. The MongoDB data model is defined in `prisma/schema.prisma` and is not wired in yet.

## Run locally

```bash
cp .env.example .env   # RabbitMQ and MongoDB settings
npm ci
npm run start:dev
npm test
```

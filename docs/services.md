# Services

## Client service

Express + TypeORM on PostgreSQL. Gateway prefix: `/api/client`.

| Method | Path | Description |
|--------|------|-------------|
| `GET`, `POST` | `/customers` | List or create customers |
| `GET`, `PUT`, `DELETE` | `/customers/:id` | Read, update or delete a customer |
| `GET`, `POST` | `/addresses` | List or create addresses |
| `GET`, `PUT`, `DELETE` | `/addresses/:id` | Read, update or delete an address |
| `GET`, `POST` | `/roles` | List or create roles |
| `GET`, `PUT`, `DELETE` | `/roles/:id` | Read, update or delete a role |

Request bodies are validated with class-validator DTOs. A failed validation returns `400` with the list of errors.

## Franchise service

ASP.NET Core 8 Web API, EF Core on PostgreSQL. Gateway prefix: `/api/franchise`.

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/api/franchise` | List franchises |
| `GET` | `/api/franchise/{id}` | Get a franchise |
| `POST` | `/api/franchise` | Create a franchise |
| `PUT` | `/api/franchise/{id}` | Update a franchise |
| `DELETE` | `/api/franchise/{id}` | Delete a franchise |

A franchise has `id`, `name`, `address` and `owner`. Swagger UI is served at the service root (`/api/franchise/` through the gateway).

The solution follows a layered structure: `Franchise.API` (controllers), `Franchise.Services` (business logic), `Franchise.Data` (DbContext and migrations), `Franchise.Domain` (entities).

## Catalogue service

NestJS hybrid application: HTTP on port 3000 and a RabbitMQ consumer on `catalogue_queue`.

| Message pattern | Purpose |
|-----------------|---------|
| `createRestaurant`, `findAllRestaurants`, `findOneRestaurant`, `updateRestaurant`, `removeRestaurant` | Restaurants |
| `createMenu`, `findAllMenus`, `findOneMenu`, `updateMenu`, `removeMenu` | Menus |
| `createProduct`, `findAllProducts`, `findOneProduct`, `updateProduct`, `removeProduct` | Products |

!!! info "Work in progress"
    Handlers and DTOs exist, but the services still return placeholder responses. The MongoDB model (`Restaurant`, `Menu`, `Product`) is defined in `prisma/schema.prisma` and not wired in yet.

## Web app

React 18, Vite, TypeScript and Tailwind CSS, served by nginx. Pages: home, menu, cart, account, sign-in, password reset and reservation. The interface is in French; the pages are static mock-ups for now.

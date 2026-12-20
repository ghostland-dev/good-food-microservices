# Architecture

```mermaid
flowchart LR
    U[Browser] --> G[API gateway<br/>nginx]
    G -->|/| W[app-web<br/>React + nginx]
    G -->|/api/catalogue| C[catalogue-service<br/>NestJS]
    G -->|/api/client| CL[client-service<br/>Express]
    G -->|/api/franchise| F[franchise-service<br/>ASP.NET Core 8]
    G -->|/rabbitmq| R
    C <-->|AMQP, catalogue_queue| R[(RabbitMQ)]
    C --> M[(MongoDB<br/>replica set)]
    CL --> P1[(PostgreSQL<br/>client-db)]
    F --> P2[(PostgreSQL<br/>franchise-db)]
```

## Principles

- **Database per service.** Each service owns its data store and no service reads another's database.
- **Single entry point.** The nginx gateway is the only container that publishes a port. It strips the `/api/<service>` prefix before forwarding.
- **Synchronous and asynchronous calls.** Public reads and writes go over HTTP. The catalogue service also consumes request/response messages from RabbitMQ (`@MessagePattern`).
- **Containers everywhere.** Every service has a multi-stage Dockerfile, and the same images run in Compose and in Kubernetes.

## Data stores

| Store | Image | Owner | Notes |
|-------|-------|-------|-------|
| MongoDB | `mongo:7` | catalogue-service | Single-node replica set (`rs0`), because Prisma needs replica-set transactions |
| PostgreSQL | `postgres:16-alpine` | client-service | TypeORM `synchronize` creates the tables |
| PostgreSQL | `postgres:16-alpine` | franchise-service | EF Core migrations run at start-up |
| RabbitMQ | `rabbitmq:3.13-management` | catalogue-service | Queue `catalogue_queue` |

## Gateway routes

| Path | Upstream |
|------|----------|
| `/` | `app-web:80` |
| `/api/catalogue/` | `catalogue-service:3000` |
| `/api/client/` | `client-service:3000` |
| `/api/franchise/` | `franchise-service:8080` |
| `/rabbitmq/` | `rabbitmq:15672` |

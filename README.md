# Good Food

[![CI](https://github.com/ghostland-dev/good-food-microservices/actions/workflows/ci.yml/badge.svg)](https://github.com/ghostland-dev/good-food-microservices/actions/workflows/ci.yml)
[![Docs](https://github.com/ghostland-dev/good-food-microservices/actions/workflows/pages.yml/badge.svg)](https://ghostland-dev.github.io/good-food-microservices/)
![NestJS](https://img.shields.io/badge/NestJS-E0234E?logo=nestjs&logoColor=white)
![ASP.NET Core](https://img.shields.io/badge/ASP.NET_Core-8-512BD4?logo=dotnet&logoColor=white)
![RabbitMQ](https://img.shields.io/badge/RabbitMQ-FF6600?logo=rabbitmq&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?logo=terraform&logoColor=white)

A food ordering platform for a restaurant franchise, split into microservices. It was built as a **team project** to practise polyglot services, asynchronous messaging, containers, Kubernetes and infrastructure as code.

**Documentation:** https://ghostland-dev.github.io/good-food-microservices/

## Architecture

```mermaid
flowchart LR
    U[Browser] --> G[API gateway<br/>nginx :8000]
    G --> W[Web app<br/>React + Vite]
    G -->|/api/catalogue| C[Catalogue service<br/>NestJS]
    G -->|/api/client| CL[Client service<br/>Express + TypeORM]
    G -->|/api/franchise| F[Franchise service<br/>ASP.NET Core 8]
    C <-->|catalogue_queue| R[(RabbitMQ)]
    C --> M[(MongoDB)]
    CL --> P1[(PostgreSQL)]
    F --> P2[(PostgreSQL)]
```

| Service | Stack | Responsibility | Status |
|---------|-------|----------------|--------|
| `gateway` | nginx | Single entry point, routes `/api/*` to services | Working |
| `app-web` | React 18, Vite, TypeScript, Tailwind | Customer web app | UI mock-ups |
| `catalogue-service` | NestJS, RabbitMQ, Prisma (MongoDB) | Restaurants, menus, products | Scaffolded: message handlers, no persistence yet |
| `client-service` | Express, TypeORM, PostgreSQL | Customers, addresses, roles | Working CRUD API |
| `franchise-service` | ASP.NET Core 8, EF Core, PostgreSQL | Franchises | Working CRUD API, Swagger, migrations |

## Quick start

Requirements: Docker with Compose v2.

```bash
git clone https://github.com/ghostland-dev/good-food-microservices.git
cd good-food-microservices
cp .env.example .env    # change the passwords
docker compose up --build
```

| URL | Service |
|-----|---------|
| http://localhost:8000 | Web app |
| http://localhost:8000/api/client/customers | Client service |
| http://localhost:8000/api/franchise/api/franchise | Franchise service |
| http://localhost:8000/rabbitmq/ | RabbitMQ management |

## Repository layout

```text
app-web/              React web app
catalogue-service/    NestJS microservice (RabbitMQ consumer)
client-service/       Express + TypeORM microservice
franchise-service/    ASP.NET Core 8 solution (API, Services, Data, Domain)
gateway/              nginx API gateway
deploy/kubernetes/    Kubernetes manifests (namespaces goodfood and messaging)
deploy/terraform/     Azure infrastructure: AKS, ACR, Log Analytics
docker-compose.yml    full local stack
.github/workflows/    CI: checks, image builds, Trivy scan, GHCR publishing
docs/                 documentation site (MkDocs Material)
```

## CI/CD

On every push and pull request, GitHub Actions builds and checks only the services that changed (lint, build, tests, `dotnet build`). It then builds their Docker images, scans them with Trivy and, on `main`, pushes them to `ghcr.io/ghostland-dev/good-food-microservices/<service>`.

## Team project

Good Food was developed by a team of students. This repository is maintained by [Ismail Mouyahada](https://github.com/ghostland-dev), who worked on the DevOps side: containers, CI/CD, Kubernetes and Terraform.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

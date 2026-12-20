# Good Food

A food ordering platform for a restaurant franchise, split into microservices. Built as a **team project** to practise polyglot services, asynchronous messaging, containers, Kubernetes and infrastructure as code.

<div class="grid cards" markdown>

- **Polyglot services**

    NestJS, Express and ASP.NET Core 8, each with its own database.

- **Messaging**

    The catalogue service consumes RabbitMQ message patterns.

- **One entry point**

    An nginx gateway routes `/api/*` to the right service.

- **Infrastructure as code**

    Docker Compose locally, Kubernetes manifests and Terraform for Azure AKS.

</div>

## Project status

| Service | Status |
|---------|--------|
| Gateway | Working |
| Client service | Working CRUD API (customers, addresses, roles) |
| Franchise service | Working CRUD API with Swagger and automatic migrations |
| Catalogue service | Scaffolded: RabbitMQ handlers and DTOs, persistence not implemented |
| Web app | UI mock-ups, not yet connected to the APIs |

## Next steps

- [Getting started](getting-started.md): run the whole platform with one command.
- [Architecture](architecture.md): services, data stores and communication.
- [Services](services.md): endpoints and message patterns.
- [Deployment](deployment.md): Kubernetes and Terraform on Azure.
- [CI/CD](ci-cd.md): the GitHub Actions pipeline.

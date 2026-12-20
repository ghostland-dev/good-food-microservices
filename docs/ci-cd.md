# CI/CD

The pipeline is defined in `.github/workflows/ci.yml` and runs on every push to `main` and on every pull request.

```mermaid
flowchart LR
    A[changes<br/>which services changed?] --> B[node-checks<br/>app-web, catalogue, client]
    A --> C[dotnet-checks<br/>franchise]
    B --> D[images<br/>build, Trivy scan, push]
    C --> D
```

## Jobs

| Job | What it does |
|-----|--------------|
| `changes` | Uses `dorny/paths-filter` to list the services touched by the commit. Untouched services are skipped. |
| `node-checks` | `npm ci`, then lint and build (`app-web`), build and unit tests (`catalogue-service`), or build (`client-service`). |
| `dotnet-checks` | `dotnet build` of the franchise solution. |
| `images` | Builds each changed service's Docker image, scans it with Trivy for critical vulnerabilities and, on `main`, pushes it to GHCR. |

## Images

| Tag | When |
|-----|------|
| `ghcr.io/ghostland-dev/good-food-microservices/<service>:latest` | Every push to `main` |
| `ghcr.io/ghostland-dev/good-food-microservices/<service>:sha-<commit>` | Every push to `main` |

Publishing uses the built-in `GITHUB_TOKEN`: no extra secret is needed.

## Documentation

`.github/workflows/pages.yml` builds this site with MkDocs Material and publishes it to GitHub Pages.

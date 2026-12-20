# Franchise service

ASP.NET Core 8 Web API for Good Food franchises, with Entity Framework Core on PostgreSQL. Part of the [Good Food platform](../README.md).

| Project | Role |
|---------|------|
| `Franchise.API` | Controllers, start-up, Swagger |
| `Franchise.Services` | Business logic |
| `Franchise.Data` | `FranchiseDbContext` and EF Core migrations |
| `Franchise.Domain` | `Franchise` entity: `Id`, `Name`, `Address`, `Owner` |

## Endpoints

Through the gateway, prefix each path with `/api/franchise`.

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/api/franchise` | List franchises |
| `GET` | `/api/franchise/{id}` | Get a franchise |
| `POST` | `/api/franchise` | Create a franchise |
| `PUT` | `/api/franchise/{id}` | Update a franchise |
| `DELETE` | `/api/franchise/{id}` | Delete a franchise |

Migrations are applied automatically at start-up.

## Run locally

```bash
export ConnectionStrings__DefaultConnection="Host=localhost;Port=5432;Database=franchisedb;Username=franchisedb;Password=change-me"
dotnet run --project Franchise.API
```

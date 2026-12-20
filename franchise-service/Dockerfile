# syntax=docker/dockerfile:1

# Build stage: restore and publish with the .NET 8 SDK.
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

# Copy the project files first so the restore layer is cached.
COPY ./Franchise.API/*.csproj ./Franchise.API/
COPY ./Franchise.Data/*.csproj ./Franchise.Data/
COPY ./Franchise.Domain/*.csproj ./Franchise.Domain/
COPY ./Franchise.Services/*.csproj ./Franchise.Services/
RUN dotnet restore ./Franchise.API/Franchise.API.csproj

COPY . .
WORKDIR /app/Franchise.API
RUN dotnet publish -c Release -o /app/out --no-restore

# Runtime stage: ASP.NET Core runtime only. Listens on port 8080.
# EF Core migrations are applied at start-up (see Program.cs).
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/out .
EXPOSE 8080
USER app
CMD ["dotnet", "Franchise.API.dll"]

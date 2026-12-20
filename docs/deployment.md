# Deployment

## Azure infrastructure (Terraform)

`deploy/terraform/main.tf` creates:

| Resource | Name | Purpose |
|----------|------|---------|
| Resource group | `goodfood-resources` | Holds everything below |
| AKS cluster | `goodfood-aks` | Two `Standard_B2s` nodes, system-assigned identity |
| Container registry | `goodfoodacr` | Private image registry |
| Log Analytics workspace | `goodfood-logs` | Cluster logs and metrics |

```bash
cd deploy/terraform
az login
terraform init
terraform plan
terraform apply
az aks get-credentials --resource-group goodfood-resources --name goodfood-aks
```

After the cluster exists, a `null_resource` runs `kubectl apply -f ../kubernetes/`. It runs again whenever a manifest changes.

## Kubernetes manifests

`deploy/kubernetes/`:

| File | Content |
|------|---------|
| `rabbitmq.yaml` | RabbitMQ deployment and service, namespace `messaging` |
| `mongodb.yaml` | MongoDB StatefulSet for the catalogue, namespace `goodfood` |
| `microservices.yaml` | Deployments and services for client, franchise and catalogue |
| `api-gateway.yaml` | nginx gateway deployment and service |

Images are pulled from `ghcr.io/ghostland-dev/good-food-microservices/<service>:latest`, published by CI. Create the namespaces first:

```bash
kubectl create namespace goodfood
kubectl create namespace messaging
kubectl apply -f deploy/kubernetes/
```

!!! warning "Before production"
    The manifests are a starting point: add Secrets for database credentials, resource requests, readiness probes and an Ingress with TLS.

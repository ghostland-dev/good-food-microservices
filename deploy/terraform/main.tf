terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "goodfood" {
  name     = "goodfood-resources"
  location = "East US"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "goodfood-aks"
  location            = azurerm_resource_group.goodfood.location
  resource_group_name = azurerm_resource_group.goodfood.name
  dns_prefix          = "goodfood"

  default_node_pool {
    name       = "default"
    node_count = 2 # two nodes for availability
    vm_size    = "Standard_B2s"
  }

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_container_registry" "acr" {
  name                = "goodfoodacr"
  resource_group_name = azurerm_resource_group.goodfood.name
  location            = azurerm_resource_group.goodfood.location
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_log_analytics_workspace" "log_analytics" {
  name                = "goodfood-logs"
  resource_group_name = azurerm_resource_group.goodfood.name
  location            = azurerm_resource_group.goodfood.location
  sku                 = "PerGB2018"
}

output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "acr_login_server" {
  value = azurerm_container_registry.acr.login_server
}

# Applies the Kubernetes manifests once the cluster exists.
# Requires kubectl configured for the cluster, for example with:
#   az aks get-credentials --resource-group goodfood-resources --name goodfood-aks
resource "null_resource" "apply_k8s" {
  depends_on = [azurerm_kubernetes_cluster.aks]

  triggers = {
    manifests = sha1(join("", [for f in fileset("${path.module}/../kubernetes", "*.yaml") : filesha1("${path.module}/../kubernetes/${f}")]))
  }

  provisioner "local-exec" {
    command = "kubectl apply -f ${path.module}/../kubernetes/"
  }
}

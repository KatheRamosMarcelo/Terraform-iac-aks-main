resource "azurerm_kubernetes_cluster" "aks_cluster" {
  name                      = var.aks_cluster_name
  location                  = azurerm_resource_group.rg.location
  resource_group_name       = azurerm_resource_group.rg.name
  dns_prefix                = var.aks_cluster_name
  oidc_issuer_enabled       = true
  workload_identity_enabled = true
  default_node_pool {
    name           = "default"
    node_count     = 1
    vm_size        = var.node_vm_size
    vnet_subnet_id = azurerm_subnet.aks_subnet.id
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
    network_policy = "azure"
    service_cidr   = var.service_cidr
    dns_service_ip = var.dns_service_ip
  }

  tags = {
    Environment = "Development"
  }
}

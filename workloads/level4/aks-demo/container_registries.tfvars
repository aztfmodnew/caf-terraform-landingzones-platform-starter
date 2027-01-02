azure_container_registries = {
  aks_acr = {
    name                          = "acraksdemo"
    resource_group_key            = "aks_demo"
    sku                           = "Premium"
    admin_enabled                 = false
    public_network_access_enabled = false
    export_policy_enabled         = false
    zone_redundancy_enabled       = true
    quarantine_policy_enabled     = true
    role_assignment_mode          = "AbacRepositoryPermissions"
    retention_policy_in_days      = 30

    private_endpoints = {
      registry_pe = {
        name               = "pe-acr-aks-demo"
        resource_group_key = "aks_demo"
        lz_key             = "lz_aks_level3"
        vnet_key           = "spoke_aks"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-acr-aks-demo"
          is_manual_connection = false
          subresource_names    = ["registry"]
        }
      }
    }

    diagnostic_profiles = {
      central_logs = {
        definition_key   = "azure_container_registry"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

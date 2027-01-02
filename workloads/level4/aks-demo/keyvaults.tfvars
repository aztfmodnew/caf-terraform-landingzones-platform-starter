keyvaults = {
  aks_kv = {
    name                          = "kv-aks-demo"
    resource_group_key            = "aks_demo"
    sku_name                      = "standard"
    rbac_authorization_enabled    = true
    purge_protection_enabled      = true
    soft_delete_retention_days    = 90
    public_network_access_enabled = false

    network = {
      default_action = "Deny"
      bypass         = "AzureServices"
    }

    private_endpoints = {
      kv_pe = {
        name               = "pe-kv-aks-demo"
        resource_group_key = "aks_demo"
        lz_key             = "lz_aks_level3"
        vnet_key           = "spoke_aks"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-kv-aks-demo"
          is_manual_connection = false
          subresource_names    = ["vault"]
        }
      }
    }

    diagnostic_profiles = {
      central_logs = {
        definition_key   = "azure_key_vault"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

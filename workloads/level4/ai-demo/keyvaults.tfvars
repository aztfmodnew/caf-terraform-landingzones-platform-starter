keyvaults = {
  ai_kv = {
    name                        = "ai-demo"
    resource_group_key          = "ai_demo"
    sku_name                    = "standard"
    enable_rbac_authorization   = true
    enabled_for_disk_encryption = false
    purge_protection_enabled    = false
    soft_delete_retention_days  = 7

    network = {
      default_action = "Deny"
      bypass         = "AzureServices"
    }

    private_endpoints = {
      kv_pe = {
        name               = "pe-kv-ai-demo"
        resource_group_key = "ai_demo"
        lz_key             = "lz_ai_level3"
        vnet_key           = "spoke_ai"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-kv-ai-demo"
          is_manual_connection = false
          subresource_names    = ["vault"]
        }
      }
    }
  }
}

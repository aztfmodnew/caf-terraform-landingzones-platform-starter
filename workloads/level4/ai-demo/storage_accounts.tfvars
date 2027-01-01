storage_accounts = {
  ai_stg = {
    name                     = "aidemodatalake"
    resource_group_key       = "ai_demo"
    account_kind             = "StorageV2"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    min_tls_version          = "TLS1_2"
    public_network_access    = "Disabled"

    network = {
      default_action = "Deny"
      bypass         = ["AzureServices"]
    }

    private_endpoints = {
      blob_pe = {
        name               = "pe-stg-ai-demo-blob"
        resource_group_key = "ai_demo"
        lz_key             = "lz_ai_level3"
        vnet_key           = "spoke_ai"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-stg-ai-demo-blob"
          is_manual_connection = false
          subresource_names    = ["blob"]
        }
      }
    }
  }
}

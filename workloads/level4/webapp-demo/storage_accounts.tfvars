storage_accounts = {
  webapp_stg = {
    name                     = "webappdemo"
    resource_group_key       = "webapp_demo"
    account_kind             = "StorageV2"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    min_tls_version          = "TLS1_2"

    network = {
      default_action = "Deny"
      bypass         = ["AzureServices"]
    }

    private_endpoints = {
      blob_pe = {
        name               = "pe-stg-webapp-demo-blob"
        resource_group_key = "webapp_demo"
        lz_key             = "lz_webapp_level3"
        vnet_key           = "spoke_webapp"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-stg-webapp-demo-blob"
          is_manual_connection = false
          subresource_names    = ["blob"]
        }
      }
    }
  }
}

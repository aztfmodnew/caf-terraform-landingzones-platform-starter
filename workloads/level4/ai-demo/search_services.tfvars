# Azure AI Search for RAG grounding (Entra ID auth only, Semantic Search, Private Endpoint)
search_services = {
  ai_search = {
    name                          = "ai-demo-search"
    resource_group_key            = "ai_demo"
    region                        = "region1"
    sku                           = "standard"
    local_authentication_enabled  = false
    public_network_access_enabled = false
    network_rule_bypass_option    = "AzureServices"
    semantic_search_sku           = "standard"

    identity = {
      type = "SystemAssigned"
    }

    private_endpoints = {
      search_pe = {
        name               = "pe-search-ai-demo"
        resource_group_key = "ai_demo"
        lz_key             = "lz_ai_level3"
        vnet_key           = "spoke_ai"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-search-ai-demo"
          is_manual_connection = false
          subresource_names    = ["searchService"]
        }
      }
    }

    diagnostic_profiles = {
      central_logs_region1 = {
        definition_key   = "search_service"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

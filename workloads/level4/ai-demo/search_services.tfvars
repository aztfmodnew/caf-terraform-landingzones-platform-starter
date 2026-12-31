# Azure AI Search for RAG grounding (Entra ID auth only, private endpoint)
search_services = {
  ai_search = {
    name                          = "ai-demo-search"
    resource_group_key            = "ai_demo"
    region                        = "region1"
    sku                           = "standard"
    local_authentication_enabled  = false
    public_network_access_enabled = false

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
  }
}

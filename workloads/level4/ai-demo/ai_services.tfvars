ai_services = {
  ai_demo_account = {
    name                          = "ai-demo-foundry"
    sku_name                      = "S0"
    custom_subdomain_name         = "ai-demo-foundry"
    local_auth_enabled            = false
    public_network_access_enabled = false

    resource_group = {
      key = "ai_demo"
    }

    network_acls = {
      default_action = "Deny"
    }

    private_endpoints = {
      ai_account_pe = {
        name       = "pe-ai-demo-foundry"
        lz_key     = "lz_ai_level3"
        vnet_key   = "spoke_ai"
        subnet_key = "private_endpoints"

        private_service_connection = {
          name                 = "psc-ai-demo-foundry"
          is_manual_connection = false
        }
      }
    }
  }
}

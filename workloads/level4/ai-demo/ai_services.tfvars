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

    diagnostic_profiles = {
      central_logs_region1 = {
        definition_key   = "cognitive_account"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

cognitive_account_project = {
  ai_demo_project = {
    name                  = "ai-demo-project"
    display_name          = "AI Demo Foundry Project"
    description           = "Default AI Foundry project for the AI Landing Zone blueprint"
    cognitive_account_key = "ai_demo_account"
    region                = "region1"
    identity = {
      type = "SystemAssigned"
    }
  }
}

cognitive_deployment = {
  gpt_4o_mini = {
    name                  = "gpt-4o-mini"
    cognitive_account_key = "ai_demo_account"
    model = {
      format  = "OpenAI"
      name    = "gpt-4o-mini"
      version = "2024-07-18"
    }
    sku = {
      name     = "GlobalStandard"
      capacity = 10
    }
  }
}

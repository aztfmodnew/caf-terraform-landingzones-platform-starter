linux_web_apps = {
  webapp_demo = {
    resource_group_key      = "webapp_demo"
    name                    = "webapp-demo"
    service_plan_key        = "webapp_demo_asp"
    application_insight_key = "webapp_demo_ai"
    https_only              = true
    enabled                 = true

    identity = {
      type                  = "UserAssigned"
      remote_lz_key         = "lz_webapp_level3"
      managed_identity_keys = ["webapp_uami"]
    }

    vnet_integration = {
      lz_key     = "lz_webapp_level3"
      vnet_key   = "spoke_webapp"
      subnet_key = "app"
    }

    site_config = {
      always_on = true
      application_stack = {
        python_version = "3.12"
      }
    }

    private_endpoints = {
      webapp_pe = {
        name               = "pe-webapp-demo"
        resource_group_key = "webapp_demo"
        lz_key             = "lz_webapp_level3"
        vnet_key           = "spoke_webapp"
        subnet_key         = "private_endpoints"

        private_service_connection = {
          name                 = "psc-webapp-demo"
          is_manual_connection = false
          subresource_names    = ["sites"]
        }
      }
    }

    diagnostic_profiles = {
      central_logs_region1 = {
        definition_key   = "azurerm_linux_web_app"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

service_plans = {
  webapp_demo_asp = {
    resource_group_key = "webapp_demo"
    name               = "webapp-demo"
    os_type            = "Linux"
    sku_name           = "B1"

    diagnostic_profiles = {
      central_logs_region1 = {
        definition_key   = "service_plan"
        destination_type = "log_analytics"
        destination_key  = "central_logs"
      }
    }
  }
}

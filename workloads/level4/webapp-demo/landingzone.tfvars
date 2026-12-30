landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "lz_webapp_level3"
  level               = "level4"
  key                 = "webapp_demo_level4"
  tfstates = {
    lz_webapp_level3 = {
      level   = "lower"
      tfstate = "lz_webapp_level3.tfstate"
    }
  }
}

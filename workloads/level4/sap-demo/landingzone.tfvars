landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "lz_sap_level3"
  level               = "level4"
  key                 = "sap_demo_level4"
  tfstates = {
    lz_sap_level3 = {
      level   = "lower"
      tfstate = "lz_sap_level3.tfstate"
    }
  }
}

landingzone = {
  backend_type        = "azurerm"
  level               = "level4"
  key                 = "aks_demo"
  global_settings_key = "lz_aks_level3"
  tfstates = {
    lz_aks_level3 = {
      level   = "lower"
      tfstate = "lz_aks_level3.tfstate"
    }
  }
}

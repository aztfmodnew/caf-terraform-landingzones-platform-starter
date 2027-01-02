landingzone = {
  backend_type        = "azurerm"
  level               = "level3"
  key                 = "lz_data_level3"
  global_settings_key = "connectivity_hub_vnet"
  tfstates = {
    connectivity_hub_vnet = {
      level   = "lower"
      tfstate = "connectivity_hub_vnet.tfstate"
    }
  }
}

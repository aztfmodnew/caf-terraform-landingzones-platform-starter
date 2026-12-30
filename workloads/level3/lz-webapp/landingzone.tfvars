landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "asvm"
  level               = "level3"
  key                 = "lz_webapp_level3"
  tfstates = {
    asvm = {
      level   = "lower"
      tfstate = "asvm.tfstate"
    }
    connectivity_hub_vnet = {
      level   = "lower"
      tfstate = "connectivity_hub_vnet_prod.tfstate"
    }
    connectivity_private_dns_non_prod = {
      level   = "lower"
      tfstate = "connectivity_private_dns_non_prod.tfstate"
    }
  }
}

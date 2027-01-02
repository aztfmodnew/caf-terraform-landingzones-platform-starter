landingzone = {
  backend_type        = "azurerm"
  level               = "level4"
  key                 = "data_demo"
  global_settings_key = "lz_data_level3"
  tfstates = {
    lz_data_level3 = {
      level   = "lower"
      tfstate = "lz_data_level3.tfstate"
    }
  }
}

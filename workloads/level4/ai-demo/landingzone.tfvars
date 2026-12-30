landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "lz_ai_level3"
  level               = "level4"
  key                 = "ai_demo_level4"
  tfstates = {
    lz_ai_level3 = {
      level   = "lower"
      tfstate = "lz_ai_level3.tfstate"
    }
  }
}

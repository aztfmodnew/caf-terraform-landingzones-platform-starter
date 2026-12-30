# Example Level 3 Application Landing Zone
# Copy this folder to workloads/level3/<your_lz_name>/ and replace placeholders.

landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "asvm"
  level               = "level3"
  key                 = "example_app_lz_level3"
  tfstates = {
    asvm = {
      level   = "lower"
      tfstate = "asvm.tfstate"
    }
    connectivity_virtual_hubs_non_prod = {
      level   = "lower"
      tfstate = "connectivity_virtual_hubs_non_prod.tfstate"
    }
    connectivity_private_dns_non_prod = {
      level   = "lower"
      tfstate = "connectivity_private_dns_non_prod.tfstate"
    }
  }
}

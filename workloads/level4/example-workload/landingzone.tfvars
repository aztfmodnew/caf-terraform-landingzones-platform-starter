# Example Level 4 Workload
# Copy this folder to workloads/level4/<your_workload_name>/ (monorepo)
# or into a dedicated workload repository (multirepo).

landingzone = {
  backend_type        = "azurerm"
  global_settings_key = "example_app_lz_level3"
  level               = "level4"
  key                 = "example_workload_level4"
  tfstates = {
    example_app_lz_level3 = {
      level   = "lower"
      tfstate = "example_app_lz_level3.tfstate"
    }
  }
}

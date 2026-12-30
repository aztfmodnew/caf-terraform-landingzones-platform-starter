# Workloads (`level3` Application Landing Zones & `level4` Applications)

This directory provides ready-to-use scaffolding for deploying **Application Landing Zones (`level3`)** and **Workloads (`level4`)** on top of the platform foundations (`level0`–`level2`), supporting both **Monorepo** and **Multirepo** operating models.

## Monorepo vs. Multirepo

### Option A — Monorepo (start here)
Keep platform and workloads in the same repository:
```text
platform/
  definition/ignite.yaml
  configuration/level0..level2/
workloads/
  level3/<lz_name>/          # Spoke VNet, peering, Private DNS, Key Vault, identities
  level4/<workload_name>/    # AKS, Web App, SQL, Data/AI consuming level3 remote state
```
- Create one **GitHub Environment** per landing zone (e.g. `lz-app-a`) with its own `AZURE_CLIENT_ID` and `AZURE_TARGET_SUBSCRIPTION_ID`.
- Configure the Entra ID OIDC federated credential subject as:
  `repo:<org>/<this-repo>:environment:<lz-name>`
- Deploy via `.github/workflows/workload-deploy.yaml` (or Rover CLI in the DevContainer).

### Option B — Multirepo (enterprise scale)
Keep `platform/` and ASVM subscription vending in this repository, and give each application team its own repository:
1. ASVM (`level2/asvm` + `level3/subscriptions`) vends the subscription, Management Group placement, and isolated `level3`/`level4` `tfstate` containers.
2. Add an OIDC federated credential on the vended identity pointing to the team's repository:
   `repo:<org>/<workload-repo>:environment:<env>`
3. Copy `workloads/level3/example-app-lz/` or `workloads/level4/example-workload/` plus `.github/workflows/rover.yaml` & `workload-deploy.yaml` into `<workload-repo>`.

> Because both modes share the **exact same `landingzone.tfvars` contract**, you can start in Monorepo mode and graduate individual workloads to Multirepo with zero Terraform refactoring.

## Standard path vs. custom HCL in Level 4

Always prefer **`caf_solution` + `.tfvars`** so every workload inherits CAF naming (`azurecaf`), diagnostics, and governance. For exceptional cases (e.g. preview Azure resources via `azapi` or pre-existing AVM modules), Rover also supports running custom Terraform in `level4` while still reading `level3` outputs — see the [Escape Hatch section in the CAF Architecture Guide](https://github.com/aztfmodnew/caf-terraform-landingzones/blob/main/documentation/architecture/multi_subscription_asvm_workloads.md#6-escape-hatch-custom-terraform-or-avm-in-level-4-not-recommended-by-default).

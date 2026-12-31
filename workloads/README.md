# Workloads (`level3` Application Landing Zones & `level4` Applications)

This directory provides ready-to-use scaffolding and a complete end-to-end reference blueprint for deploying **Application Landing Zones (`level3`)** and **Workloads (`level4`)** on top of the platform foundations (`level0`–`level2`), supporting both **Monorepo** and **Multirepo** operating models.

## Included examples

| Folder | Level | What it deploys |
| :--- | :--- | :--- |
| [`level3/example-app-lz/`](./level3/example-app-lz/) | `level3` | Minimal Application Landing Zone skeleton (`landingzone.tfvars`) |
| [`level4/example-workload/`](./level4/example-workload/) | `level4` | Minimal Workload skeleton (`landingzone.tfvars` + Resource Group) |
| [`level3/lz-webapp/`](./level3/lz-webapp/) | `level3` | **Reference Blueprint (Web App)**: Spoke VNet (`snet-app` + `snet-pe`), Hub peering, and User Assigned Managed Identity |
| [`level4/webapp-demo/`](./level4/webapp-demo/) | `level4` | **Reference Blueprint (Web App)**: Private Linux Web App (VNet Integration + PE + Application Insights) + RBAC Key Vault + Storage + `role_mapping` |
| [`level3/lz-ai/`](./level3/lz-ai/) | `level3` | **Reference Blueprint (AI Landing Zone)**: Spoke VNet (`snet-ai-apps` + `snet-pe`), Hub peering, and AI User Assigned Managed Identity |
| [`level4/ai-demo/`](./level4/ai-demo/) | `level4` | **Reference Blueprint (AI Landing Zone)**: AI Services + Foundry Project + `gpt-4o-mini` Deployment + AI Search (RAG) + Key Vault + Storage + PEs + `role_mapping` |
| [`level3/lz-sap/`](./level3/lz-sap/) | `level3` | **Reference Blueprint (SAP on Azure)**: Multi-tier SAP Spoke VNet (`snet-sap-app` + NSG, `snet-sap-db` + NSG, `snet-sap-netapp` ANF delegation) + Hub peering |
| [`level4/sap-demo/`](./level4/sap-demo/) | `level4` | **Reference Blueprint (SAP on Azure)**: Azure NetApp Files (`netapp_accounts`) + Recovery Services Vault (`SAPHanaDatabase` Full/Log policy) + Proximity Placement Group |

## Monorepo vs. Multirepo

### Option A — Monorepo (start here)
Keep platform and workloads in the same repository:
```text
platform/
  definition/ignite.yaml
  configuration/level0..level2/
workloads/
  level3/lz-webapp/          # Web App Spoke VNet, peering, Managed Identity
  level4/webapp-demo/        # Private Linux Web App + Key Vault + Storage
  level3/lz-ai/              # AI Spoke VNet, peering, Managed Identity
  level4/ai-demo/            # Azure OpenAI / AI Services + Key Vault + Storage
  level3/lz-sap/             # Multi-tier SAP Spoke VNet + ANF delegated subnet
  level4/sap-demo/           # Azure NetApp Files + Recovery Services Vault
```
- Create one **GitHub Environment** per landing zone (e.g. `lz-webapp`) with its own `AZURE_CLIENT_ID` and `AZURE_TARGET_SUBSCRIPTION_ID`.
- Configure the Entra ID OIDC federated credential subject as:
  `repo:<org>/<this-repo>:environment:<lz-name>`
- Deploy via `.github/workflows/workload-deploy.yaml` (or Rover CLI in the DevContainer).

### Option B — Multirepo (enterprise scale)
Keep `platform/` and ASVM subscription vending in this repository, and give each application team its own repository:
1. ASVM (`level2/asvm` + `level3/subscriptions`) vends the subscription, Management Group placement, and isolated `level3`/`level4` `tfstate` containers.
2. Add an OIDC federated credential on the vended identity pointing to the team's repository:
   `repo:<org>/<workload-repo>:environment:<env>`
3. Copy `workloads/level3/lz-webapp/` or `workloads/level4/webapp-demo/` plus `.github/workflows/rover.yaml` & `workload-deploy.yaml` into `<workload-repo>`.

> Because both modes share the **exact same `landingzone.tfvars` contract**, you can start in Monorepo mode and graduate individual workloads to Multirepo with zero Terraform refactoring.

## Standard path vs. custom HCL in Level 4

Always prefer **`caf_solution` + `.tfvars`** so every workload inherits CAF naming (`azurecaf`), diagnostics, and governance. For exceptional cases (e.g. preview Azure resources via `azapi` or pre-existing AVM modules), Rover also supports running custom Terraform in `level4` while still reading `level3` outputs — see the [Escape Hatch section in the CAF Architecture Guide](https://github.com/aztfmodnew/caf-terraform-landingzones/blob/main/documentation/architecture/multi_subscription_asvm_workloads.md#7-escape-hatch-custom-terraform-or-avm-in-level-4-not-recommended-by-default).

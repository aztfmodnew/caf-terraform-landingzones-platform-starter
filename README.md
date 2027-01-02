[![Gitter](https://badges.gitter.im/aztfmod/community.svg)](https://gitter.im/aztfmod/community?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

# Azure CAF Terraform — Universal Platform & Workload Starter

> :information_source: Community-maintained under the `aztfmodnew` namespace, aligned with `aztfmodnew/caf-terraform-landingzones`, `aztfmodnew/terraform-azurerm-caf` (`~> 5.3.0`), `aztfmodnew/terraform-provider-azurecaf` (`>= 3.1.0`), and `aztfmodnew/rover` (`1.17.3-2612.3017`+).

> :warning: This solution is community-maintained and not an official Microsoft-supported product. For Microsoft-supported building blocks, review [Microsoft Azure Verified Modules](https://aka.ms/avm).

This starter template lets you bootstrap **any variation of Azure CAF platform and workloads** using **Rover**, **OIDC (no client secrets)**, and **level-based state isolation (`level0`–`level4`)** — from a single-subscription sandbox to an enterprise **multi-subscription Azure Subscription Vending Machine (ASVM)** setup in **Monorepo** or **Multirepo** mode.

---

## Repository structure

```text
.devcontainer/                  # Reproducible Rover DevContainer / Codespaces environment
.github/workflows/              # OIDC reusable workflows (rover, generate-config, workload-deploy, validate)
getting-started/                # GitHub OIDC & Codespaces bootstrap guide
platform/
  definition/
    presets/                    # 3 ignite.yaml presets (single-sub, classic Hub-and-Spoke + ASVM, Virtual WAN + ASVM)
  templates/                    # Optional private Jinja2 templates (private_templates_folder)
  configuration/                # Generated level0-level2 .tfvars (rendered by CAF Ansible)
workloads/
  level3/example-app-lz/        # Minimal Application Landing Zone starter
  level3/lz-webapp/             # Reference Blueprint: Web App Spoke VNet + peering + UAMI
  level3/lz-ai/                 # Reference Blueprint: AI Landing Zone Spoke VNet + peering + UAMI
  level3/lz-sap/                # Reference Blueprint: Multi-tier SAP Spoke VNet + ANF delegation
  level4/example-workload/      # Minimal Workload starter
  level4/webapp-demo/           # Reference Blueprint: Private Linux Web App + Key Vault + Storage
  level4/ai-demo/               # Reference Blueprint: Azure OpenAI / AI Services + Key Vault + Storage
  level4/sap-demo/              # Reference Blueprint: Azure NetApp Files + Recovery Services Vault
```

---

## Level hierarchy

| Level | Scope | Deployed with |
| :--- | :--- | :--- |
| **`level0`** | Launchpad (`tfstate` storage accounts, Key Vaults, OIDC identities, `gitops_agents`) | `caf_launchpad` |
| **`level1`** | Platform foundations (ALZ + AMBA via `caf_alz` / Management Groups, subscriptions, identity, logging, security) | `caf_solution` |
| **`level2`** | Shared services, connectivity (Hub / vWAN, Firewall, Private DNS) & **ASVM** | `caf_solution` |
| **`level3`** | Application Landing Zones (vended subscriptions, spoke VNets, isolated `tfstate`) | `caf_solution` |
| **`level4`** | Application Workloads (AKS, Web Apps, Data/AI, SQL) | `caf_solution` |

---

## Quick start

1. **Create your repository** from this template (or fork it).
2. **Configure OIDC** following [`getting-started/github.md`](./getting-started/github.md) and [`.github/workflows/readme.md`](./.github/workflows/readme.md).
3. **Pick a platform preset** from [`platform/definition/presets/`](./platform/definition/README.md) (`single-sub-sandbox` or `multi-sub-enterprise-asvm`) and copy it to `platform/definition/ignite.yaml`.
4. **Generate `platform/configuration/`** via `.github/workflows/generate-configuration-files.yaml` or inside the Rover DevContainer.
5. **Deploy in order** (`level0` → `level1` → `level2`), then onboard **Level 3 Application Landing Zones** and **Level 4 Workloads** in **Monorepo** or **Multirepo** mode following [`workloads/README.md`](./workloads/README.md).

---

## Documentation

- [GitHub Actions & OIDC Setup](./getting-started/github.md)
- [Workflows Reference](./.github/workflows/readme.md)
- [Platform Presets (`ignite.yaml`)](./platform/definition/README.md)
- [Monorepo & Multirepo Workloads (`level3` / `level4`)](./workloads/README.md)
- [Multi-Subscription & ASVM Architecture Guide](https://github.com/aztfmodnew/caf-terraform-landingzones/blob/main/documentation/architecture/multi_subscription_asvm_workloads.md)

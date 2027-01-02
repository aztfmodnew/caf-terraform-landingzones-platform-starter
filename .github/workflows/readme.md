# GitHub Actions Workflows

This repository ships with OIDC-first reusable workflows aligned with [`aztfmodnew/caf-terraform-landingzones`](https://github.com/aztfmodnew/caf-terraform-landingzones/tree/main/templates/pipelines/.github/workflows).

## Workflows included

| Workflow | Trigger | Purpose |
| :--- | :--- | :--- |
| [`validate.yml`](./validate.yml) | Push / PR | Runs `pre-commit` (`terraform_fmt`, YAML/EOF checks) and offline CAF `.tfvars` schema validation against `caf_solution`/`caf_launchpad` variables |
| [`rover.yaml`](./rover.yaml) | `workflow_call` | Reusable OIDC Docker Rover executor supporting `level0`–`level4`, GitHub Environments, and hosted or `self-hosted` runners |
| [`generate-configuration-files.yaml`](./generate-configuration-files.yaml) | `workflow_call` | Runs CAF Ansible inside Rover to render `platform/configuration/` from `platform/definition/ignite.yaml` |
| [`scaffold-workload.yaml`](./scaffold-workload.yaml) | `workflow_dispatch` | 1-click workload scaffolder: generates & validates `level3`/`level4` `.tfvars` from any of the 5 reference blueprints (`hub_vnet` or `vwan`) and opens a PR (no Azure secrets or Rover required) |
| [`workload-deploy.yaml`](./workload-deploy.yaml) | `workflow_dispatch` | Deploys a `level3` Application Landing Zone or `level4` Workload via Rover + OIDC in **Monorepo** or **Multirepo** mode |

## Required OIDC secrets & variables

Configure these in **Settings → Secrets and variables → Actions** (at repository level for platform, or per GitHub Environment for isolated `level3`/`level4` workloads):

### Secrets
- `AZURE_CLIENT_ID` — Entra ID App Registration / Managed Identity client ID
- `AZURE_TENANT_ID` — Entra ID Tenant ID
- `AZURE_MANAGEMENT_SUBSCRIPTION_ID` *(or alias `AZURE_LAUNCHPAD_SUBSCRIPTION_ID`)* — Subscription hosting the launchpad `tfstate` storage accounts
- `AZURE_TARGET_SUBSCRIPTION_ID` — Target subscription where the level/workload is deployed
- `AZURE_OBJECT_ID` *(required by `generate-configuration-files.yaml`)* — Object ID of the deployment identity

### Optional Variables
- `CAF_AUTH_MODE` — `oidc` *(recommended default)*
- `CAF_ROVER_IMAGE` — Rover image tag (default: `aztfmodnew/rover:1.17.3-2612.3017`)
- `CAF_LANDINGZONES_REPO` — Landing zones code repository (default: `https://github.com/aztfmodnew/caf-terraform-landingzones.git`)
- `CAF_LANDINGZONES_REF` — Branch or tag of `caf-terraform-landingzones` (default: `main`)

See [`getting-started/github.md`](../../getting-started/github.md) for the complete OIDC federated credential setup for both Monorepo and Multirepo topologies.

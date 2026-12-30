# Platform Definition Presets (`ignite.yaml`)

Choose a starting preset from [`presets/`](./presets/), copy it to `platform/definition/ignite.yaml`, and replace all `<placeholder>` values with your tenant, subscription, and naming settings.

## Available presets

| Preset | Subscriptions | ASVM (`level3`/`level4` vending) | Best for |
| :--- | :--- | :--- | :--- |
| [`presets/single-sub-sandbox.ignite.yaml`](./presets/single-sub-sandbox.ignite.yaml) | Single subscription (`single_reuse`) | Optional (disabled by default) | Labs, sandboxes, PoCs, fast validation |
| [`presets/multi-sub-enterprise-asvm.ignite.yaml`](./presets/multi-sub-enterprise-asvm.ignite.yaml) | Multi-subscription (management, identity, connectivity, security + vended workload subs) | **Enabled** (`enable_azure_subscription_vending_machine: True`) | Production enterprise landing zones, Monorepo & Multirepo workloads |

## Generating configuration files

Once `platform/definition/ignite.yaml` is customized, render `platform/configuration/` using Rover (either locally in the DevContainer or via `.github/workflows/generate-configuration-files.yaml`):

```bash
ansible-playbook /tf/caf/landingzones/templates/ansible/ansible.yaml \
  --extra-vars '@/tf/caf/platform/definition/ignite.yaml' \
  -e base_folder=/tf/caf
```

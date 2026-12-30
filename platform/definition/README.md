# Platform Definition Presets (`ignite.yaml`)

Choose one of the **3 platform presets** from [`presets/`](./presets/), copy it to `platform/definition/ignite.yaml`, toggle any optional `platform_features`, and replace all `<placeholder>` values with your tenant, subscription, and naming settings.

## Available platform presets

| Preset | Subscriptions | Connectivity (`level2`) | ASVM (`level3`/`level4`) | Best for |
| :--- | :--- | :--- | :--- | :--- |
| [`presets/single-sub-sandbox.ignite.yaml`](./presets/single-sub-sandbox.ignite.yaml) | Single (`single_reuse`) | Minimal | Optional (off by default) | Labs, sandboxes, PoCs, fast validation |
| [`presets/multi-sub-hub-spoke-asvm.ignite.yaml`](./presets/multi-sub-hub-spoke-asvm.ignite.yaml) | Multi-subscription | **Classic Hub-and-Spoke** (Hub VNet + peering) | **Enabled** | Mid-to-large enterprises without Virtual WAN |
| [`presets/multi-sub-enterprise-asvm.ignite.yaml`](./presets/multi-sub-enterprise-asvm.ignite.yaml) | Multi-subscription | **Virtual WAN** (vWAN + Virtual Hubs) | **Enabled** | Global multi-region enterprise & SD-WAN transit |

## Composable optional capabilities (`platform_features`)

Inside any preset, you can independently enable or disable optional platform components without changing the `level3`/`level4` workload contract:

- `enable_azure_firewall` — Central Azure Firewall (set `false` for NVA or NSG/UDR-only)
- `enable_private_dns_resolver` — Azure DNS Private Resolver (set `false` to use Firewall DNS Proxy or custom DNS)
- `enable_express_route` — ExpressRoute Circuit + Gateway
- `enable_vpn_gateway` — Site-to-Site / Point-to-Site VPN Gateway
- `enable_bastion` — Azure Bastion in Hub VNet
- `enable_ddos_protection` — Standard DDoS Protection Plan
- `enable_gitops_agents` — Self-hosted Rover runners (`level0/gitops_agents`)

## Generating configuration files

Once `platform/definition/ignite.yaml` is customized, render `platform/configuration/` using Rover (either locally in the DevContainer or via `.github/workflows/generate-configuration-files.yaml`):

```bash
ansible-playbook /tf/caf/landingzones/templates/ansible/ansible.yaml \
  --extra-vars '@/tf/caf/platform/definition/ignite.yaml' \
  -e base_folder=/tf/caf
```

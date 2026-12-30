# Private Templates (`private_templates_folder`)

Place custom organization-specific Jinja2 (`.tfvars.j2`) or Ansible templates here when you want to override or extend the public templates shipped in [`aztfmodnew/caf-terraform-landingzones/templates`](https://github.com/aztfmodnew/caf-terraform-landingzones/tree/main/templates).

In `platform/definition/ignite.yaml`, this directory is wired via:

```yaml
public_templates_folder: "/tf/caf/landingzones/templates"
private_templates_folder: "/tf/caf/platform/templates"
```

# platform-iac-modules

Reusable Terraform child modules for Azure, consumed by Elaine and the AI project family.

## Module catalog

See [module_versions.md](./module_versions.md) for the current tagged catalog (auto-maintained by the tagging workflow).

Browse modules under [modules/](./modules/):
- `app-registration` — Azure AD application registration
- `app-service` — Linux Web App
- `app-service-plan` — App Service Plan
- `cognitive-account` — Azure Cognitive Services account
- `key-vault` — Key Vault
- `networking` — VNet, subnets, NSGs, route tables
- `openai` — Cognitive account + OpenAI deployments
- `private-endpoint` — Private endpoint + private DNS zone group
- `resource-group` — Resource group
- `search` — Azure Cognitive Search
- `storage` — Storage account + containers

## Consuming a module

Pin every consumer to a specific module tag:

```hcl
module "cognitive_account" {
  source = "git::https://github.com/EmpireLife/platform-iac-modules.git//modules/cognitive-account?ref=modules/cognitive-account/v1.0.0"

  name                = "cog-elaine-dev"
  resource_group_name = "rg-elaine-dev"
  location            = "canadacentral"
  kind                = "FormRecognizer"
  sku_name            = "S0"
  tags                = local.tags
}
```

Bump the `?ref=` to upgrade. Never use `main` as a ref in production root configs.

## Documentation

- [Private_Module_Registry.md](./docs/Private_Module_Registry.md) — registry purpose, tagging discipline, consumer workflow
- [root_module.md](./docs/root_module.md) — root module best practices, backend layering, state file strategy

## Releasing a new module version (PR workflow)

The repo uses [.github/workflows/tag_modules_on_pr_merge.yml](./.github/workflows/tag_modules_on_pr_merge.yml) to auto-tag on PR merge.

### Normal release
1. Open a PR that changes one or more modules under [modules/](./modules/).
2. Add **exactly one** semver label:
   - `semver:major`
   - `semver:minor`
   - `semver:patch`
3. Merge into `main`.

The workflow:
- Detects which modules under `modules/<name>/` were touched.
- For each existing tagged module, bumps the version per the semver label and creates `modules/<name>/vX.Y.Z`.
- Updates [module_versions.md](./module_versions.md) and writes a per-module changelog under [changelogs/](./changelogs/).
- Pushes tags.

### First release of new modules
Add the `first_module_tag` label in addition to a semver label. New modules touched in the PR get their first major tag (`v1.0.0`).

### Skip tagging
Add `skip-module-tag` to bypass the workflow entirely (WIP merges, refactors that shouldn't cut a release).

### Label reference
| Label | Required? | Effect |
|---|---|---|
| `semver:major` | Yes (for releases) | Bumps existing modules by **major** when changed in the PR |
| `semver:minor` | Yes (for releases) | Bumps existing modules by **minor** when changed in the PR |
| `semver:patch` | Yes (for releases) | Bumps existing modules by **patch** when changed in the PR |
| `first_module_tag` | Optional | First-tags new modules touched by the PR; also bulk-onboards any untagged modules |
| `skip-module-tag` | Optional | Skips the workflow entirely |

## Tagging discipline
- **One commit per module** when you plan to tag it.
- Don't bundle changes across multiple modules in a single PR if you want clean per-module versioning.
- Tags follow the format `modules/<name>/vX.Y.Z` (e.g. `modules/cognitive-account/v1.2.0`).

## Module contract requirements
Every module must:
- Have `main.tf`, `variables.tf`, `outputs.tf`
- Declare `required_providers` only — **never** include `provider` blocks (root config injects auth)
- Pin `azurerm` to a single major (`~> 4.x`) consistent with the rest of the catalog

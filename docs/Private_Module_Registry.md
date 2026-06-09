# Modules Private Registry

A private repository dedicated to hosting reusable Terraform modules for Azure, consumed by Elaine and the wider AI project family.

## What is being shared
- Patterns, not raw resources — *how* we build a cognitive account, a vnet, a key vault.
- That logic is packaged inside a child module so multiple root configs (projects, teams, environments) can consume it via a simple `module` block instead of re-implementing the same resources.

## Where modules are shared
- **Within this repo** — under [modules/](../modules/), each module is a self-contained directory with `main.tf`, `variables.tf`, `outputs.tf`.
- **Across repos/teams** — published via per-module Git tags so consumers pin to a specific version with `?ref=modules/<name>/vX.Y.Z`.

## Why sharing matters
- Reduces copy-paste and drift — every consumer uses the same module instead of forking their own slightly different version.
- Centralizes changes — fix a bug or add a feature once in the module, bump the version in each root config, every environment benefits in a controlled way.

## Core goals of using child modules
- **Reusability** — Package a group of related resources so it can be instantiated multiple times with different inputs (env, region, naming).
- **Consistency and standardization** — Enforce common patterns for tagging, naming, security, networking, monitoring by hiding details inside the module and exposing only well-defined inputs and outputs.
- **Abstraction and encapsulation** — Treat the module like a function: the parent only interacts through variables (inputs) and outputs.

## Tagging discipline (monolithic repo)
- One commit per module when you plan to tag it — not a commit that modifies three modules at once.
- Avoid two tags targeting the same SHA — it becomes semantically awkward (e.g. "vnet v1.0.0 was released on date X, private_dns v1.0.0 later").
- Make targeted commits per module before each bump.
- Avoid commits that affect multiple functional modules at once, or treat them as an assumed global release.

A Git tag isn't tied to a branch — it's a label on a specific commit. New commits to `main` don't move existing tags.

## How to maintain manual version control by module
- Implement a disciplined commit and tag system, module by module.
- You only commit the files for a given module (e.g., `modules/cognitive-account/**`), nothing else.
- You create a tag for that commit.

```bash
git commit -m "fix(cognitive-account): correct sku validation"
git tag modules/cognitive-account/v1.0.1
git push origin main
git push origin modules/cognitive-account/v1.0.1
```

When you modify `modules/networking/`, you make another commit and another tag:

```bash
git commit -m "feat(networking): add nat gateway support"
git tag modules/networking/v1.1.0
git push origin main
git push origin modules/networking/v1.1.0
```

The two tags will point to two different commits — that's normal, Git can't tag only a subdirectory.

### Recommended option (PR-based)
- Make a PR.
- Make all your small changes on dev branches without touching the tag.
- Add the appropriate `semver:major|minor|patch` label.
- Merge into `main` — the tagging workflow runs and creates the tag for you.
- Consumer Terraform projects move from:
```hcl
ref = "modules/cognitive-account/v1.0.0"
---->
ref = "modules/cognitive-account/v1.1.0"
```

## Pattern Module Creation Best Practices
[HashiCorp — Pattern Module Creation](https://developer.hashicorp.com/terraform/tutorials/modules/pattern-module-creation)

## Module catalog
See [module_versions.md](../module_versions.md) for the current tagged catalog (auto-maintained by the tagging workflow).

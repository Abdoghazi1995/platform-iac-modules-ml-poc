### Root Modules Considerations

### Critical Best Practices
- **Enable State Locking** — Always use a backend that supports locking to prevent two people from applying changes simultaneously.
- **Turn on Versioning** — Enable versioning on your storage container. Allows recovery from accidental state deletion or corruption.
- **Mandate Encryption** — State files often contain sensitive data (secrets, passwords). Always enable server-side encryption for your remote storage.
- **Isolate by Environment** — Use separate state files (or prefixes) for dev, staging, and prod to reduce blast radius.
- **Use Environment Variables / Managed Identity for Credentials** — Avoid hardcoding access keys in your backend block.

### Why You Should Split Your Backend
- **Reduced Blast Radius** — A misconfiguration in compute leaves network and database states untouched.
- **Faster Execution** — Terraform only refreshes a subset of resources, speeding up plan/apply.
- **Granular Access Control** — Allow the database team access only to the database state.
- **Stateful vs. Stateless Separation** — Separating high-risk stateful resources (databases) from low-risk stateless ones (app servers) prevents accidental data loss during updates.
- **DRY backend configurations.**

### Standard Layering Strategy
1. **Network Layer** — vnet, subnets, VPNs, firewall rules. *Changes rarely.*
2. **Data Layer** — postgresql, storage, managed databases. *Highly sensitive.*
3. **App/Compute Layer** — app services, Kubernetes (AKS), load balancers. *Changes frequently.*

### How to Connect Split States
Use Data Sources to reference resources across different state files. The compute layer can reference the vnet ID from the network layer using a data source.

### Recommended Directory Structure
A standard layered approach separates long-lived infrastructure (network) from high-change resources (compute) and sensitive data (database):
```
my-project/
└── environments/
    └── prod/
        ├── network/       # stack 1: vnet, subnets   (state: prod/network.tfstate)
        ├── database/      # stack 2: postgresql      (state: prod/database.tfstate)
        └── compute/       # stack 3: app, AKS, LB    (state: prod/compute.tfstate)
```

### Backend Configuration Examples

Network stack:
```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-storage-shared"
    storage_account_name = "tfstatebootstrap001977"
    container_name       = "tfstate"
    key                  = "elaine/dev/network/vnet.tfstate"
  }
}
```

Database stack:
```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-storage-shared"
    storage_account_name = "tfstatebootstrap001977"
    container_name       = "tfstate"
    key                  = "elaine/dev/database/redis.tfstate"
  }
}
```

Compute stack:
```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-storage-shared"
    storage_account_name = "tfstatebootstrap001977"
    container_name       = "tfstate"
    key                  = "elaine/dev/compute/compute.tfstate"
  }
}
```

### Storage Browser
[Azure Storage Explorer](https://azure.microsoft.com/en-us/features/storage-explorer/) gives a UI to browse and manage Terraform state files in Azure Blob Storage.

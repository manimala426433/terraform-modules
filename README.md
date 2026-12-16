# Shared Azure Terraform modules

This repository contains reusable Azure Terraform modules for resource
groups, storage accounts, and Key Vaults. Projects such as `flowair` and
`digging` can call these modules from separate `dev` and `prd` configurations.

## Layout

```text
terraform-modules/
├── modules/
│   ├── resource-group/
│   ├── storage-account/
│   └── key-vault/
└── README.md
```

## Naming

Resource groups follow `<project>-<environment>-<resource-id>`, for example
`flowair-dev-rg`. Key Vaults follow
`<project>-<environment>-kv-<unique-suffix>`. Storage accounts use
`<project><environment>sa<unique-suffix>` because Azure Storage Account names
must be lowercase alphanumeric with no hyphens. Both globally unique resource
types get a stable six-character suffix stored in their Terraform state.

The project name must be lowercase alphanumeric and at most 10 characters;
the environment is `dev` or `prd`. All modules apply `project` and
`environment` tags.

## Reuse from another repository

Publish this repository and tag a release. In each consumer repository, pin
the module source to a release tag, replacing the placeholder organization and
repository:

```hcl
module "resource_group" {
  source = "git::https://github.com/<organization>/<repository>.git//modules/resource-group?ref=v1.0.0"

  project_name = "flowair"
  environment  = "dev"
  location     = "eastus"
}
```

Use the corresponding `storage-account` and `key-vault` module paths. Configure
a separate remote Terraform state key for every project/environment pair (for
example, `flowair/dev.tfstate` and `flowair/prd.tfstate`); do not share state
between environments. Each consumer root should configure the AzureRM provider
and its own backend.

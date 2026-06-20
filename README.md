<div align="center">

# 🔱 Trinity

### One codebase. Three environments. Zero drift.

**Prod, Non-Prod, and DR built from a single shared Terraform stack on Azure — the only thing that changes between them is one word.**

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Azure-azurerm%20~4.0-0078D4?logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/azure/)
[![IaC](https://img.shields.io/badge/Infrastructure-as--Code-2DD4BF)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

![Trinity architecture](docs/trinity-architecture.png)

</div>

---

## The idea

Most multi-environment Terraform setups copy-paste the same config three times — one tree for prod, one for non-prod, one for DR — and then pray the three copies never drift apart.

They always do.

**Trinity inverts that.** There is exactly one stack. All three environments call it. Everything that makes an environment *different* lives in a single map. The result:

- ✅ **No duplication** — write the infrastructure once, in one place
- ✅ **No drift** — the three environments are literally the same code
- ✅ **One source of truth** — change a value once, every environment reshapes itself

> The entire personality of an environment fits in a single word.

---

## How it works

```
                    ┌─────────────────────────────┐
                    │        THE TRINITY MAP       │   ← single source of truth
                    │   region · scale · replicas  │     (stack/locals.tf)
                    │     prod   nonprod   dr       │
                    └──────────────┬──────────────┘
                                   │
                          ┌────────▼────────┐
                          │     stack/       │       ← built once, called by three
                          │  naming · network │        composes the modules
                          │      · banner     │
                          └────────┬────────┘
                                   │
            ┌──────────────────────┼──────────────────────┐
            │                      │                      │
       ┌────▼────┐            ┌────▼────┐            ┌────▼────┐
       │  PROD   │            │ NONPROD │            │   DR    │   ← identical code,
       │env="prod"│           │env="nonprod"│        │env="dr" │     different name + state
       └────┬────┘            └────┬────┘            └────┬────┘
            └──────────────────────┼──────────────────────┘
                                   │
                         ┌─────────▼─────────┐
                         │   Microsoft Azure  │           ← one backend,
                         │  prod / nonprod /  │             three isolated state files
                         │     dr .tfstate    │
                         └───────────────────┘
```

---

## Project structure

```
terraform-trinity/
├── stack/                  # the only thing the environments build
│   ├── locals.tf           # ⭐ THE TRINITY MAP — single source of truth
│   ├── main.tf             # wires naming + network + banner together
│   ├── variables.tf        # the "trinity guard" lives here
│   └── outputs.tf
├── modules/
│   ├── naming/             # deterministic names + tags (the Rosetta Stone)
│   ├── network/            # RG + VNet + subnets (swap for your hub-spoke later)
│   └── banner/             # pure flair — renders the you-are-here banner
└── environments/
    ├── prod/               ┐
    ├── nonprod/            ├─ identical main.tf · providers.tf · outputs.tf
    └── dr/                 ┘  different backend.tf (state) + tfvars (one word)
```

The three `environments/*/main.tf` files are **byte-for-byte identical**. The only real difference between Prod and DR is one line in `terraform.tfvars` and the state key in `backend.tf`.

---

## The Trinity Map — single source of truth

Everything — region, network range, scale, SKU, replica count, even the tags — is derived from one map in `stack/locals.tf`:

```hcl
locals {
  trinity = {
    prod = {
      region    = "centralindia"
      vnet_cidr = "10.0.0.0/16"
      scale     = 1.0
      replicas  = 3
      sku       = "Standard_D4s_v5"
    }
    nonprod = {
      region    = "centralindia"
      vnet_cidr = "10.10.0.0/16"
      scale     = 0.3
      replicas  = 1
      sku       = "Standard_B2s"
    }
    dr = {
      region    = "southindia"      # paired region — a warm lighthouse
      vnet_cidr = "10.20.0.0/16"
      scale     = 0.5
      replicas  = 2
      sku       = "Standard_D2s_v5"
    }
  }

  this = local.trinity[var.environment]   # the chosen one
}
```

DR isn't a special snowflake — it's Prod scaled to `0.5`, parked in the paired region.

---

## Quick start

```bash
# Start where it's safe to break things
cd environments/nonprod

# 1. Set your project slug in terraform.tfvars  (project = "yourslug")
# 2. Point backend.tf at your real remote state storage account

terraform init
terraform plan
terraform apply
```

Then, any time you lose your bearings:

```bash
terraform output banner
```

```
╔═ T R I N I T Y ═══════════════════════════════════ infrastructure in three acts ═
║
║     ○ prod        ● nonprod        ○ dr
║
║   you are in  ›  NONPROD
║   ◆  Break things here, not there.
║
║   region centralindia   ·   scale 0.3   ·   replicas 1
║
║   ☼  every 'it works on my laptop' is a future incident report.
║
╚═══════════════════════════════════════════════════════════════════════════════════
```

The active environment lights up, and the fortune is seeded from the environment name — stable across plans, no perpetual diff.

---

## Two guards that watch your back

1. **The trinity guard** — `environment` must be one of `prod | nonprod | dr`. There are three, and only three.
2. **The self-deploy guard** — the template refuses to apply while `project` is still `"changeme"`. It will not deploy something you haven't named.

---

## Extending it

- **New network design?** Replace `modules/network` — the stack won't notice.
- **New tier** (compute, data, observability)? Add a module, call it from `stack/main.tf`, and read its size from `local.this.scale`. The map already feeds you `replicas` and `sku`.
- **Real DR pairing, different regions, separate subscriptions?** All driven from the map and the per-environment `backend.tf`.

---

## Requirements

- Terraform `>= 1.6`
- `hashicorp/azurerm` provider `~> 4.0`
- An Azure subscription + a remote state storage account (for the `azurerm` backend)

---

## Why I built this

I work on Azure platform and EUC architecture for banking clients, and I kept seeing the same thing: three environments that *should* be identical slowly rotting out of sync. Trinity is the pattern I use to keep Prod, Non-Prod, and DR honest — one stack, one map, no drift.

If it's useful to you, a ⭐ is appreciated.

---

## Connect

- **GitHub:** [github.com/Shabeer1024](https://github.com/Shabeer1024)
- **LinkedIn:** _add your profile link here_

---

## License

MIT — see [LICENSE](LICENSE). Use it, fork it, ship it.

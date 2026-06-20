# Trinity

Infrastructure in three acts — **prod**, **nonprod**, **dr** — on Azure, with Terraform.

Three environments that are deliberately the *same code* wearing three names.

```
terraform-trinity/
├── stack/                  ← the only thing the environments build
│   ├── locals.tf           ← THE TRINITY MAP — single source of truth
│   ├── main.tf             ← wires naming + network + banner together
│   ├── variables.tf        ← the "trinity guard" lives here
│   └── outputs.tf
├── modules/
│   ├── naming/             ← the Rosetta Stone: names + tags, decided once
│   ├── network/            ← RG + VNet + subnets (swap for your hub-spoke later)
│   └── banner/             ← pure flair. you'll find it on apply.
└── environments/
    ├── prod/               ┐
    ├── nonprod/            ├ identical main.tf + providers.tf + outputs.tf
    └── dr/                 ┘ different backend.tf (state) + tfvars (one word)
```

## The idea

Most multi-env Terraform layouts copy-paste a wall of config three times and pray
the copies stay in sync. They don't. So Trinity inverts it:

- **Everything an environment *is*** lives in one map — `stack/locals.tf`.
  Region, CIDR, scale factor, VM SKU, replica count, even the little glyph next
  to its name. Change a number there and that environment reshapes itself.
- **Everything an environment *does*** lives in `stack/`, which all three call.
- The `environments/*` folders are nearly empty. The three `main.tf` files are
  **byte-for-byte identical** (check the md5s if you don't believe me). The only
  real difference between Prod and DR is a single string in `terraform.tfvars`
  and a state key in `backend.tf`.

> The entire personality of an environment fits in one word.

DR isn't a separate snowflake — it's Prod, scaled to `0.5`, parked in the paired
region. A warm lighthouse. Same modules, different dial settings.

## Two guards that watch your back

1. **The trinity guard.** `environment` must be one of `prod | nonprod | dr`.
   There are three. There are only three.
2. **The self-deploy guard.** The template refuses to apply while `project` is
   still `"changeme"`. It will not let you deploy something you haven't named.

## Quick start

```bash
cd environments/nonprod          # start where it's safe to break things
# edit terraform.tfvars: set project = "yourslug"
# edit backend.tf: point at your real state storage account

terraform init
terraform plan
terraform apply
```

Then, any time you lose your bearings:

```bash
terraform output banner
```

## Extending it

- New network design? Replace `modules/network` — the stack won't notice.
- New tier (compute, data, observability)? Add a module, call it from
  `stack/main.tf`, read its scale from `local.this.scale`. The trinity map is
  already feeding you `replicas` and `sku`.
- Fourth environment? You can't. That's the point. (But if you must: add it to
  the map, the order list, the guard. The structure will guide you.)

---

*Named for three environments — and for the test you fund hoping you never run.*

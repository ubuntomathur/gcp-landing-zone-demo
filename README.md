# GCP Landing Zone — Terraform Demo

A sample **Google Cloud Platform (GCP) landing zone** built with reusable
**Terraform modules**: the foundation every workload stands on — network,
identity, a GKE cluster, and storage — created in one `terraform apply`.

> **Sample project** by **Vikas Mathur** — Cloud-Native Architect (GCP | GitOps | OpenShift | Kubernetes | Telco Cloud). Scenario company: **XYZ Company**, a completely fictional operator invented for this demo. All code written from scratch; no real employer or client files, data, names or project IDs.

## What gets built

```mermaid
flowchart TD
    A["terraform apply"] --> B["Network module<br/>VPC + subnet + firewall"]
    A --> C["IAM module<br/>service accounts + least-privilege roles"]
    B --> D["GKE module<br/>regional cluster + node pool"]
    C --> D
    A --> E["Storage module<br/>GCS bucket, versioning on"]
    D --> F["Platform ready:<br/>apps deploy on GKE"]
    E --> F
```

| Module | Builds |
|---|---|
| `network` | VPC, subnet with pod/service secondary ranges, deny-all ingress + allow-internal firewall rules |
| `iam` | Service accounts for GKE nodes and platform automation, with only the roles they need (log writer, metric writer) |
| `gke` | Regional GKE cluster, Workload Identity on, separately managed node pool with auto-repair/auto-upgrade |
| `storage` | Regional GCS bucket with uniform access, versioning, and a 90-day lifecycle rule |

## Layout

```
terraform/
  main.tf          # root module - wires the four modules together
  providers.tf     # Google provider + version pins
  variables.tf     # project, region, environment inputs
  outputs.tf       # VPC name, cluster name, bucket name
  modules/
    network/  iam/  gke/  storage/
docs/
  how-it-works.md  # step-by-step walkthrough
```

## Run it (against your own GCP project)

```bash
cd terraform
terraform init
terraform plan -var="project_id=your-project-id" -var="region=europe-west3"
terraform apply -var="project_id=your-project-id" -var="region=europe-west3"
```

Sample values in this repo (`xyz-company-demo`) are placeholders — nothing
here points at a real cloud project.

## Design notes

- **Modules, not copy-paste** — the same network/IAM/GKE/storage modules are
  reused for every environment; only variables change.
- **Secure by default** — deny-all ingress firewall, least-privilege service
  accounts, uniform bucket-level access, Workload Identity instead of keys.
- **State safety** — `*.tfstate` is git-ignored; in real use the state would
  live in a remote GCS backend with locking.

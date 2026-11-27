# How It Works — Step by Step

A **landing zone** is the ready-made foundation of a cloud account: before
any application team deploys anything, the network, identity, security and
shared services must already exist. This demo builds that foundation on GCP
with Terraform.

## Steps

```mermaid
flowchart LR
    A["1 · terraform init<br/>download provider"] --> B["2 · terraform plan<br/>preview changes"]
    B --> C["3 · terraform apply<br/>create resources"]
    C --> D["4 · Network + IAM<br/>created first"]
    D --> E["5 · GKE + Storage<br/>built on top"]
    E --> F["6 · Platform ready<br/>for workloads"]
```

1. **init** — Terraform downloads the Google provider and prepares the
   working directory.
2. **plan** — Terraform compares the code with the real cloud and shows
   exactly what it will create, change or delete. Nothing is built yet.
3. **apply** — on confirmation, Terraform creates the resources through the
   GCP API.
4. **Network + IAM first** — the VPC, subnet and firewall rules, plus the
   service accounts. Everything else depends on these.
5. **GKE + Storage** — the cluster is placed inside the new VPC and runs
   under the IAM service account; the GCS bucket is created alongside.
6. **Platform ready** — application teams can now deploy onto GKE. The
   foundation (networking, identity, security) is already correct.

## Why modules?

Each building block (network, IAM, GKE, storage) is a separate Terraform
module with its own inputs and outputs. The root `main.tf` only wires them
together. Result: the dev, test and prod landing zones are built from the
same tested code — only the variables differ.

## Simple technical summary

- **Network** — custom VPC, one regional subnet, secondary ranges for GKE
  pods and services, deny-all ingress at the lowest priority.
- **IAM** — dedicated service accounts, least-privilege roles only.
- **GKE** — regional cluster, Workload Identity, managed node pool with
  auto-repair and auto-upgrade.
- **Storage** — GCS bucket, uniform access, versioning, lifecycle cleanup.

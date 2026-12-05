# Berth

**A Kubernetes operator that gives teams self-service tenants.**

A platform team defines a `Tenant` once. Berth turns it into everything a team needs to run safely on a shared AKS cluster:
namespace, RBAC, ResourceQuota, NetworkPolicy and a Key Vault-backed secret.

> Status: 🚧 in progress. The platform layer (Terraform + CI) is being built first; the operator follows.

## Architecture

```
                 ┌──────────────── Azure (rg-berth-dev) ────────────────┐
                 │  vnet-berth-dev  10.20.0.0/16                         │
                 │   ├─ snet-aks-nodes          10.20.0.0/22  ── AKS     │
                 │   └─ snet-private-endpoints  10.20.8.0/24  ── KV, ACR │
                 └───────────────────────────────────────────────────────┘
                                         │
             Flux (GitOps) ──► Gateway API · cert-manager · Prometheus
                                         │
                          Berth operator ──► Tenant CR
                                               ├─ Namespace
                                               ├─ RBAC
                                               ├─ ResourceQuota
                                               ├─ NetworkPolicy
                                               └─ Key Vault secret
```

## Repo layout

```
infra/terraform/
  modules/network/   VNet + subnets (reusable module)
  envs/dev/          dev environment, composes the modules
.github/workflows/   CI: terraform fmt + validate on every PR
```

## Run it locally

```bash
cd infra/terraform/envs/dev
terraform init -backend=false
terraform validate
```

## Roadmap

- [x] Network module (VNet, subnets) + dev environment
- [x] CI: `terraform fmt` and `validate` on every PR
- [ ] Private AKS cluster module + Key Vault with private endpoint
- [ ] Plan-on-PR against a real subscription, remote state in Azure Storage
- [ ] Flux bootstrap, Gateway API, cert-manager on a local kind cluster
- [ ] Prometheus + one SLO alert
- [ ] Checkov / tflint in CI
- [ ] Berth operator (Go, kubebuilder): `Tenant` CRD + controller

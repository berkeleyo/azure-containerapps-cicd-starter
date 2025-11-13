# 🚀 Azure Container Apps CI/CD Starter (GitHub Actions)

[![Redaction Status](https://img.shields.io/badge/Secrets-Redacted-success)](./docs/SECURITY.md)
[![IaC](https://img.shields.io/badge/Infra-Bicep-blue)](https://learn.microsoft.com/azure/azure-resource-manager/bicep/)
[![Pipelines](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-lightgrey)](.github/workflows/deploy-app.yml)

> **Purpose:** Opinionated, security-aware starter for deploying a containerised workload to **Azure Container Apps** using **GitHub Actions** and **Bicep**.  
> All content is production-style but fully **redacted**: no real secrets, IPs, or tenant details.

---

## 🧭 Use Case

This repo documents a real-world style project where you:

- Build and test a containerised web API.
- Scan the image for vulnerabilities.
- Push to an Azure Container Registry (ACR).
- Deploy to **Azure Container Apps** using Bicep + GitHub Actions.
- Support **blue/green-style** deployments via revision labels.

This is ideal as a **portfolio** or **reference implementation** for:

- Cloud / Platform Engineers
- DevOps / SRE
- Security-conscious teams who want build → scan → deploy patterns

---

## 🧱 Repository Structure

```text
.
├─ README.md                    # You are here – overview, lifecycle, quickstart
├─ RUNBOOK.md                   # Operational runbook (day 0 / day 1 / day 2)
├─ .gitignore                   # Clean defaults for an app + infra repo
├─ bicep/
│  ├─ main.bicep                # Entry point for Container Apps environment & app
│  └─ modules/
│     ├─ aca-environment.bicep  # Container Apps environment + logging
│     ├─ aca-app.bicep          # Container App definition (image, scale, secrets)
│     └─ registry.bicep         # Azure Container Registry
├─ .github/
│  └─ workflows/
│     └─ deploy-app.yml         # GitHub Actions CI/CD pipeline
├─ scripts/
│  ├─ build-and-push.ps1        # Local helper to build & push container
│  ├─ deploy-infra.ps1          # Deploy Bicep templates
│  ├─ destroy-infra.ps1         # Tear down non-prod environment
│  └─ workflow.sample.json      # Example of safe workflow inputs/config
└─ docs/
   ├─ OVERVIEW.md               # Problem, scope, personas
   ├─ ARCHITECTURE.md           # Logical + deployment architecture
   ├─ CUTOVER_CHECKLIST.md      # Go-live steps for a new revision
   ├─ ROLLBACK.md               # Rollback strategy (blue/green)
   └─ SECURITY.md               # Redaction + security notes
```

---

## 🔁 Delivery Lifecycle (End-to-End)

```mermaid
flowchart LR
  A[1️⃣ Plan] --> B[2️⃣ Design]
  B --> C[3️⃣ Build - App + IaC]
  C --> D[4️⃣ Validate - Tests & Scan]
  D --> E[5️⃣ Deploy - Infra + App]
  E --> F[6️⃣ Cutover - New Revision Live]
  F --> G[7️⃣ Operate - Monitor & Tune]
  G --> H[8️⃣ Retire - Old Revisions/Env]
```

### 1️⃣ Plan

- Define the **service** (API / worker) and expected traffic.
- Agree **environments** (e.g. `dev`, `test`, `prod`).
- Decide how **image scanning** and **approvals** will work.

### 2️⃣ Design

- Choose **Container Apps** architecture (single app vs microservices).
- Design **networking & identity** (managed identity, private endpoints if needed).
- Define **observability** (logs, metrics, alerts).

### 3️⃣ Build – App + IaC

- Containerised app (e.g. simple HTTP API or worker) – kept generic here.
- Bicep modules:
  - ACR + permissions
  - Container Apps Environment
  - Container App with revision labels & scale rules.

### 4️⃣ Validate – Tests & Scan

- Unit/integration tests in your app repo (out of scope here).
- Container image scan step (placeholder in pipeline).
- Bicep validation via `what-if`.

### 5️⃣ Deploy – Infra + App

- Infra deploy stage uses Bicep via `az deployment group create`.
- App deploy stage updates Container App image & revision.
- Uses **GitHub OIDC** + federated credentials – no secrets committed.

### 6️⃣ Cutover – New Revision Live

- New revision deployed with a **fraction of traffic** (or manual swap).
- If healthy, shift all traffic to new revision.
- If unhealthy, use rollback runbook to send traffic back.

### 7️⃣ Operate – Monitor & Tune

- Review logs/metrics (requests, latency, failures, CPU).
- Tune autoscaling rules.
- Regularly update base images and re-scan.

### 8️⃣ Retire – Old Revisions / Environment

- Disable or delete unused revisions.
- For non-prod, decommission environment when no longer needed.

---

## 🚀 Quickstart

> This assumes you already have: an Azure subscription, GitHub repository, and permissions to create resources.

### 1. Clone the repo

```bash
git clone <your-repo-url>.git
cd <your-repo-folder>
```

### 2. Review key files

- `bicep/main.bicep` – infra entry point.
- `.github/workflows/deploy-app.yml` – CI/CD pipeline.
- `scripts/deploy-infra.ps1` – local infra deployment helper.
- `docs/SECURITY.md` – how this stays redaction-safe.

### 3. Configure GitHub secrets / variables

Create the following repository **secrets/variables** (example names only):

- `AZURE_TENANT_ID` (secret)
- `AZURE_SUBSCRIPTION_ID` (secret or variable)
- `AZURE_CLIENT_ID` (secret for federated identity)
- `AZURE_RESOURCE_GROUP` (variable, e.g. `rg-aca-dev`)
- `AZURE_LOCATION` (variable, e.g. `uksouth`)
- `ACR_NAME` (variable, e.g. `acrexample`)

> ⚠️ Do **not** hard-code these values in workflows or Bicep. Keep them in secrets/variables or local untracked config.

### 4. Deploy infra locally (optional)

```powershell
./scripts/deploy-infra.ps1 `
  -EnvironmentName "dev" `
  -Location "uksouth"
```

### 5. Run the pipeline

- Push to `main` or create a PR depending on your chosen trigger.
- Observe:
  - Build + test
  - Scan (placeholder)
  - Deploy infra (if needed)
  - Deploy app image to Container Apps

---

## 🧪 Environments & Naming

Example pattern:

| Environment | Example Name | Purpose                    |
|------------|--------------|----------------------------|
| Dev        | `dev`        | Feature testing & changes  |
| Test       | `test`       | Pre-production validation  |
| Prod       | `prod`       | Live traffic               |

Bicep parameters control environment-specific settings (e.g. scale limits, logging retention).

---

## 🛡️ Redaction Badge & Security Statement

> **Redaction Badge**  
> This repository uses the following badge to indicate it has been reviewed for public/portfolio use:
>
> [![Redaction Status](https://img.shields.io/badge/Secrets-Redacted-success)](./docs/SECURITY.md)

> **Security & Redaction Statement**
>
> - ✅ No real IP addresses  
> - ✅ No tenant or subscription IDs in code  
> - ✅ No customer names or internal system identifiers  
> - ✅ No secrets (keys, passwords, connection strings)  
> - ✅ Example values use generic placeholders only  
>
> When adapting this for real use:
>
> - Inject secrets via **Key Vault**, GitHub Secrets, or similar.
> - Use **managed identity** where possible.
> - Keep real hostnames, registry names, and IDs out of version control.

For more detail, see **[`docs/SECURITY.md`](./docs/SECURITY.md)**.

---

## 📘 Documentation Set

- **[`docs/OVERVIEW.md`](./docs/OVERVIEW.md)** – problem, scope, personas  
- **[`docs/ARCHITECTURE.md`](./docs/ARCHITECTURE.md)** – diagrams & flows  
- **[`docs/CUTOVER_CHECKLIST.md`](./docs/CUTOVER_CHECKLIST.md)** – go-live steps  
- **[`docs/ROLLBACK.md`](./docs/ROLLBACK.md)** – how to roll back a revision or deployment  
- **[`docs/SECURITY.md`](./docs/SECURITY.md)** – redaction, secrets, hardening notes  

---

## 📎 License

This project is licensed under the **MIT License** (or a license of your choice).  
See the `LICENSE` file in your fork if you add one.

⚠️ **Note:**  
These templates and documents are provided for **learning, demonstration, and portfolio purposes**.  
They are **not** production-ready without security review, architectural validation, and alignment to your organisation’s governance model.

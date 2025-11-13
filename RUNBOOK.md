# 🧪 Azure Container Apps CI/CD RUNBOOK

This runbook describes how to operate the CI/CD flow and Container Apps environment built from this repository.

> All names and IDs below are **examples** only. Replace with real values in your own fork (do not commit them publicly).

---

## 0. Roles & Responsibilities

- **Service Owner** – accountable for the app and cost.
- **Platform Engineer** – maintains infra (Bicep) and pipelines.
- **App Engineer** – owns application code & tests.
- **Security Engineer** – reviews identity, network, and scanning.

---

## 1. Pre-Deployment Checklist

Before enabling the pipeline for a new environment:

1. ✅ Resource group created (e.g. `rg-aca-dev`).
2. ✅ GitHub OIDC / service principal configured with correct RBAC.
3. ✅ Required GitHub secrets & variables populated.
4. ✅ Bicep parameters aligned with environment (location, tags, sku).
5. ✅ Change record / ticket raised where required.

---

## 2. Infra Deployment (Bicep)

### 2.1 Local

```powershell
./scripts/deploy-infra.ps1 `
  -EnvironmentName "dev" `
  -Location "uksouth"
```

Validate in Azure portal:

- Container Apps Environment exists.
- Container Registry exists.
- Log Analytics workspace (if defined) is present.

### 2.2 Pipeline-Driven

Infra can also be deployed as part of the GitHub Actions workflow (e.g. on main branch).  
Check `.github/workflows/deploy-app.yml` for stages:

- **infra-validate** – optional what-if style validation.
- **infra-deploy** – creates or updates infra.

---

## 3. Application Deployment

### 3.1 Build & Push

The pipeline will:

1. Build container image from your application Dockerfile.
2. Run tests (if defined).
3. Push image to ACR.

Locally, you can mimic this using:

```powershell
./scripts/build-and-push.ps1 `
  -EnvironmentName "dev" `
  -ImageTag "dev-001"
```

### 3.2 Deploy to Container Apps

The pipeline then:

- Updates Container App to use the new image tag.
- Creates a **new revision** with the new image.
- Optionally routes a small percentage of traffic to the new revision first.

---

## 4. Cutover to New Revision

Follow `docs/CUTOVER_CHECKLIST.md`, but in short:

1. Confirm new revision is **healthy** (probes, logs, metrics).
2. Manually adjust traffic split (e.g. 20% → 50% → 100%), or allow pipeline automation to promote.
3. Monitor for errors and performance regressions.
4. Once stable, **deactivate or reduce traffic** to old revision.

---

## 5. Rollback

If an issue is detected:

1. Quickly route **100% traffic** back to the previous healthy revision.
2. Confirm errors drop and service is restored.
3. Log an incident / defect for the failed revision.
4. Follow `docs/ROLLBACK.md` for detailed steps and communication.

---

## 6. Day-2 Operations

Routine tasks include:

- Checking logs & metrics (requests, latency, CPU/memory, errors).
- Tuning autoscale settings (min/max replicas, concurrency).
- Rotating base images and dependencies.
- Reviewing RBAC, identities, and network access.

Update internal operational documentation with environment-specific details; keep those out of this public repo.

---

## 7. Decommissioning

For short-lived environments (e.g. feature or test environments):

1. Confirm no active users or dependencies.
2. Export any necessary logs or metrics.
3. Run:

   ```powershell
   ./scripts/destroy-infra.ps1 `
     -EnvironmentName "dev" `
     -Location "uksouth"
   ```

4. Confirm resource group is deleted or contains only expected shared resources.
5. Update change records / tickets accordingly.

---

## 8. Incident Handling

If you suspect a security or availability incident:

1. Stop non-essential changes to the environment.
2. Capture relevant logs and metrics (do not alter evidence).
3. Escalate to your incident response process.
4. Use this repo as **reference only**; never store incident data here.
5. Feed lessons learned back into:
   - Bicep templates
   - Pipeline stages (extra tests, checks)
   - Runbooks and documentation

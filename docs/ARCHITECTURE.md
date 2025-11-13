# 🏗️ Architecture

This document describes the **logical** and **deployment** architecture for the Container Apps CI/CD pattern.

> All names, ranges, and IDs are placeholders only.

---

## Logical Components

- **Azure Container Registry (ACR)** – stores versioned container images.
- **Azure Container Apps Environment** – hosting context for apps.
- **Container App** – the application itself (e.g. web API).
- **GitHub Actions** – CI/CD pipeline.
- **Log/Monitoring** – Log Analytics / monitoring solution (abstracted).

---

## Logical Diagram

```mermaid
flowchart LR
  Dev[Developer Pushes Code] --> GH[GitHub Repo]
  GH --> CI[CI Job: Build & Test]
  CI --> Scan[Image Scan]
  Scan --> ACR[(Container Registry)]
  ACR --> CD[CD Job: Deploy]
  CD --> ACAEnv[Container Apps Environment]
  ACAEnv --> App[Container App Revisions]
  App --> Users[Users / Clients]
```

---

## Deployment Architecture

- **Bicep**:
  - `bicep/main.bicep` orchestrates registry + environment + app.
  - `bicep/modules/registry.bicep` creates ACR.
  - `bicep/modules/aca-environment.bicep` creates Container Apps environment.
  - `bicep/modules/aca-app.bicep` creates Container App with parameters for image, CPU/memory, scale, and revision labels.

- **GitHub Actions**:
  - Builds container image.
  - (Placeholder) runs security scan.
  - Pushes image to ACR.
  - Deploys/updates Container App through `az containerapp` or ARM/Bicep.

---

## Trust Boundaries

- GitHub Actions communicates with Azure using **federated identity** (OIDC).
- Container Apps access other Azure resources via **managed identity**.
- Secrets (e.g. connection strings) are retrieved from a secret store (abstract, not modelled here).


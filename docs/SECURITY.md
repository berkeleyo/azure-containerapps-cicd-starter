# 🔐 Security & Redaction

This repo is built as a **public / portfolio-safe** reference for Azure Container Apps CI/CD.

---

## ✅ Redaction Principles

- No real IP addresses or hostnames.
- No tenant IDs, subscription IDs, or object IDs.
- No customer or organisation names.
- No secrets, keys, passwords, or connection strings.
- Only **placeholder** values in templates and docs.

---

## 🔑 Handling Secrets in Real Use

When you adapt this for a real environment:

- Store secrets in **Azure Key Vault** or your equivalent secret manager.
- Use **managed identities** wherever possible.
- Configure GitHub to use **OIDC** for Azure authentication.
- Keep real configuration values in:
  - GitHub secrets / variables
  - Local untracked files (added to `.gitignore`)

---

## 🛡️ Hardening Considerations

The pattern encourages:

- Least privilege for GitHub → Azure and app → data access.
- Centralised logging and monitoring.
- Rollback capability via revisions.

You should extend and harden this for your production standards (network isolation, private endpoints, dedicated workspaces, etc.).

---

## 📌 Badge Meaning

The **Redaction** badge in `README.md` indicates the repo has been sanitised.  
If you fork and add real settings, **you are responsible** for keeping your fork safe.

> When in doubt, assume a value is sensitive and **do not commit it**.

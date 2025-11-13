# ↩️ Rollback Guide – Container App Revisions

This guide explains how to back out a problematic deployment.

---

## 1. When to Roll Back

Roll back if you observe:

- Significant error rate increase.
- Latency spikes or timeouts.
- Functional regression impacting users.
- Infrastructure misconfiguration causing instability.

---

## 2. Revision-Based Rollback (Preferred)

1. Identify last known good revision (e.g. via portal or CLI).
2. Route **100% traffic** back to that revision.
3. Confirm metrics and logs stabilise.
4. Mark the faulty revision as inactive once confirmed.

---

## 3. Infrastructure Rollback

If Bicep changes caused issues:

1. Re-deploy previous version of templates (from prior commit/tag).
2. Validate infra configuration again.
3. If needed, recreate environment and re-deploy stable image.

---

## 4. Verification After Rollback

- [ ] All functional tests pass against the restored revision.
- [ ] Error rates and latency back to baseline.
- [ ] No unexpected data loss or configuration drift.

---

## 5. Lessons Learned

After rollback, capture:

- Root cause (technical + process).
- Changes to add to CI/CD (extra tests, checks).
- Updates required to templates or runbooks.

Update this documentation in your private/internal copy if more detail is needed.

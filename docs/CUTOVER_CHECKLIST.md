# ✅ Cutover Checklist – New Container App Revision

Use this when promoting a new revision of the Container App.

---

## 1. Governance & Approvals

- [ ] Change record / ticket approved.
- [ ] Risk and impact reviewed (especially for production).
- [ ] Stakeholders informed of deployment window.

---

## 2. Technical Readiness

- [ ] CI pipeline passed (build + tests).
- [ ] Image scan completed with acceptable results.
- [ ] Infra validation (if changes) passed without unexpected deletions.
- [ ] Config for environment (variables, secrets) verified.

---

## 3. Pre-Cutover Checks

- [ ] New revision deployed with **low traffic** or no traffic initially.
- [ ] Health probes passing (startup / liveness / readiness).
- [ ] Logs show no critical errors under test load.
- [ ] Dashboards / alerts in place.

---

## 4. Cutover Execution

- [ ] Increase traffic to new revision gradually (e.g. 20% → 50% → 100%).  
- [ ] Monitor key metrics (errors, latency, CPU, memory).
- [ ] Confirm client experience remains acceptable.

---

## 5. Post-Cutover

- [ ] Old revision marked as inactive or with 0% traffic once confident.
- [ ] Incident / change record updated with outcomes.
- [ ] Any temporary diagnostics or feature flags reviewed/removed.

If issues occur during or after cutover, follow **`docs/ROLLBACK.md`**.

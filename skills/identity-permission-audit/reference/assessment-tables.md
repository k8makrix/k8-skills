# Assessment tables

## Identity inventory (Step 2)

Catalog the identity landscape:

| Identity type | Approximate count | Governance | Lifecycle management | Risk level |
|--------------|-------------------|------------|---------------------|------------|
| **Human users** (employees) | (count) | (managed/ad hoc) | (automated provisioning/manual) | (based on access breadth) |
| **Human users** (contractors/vendors) | (count) | (managed/ad hoc) | (automated/manual, offboarding process?) | (typically higher -- external access) |
| **Service accounts** | (count) | (documented/undocumented) | (rotated/static credentials) | (high if over-permissioned) |
| **Machine identities** (workload identity, managed identity) | (count) | (managed/ad hoc) | (automated/manual) | (varies) |
| **API keys / tokens** | (count) | (rotated/static, scoped/broad) | (expiration enforced?) | (high if long-lived and broad) |
| **Cross-account / federated roles** | (count) | (documented/ad hoc) | (reviewed/static) | (high -- trust boundary crossing) |

## Permission scope assessment (Step 3)

| Identity / role | Permissions granted | Permissions actually used | Scope gap | Last reviewed | Risk |
|----------------|--------------------|--------------------------|-----------|--------------|----|
| (e.g., Admin role) | (broad description) | (what's actually exercised) | (wide/moderate/tight) | (date or "never") | (critical/high/med/low) |
| (e.g., CI/CD service account) | (broad description) | (what's actually exercised) | (wide/moderate/tight) | (date or "never") | (critical/high/med/low) |

## AI baseline quality (Step 4)

If the organization uses or plans to use AI-powered security tools, assess whether the current permission landscape supports meaningful behavioral baselines:

| Factor | Assessment | Impact on AI analysis |
|--------|-----------|---------------------|
| **Permission uniformity** -- do many identities share the same broad role? | (yes/no) | AI can't distinguish individual behavior when everyone has the same permissions |
| **Permission stability** -- do permissions change frequently? | (stable/volatile) | Frequent changes make it hard for AI to establish what "normal" looks like |
| **Activity-to-permission ratio** -- do identities routinely use all granted permissions? | (most/some/few) | Wide gaps mean AI baselines include activities that shouldn't be normal |
| **Orphaned identities** -- are there active identities with no recent activity? | (many/few/none) | Dormant accounts with broad access are prime targets; AI may not flag them if they're "within baseline" |
| **Shared credentials** -- are credentials shared across people or systems? | (yes/no) | AI can't build individual behavioral profiles from shared identities |

## Identity-to-resource ownership (Step 5)

| Resource type | Ownership tagged? | Owning identity clear? | Orphaned resources? | Impact if compromised |
|--------------|-------------------|----------------------|--------------------|--------------------|
| Storage (S3, Blob, GCS) | (yes/partial/no) | (yes/no) | (count or "unknown") | (data exposure risk) |
| Compute (EC2, VMs, containers) | (yes/partial/no) | (yes/no) | (count or "unknown") | (lateral movement risk) |
| Databases | (yes/partial/no) | (yes/no) | (count or "unknown") | (data breach risk) |
| Networking (VPCs, subnets) | (yes/partial/no) | (yes/no) | (count or "unknown") | (network pivot risk) |
| Secrets / key vaults | (yes/partial/no) | (yes/no) | (count or "unknown") | (credential theft risk) |

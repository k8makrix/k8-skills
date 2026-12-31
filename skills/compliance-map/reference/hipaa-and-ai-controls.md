# HIPAA playbook and AI-specific controls

## HIPAA-specific playbook (Step 7)

When HIPAA is a target framework, add these patterns:

**BAA execution strategy:**
- Inventory all vendors and subprocessors that touch PHI
- Classify by access level: stores PHI, processes PHI, transmits PHI, or incidental access
- Execute BAAs before any PHI flows -- not after. A retroactive BAA is a documented violation.
- Template BAAs are acceptable for low-risk vendors; negotiate custom terms for primary infrastructure providers

**PHI data handling rules:**
- URL parameter protection: Never pass PHI in URL parameters (query strings appear in server logs, browser history, and referrer headers). Use POST bodies or encrypted tokens.
- Opaque token pattern: Generate opaque session tokens that map to PHI server-side. The token travels through the application; the PHI stays in the encrypted store.
- Data at rest: AES-256 encryption minimum. Key management via AWS KMS, Azure Key Vault, or equivalent -- never application-managed keys.
- Data in transit: TLS 1.2+ for all connections. No exceptions for internal services.
- Minimum necessary: Every access request should answer "why does this role need this specific data field?"

**Vendor compliance audit checklist:**
- [ ] BAA executed and on file
- [ ] SOC 2 Type II report reviewed (current year)
- [ ] Data residency confirmed (where is PHI stored geographically?)
- [ ] Breach notification process documented (HIPAA: without unreasonable delay and no later than 60 days after discovery; GDPR, if it also applies: 72 hours to the supervisory authority)
- [ ] Subprocessor list obtained and reviewed
- [ ] Data deletion/return process confirmed for contract termination
- [ ] Encryption at rest and in transit confirmed
- [ ] Access logging enabled and reviewable

**HIPAA-specific gap priorities:**
1. Missing BAAs (immediate -- every day without one is a violation)
2. Unencrypted PHI at rest (critical -- blocks any audit)
3. Missing access logs (high -- auditors check these first)
4. No breach response plan (high -- required by Breach Notification Rule)
5. Incomplete workforce training (medium -- required annually)

## AI-specific controls (Step 8)

When the organization uses AI tools that process sensitive data, add these controls:

**AI data handling:**

| Control | Requirement | Evidence |
|---------|------------|----------|
| Training data governance | No customer/patient data used for model training without explicit consent and legal review | Data processing agreement with AI vendor; training data opt-out confirmed |
| Input sanitization | PII/PHI stripped or tokenized before sending to external AI models | Technical architecture doc showing data flow; sanitization logic reviewed |
| Output review | AI-generated content reviewed by qualified human before use in regulated context | Review log with timestamps, reviewer identity, and disposition |
| Model transparency | AI decision factors documented for any output affecting patients, customers, or compliance | Model card or decision documentation available |
| Vendor AI policies | AI vendor's data retention, training, and sharing policies reviewed and acceptable | Vendor policy review on file; DPA/BAA covers AI processing |

**AI risk classification for compliance:**
- **Tier 1 (low risk):** AI used for internal productivity with non-sensitive data (e.g., summarizing meeting notes)
- **Tier 2 (medium risk):** AI processing confidential data or producing outputs used in business decisions
- **Tier 3 (high risk):** AI processing regulated data (PHI, PII, financial) or producing outputs that affect regulated decisions
- **Prohibited:** AI making autonomous decisions in regulated domains without human review

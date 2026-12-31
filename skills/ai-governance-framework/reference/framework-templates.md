# AI governance framework templates

## Step 2: Risk classification

```
## AI Risk Classification: {{Organization}}

### Tier 1: Low risk -- use freely
AI applications where errors have minimal impact and no sensitive data is involved.

| Use case | Example tools | Data involved | Why low risk |
|----------|--------------|---------------|-------------|
| {{use case}} | {{tools}} | {{data type}} | {{rationale}} |

### Tier 2: Medium risk -- use with guardrails
AI applications where errors could cause moderate harm, involve some sensitive data, or produce outputs used in business decisions.

| Use case | Example tools | Data involved | Required guardrails |
|----------|--------------|---------------|-------------------|
| {{use case}} | {{tools}} | {{data type}} | {{what controls are needed}} |

### Tier 3: High risk -- use with oversight
AI applications where errors could cause significant harm, involve highly sensitive data, or produce outputs affecting customers, patients, or regulated decisions.

| Use case | Example tools | Data involved | Required oversight |
|----------|--------------|---------------|-------------------|
| {{use case}} | {{tools}} | {{data type}} | {{what approval/review is needed}} |

### Tier 4: Prohibited
AI applications the organization will not allow under any circumstances.

| Use case | Why prohibited | Alternative |
|----------|---------------|-------------|
| {{use case}} | {{rationale}} | {{what to do instead}} |
```

## Step 3: Acceptable use policy

```
## AI Acceptable Use Policy

### Purpose
This policy establishes guidelines for how {{Organization}} employees use AI tools in their work. It applies to all AI tools, including those provided by the company and those individually adopted.

### Scope
This policy applies to:
- All employees, contractors, and vendors
- All AI tools (chatbots, copilots, image generators, voice tools, custom models)
- All use cases (internal productivity, customer-facing, product features, decision support)

### General principles
1. **Humans own the output.** AI-generated content must be reviewed by a qualified human before use. The human who submits AI output is accountable for its accuracy.
2. **Data classification drives permission.** What you can put into an AI tool depends on the data's sensitivity tier and the tool's security posture.
3. **Transparency with stakeholders.** When AI significantly contributes to a deliverable shared with customers or external parties, disclose its use as appropriate for the context.
4. **No autonomous high-stakes decisions.** AI may inform but must not make final decisions in Tier 3 use cases without human review and approval.

### Data handling rules

| Data type | Tier 1 tools (public AI) | Tier 2 tools (enterprise AI with BAA/DPA) | Tier 3 tools (on-premise/private) |
|-----------|--------------------------|-------------------------------------------|----------------------------------|
| Public data | Allowed | Allowed | Allowed |
| Internal data | Allowed with caution | Allowed | Allowed |
| Confidential data | Not allowed | Allowed with controls | Allowed |
| PII/PHI | Not allowed | Allowed with specific controls | Allowed |
| Classified/regulated | Not allowed | Case-by-case approval | Allowed with controls |

### What's always off-limits
- Inputting credentials, API keys, or authentication tokens into any AI tool
- Using AI to generate content that impersonates specific individuals
- Using AI to make final hiring, firing, or disciplinary decisions without human review
- Training or fine-tuning models on proprietary data without legal and security review
- Using AI outputs in regulatory filings without expert human validation
- {{org-specific prohibitions}}
```

## Step 4: Vendor evaluation criteria

```
### AI Vendor Evaluation Criteria

When evaluating a new AI tool or vendor, assess against these criteria:

| Category | Question | Must-have | Nice-to-have |
|----------|----------|-----------|-------------|
| **Data handling** | Where is data processed? Stored? Can it be deleted? | Data processed in-region; no training on customer data | SOC 2 Type II certification |
| **Security** | What's the authentication model? Encryption? | SSO integration; encryption at rest and in transit | Penetration test results available |
| **Compliance** | Does the vendor support our regulatory requirements? | BAA available (if HIPAA); DPA available (if GDPR) | FedRAMP authorization (if gov) |
| **Transparency** | Can you explain how the model works? What data was it trained on? | Model card or documentation available | Bias testing results available |
| **Control** | Can we set usage policies, restrict features, audit usage? | Admin controls for data sharing settings | Usage analytics and audit logs |
| **Exit** | Can we export our data? What happens if we cancel? | Data export available; data deleted on termination | No lock-in on proprietary formats |
| **Liability** | Who is responsible for AI-generated errors? | Clear terms on liability and indemnification | IP indemnification for generated content |
```

## Step 5: Governance structure

```
### Governance Structure

**AI Governance Owner:** {{role -- e.g., CTO, CISO, Head of Product, or dedicated AI Governance Lead}}

**Review cadence:**
| Activity | Frequency | Participants | Output |
|----------|-----------|-------------|--------|
| Policy review | Quarterly | Governance owner + legal + security | Updated policy if needed |
| Tool inventory audit | Quarterly | IT + governance owner | Current list of approved and shadow AI tools |
| Incident review | As needed | Governance owner + affected team | Incident report and policy update if needed |
| New tool approval | As requested | Governance owner + security + legal | Approval/denial with conditions |
| Risk tier review | Semi-annually | Governance owner + business leads | Updated risk classifications |

**Escalation path:**
1. Employee identifies a new AI use case or tool -> checks risk tier
2. Tier 1-2: proceed within policy guidelines
3. Tier 3: submit request to governance owner for review
4. Tier 4: not permitted; if business case exists, escalate to {{executive sponsor}} for exception review
5. Incidents: report immediately to {{security/governance contact}}

**Training requirements:**
| Role | Required training | Frequency |
|------|------------------|-----------|
| All employees | AI acceptable use basics (30 min) | Annual |
| Team leads / managers | AI risk assessment and oversight (60 min) | Annual |
| Developers building AI features | AI product development guidelines (half day) | At onboarding + annual refresh |
| Governance team | Full governance framework + incident response (full day) | At appointment + annual |
```

## Step 6: Rollout plan

```
### Policy Rollout Plan

**Phase 1: Draft and review ({{duration}})**
- Draft policy using this framework
- Review with legal, security, and HR
- Review with 2-3 business leads for practicality check
- Revise based on feedback

**Phase 2: Communicate ({{duration}})**
- All-hands or department-level introduction
- Written policy published to internal wiki/handbook
- FAQ document covering common scenarios
- Designated contact for questions

**Phase 3: Enable ({{duration}})**
- Training sessions (role-appropriate, per schedule above)
- Tool inventory and tier classification of existing tools
- Vendor evaluation for any unapproved tools currently in use

**Phase 4: Enforce and iterate (ongoing)**
- First governance review at {{date}}
- Incident response process active
- Quarterly policy review cycle begins
```

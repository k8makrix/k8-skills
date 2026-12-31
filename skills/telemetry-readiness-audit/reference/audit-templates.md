# Telemetry readiness audit templates

## Step 2: Telemetry source inventory

| Log source | Enabled? | What it captures | Retention | Format | Gaps |
|-----------|----------|-----------------|-----------|--------|------|
| Cloud audit logs (CloudTrail, Activity Log, Audit Logs) | (yes/no/partial) | (API calls, resource changes, admin actions) | (days) | (structured/unstructured) | (known gaps) |
| Authentication logs (Entra ID, Okta, AWS IAM) | (yes/no/partial) | (logins, MFA events, token issuance, failures) | (days) | (structured/unstructured) | (known gaps) |
| Network flow logs (VPC Flow, NSG Flow) | (yes/no/partial) | (traffic patterns, connections, denied flows) | (days) | (structured/unstructured) | (known gaps) |
| Application logs | (yes/no/partial) | (user actions, errors, business events) | (days) | (structured/unstructured) | (known gaps) |
| DNS logs | (yes/no/partial) | (domain resolution, suspicious lookups) | (days) | (structured/unstructured) | (known gaps) |
| Container/orchestration logs | (yes/no/partial) | (pod lifecycle, scheduling, resource usage) | (days) | (structured/unstructured) | (known gaps) |
| Third-party SaaS logs | (yes/no/partial) | (user activity in connected apps) | (days) | (structured/unstructured) | (known gaps) |

## Step 3: Telemetry coverage by AI use case

| AI use case | Required signals | Available? | Quality | Gap severity |
|------------|-----------------|------------|---------|-------------|
| Identity behavioral baseline (UEBA) | Auth events, API calls by identity, resource access patterns, session data | (full/partial/none) | (good/fair/poor) | (critical/high/med/low) |
| Anomaly detection | Historical baselines of normal activity, consistent timestamps, identity correlation | (full/partial/none) | (good/fair/poor) | (critical/high/med/low) |
| Attack path reconstruction | Cross-service audit trails, identity pivots, privilege escalation events, credential changes | (full/partial/none) | (good/fair/poor) | (critical/high/med/low) |
| Threat correlation | Multi-source log aggregation, normalized formats, shared identifiers | (full/partial/none) | (good/fair/poor) | (critical/high/med/low) |

## Step 4: Tag coverage assessment

| Tag dimension | Standard defined? | Applied consistently? | Coverage estimate | Impact on AI analysis |
|--------------|-------------------|----------------------|-------------------|---------------------|
| **Resource ownership** (team, service) | (yes/no) | (yes/partial/no) | (~%) | (AI can't attribute anomalies to responsible teams) |
| **Environment** (prod, staging, dev) | (yes/no) | (yes/partial/no) | (~%) | (AI may baseline dev activity as normal for prod) |
| **Data sensitivity** (public, internal, PII, PHI) | (yes/no) | (yes/partial/no) | (~%) | (AI can't prioritize alerts by data risk) |
| **Cost center / business unit** | (yes/no) | (yes/partial/no) | (~%) | (AI can't scope analysis to business context) |
| **Compliance scope** (in-scope, out-of-scope) | (yes/no) | (yes/partial/no) | (~%) | (AI may mix regulated and non-regulated resources in analysis) |

## Step 5: Log quality dimensions

| Dimension | Score | Evidence | Impact on AI |
|-----------|-------|----------|-------------|
| **Completeness** -- % of actions logged across services | (Red/Yellow/Green) | (which services are unlogged?) | (AI builds baselines from partial data, missing real patterns) |
| **Consistency** -- standardized formats and field names across sources | (Red/Yellow/Green) | (how many log formats? any normalization?) | (AI can't correlate events across sources with inconsistent schemas) |
| **Freshness** -- latency from event occurrence to log availability | (Red/Yellow/Green) | (real-time, minutes, hours, batch?) | (AI detects threats only as fast as logs arrive) |
| **Retention** -- how far back historical data is available | (Red/Yellow/Green) | (days of retention per source) | (AI needs 30-90 days minimum to build behavioral baselines) |
| **Identity correlation** -- can every log entry be traced to a source identity? | (Red/Yellow/Green) | (% of logs with identity fields) | (AI can't build UEBA profiles without identity linkage) |
| **Structured output** -- are logs machine-parseable without custom parsing? | (Red/Yellow/Green) | (JSON, CSV, free-text?) | (Unstructured logs require expensive parsing before AI can use them) |

## Step 6: Readiness scorecard

```
# Telemetry Readiness Audit -- {{client_name}}

**Generated:** (date)
**AI tool under evaluation:** (name/type)
**Cloud environment(s):** (AWS/Azure/GCP/hybrid)

## Readiness Scorecard

| Dimension | Score | Key finding |
|-----------|-------|-------------|
| Telemetry completeness | (R/Y/G) | (one sentence) |
| Log consistency | (R/Y/G) | (one sentence) |
| Freshness/latency | (R/Y/G) | (one sentence) |
| Retention depth | (R/Y/G) | (one sentence) |
| Tag discipline | (R/Y/G) | (one sentence) |
| Identity correlation | (R/Y/G) | (one sentence) |

**Overall readiness:** (Ready / Ready with conditions / Not ready)

## Critical Gaps

(Ranked list of gaps that will most impact AI analysis accuracy)

1. (Gap) -- Impact: (what the AI will get wrong without this)
2. (Gap) -- Impact: (what the AI will get wrong without this)
3. (Gap) -- Impact: (what the AI will get wrong without this)

## Remediation Roadmap

### Before tool deployment (must-do)
- (Action) -- addresses (gap) -- estimated effort: (S/M/L)
- (Action) -- addresses (gap) -- estimated effort: (S/M/L)

### Within first 30 days
- (Action) -- addresses (gap) -- estimated effort: (S/M/L)

### Within first 90 days
- (Action) -- addresses (gap) -- estimated effort: (S/M/L)

## Baseline Building Requirements

- Minimum data needed before AI baselines are meaningful: (days/weeks)
- Expected false positive rate during baseline period: (high/medium)
- Recommended tuning cadence during first 90 days: (weekly/biweekly)

## Open Questions
- (Unresolved items)
```

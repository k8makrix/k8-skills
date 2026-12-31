# Security questionnaire by vendor type

**For all vendors:**
- Data handling: Where is data stored? Is it encrypted at rest and in transit? What encryption algorithms and key lengths?
- Access controls: How is access to customer data controlled? Is there role-based access? How are privileged accounts managed?
- Incident response: What is the vendor's breach notification timeline? Do they have a documented incident response plan?
- Business continuity: What is the RTO/RPO? Where are backups stored? Has DR been tested?
- Compliance: What certifications does the vendor hold (SOC 2, ISO 27001, etc.)? When was the last audit? Can they share the report?

**For vendors handling sensitive data (add):**
- Subprocessor management: Who are the subprocessors? How are they vetted?
- Data residency: In which regions is data stored? Can data residency be contractually guaranteed?
- Vulnerability management: What is the patching cadence? Is there a bug bounty program?
- Employee security: Background checks? Security training frequency? Least-privilege access enforcement?
- Data lifecycle: How is data deleted on contract termination? Is deletion certified?

**For infrastructure/platform vendors (add):**
- Network security: Network segmentation? DDoS protection? WAF?
- Logging and monitoring: What audit logs are available to customers? Retention period?
- Multi-tenancy isolation: How is customer data isolated? Shared or dedicated infrastructure?

**For vendors with AI/ML capabilities (add):**
- AI training data: Is customer data used to train or improve models? Can customers opt out? Is training data shared across customers?
- AI failure transparency: Does the vendor document known failure modes, false positive/negative rates, and confidence thresholds? Can the customer tune sensitivity?
- Baseline requirements: What telemetry quality, log coverage, and tag consistency does the vendor need from the customer's environment to build accurate AI baselines (e.g., for UEBA or anomaly detection)?
- AI explainability: When the AI flags an anomaly or makes a recommendation, can it trace back to specific events, identities, and resources -- or is it a black-box score?
- Model update cadence: How often do detection or analysis models update? Are updates tested against customer-specific baselines before deployment? Can the customer pin a model version?
- AI-specific incident handling: If the AI produces a false positive that triggers an incident response, what's the vendor's process for tuning and preventing recurrence?

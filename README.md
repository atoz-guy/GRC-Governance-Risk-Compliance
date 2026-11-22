# GRC Portfolio

Practical governance, risk and compliance tools built in Excel: the kind a consultant can open on a client call and use right away. Each project ships with a working workbook filled with **fictional sample data**, a sample 2-page executive summary, and screenshots. 

| Project | What it does | Frameworks |
|---|---|---|
| [CMMC Level 1 Readiness Dashboard](cmmc-level1-readiness-dashboard/) | Scores a small defense contractor against the 17 CMMC Level 1 practices, tracks evidence, flags gaps, and produces a plain-language summary for the business owner. | CMMC 2.0 Level 1, FAR 52.204-21, 32 CFR Part 170 |
| [IAM & API Access Hygiene Scorecard](iam-access-hygiene-scorecard/) | Weighted identity and access risk assessment for a utility moving to the cloud (SAP RISE on AWS, Entra ID): vendor access, privileged access, service accounts, API exposure. | NIST CSF 2.0, NERC CIP-004/005/007 |

[![CMMC Level 1 dashboard](cmmc-level1-readiness-dashboard/screenshots/dashboard.png)](cmmc-level1-readiness-dashboard/)

## How these were built

Each tool started from a conversation with a firm doing real GRC work, then was designed around how they work with clients: short scoping calls, evidence-based findings, and summaries a non-technical executive can act on.

Design rules used across all projects:

- **Plain language first.** Every control is written so a business owner understands it without a glossary.
- **Evidence over checkboxes.** Every status has a place to record where the proof lives.
- **Honest scoring.** Scores follow the framework's actual rules (for example, CMMC Level 1 has no partial credit).
- **Works anywhere.** Standard Excel formulas only, no add-ins; executive summaries print as exactly 2 pages.

## Related

- [GRC-Governance-Risk-Compliance](https://github.com/atoz-guy/GRC-Governance-Risk-Compliance): my GRC learning path and healthcare GRC work.

## Disclaimer

All client names, people and findings in these files are fictional. These are readiness and self-assessment tools, not official certifications or audits.

# IAM & API Access Hygiene Scorecard

An Excel assessment toolkit for the **pre-migration scoping phase** of a utility's move to the cloud. It scores identity and access risk across vendor access, privileged access, service accounts and API exposure, then turns the results into a **2-page executive summary** with a phased remediation roadmap.

![Executive summary page 1](screenshots/executive-summary-page1.png)

## The problem

Utilities moving from on-prem systems to platforms like SAP RISE on AWS carry years of identity debt with them: shared vendor integration users, standing admin rights, service accounts nobody owns, and APIs exposed straight from app servers. If those aren't fixed before cutover, they get copied into the new environment. 

## What's in the workbook

| Tab | Purpose |
|---|---|
| **Client Profile** | Sample client, systems in scope, migration phase, how-to steps, scoring method, framework references |
| **Checklist** | 19 controls in 4 categories. Each control: framework mapping, weight (1-3), Status dropdown, evidence / notes, owner |
| **Scoring** | Overall 0-100 risk score and rating, per-category scores, heatmap, chart, editable status points and rating bands |
| **Executive Summary** | Page 1: score, rating, narrative, category risk, top 5 gaps. Page 2: 0-30 / 30-90 / 90+ day remediation roadmap and next steps |

![Checklist tab](screenshots/checklist.png)

## Scoring method

- Status points: **Compliant = 0, At-Risk = 1, Gap Identified = 2**
- Control risk = status points x weight (3 = critical, 2 = high, 1 = moderate)
- Overall score = total control risk / maximum possible risk x 100
- Rating bands: **0-25 Low, 26-50 Moderate, 51-75 High, 76-100 Critical**
- Top gaps are ranked by weighted risk, so a critical control with a gap outranks a moderate one.

![Scoring tab with heatmap and category chart](screenshots/scoring.png)

## Sample output

The sample client is **Pacific Ridge Electric Cooperative** (fictional): a mid-size electric co-op moving from SAP ECC to SAP RISE on AWS, with Microsoft Entra ID for identity. Result: **57/100, High risk**, with Service Accounts & Lifecycle as the highest-risk area.

| Page 1 | Page 2 |
|---|---|
| ![Executive summary page 1](screenshots/executive-summary-page1.png) | ![Executive summary page 2](screenshots/executive-summary-page2.png) |

Full PDF: [sample-executive-summary.pdf](sample-executive-summary.pdf)

## Design decisions

- **Identity first.** API exposure is one category inside the assessment, not the headline; most cloud-migration access risk sits in vendor, admin and service accounts.
- **Weighted, not counted.** A missing MFA control on admin consoles should move the score more than a moderate process gap.
- **Framework-mapped.** Each control maps to NIST CSF 2.0 and, where relevant, NERC CIP-004/005/007, so findings speak the language of utility regulators.
- **Roadmap tied to cutover.** Remediation is sequenced so the highest-risk identity gaps are closed before migration waves begin.

## Disclaimer

A sample assessment for a fictional client, for demonstration only. Framework mappings are indicative and should be confirmed against the client's own compliance scope.

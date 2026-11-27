# CMMC Level 1 Readiness Dashboard

A lightweight Excel tool for running a **15-minute CMMC Level 1 scoping call** with a small defense contractor. It walks through all 17 Level 1 practices in plain language, records where the evidence lives, flags gaps automatically, and produces a **2-page executive summary** a business owner can actually read.

![Dashboard](screenshots/dashboard.png)

## The problem

Small businesses that handle Federal Contract Information (FCI) must meet CMMC Level 1 and affirm it every year in SPRS. Most owners don't know where they stand, and the official guidance is written for compliance professionals, not for a 20-person machine shop.

## What's in the workbook 

| Tab | Purpose |
|---|---|
| **Start Here** | Client details, how-to steps, color key, disclaimer, sources |
| **Assessment** | The 17 practices. Each row: plain-language requirement, the question to ask the client, example evidence, Status dropdown, evidence path, owner, notes, quick-win fix |
| **Dashboard** | Readiness %, status tiles, ready / not-ready banner, score by domain with chart, auto-generated lists of critical gaps (red) and quick wins (amber) |
| **Executive Summary** | Print-ready 2 pages: score, what it means, top 5 priorities; then all 17 practices, next steps and disclaimer |

![Assessment tab](screenshots/assessment.png)

## Sample output

The sample client is **Northwind Machining LLC** (fictional): 7 of 17 practices met, 41% ready.

| Page 1 | Page 2 |
|---|---|
| ![Executive summary page 1](screenshots/executive-summary-page1.png) | ![Executive summary page 2](screenshots/executive-summary-page2.png) |

Full PDF: [sample-executive-summary.pdf](sample-executive-summary.pdf)

## Design decisions

- **17 practices, not 15.** FAR 52.204-21 lists 15 requirements; the CMMC Level 1 assessment guide splits them into 17 practices. The workbook uses the 17.
- **No partial credit.** CMMC Level 1 requires every practice to be met and does not allow POA&Ms, so the banner says "Not yet ready" until the score is 100%. "In Progress" counts as a gap.
- **MFA is a recommended extra, not scored.** MFA is a Level 2 requirement. It is noted on the Assessment tab and in the next steps, but does not affect the Level 1 score.
- **Not Applicable** removes a practice from the denominator; a blank status shows "Assessment incomplete" instead of a misleading score.
- **No dynamic-array functions.** Gap lists use helper ranks with `INDEX`/`MATCH` instead of `FILTER`, so the tool works in any Excel version a client might have.
- **Protected sheets, no password.** Only the yellow input cells are editable, so formulas can't be broken by accident.

## Optional: one-click PDF button

[`ExportPDF.bas`](ExportPDF.bas) is a short VBA macro that saves the Executive Summary as a PDF named `CMMC L1 Summary - <Client> - <date>.pdf`.

1. Open the workbook and save it as **Excel Macro-Enabled Workbook (.xlsm)**.
2. Press **Alt+F11**, then **File > Import File** and choose `ExportPDF.bas`.
3. Insert a shape on the Executive Summary tab, right-click it, choose **Assign Macro**, and select `ExportExecutiveSummaryPDF`.

The plain `.xlsx` is the version to hand to clients, since Windows often blocks macros in files received by email.

## Sources

- FAR 52.204-21, Basic Safeguarding of Covered Contractor Information Systems
- 32 CFR Part 170, Cybersecurity Maturity Model Certification (CMMC) Program
- DoD CIO, CMMC Level 1 Self-Assessment Guide

## Disclaimer

A readiness self-check, not an official CMMC assessment or certification. The official Level 1 self-assessment is recorded in SPRS with an annual affirmation by a senior company official. All sample data is fictional.

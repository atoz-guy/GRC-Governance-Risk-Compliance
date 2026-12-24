# CivicTrack RMF (Risk Management Framework) Package

**Afiz (AJ) Jiwa** | Completed December 24, 2026

*This is a training lab from GRC (Governance, Risk and Compliance) Playground. CivicTrack and the people named here are simulated. The lab scenario is theirs. The decisions and reasons are mine.*

**Word version:** [CivicTrack-RMF-Package.docx](CivicTrack-RMF-Package.docx)

## Summary

CivicTrack Analytics is an internal incident analytics system used by internal staff and hosted in AWS (Amazon Web Services). I took it through all seven RMF steps, from setting the boundary to monitoring it after approval.

| Item | Result |
|---|---|
| System owner | Kofi Mensah |
| AO (Authorizing Official) | Marcus Hale |
| Categorization | Moderate |
| Decision | ATO (Authorization to Operate) with conditions, signed on the 21st |
| Most urgent open item | F-004, a critical vulnerability with the affected feature switched off until it is fixed |

## Findings at a glance

| ID | Finding | Severity | Owner and due date | Status |
|---|---|---|---|---|
| F-001 | Admins on the office network could sign in with a password alone, skipping MFA (Multi-Factor Authentication) | Moderate | Kofi Mensah, due in 30 days | Open, condition of the ATO |
| F-002 | The baseline configuration is not documented | Not stated in the lab | Due in 90 days, owner not stated | Open, condition of the ATO |
| F-003 | Four days of audit events never reached the logging platform | Moderate | Kofi Mensah, no due date stated | Cause found, fix recommended |
| F-004 | Vulnerability in the reporting framework that needs an upgrade | Critical | Kofi Mensah, due in three weeks | Open, risk acceptance requested |

## 1. Prepare: set the boundary

The authorization boundary decides which parts CivicTrack is responsible for protecting.

| Where it sits | Components |
|---|---|
| Inside the system | Web application, application server, database, object storage, admin access node |
| Inherited | Identity provider with SSO (Single Sign-On), logging platform |
| External | External reporting tool |

## 2. Categorize: rate the impact

| What could go wrong | What it harms |
|---|---|
| Case notes leak | Confidentiality |
| A weekly report is quietly edited | Integrity |
| An outage hits in the middle of a response | Availability |

I then used the impact level of each information type:

| Information type | Confidentiality | Integrity | Availability |
|---|---|---|---|
| Case notes | Moderate | Moderate | Moderate |
| Operations reports | Low | Moderate | Moderate |
| Authentication logs | Moderate | Moderate | Low |
| Uploads | Low | Moderate | Low |
| Exports | Moderate | Low | Low |

**Overall rating: Moderate.** This is the high-water mark, meaning the highest impact level across the system's information types, under FIPS (Federal Information Processing Standards) 199.

## 3. Select: choose the controls

The Moderate rating leads to the Moderate baseline in NIST (National Institute of Standards and Technology) SP (Special Publication) 800-53B.

| Risk or need | Control family |
|---|---|
| Someone signs in with a stolen password | IA (Identification and Authentication) |
| Security teams need to investigate suspicious activity | AU (Audit and Accountability) |
| A vulnerability needs a coordinated response | IR (Incident Response) |
| Admins must enforce secure system settings | CM (Configuration Management) |

**Tailored out: AC-18 (Access Control 18, Wireless Access).** There are no wireless components inside the CivicTrack authorization boundary, so this control does not apply.

## 4. Implement: ask for evidence

I asked for the configuration and records that prove each control works, not only a policy or signed statement that says it does.

| Control in place | Evidence requested |
|---|---|
| MFA is enforced | Configuration export from the identity provider |
| System logs are captured | Records from the logging platform |
| Access is restricted by role | Role configuration or ACLs (Access Control Lists) |
| Stored reports and data are encrypted | Storage and database configuration |

## 5. Assess: test the controls

**F-001: MFA bypass for admins on the office network**

- **Control:** IA-2(1), MFA for privileged accounts.
- **What was found:** `identity-config.yaml` contained the setting `skip_mfa_on_trusted_network: true`.
- **Why it matters:** an admin on the office network could sign in with only a password, so one stolen password could be enough to get in.
- **How it was confirmed:** I reviewed the identity provider configuration export, then tested an admin sign-in from the office network with only a password.
- **Why it is Moderate:** the bypass works only from inside the office network and still needs a valid password.
- **Recommended fix:** set `skip_mfa_on_trusted_network` to `false`, then retest.
- **Independence:** the system owner asked for this finding to be removed. I kept it in the report, and it stays open until the retest.

## 6. Authorize: make the risk decision

- **Recommendation:** ATO, on the condition that F-001 is closed in 30 days and F-002 in 90 days, as tracked on the POA&M (Plan of Action and Milestones).
- **Reason:** the residual risk, meaning what is left while the fixes are in progress, is Moderate. The MFA bypass works only from inside the office network, and both open findings have due dates. Closing F-001 means requiring MFA for every admin sign-in, including from the office network.
- **Decision:** ATO with conditions, signed by Marcus Hale on the 21st.

## 7. Monitor: keep watching

**F-003: gap in the audit logs, found five weeks after authorization**

- **What was found:** four days of audit events were missing. The last one arrived Wednesday at 11:04.
- **Cause:** the logging platform changed its access token at 11:05, and the CivicTrack log forwarder never picked up the new one.
- **Why it matters:** those four days of events are lost, so security teams cannot fully investigate activity from that time.
- **Recommended fix:** put the CivicTrack forwarder on the new token.

## Critical vulnerability: F-004

Policy says critical vulnerabilities must be fixed within 15 days, but this upgrade takes three weeks. Because the deadline would be missed, three things went to the AO:

| Action | Detail |
|---|---|
| Track it | A POA&M entry owned by Kofi Mensah, due in three weeks |
| Reduce the risk now | The export feature is switched off until the upgrade is in |
| Ask for a decision | A request for Marcus Hale to accept the remaining risk until then |

The AO makes that call, because accepting risk is the AO's responsibility and not the assessor's.

## Lab screenshots

These show my original answers in GRC Playground. I later reworded two reasons to make them clearer: the AC-18 tailoring and the authorization decision.

**Prepare: the system boundary**

![Prepare: the system boundary](screenshots/01-boundary.png)

**Categorize: impact levels**

![Categorize: impact levels](screenshots/02-categorization.png)

**Select: controls and tailoring**

![Select: controls and tailoring](screenshots/03-control-selection.png)

**Implement: evidence request**

![Implement: evidence request](screenshots/04-evidence-request.png)

**Assess: finding F-001**

![Assess: finding F-001](screenshots/05-finding-F-001.png)

**Authorize: the ATO decision**

![Authorize: the ATO decision](screenshots/06-authorization-decision.png)

**Monitor: finding F-003**

![Monitor: finding F-003](screenshots/07-monitoring-F-003.png)

**Memo to the AO: F-004**

![Memo to the AO: F-004](screenshots/08-memo-F-004.png)

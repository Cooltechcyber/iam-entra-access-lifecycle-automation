# Microsoft Entra ID — IAM Access Lifecycle & PowerShell Automation

**Project 8 | Hands-on IAM Analyst portfolio**

Simulated Microsoft Entra ID **Joiner–Mover–Leaver (JML)** lab demonstrating identity provisioning, department transfers, offboarding, audit evidence, and read-only Microsoft Graph PowerShell verification.

> **Lab disclosure:** Employee, ticket (INC-008), and approvals are simulated. This is not production work.

## Scenario
A fictional employee, Daniel Carter, joined Finance, moved to Human Resources, and was subsequently offboarded.

| Phase | Actions | Verification |
|---|---|---|
| Joiner | Created user and assigned `SG-FIN-Financial-Analysts` | Membership and Entra audit events |
| Mover | Changed department/title; removed Finance; assigned `SG-HR-Employees` | Membership and audit events |
| Leaver | Disabled account, revoked sessions, removed HR membership | Account status, group membership, audit events |
| Automation | Developed Microsoft Graph PowerShell verification script | Positive/negative tests, exit codes |

## Tools
Microsoft Entra ID · Azure Cloud Shell · PowerShell · Microsoft Graph SDK · Entra audit logs · GitHub

## Script
[`scripts/Get-IAMUserStatus.ps1`](scripts/Get-IAMUserStatus.ps1) checks account status, department, job title, and **direct** group memberships. It performs no writes.

**Modules:** `Microsoft.Graph.Authentication`, `Microsoft.Graph.Users`  
**Delegated permissions:** `User.Read.All`, `GroupMember.Read.All`

```powershell
Install-Module Microsoft.Graph.Users -Scope CurrentUser
Connect-MgGraph -Scopes "User.Read.All","GroupMember.Read.All" -UseDeviceCode
./scripts/Get-IAMUserStatus.ps1 -UserPrincipalName "employee@example.com"
```

## Lab results
- `AccountEnabled = False` for the offboarded test user
- Department `Human Resources`, title `HR Specialist`
- No direct group memberships returned
- Successful test: exit code `0`
- Nonexistent account test: expected error and exit code `1`

**Limitations:** A lack of direct group memberships does not establish the absence of all effective access, direct app assignments, roles, or unexpired access tokens. The script verifies lifecycle outcomes; it does **not** automate account provisioning or deprovisioning.

## Documentation and evidence
- [IAM Security Case Study](IAM-Security-Case-Study.md)
- [Screenshot evidence index and upload instructions](screenshots/README.md)
- [PowerShell verification script](scripts/Get-IAMUserStatus.ps1)

Screenshots are uploaded separately after sensitive identifiers are redacted. Listed filenames are an evidence checklist, not a claim that images are already uploaded.

## IAM Analyst competencies
Joiner–Mover–Leaver · Least privilege · Access administration · Offboarding · Audit log review · Microsoft Graph PowerShell · Access verification · Error handling · Security documentation

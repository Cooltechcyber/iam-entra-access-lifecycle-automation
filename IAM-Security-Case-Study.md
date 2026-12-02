# IAM Security Case Study — Employee Access Lifecycle Automation

## Scenario and scope
**Environment:** Microsoft Entra ID lab tenant  
**Work item:** INC-008 (simulated service request and approval)  
**Test identity:** Daniel Carter (fictional lab employee)  
**Role perspective:** IAM Analyst / IAM Security Analyst

This lab simulated the joiner, mover, and leaver (JML) lifecycle, emphasizing least privilege, timely access changes, auditability, and repeatable verification. No production ticket, business approval, or real employee access is claimed.

## Business problem
Organizations must provision access when employees join, update it when they transfer departments, and revoke it when they leave. Delayed removal of old departmental permissions can create excessive access and audit gaps.

## Objectives
- Validate security groups before granting access
- Provision and verify a new employee's access
- Remove outdated access before granting replacement departmental access
- Disable a departing employee and revoke sessions
- Verify directory audit records for sensitive changes
- Use Microsoft Graph PowerShell for repeatable, read-only verification
- Demonstrate positive and negative testing and meaningful exit codes

## Joiner — Finance
1. Reviewed assigned-membership security group `SG-FIN-Financial-Analysts`.
2. Confirmed the lab identity did not already exist.
3. Created Daniel Carter's Entra ID user account.
4. Added the user to the Finance group and verified membership.
5. Inspected the successful **Add member to group** audit event and its target information.

**Evidence:** screenshots 01–06.

## Mover — Finance to Human Resources
1. Created the assigned-membership security group `SG-HR-Employees`.
2. Updated the user's department to **Human Resources** and job title to **HR Specialist**.
3. Removed the user from `SG-FIN-Financial-Analysts`.
4. Added the user to `SG-HR-Employees`.
5. Verified the new membership and absence of former Finance membership.
6. Reviewed successful Finance removal and HR addition audit events.

**Evidence:** screenshots 07–14.

## Leaver — Offboarding
1. Disabled the Entra ID account (`AccountEnabled = false`).
2. Initiated session revocation. Session revocation invalidates supported refresh tokens/session cookies but does not necessarily invalidate already-issued access tokens immediately.
3. Removed the user from the HR security group.
4. Verified the absence of Finance and HR memberships.
5. Reviewed the successful HR membership removal audit and the user update audit showing `AccountEnabled=false`.

**Evidence:** screenshots 15–20.

## PowerShell and Microsoft Graph verification
Connected to Microsoft Graph using delegated read scopes `User.Read.All` and `GroupMember.Read.All`. Verified the account status and direct directory memberships, then developed `scripts/Get-IAMUserStatus.ps1`.

The script:
- Accepts a UPN as a required parameter
- Retrieves display name, UPN, account enabled state, department, and job title
- Retrieves direct group memberships
- Stops on user lookup or membership query errors
- Returns exit code 1 on handled errors; normal completion returned exit code 0 during testing

**Observed lab outcome:** The test account was disabled, assigned to Human Resources with HR Specialist as its job title, and returned no direct group memberships. A nonexistent-user negative test produced the expected error and failure exit code.

**Evidence:** screenshots 21–29, where captured. Module installation and Graph sign-in are session-dependent in Cloud Shell.

## Security analysis
**Risks addressed:** privilege accumulation during transfers, orphaned access after departure, insufficient evidence for access changes, and false assurance from failed automation queries.

**Controls demonstrated:** assigned security group membership, least-privilege access changes, account disabling, session revocation, audit event inspection, read-only Graph queries, and fail-fast script behavior.

## Limitations and interpretation
- This was a simulated lab workflow, not a production implementation.
- The example service request and approval were simulated, not recorded in a real ticketing system.
- No direct group memberships returned does **not** establish the absence of all possible effective access (for example, direct application assignments, privileged roles, or access tokens that remain valid until expiration).
- The script does not provision, move, or offboard users automatically; it **verifies** user status and direct group memberships after lifecycle actions performed in the Entra portal.
- Audit screenshots support the specific operations reviewed; they are not proof of a complete enterprise access review.

## Outcome
Completed a documented JML exercise and a reusable read-only IAM verification script with successful account validation, group membership checks, and negative-test error handling. The workflow illustrates practical IAM Analyst responsibilities: access administration, separation of duties, evidence gathering, and audit-ready verification.

See [README](README.md), [PowerShell script](scripts/Get-IAMUserStatus.ps1), and [screenshot index](screenshots/README.md).

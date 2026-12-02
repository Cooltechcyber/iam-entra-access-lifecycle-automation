

# Project 8 - Microsoft Entra ID IAM Automation
# Script: Get-IAMUserStatus.ps1
# Purpose: Verify employee identity, account status,
#          department, job title, and direct group memberships.
#
# Required Microsoft Graph permissions:
# User.Read.All
# GroupMember.Read.All
#
# This script performs read-only IAM verification.

param(
    [Parameter(Mandatory = $true)]
    [string]$UserPrincipalName
)

# Retrieve employee information
try {
    $user = Get-MgUser `
        -UserId $UserPrincipalName `
        -Property Id,DisplayName,UserPrincipalName,AccountEnabled,Department,JobTitle `
        -ErrorAction Stop
}
catch {
    Write-Host "ERROR: Unable to retrieve employee account." -ForegroundColor Red
    Write-Host $_.Exception.Message
    exit 1
}

# Display IAM account information
$user | Select-Object `
    DisplayName,
    UserPrincipalName,
    AccountEnabled,
    Department,
    JobTitle

# Retrieve employee group memberships
Write-Host "`nEmployee Group Memberships:" -ForegroundColor Cyan

try {
    $groups = Get-MgUserMemberOfAsGroup `
        -UserId $user.Id `
        -All `
        -ErrorAction Stop

    if ($groups) {
        $groups | Select-Object DisplayName, Id
    }
    else {
        Write-Host "No direct group memberships found."
    }
}
catch {
    Write-Host "ERROR: Unable to verify group memberships." -ForegroundColor Red
    Write-Host $_.Exception.Message
    exit 1
}

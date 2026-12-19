<#
.SYNOPSIS
    Offboards an Active Directory user (employee termination / leaver ticket).

.DESCRIPTION
    Standard help desk offboarding checklist, in one command:
      1. Logs the user's current group memberships to a file (so access can be restored if needed)
      2. Disables the account
      3. Resets the password to a random value
      4. Removes the user from all groups except Domain Users
      5. Stamps the Description with the date, ticket number and admin
      6. Moves the account to "OU=Disabled Users" (created if missing)
    Supports -WhatIf so you can preview changes without making them.

.PARAMETER Identity
    Username (sAMAccountName) of the user to offboard.

.PARAMETER TicketNumber
    Ticket ID for the offboarding request (e.g. JCS-42). Written to the account for audit.

.PARAMETER LogFolder
    Where to save the group-membership log. Defaults to .\offboarding-logs

.EXAMPLE
    .\Disable-LabUser.ps1 -Identity pparker -TicketNumber JCS-42 -WhatIf
    .\Disable-LabUser.ps1 -Identity pparker -TicketNumber JCS-42

.NOTES
    Run on the domain controller (or a machine with RSAT) as a Domain Admin.
    Requires the ActiveDirectory module.
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string]$Identity,

    [Parameter(Mandatory)]
    [string]$TicketNumber,

    [string]$LogFolder = '.\offboarding-logs'
)

Import-Module ActiveDirectory -ErrorAction Stop

$domainDN   = (Get-ADDomain).DistinguishedName
$disabledOU = "OU=Disabled Users,$domainDN"
$admin      = $env:USERNAME
$today      = Get-Date -Format 'yyyy-MM-dd'

try {
    $user = Get-ADUser -Identity $Identity -Properties MemberOf, Description, Enabled -ErrorAction Stop
}
catch {
    throw "User '$Identity' not found in AD."
}

Write-Host "Offboarding: $($user.Name) ($($user.SamAccountName)) - Ticket $TicketNumber" -ForegroundColor Cyan

# 1. Log current group memberships
$groups = $user.MemberOf | ForEach-Object { (Get-ADGroup $_).Name }
if (-not (Test-Path $LogFolder)) { New-Item -ItemType Directory -Path $LogFolder | Out-Null }
$logFile = Join-Path $LogFolder "$($user.SamAccountName)-$today.txt"
if ($PSCmdlet.ShouldProcess($logFile, 'Write group-membership log')) {
    @(
        "User:      $($user.Name) ($($user.SamAccountName))"
        "Ticket:    $TicketNumber"
        "Date:      $today"
        "Admin:     $admin"
        "Original OU: $($user.DistinguishedName)"
        "Groups removed:"
        ($groups | ForEach-Object { "  - $_" })
    ) | Set-Content -Path $logFile
    Write-Host "  [1/6] Logged $($groups.Count) group(s) to $logFile"
}

# 2. Disable the account
if ($PSCmdlet.ShouldProcess($user.SamAccountName, 'Disable account')) {
    Disable-ADAccount -Identity $user
    Write-Host "  [2/6] Account disabled"
}

# 3. Reset password to a random value
if ($PSCmdlet.ShouldProcess($user.SamAccountName, 'Reset password to random value')) {
    $bytes = New-Object byte[] 24
    [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    $randomPw = [Convert]::ToBase64String($bytes) + 'aA1!'
    Set-ADAccountPassword -Identity $user -Reset -NewPassword (ConvertTo-SecureString $randomPw -AsPlainText -Force)
    Write-Host "  [3/6] Password reset"
}

# 4. Remove from all groups (Domain Users is the primary group and isn't in MemberOf)
foreach ($g in $user.MemberOf) {
    if ($PSCmdlet.ShouldProcess((Get-ADGroup $g).Name, "Remove $($user.SamAccountName)")) {
        Remove-ADGroupMember -Identity $g -Members $user -Confirm:$false
    }
}
Write-Host "  [4/6] Removed from $($groups.Count) group(s)"

# 5. Stamp description for audit trail
$desc = "Offboarded $today | Ticket $TicketNumber | by $admin"
if ($PSCmdlet.ShouldProcess($user.SamAccountName, "Set description: $desc")) {
    Set-ADUser -Identity $user -Description $desc
    Write-Host "  [5/6] Description updated"
}

# 6. Move to Disabled Users OU
if (-not (Get-ADOrganizationalUnit -Filter "DistinguishedName -eq '$disabledOU'" -ErrorAction SilentlyContinue)) {
    if ($PSCmdlet.ShouldProcess($disabledOU, 'Create OU')) {
        New-ADOrganizationalUnit -Name 'Disabled Users' -Path $domainDN -ProtectedFromAccidentalDeletion $true
    }
}
if ($PSCmdlet.ShouldProcess($user.SamAccountName, "Move to $disabledOU")) {
    Move-ADObject -Identity $user.DistinguishedName -TargetPath $disabledOU
    Write-Host "  [6/6] Moved to Disabled Users OU"
}

Write-Host "Done. Offboarding complete for $($user.SamAccountName)." -ForegroundColor Green

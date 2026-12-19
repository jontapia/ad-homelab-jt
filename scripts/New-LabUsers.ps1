<#
.SYNOPSIS
    Bulk-creates Active Directory users from a CSV file (new-hire onboarding).

.DESCRIPTION
    For each row in the CSV:
      - Creates a department OU under "OU=Lab Users" if it doesn't exist
      - Builds a username (first initial + last name), adding a number if it's taken
      - Generates a random temporary password and forces a change at first logon
      - Adds the user to any security groups listed in the CSV
    Prints a summary table with each user's temp password at the end.
    Supports -WhatIf so you can preview changes without making them.

.PARAMETER CsvPath
    Path to the CSV. Required columns: FirstName, LastName, Department, Title
    Optional column: Groups (semicolon-separated, e.g. "tech;VPN Users")

.EXAMPLE
    .\New-LabUsers.ps1 -CsvPath .\new-hires.csv -WhatIf
    .\New-LabUsers.ps1 -CsvPath .\new-hires.csv

.NOTES
    Run on the domain controller (or a machine with RSAT) as a Domain Admin.
    Requires the ActiveDirectory module.
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path $_ })]
    [string]$CsvPath
)

Import-Module ActiveDirectory -ErrorAction Stop

$domain   = Get-ADDomain
$domainDN = $domain.DistinguishedName
$upnSuffix = $domain.DNSRoot
$rootOU   = "OU=Lab Users,$domainDN"

function New-TempPassword {
    # 14 chars, guaranteed upper, lower, digit and symbol (meets default AD complexity)
    $upper  = 'ABCDEFGHJKLMNPQRSTUVWXYZ'
    $lower  = 'abcdefghijkmnopqrstuvwxyz'
    $digits = '23456789'
    $symbol = '!@#$%*?'
    $all    = $upper + $lower + $digits + $symbol

    $chars = @(
        $upper[(Get-Random -Maximum $upper.Length)]
        $lower[(Get-Random -Maximum $lower.Length)]
        $digits[(Get-Random -Maximum $digits.Length)]
        $symbol[(Get-Random -Maximum $symbol.Length)]
    )
    $chars += 1..10 | ForEach-Object { $all[(Get-Random -Maximum $all.Length)] }
    -join ($chars | Sort-Object { Get-Random })
}

function Confirm-OU {
    param([string]$Name, [string]$ParentDN)
    $dn = "OU=$Name,$ParentDN"
    if (-not (Get-ADOrganizationalUnit -Filter "DistinguishedName -eq '$dn'" -ErrorAction SilentlyContinue)) {
        if ($PSCmdlet.ShouldProcess($dn, 'Create OU')) {
            New-ADOrganizationalUnit -Name $Name -Path $ParentDN -ProtectedFromAccidentalDeletion $true
            Write-Host "Created OU: $dn" -ForegroundColor Cyan
        }
    }
    return $dn
}

function Get-UniqueSam {
    param([string]$First, [string]$Last)
    $base = ($First.Substring(0,1) + $Last).ToLower() -replace '[^a-z0-9]', ''
    if ($base.Length -gt 18) { $base = $base.Substring(0,18) }   # sAMAccountName max is 20
    $sam = $base
    $n = 1
    while (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) {
        $n++
        $sam = "$base$n"
    }
    return $sam
}

# --- Main ---
$rows = Import-Csv -Path $CsvPath
$required = 'FirstName','LastName','Department','Title'
$missing = $required | Where-Object { $_ -notin $rows[0].PSObject.Properties.Name }
if ($missing) { throw "CSV is missing required column(s): $($missing -join ', ')" }

Confirm-OU -Name 'Lab Users' -ParentDN $domainDN | Out-Null

$results = foreach ($row in $rows) {
    $first = $row.FirstName.Trim()
    $last  = $row.LastName.Trim()
    $dept  = $row.Department.Trim()

    try {
        $ouDN = Confirm-OU -Name $dept -ParentDN $rootOU
        $sam  = Get-UniqueSam -First $first -Last $last
        $pw   = New-TempPassword

        $params = @{
            Name                  = "$first $last"
            GivenName             = $first
            Surname               = $last
            DisplayName           = "$first $last"
            SamAccountName        = $sam
            UserPrincipalName     = "$sam@$upnSuffix"
            Title                 = $row.Title
            Department            = $dept
            Path                  = $ouDN
            AccountPassword       = (ConvertTo-SecureString $pw -AsPlainText -Force)
            ChangePasswordAtLogon = $true
            Enabled               = $true
        }

        if ($PSCmdlet.ShouldProcess("$first $last ($sam)", 'Create user')) {
            New-ADUser @params -ErrorAction Stop

            $groupsAdded = @()
            if ($row.PSObject.Properties.Name -contains 'Groups' -and $row.Groups) {
                foreach ($g in ($row.Groups -split ';' | ForEach-Object { $_.Trim() } | Where-Object { $_ })) {
                    if (Get-ADGroup -Filter "Name -eq '$g'" -ErrorAction SilentlyContinue) {
                        Add-ADGroupMember -Identity $g -Members $sam
                        $groupsAdded += $g
                    } else {
                        Write-Warning "Group '$g' not found - skipped for $sam"
                    }
                }
            }

            [pscustomobject]@{
                Name         = "$first $last"
                Username     = $sam
                Department   = $dept
                Groups       = $groupsAdded -join ', '
                TempPassword = $pw
                Status       = 'Created'
            }
        }
    }
    catch {
        [pscustomobject]@{
            Name         = "$first $last"
            Username     = $sam
            Department   = $dept
            Groups       = ''
            TempPassword = ''
            Status       = "FAILED: $($_.Exception.Message)"
        }
    }
}

$results | Format-Table -AutoSize
Write-Host "Temp passwords are shown once. Give them to users securely; they must change them at first logon." -ForegroundColor Yellow

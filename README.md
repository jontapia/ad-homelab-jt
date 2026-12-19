# Active Directory Home Lab: Windows Server 2022

A small-business Windows domain built from scratch in VirtualBox to practice the day-to-day work of a Tier 1 help desk technician: user and access management, Group Policy, file share permissions, remote support, patching, and troubleshooting login problems from the user's side.

**Skills shown:** Active Directory (AD DS), DNS, Group Policy, NTFS and share permissions, security groups, domain join, RDP, patch management (Action1), PowerShell automation, login troubleshooting.

---

## Environment

| Component | Details |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Domain controller | Windows Server 2022 Standard, `NY-DC-01`, static IP, AD DS and DNS |
| Domain | `jot.com` (see lessons learned below) |
| Client | Windows 11 Pro, joined to the domain |
| Patch management | Action1 (cloud RMM) |
| Automation | PowerShell (ActiveDirectory module) |

---

## Lab walkthrough

| # | Topic | What it covers |
|---|---|---|
| 01 | [Server Setup](docs/01-server-setup.md) | Static IP, hostname, base server configuration |
| 02 | [AD Domain Controller Install](docs/02-ad-dc-install.md) | Installing AD DS and promoting the server to DC |
| 03 | [OU Structure](docs/03-ou-structure.md) | Organizing users and computers in ADUC |
| 04 | [GPO Configuration](docs/04-gpo-configuration.md) | Account lockout and password age policies |
| 05 | [Security Groups](docs/05-security-groups.md) | Managing access by group instead of by user |
| 06 | [Shared File Permissions](docs/06-shared-file-permissions.md) | Share and NTFS permissions, tested access denied |
| 07 | [Domain Join](docs/07-domain-join.md) | Joining a Windows 11 client and checking the join |
| 08 | [Remote Desktop](docs/08-remote-desktop.md) | Setting up RDP access for remote support |
| 09 | [Patch Management (Action1)](docs/09-patch-management-action1.md) | Deploying an agent and managing updates |
| 10 | [Policy Testing & Troubleshooting](docs/10-policy-testing-troubleshooting.md) | Disabled account, logon hours, and lockout errors seen from the client |

---

## PowerShell automation

Scripts for the two most common account tickets on a help desk. Both support `-WhatIf` to preview changes first.

| Script | Ticket type | What it does |
|---|---|---|
| [`New-LabUsers.ps1`](scripts/New-LabUsers.ps1) | New hire onboarding | Creates users in bulk from a CSV, builds department OUs, generates temporary passwords that must be changed at first logon, adds group memberships |
| [`Disable-LabUser.ps1`](scripts/Disable-LabUser.ps1) | Employee offboarding | Logs current groups, disables the account, resets the password, removes group memberships, stamps the ticket number, moves it to a Disabled Users OU |

```powershell
# Onboard a batch of new hires (preview first)
.\scripts\New-LabUsers.ps1 -CsvPath .\scripts\new-hires.csv -WhatIf
.\scripts\New-LabUsers.ps1 -CsvPath .\scripts\new-hires.csv

# Offboard a user tied to a ticket
.\scripts\Disable-LabUser.ps1 -Identity bbanner -TicketNumber JCS-42
```

Sample input: [`new-hires.csv`](scripts/new-hires.csv)

---

## Lessons learned

- **Test from the user's side.** A GPO that looks right on the server isn't finished until it's confirmed on the client. Doc 10 records the actual error messages a user would report on a ticket.
- **Use groups, not individual users.** Giving share access through the `tech` group meant access changes were one membership change, not a permissions edit on every folder.
- **Pick the domain name carefully.** I named the domain `jot.com`, which is a public domain I don't own. Using a public name you don't control can cause DNS conflicts and certificate problems. In production I'd use a subdomain of a domain the company owns (for example `corp.company.com`).


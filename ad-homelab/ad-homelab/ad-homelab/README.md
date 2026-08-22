# Active Directory Home Lab

Built a Windows Server 2022 domain controller from scratch in VirtualBox — configured Active Directory, OU structure, GPOs, and security groups to simulate a small business network. Joined and managed a client machine via domain join and RDP, configured and tested shared file permissions, and used Action1 for patch management across the environment.

## What's covered

| # | Topic | Doc |
|---|-------|-----|
| 01 | Server Setup | [docs/01-server-setup.md](docs/01-server-setup.md) |
| 02 | AD Domain Controller Install | [docs/02-ad-dc-install.md](docs/02-ad-dc-install.md) |
| 03 | OU Structure | [docs/03-ou-structure.md](docs/03-ou-structure.md) |
| 04 | GPO Configuration | [docs/04-gpo-configuration.md](docs/04-gpo-configuration.md) |
| 05 | Security Groups | [docs/05-security-groups.md](docs/05-security-groups.md) |
| 06 | Shared File Permissions | [docs/06-shared-file-permissions.md](docs/06-shared-file-permissions.md) |
| 07 | Joining a Computer to the Domain | [docs/07-domain-join.md](docs/07-domain-join.md) |
| 08 | Remote Desktop | [docs/08-remote-desktop.md](docs/08-remote-desktop.md) |
| 09 | Patch Management (Action1) | [docs/09-patch-management-action1.md](docs/09-patch-management-action1.md) |
| 10 | Account Policy Testing & Troubleshooting | [docs/10-policy-testing-troubleshooting.md](docs/10-policy-testing-troubleshooting.md) |

## Environment

- **Host:** VirtualBox
- **Domain Controller:** Windows Server 2022 Standard (NY-DC-01, jot.com)
- **Client:** Windows 11 Pro
- **RMM/Patch Management:** Action1

## Why this project

Built as a hands-on complement to CompTIA A+ certification, targeting entry-level help desk roles at MSPs. Each doc pairs a real screenshot with the reasoning behind the config — the goal was to understand *why* each piece matters in a live business environment, not just complete a checklist.

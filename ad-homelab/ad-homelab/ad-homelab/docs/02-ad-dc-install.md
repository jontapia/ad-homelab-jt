# 02 — Active Directory Domain Controller Install

Promoted the Windows Server 2022 instance to a Domain Controller by installing the AD DS role and creating a new forest/domain (jot.com).

**What I did:**
- Installed the Active Directory Domain Services (AD DS) role via Server Manager
- Promoted the server to a Domain Controller, creating a new forest
- Verified the promotion using `systeminfo`, confirming the machine's role as "Primary Domain Controller"



![AD DS role installed, server online in Server Manager](../screenshots/02-addsrole-server-manager.png)

![systeminfo confirming Primary Domain Controller role](../screenshots/02-systeminfo-pdc.png)

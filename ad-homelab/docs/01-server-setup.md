# 01 — Server Setup

Deployed Windows Server 2022 in VirtualBox as the foundation for the lab environment, and configured a client VM (Windows 11) on a static IP within an isolated internal network so the environment wouldn't interfere with my home network.

**What I did:**
- Provisioned Windows Server 2022 in VirtualBox
- Configured a Windows 11 client VM on the same internal network
- Set static IP, subnet mask, gateway, and DNS pointing to the domain controller — a requirement for reliable domain join and name resolution


![Static IP configuration](../screenshots/01-static-ip-config.png)

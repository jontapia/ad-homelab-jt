# 01 — Server Setup

Deployed Windows Server 2022 in VirtualBox as the foundation for the lab environment, and configured a client VM (Windows 11) on a static IP within an isolated internal network so the environment wouldn't interfere with my home network.

**What I did:**
- Provisioned Windows Server 2022 in VirtualBox
- Configured a Windows 11 client VM on the same internal network
- Set static IP, subnet mask, gateway, and DNS pointing to the domain controller — a requirement for reliable domain join and name resolution

**Why it matters:**
Every MSP environment starts with a properly provisioned server and correctly configured client networking. DHCP works fine for general clients, but a domain-joined machine pointing to the wrong DNS server is one of the most common "can't find domain" tickets — so setting this manually and correctly the first time shows I understand *why* it matters, not just how to click through it.

![Static IP configuration](../screenshots/01-static-ip-config.png)

# 09 — Patch Management (Action1)

Deployed Action1, a real-world RMM/patch management platform, onto the lab environment to manage OS and software patching.

**What I did:**
- Installed the Action1 Deployer agent on the domain controller via command line, using a domain service account (per Action1's least-privilege recommendation, rather than a Domain Admin account)
- Confirmed successful connection to the Action1 cloud service and successful agent installation
- Verified the Action1 Endpoint Agent process running live in Task Manager

**Why it matters:**
Patch management is a core MSP responsibility and a major compliance/security requirement for clients — unpatched systems are one of the most common attack vectors, and MSPs are contractually on the hook for keeping client environments current. Action1 specifically is a real tool used in the industry, so hands-on exposure to an actual RMM patching workflow (not just theory) is a meaningful, specific resume line — MSP job postings frequently name the exact RMM/PSA tools they use.

![Action1 Deployer installing via command line, using a least-privilege service account](../screenshots/09-action1-deployer-install.png)

![Action1 Endpoint Agent running in Task Manager](../screenshots/09-action1-agent-running.png)

# 09 — Patch Management (Action1)

Deployed Action1, a real-world RMM/patch management platform, onto the lab environment to manage OS and software patching.

**What I did:**
- Installed the Action1 Deployer agent on the domain controller via command line, using a domain service account (per Action1's least-privilege recommendation, rather than a Domain Admin account)
- Confirmed successful connection to the Action1 cloud service and successful agent installation
- Verified the Action1 Endpoint Agent process running live in Task Manager


![Action1 Deployer installing via command line, using a least-privilege service account](../screenshots/09-action1-deployer-install.png)

![Action1 Endpoint Agent running in Task Manager](../screenshots/09-action1-agent-running.png)

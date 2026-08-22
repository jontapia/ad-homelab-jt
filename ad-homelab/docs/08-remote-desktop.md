# 08 — Remote Desktop

Enabled and configured Remote Desktop Protocol (RDP) access on the domain controller, then tested a live remote connection from another machine on the network.

**What I did:**
- Enabled Remote Desktop under System Properties, with Network Level Authentication required (the secure default)
- Reviewed and configured the Remote Desktop Users list
- Connected remotely to the server (10.1.10.2) via Remote Desktop Connection and confirmed a working session, with Server Manager accessible remotely

**Why it matters:**
Remote support is the core delivery method for MSP help desk work — most tickets get resolved via remote session, not in person. Knowing how RDP is enabled, secured (NLA), and who's authorized to connect (Remote Desktop Users group vs. local admins) is directly applicable to the job, and is often the first thing a Tier 1 tech has to troubleshoot when a client says "I can't remote into my machine."

![Remote Desktop Users dialog](../screenshots/08-remote-desktop-users-dialog.png)

![RDP client connecting to the domain controller](../screenshots/08-rdp-connecting.png)

![Active RDP session — Server Manager accessed remotely](../screenshots/08-rdp-session-active.png)

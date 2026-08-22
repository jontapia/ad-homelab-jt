# 07 — Joining a Computer to the Domain

Joined a Windows 11 client VM to the jot.com domain, then verified the join succeeded end to end — DNS resolution, computer object creation, and domain account authentication.

**What I did:**
- Verified name resolution to the domain controller with `ping jot.com` before attempting the join
- Joined the client machine to the domain via System Properties → Computer Name/Domain Changes
- Confirmed the full computer name updated to `peter.jot.com` after the join and restart
- Queried the resulting domain user account from the server with `net user peterparker /domain` to confirm the account was valid and correctly scoped

**Why it matters:**
Domain-joining a machine is one of the most frequent onboarding/setup tasks a help desk tech performs — every new employee laptop/desktop gets joined before handoff. Verifying each step (DNS resolution → join → restart → confirmed identity) instead of just trusting the join succeeded is exactly the kind of check a good tech does before closing the ticket.

![Ping to jot.com succeeding before domain join](../screenshots/07-ping-domain-success.png)

![Computer Name/Domain Changes dialog joining jot.com](../screenshots/07-domain-join-dialog.png)

![Full computer name confirmed as peter.jot.com after join](../screenshots/07-full-computer-name-confirmed.png)

![net user /domain confirming the domain account](../screenshots/07-net-user-domain-query.png)

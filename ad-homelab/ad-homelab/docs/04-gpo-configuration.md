# 04 — Group Policy (GPO) Configuration

Configured Group Policy Objects at the domain level to enforce security settings across all users and computers.

**What I did:**
- Edited the Default Domain Policy via Group Policy Management Editor
- Configured Maximum Password Age (set to expire in 42 days)
- Configured Account Lockout Policy — lockout threshold (3 invalid attempts), lockout duration, and reset counter timing (300 minutes)

**Why it matters:**
GPOs are one of the most common ticket-driving tools in MSP environments — "why can't this user log in" or "this setting isn't applying" often traces back to GPO scope, inheritance, or the specific policy values in play. Understanding how these are built and what they actually enforce is directly relevant to real Tier 1/2 tickets, and I verified these weren't just configured but actually working (see doc 10).

![Maximum password age policy set to 42 days](../screenshots/04-gpo-max-password-age.png)

![Account lockout duration and threshold policy](../screenshots/04-gpo-account-lockout-policy.png)

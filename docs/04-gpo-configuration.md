# 04 — Group Policy (GPO) Configuration

Configured Group Policy Objects at the domain level to enforce security settings across all users and computers.

**What I did:**
- Edited the Default Domain Policy via Group Policy Management Editor
- Configured Maximum Password Age (set to expire in 42 days)
- Configured Account Lockout Policy — lockout threshold (3 invalid attempts), lockout duration, and reset counter timing (300 minutes)


![Maximum password age policy set to 42 days](../screenshots/04-gpo-max-password-age.png)

![Account lockout duration and threshold policy](../screenshots/04-gpo-account-lockout-policy.png)

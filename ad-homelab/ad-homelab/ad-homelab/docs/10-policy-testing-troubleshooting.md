# 10 — Account Policy Testing & Troubleshooting

Rather than just configuring GPOs and permissions and assuming they worked, I tested each one from the client side to confirm cause and effect — and captured the resulting error states a help desk tech would actually see on a ticket.

**What I did:**
- **Disabled account test:** Disabled a user account in AD, then confirmed the client login screen correctly blocked sign-in with "Your account has been disabled."
- **Logon hours test:** Configured logon hour restrictions on a user account, then confirmed a login attempt outside the allowed window was blocked with a time-restriction error.
- **Account lockout test:** Triggered the account lockout policy (configured in doc 04) with repeated invalid login attempts, and confirmed the account was correctly locked out with "The referenced account is currently locked out and may not be logged on to."

**Why it matters:**
This is the difference between configuring a setting and understanding what it actually does when a real user hits it. These three error states — disabled, logon-hours-restricted, and locked-out — are near-identical to what a help desk tech has to triage and tell apart on a live ticket, often based only on the error message the user reports over the phone. Being able to say "I've seen this exact error and I know what causes it and how to fix it" is a stronger interview answer than describing the setting in the abstract.

![Disabled account blocked at login](../screenshots/10-disabled-account-login-blocked.png)

![Account disabled confirmation in Active Directory](../screenshots/10-account-disabled-in-adds.png)

![Logon hours restriction blocking sign-in outside allowed window](../screenshots/10-logon-hours-restriction.png)

![Account lockout triggered after invalid login attempts](../screenshots/10-account-lockout-triggered.png)

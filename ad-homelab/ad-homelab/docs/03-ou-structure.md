# 03 — OU Structure

Built out Active Directory Users and Computers (ADUC) to organize user and computer accounts, simulating how a real business would structure its domain.

**What I did:**
- Reviewed the default AD container structure (Users, Computers, Domain Controllers)
- Created and populated user accounts within the Users container
- Confirmed domain-joined client computers correctly landed in the Computers container after joining the domain

**Why it matters:**
OUs are how real businesses scope permissions, apply Group Policy, and delegate admin control without affecting the entire domain. Help desk techs are expected to know how to find, move, and manage accounts within this structure from day one — a huge share of "where is this user/computer" tickets come down to knowing your way around ADUC.

![Active Directory Users and Computers — Users container](../screenshots/03-aduc-users-container.png)

![Computers container showing domain-joined client "PETER"](../screenshots/03-aduc-computers-ou.png)

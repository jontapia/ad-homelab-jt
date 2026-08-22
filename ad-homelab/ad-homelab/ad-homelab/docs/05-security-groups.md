# 05 — Security Groups

Created a security group in AD and assigned users to it, then used that group — rather than individual user accounts — to manage share permissions.

**What I did:**
- Created a security group ("tech") in Active Directory Users and Computers
- Added user accounts (e.g., peter parker) to the group via the "Add to a group…" action
- Confirmed group membership under the group's Members tab
- Used this group later when configuring share permissions, instead of assigning access to individual users

**Why it matters:**
Best practice in any real environment is permissions-via-group, never permissions-via-individual-user — it's what makes onboarding, offboarding, and audits manageable at scale. This concept comes up constantly in help desk troubleshooting: "user can't access the shared drive" is almost always a group membership issue, not a broken permission.

![Adding a user to a security group via context menu](../screenshots/05-add-user-to-group-menu.png)

![Security group membership confirmed](../screenshots/05-security-group-members.png)

# 06 — Shared File Permissions

Set up a shared folder on the server and configured both share-level and NTFS permissions, then tested access to confirm the permissions actually worked as intended.

**What I did:**
- Created a new file share via the New Share Wizard, reviewing the default share and folder permission set (CREATOR OWNER, BUILTIN\Users, BUILTIN\Administrators, SYSTEM)
- Granted specific Read/Write access to individual users and to the "tech" security group
- Tested access from a client machine and captured a real permission-denied error before the correct group membership/permissions were in place

**Why it matters:**
File permission issues are one of the single most common help desk tickets at any MSP. Understanding the difference between share permissions and NTFS permissions — and that the more restrictive of the two always wins — is a real interview-level knowledge check. Actually reproducing an access-denied error and then resolving it (rather than just clicking through a wizard) mirrors the real troubleshooting flow of this exact ticket type.

![New Share Wizard — permissions screen](../screenshots/06-new-share-wizard-permissions.png)

![Share access granted by user/group with permission level](../screenshots/06-share-access-by-user.png)

![Permission-denied error reproduced during testing](../screenshots/06-permission-denied-test.png)

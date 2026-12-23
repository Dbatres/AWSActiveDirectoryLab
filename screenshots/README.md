# AWS Active Directory Lab — Screenshot Evidence

This collection documents a hands-on Windows Server Active Directory lab deployed on AWS EC2. The environment uses the `lab.local` domain, `DC01` domain controller and `CLIENT01` domain-joined workstation.

The strongest demonstrations are the account lockout/unlock test, HR access allowed and denied, group-based permissions, and security audit events. Each link opens the original lab evidence after cropping and redaction.

## Evidence index

### Deployment and directory configuration

| Screenshot | What it demonstrates |
| --- | --- |
| [EC2 deployment](01-aws-ec2-deployment.png) | Two running Windows EC2 instances, both with all three status checks passed; Fleet Manager is available as a connection option. |
| [AD forest and services](02-ad-forest-and-services.png) | Get-ADForest verifies lab.local and the Windows Server 2025 forest; DNS and NTDS services are running. |
| [Domain controller health](03-domain-controller-health.png) | Domain diagnostic tests shown as passed; DNS, KDC, Netlogon and NTDS services are running. |
| [Organizational units](04-organizational-units.png) | PowerShell enumeration of the Domain Controllers, Corp, Employees, IT, Workstations and Security Groups OUs. |
| [Domain user accounts](05-domain-user-accounts.png) | Three enabled fictional employee accounts (dkryshkovets, amunkhbold, dgolubenko) and the enabled itadmin account. |
| [DNS domain resolution](06-dns-domain-resolution.png) | Successful DNS lookups for the domain and domain controller, including the LDAP SRV record. Addresses masked. |

### Group Policy and workstation access

| Screenshot | What it demonstrates |
| --- | --- |
| [Account lockout GPO](07-account-lockout-gpo.png) | Group Policy Management Editor shows five invalid attempts, four-minute lockout duration and a four-minute reset window. |
| [Domain password policy](08-domain-password-policy.png) | PowerShell verifies minimum password length of 12, history of five, complexity enabled, 90-day maximum age, and the lockout settings. |
| [Domain controller Group Policy results](09-domain-controller-group-policy-results.png) | DC01 Group Policy results show no errors on the last refresh and successful components; does not independently document CLIENT01's workstation policy. |
| [Employee domain sign-in](10-domain-employee-login.png) | CLIENT01 Fleet Manager session displays whoami as LAB\amunkhbold, demonstrating a standard employee domain session. |

### Help Desk account administration

| Screenshot | What it demonstrates |
| --- | --- |
| [Password reset interface](11-password-reset-interface.png) | Active Directory Users and Computers password-reset interface; fictional employee names are visible; both password fields are blank. This image shows the interface, not the outcome. |
| [Account lockout and unlock](12-account-lockout-and-unlock.png) | For dkryshkovets, LockedOut changes from True to False after Unlock-ADAccount. The preceding unsupported lock cmdlet has been cropped out; lockout was triggered manually. |
| [Disable employee account](13-disable-employee-account.png) | Disable-ADAccount for dkryshkovets followed by Enabled=False verification. |
| [Re-enable employee verification](14-reenable-employee-verification.png) | dkryshkovets shown Enabled=True and member of GG_Employees. This verifies enabled status, rather than showing the enable command. |

### Role-based file access

| Screenshot | What it demonstrates |
| --- | --- |
| [HR security group membership](15-hr-security-group-membership.png) | Add-ADGroupMember adds dkryshkovets to GG_HR; subsequent checks confirm membership in both GG_HR and GG_Employees. amunkhbold is listed in GG_Employees but not GG_HR. |
| [HR SMB share permissions](16-hr-smb-share-permissions.png) | Successful HR SMB share creation and Get-SmbShareAccess output: Administrators Full, LAB\GG_HR Change. |
| [HR NTFS permissions](16a-hr-ntfs-permissions.png) | `icacls` output verifies the HR folder's NTFS ACL: GG_HR Modify, Administrators and SYSTEM Full Control. The command processed one item with no failures. Cropped from a previously submitted photo. |
| [HR employee account session](16b-hr-employee-account-session.png) | Windows Settings on CLIENT01 displays LAB\dkryshkovets, the employee assigned to GG_HR. |
| [Authorized HR file creation](17-hr-authorized-file-creation.png) | HR-Test.txt successfully created over the UNC path, visible in Explorer. The screenshot shows a zero-byte file and an unfinished Set-Content prompt, so it confirms creation, not content modification. |
| [Unauthorized HR access denied](18-hr-unauthorized-access-denied.png) | A standard employee session (Azbayar Munkhbold, amunkhbold) displays Windows cannot access \\CLIENT01\hr and a permission-denied message. The Start menu partially covers the dialog. |

### Security auditing

| Screenshot | What it demonstrates |
| --- | --- |
| [Event 4740 — account lockout](19-security-event-4740-account-lockout.png) | DC01 Security log: Event 4740, Audit Success; locked-out account identified as LAB\dkryshkovets. |
| [Event 4625 — failed logon](20-security-event-4625-failed-logon.png) | DC01 Security log: Event 4625, Audit Failure, Logon Type 3. This is network authentication, not specifically an RDP logon; the non-lab account name remains masked. |
| [Event 4724 — password reset](21-security-event-4724-password-reset.png) | DC01 Security log: Event 4724, Audit Success for a password reset attempt by the administrator; target account is not visible. |
| [Account management events](22-security-event-account-management.png) | DC01 Security log filtered to 4722, 4725, 4728 and 4767; selected 4728 event shows a successful addition to a security-enabled global group. |

## Verification notes

- The images are actual lab captures; solid blocks conceal sensitive values and crops remove unrelated material. Fictional lab employee names and usernames remain visible by design, so different sessions and account changes can be traced. Generic lab domain, system, role and group names also remain visible. Real infrastructure identifiers, addresses, credentials and unrelated account information remain concealed or excluded.
- The group policy results screenshot is for DC01. CLIENT01's workstation-specific RSoP, local administrator rename, guest-account status and RDP user-rights settings were checked during the lab, but are not separately evidenced by those images.
- A successful domain-account session is shown, but a successful RemoteInteractive (type 10) security event is not included. Event 4625 shows type 3 network authentication, not RDP specifically.
- The authorized HR screenshot confirms creation of a zero-byte test file; it does not prove that content was written or independently show the active username. The separate HR employee account-session capture identifies the domain account. The NTFS and SMB permissions are documented separately.
- The password reset dialog is configuration evidence; Event 4724 separately records an audit-success reset attempt, with target account details outside the visible region.

[Back to the project README](../README.md)

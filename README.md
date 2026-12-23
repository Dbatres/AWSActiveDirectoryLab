# AWS Active Directory Lab

## Project Overview

Built a cloud-hosted Active Directory environment in AWS to simulate enterprise IT operations, identity management, security administration, and real-world Help Desk scenarios.

## Technologies Used

- AWS EC2 and Systems Manager
- Windows Server 2025
- Active Directory Domain Services (AD DS)
- DNS and Group Policy (GPO)
- PowerShell
- NTFS and SMB
- Windows Event Viewer

## Lab Architecture
![AWS Active Directory Architecture](diagrams/AWS-AD-Architecture.drawio.png)

| Machine | Role |
|---|---|
| DC01 | Domain Controller and DNS Server |
| CLIENT01 | Domain-joined client and file-sharing host |

**Domain:** lab.local

## Project Accomplishments

- Deployed two Windows Server EC2 instances.
- Configured Active Directory, DNS, organizational units, users, and security groups.
- Joined CLIENT01 to the domain.
- Implemented password policies, account lockout policies, and workstation security settings.
- Configured group-based Remote Desktop access.
- Implemented role-based access control (RBAC) using NTFS and SMB permissions.
- Verified authorized and unauthorized access to a restricted HR network share.
- Investigated Windows security and authentication events.

## Help Desk Simulations

| Scenario | Result |
|---|---|
| Password reset | Authentication restored |
| Account lockout | Account successfully unlocked |
| Account disabling | New logins blocked |
| Account enabling | Access restored |
| Security group management | HR membership assigned |
| Folder permissions | Authorized access granted and unauthorized access denied |

## Troubleshooting

- Resolved DNS and domain connectivity issues.
- Troubleshot Remote Desktop authentication and permissions.
- Resolved HR folder access issues by refreshing the employee's authentication session.

## Security Event Analysis

Investigated Windows Security Event IDs 4624, 4625, 4722, 4724, 4725, 4728, 4740, and 4767.

## Project Resources

- [Screenshots](screenshots/)
- [PowerShell Scripts](scripts/)
- [Architecture Diagrams](diagrams/)
- [Technical Documentation](documentation/)

## Skills Demonstrated

Active Directory Administration | IT Help Desk |
Identity and Access Management | AWS |
PowerShell | Network Troubleshooting |
Group Policy | RBAC | Security Event Analysis

## Project Evidence

[View lab screenshots and verification results](screenshots/README.md)


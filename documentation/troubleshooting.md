# Troubleshooting and Lessons Learned

| Issue | Resolution |
|---|---|
| CLIENT01 could not locate the domain | Configured CLIENT01 to use the domain controller as its DNS server. |
| Remote Desktop access denied | Reviewed Group Policy, local group membership, and Remote Desktop logon permissions. |
| Active Directory cmdlets unavailable | Performed account administration on the domain controller with the required management tools. |
| HR share access denied after group assignment | Signed out and signed back in to refresh the user's authentication session. |
| Disabled account remained signed in | Verified that disabling an account prevented new authentication attempts rather than immediately terminating existing sessions. |

## Key Lessons

- DNS is essential for Active Directory domain connectivity.
- Group membership and security policies determine user access.
- SMB and NTFS permissions work together to control shared folder access.
- Windows Event Viewer provides valuable evidence for troubleshooting authentication and account activity.

# AWS Active Directory Lab
# Purpose: Verify role-based access control (RBAC)

# Run on DC01 to verify group memberships
Import-Module ActiveDirectory

Get-ADGroupMember -Identity "GG_HR" |
    Select-Object Name, SamAccountName

Get-ADGroupMember -Identity "GG_Employees" |
    Select-Object Name, SamAccountName

# Run separately on CLIENT01 to verify permissions
# Get-SmbShareAccess -Name "HR"
# Get-Acl -Path "C:\Shares\HR" | Format-List
# icacls "C:\Shares\HR"
# Get-LocalGroupMember -Group "Remote Desktop Users"

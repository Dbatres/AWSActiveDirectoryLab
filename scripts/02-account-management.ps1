# AWS Active Directory Lab
# Purpose: Demonstrate common IT Help Desk operations

Import-Module ActiveDirectory

$Username = "dkryshkovets"

# Check account status
Get-ADUser -Identity $Username -Properties LockedOut |
    Select-Object Name, Enabled, LockedOut

# Reset password securely
# Set-ADAccountPassword -Identity $Username -Reset `
#     -NewPassword (Read-Host "New password" -AsSecureString)

# Require password change at next login
# Set-ADUser -Identity $Username -ChangePasswordAtLogon $true

# Unlock account
# Unlock-ADAccount -Identity $Username

# Disable account
# Disable-ADAccount -Identity $Username

# Enable account
# Enable-ADAccount -Identity $Username

# Verify security group memberships
Get-ADPrincipalGroupMembership -Identity $Username |
    Select-Object Name

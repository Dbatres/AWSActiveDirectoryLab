# AWS Active Directory Lab
# Purpose: Verify domain infrastructure and directory objects
# Run on DC01 with the Active Directory module installed

Import-Module ActiveDirectory

# Verify domain and forest
Get-ADDomain
Get-ADForest

# Verify essential services
Get-Service DNS, NTDS, KDC, Netlogon

# List organizational units
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName

# List domain user accounts
Get-ADUser -Filter * |
    Select-Object Name, SamAccountName, Enabled

# List domain security groups
Get-ADGroup -Filter * |
    Select-Object Name, GroupScope, GroupCategory

# Verify domain password and lockout policies
Get-ADDefaultDomainPasswordPolicy

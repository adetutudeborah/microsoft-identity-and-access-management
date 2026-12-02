
# ============================================================
# ADETUTU TECHNOLOGIES
# Active Directory Organizational Structure
# Domain: adetutu.local
# ============================================================

# Import Active Directory module
Import-Module ActiveDirectory

# Define domain Distinguished Name
$DomainDN = "DC=adetutu,DC=local"

# Define main organizational unit path
$BaseOU = "OU=Adetutu-Technologies,$DomainDN"

# ============================================================
# 1. CREATE MAIN ORGANIZATIONAL UNIT
# ============================================================

New-ADOrganizationalUnit `
    -Name "Adetutu-Technologies" `
    -Path $DomainDN `
    -ProtectedFromAccidentalDeletion $true

# ============================================================
# 2. CREATE USERS AND DEPARTMENTAL OUs
# ============================================================

New-ADOrganizationalUnit -Name "Users" -Path $BaseOU

$Departments = @(
    "HR",
    "IT",
    "Finance",
    "Operations",
    "Sales",
    "Management"
)

foreach ($Department in $Departments) {

    # Create departmental OU under Users
    New-ADOrganizationalUnit `
        -Name $Department `
        -Path "OU=Users,$BaseOU"
}

# ============================================================
# 3. CREATE GROUPS AND GROUP CATEGORIES
# ============================================================

New-ADOrganizationalUnit -Name "Groups" -Path $BaseOU

# Create group category OUs
$GroupCategories = @(
    "Department-Groups",
    "Security-Groups",
    "Application-Groups"
)

foreach ($Category in $GroupCategories) {

    # Create group category OU
    New-ADOrganizationalUnit `
        -Name $Category `
        -Path "OU=Groups,$BaseOU"
}

# Define group OU paths
$DepartmentGroupPath = "OU=Department-Groups,OU=Groups,$BaseOU"
$SecurityGroupPath = "OU=Security-Groups,OU=Groups,$BaseOU"
$ApplicationGroupPath = "OU=Application-Groups,OU=Groups,$BaseOU"

# ============================================================
# 4. CREATE DEPARTMENT SECURITY GROUPS
# ============================================================

$DepartmentGroups = @(
    "GG-HR",
    "GG-IT",
    "GG-Finance",
    "GG-Sales",
    "GG-Operations",
    "GG-Management"
)

foreach ($Group in $DepartmentGroups) {

    # Create Global Security Group
    New-ADGroup `
        -Name $Group `
        -SamAccountName $Group `
        -GroupScope Global `
        -GroupCategory Security `
        -Path $DepartmentGroupPath
}

# ============================================================
# 5. CREATE SECURITY GROUPS
# ============================================================

$SecurityGroups = @(
    "SG-File-Read",
    "SG-File-Modify",
    "SG-Server-Admins",
    "SG-Printer-Users"
)

foreach ($Group in $SecurityGroups) {

    # Create Global Security Group
    New-ADGroup `
        -Name $Group `
        -SamAccountName $Group `
        -GroupScope Global `
        -GroupCategory Security `
        -Path $SecurityGroupPath
}

# ============================================================
# 6. CREATE APPLICATION SECURITY GROUPS
# ============================================================

$ApplicationGroups = @(
    "APP-SAP-Users",
    "APP-Office365-Users",
    "APP-CRM-Users",
    "APP-Accounting-Users",
    "APP-HR-Users"
)

foreach ($Group in $ApplicationGroups) {

    # Create Global Security Group
    New-ADGroup `
        -Name $Group `
        -SamAccountName $Group `
        -GroupScope Global `
        -GroupCategory Security `
        -Path $ApplicationGroupPath
}

# ============================================================
# 7. CREATE COMPUTERS AND SUB-OUs
# ============================================================

New-ADOrganizationalUnit -Name "Computers" -Path $BaseOU

$ComputerCategories = @(
    "Workstations",
    "Servers"
)

foreach ($Category in $ComputerCategories) {

    # Create computer category OU
    New-ADOrganizationalUnit `
        -Name $Category `
        -Path "OU=Computers,$BaseOU"
}

# ============================================================
# 8. CREATE ADMINISTRATIVE ACCOUNTS AND SUB-OUs
# ============================================================

New-ADOrganizationalUnit -Name "Administrative-Accounts" -Path $BaseOU

$AdminCategories = @(
    "IT-Administrators",
    "Privileged-Accounts"
)

foreach ($Category in $AdminCategories) {

    # Create administrative account category OU
    New-ADOrganizationalUnit `
        -Name $Category `
        -Path "OU=Administrative-Accounts,$BaseOU"
}

# ============================================================
# 9. DISPLAY COMPLETED ACTIVE DIRECTORY STRUCTURE
# ============================================================

Write-Host "`nAdetutu Technologies Active Directory structure created successfully!" -ForegroundColor Green

# Display all created Organizational Units
Get-ADOrganizationalUnit -Filter * |
Where-Object {$_.DistinguishedName -like "*Adetutu-Technologies*"} |
Select-Object Name, DistinguishedName |
Format-Table -AutoSize

# Display all created security groups
Get-ADGroup -Filter * -SearchBase "OU=Groups,$BaseOU" |
Select-Object Name, GroupScope, GroupCategory |
Format-Table -AutoSize

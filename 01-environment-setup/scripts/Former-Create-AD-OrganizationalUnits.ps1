
# Import the Active Directory module to enable AD management commands
Import-Module ActiveDirectory

# Define the Distinguished Name (DN) path for the main organizational unit
$BaseOU = "OU=Adetutu-Technologies,DC=adetutu,DC=local"

# Create the main organizational unit called Adetutu-Technologies
# Enable protection against accidental deletion
New-ADOrganizationalUnit `
    -Name "Adetutu-Technologies" `
    -Path "DC=adetutu,DC=local" `
    -ProtectedFromAccidentalDeletion $true

# Create a Users organizational unit inside Adetutu-Technologies
New-ADOrganizationalUnit `
    -Name "Users" `
    -Path $BaseOU

# Create a Groups organizational unit inside Adetutu-Technologies
New-ADOrganizationalUnit `
    -Name "Groups" `
    -Path $BaseOU

# Create a Computers organizational unit inside Adetutu-Technologies
New-ADOrganizationalUnit `
    -Name "Computers" `
    -Path $BaseOU

# Create an Administrative-Accounts organizational unit inside Adetutu-Technologies
New-ADOrganizationalUnit `
    -Name "Administrative-Accounts" `
    -Path $BaseOU

# Display a confirmation message after the OU creation commands complete
Write-Host "Active Directory Organizational Units have been created successfully!" -ForegroundColor Green

# Retrieve and display the organizational units created under Adetutu-Technologies
Get-ADOrganizationalUnit -Filter * |
Where-Object {$_.DistinguishedName -like "*Adetutu-Technologies*"} |
Select-Object Name, DistinguishedName

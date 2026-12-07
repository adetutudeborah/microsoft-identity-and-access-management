
# Import Active Directory module
Import-Module ActiveDirectory

# Define company name
$CompanyName = "Adetutu Technologies"

# Import employee records
$CSVPath = ".\joiner.csv"
$Employees = Import-Csv -Path $CSVPath

# Prompt for temporary password
$InitialPassword = Read-Host "Enter temporary password" -AsSecureString

foreach ($Employee in $Employees) {

    try {

        # Check if user already exists
        $ExistingUser = Get-ADUser `
            -Filter "SamAccountName -eq '$($Employee.SamAccountName)'" `
            -ErrorAction SilentlyContinue

        if ($ExistingUser) {
            Write-Warning "User already exists: $($Employee.SamAccountName)"
            continue
        }

        # Check that the destination OU exists
        $OU = Get-ADOrganizationalUnit `
            -Identity $Employee.OUPath `
            -ErrorAction Stop

        # Check that the department security group exists
        $DepartmentGroup = Get-ADGroup `
            -Identity $Employee.DepartmentGroup `
            -ErrorAction Stop

        # Create employee account
        New-ADUser `
            -Name "$($Employee.FirstName) $($Employee.LastName)" `
            -GivenName $Employee.FirstName `
            -Surname $Employee.LastName `
            -SamAccountName $Employee.SamAccountName `
            -UserPrincipalName $Employee.UserPrincipalName `
            -Department $Employee.Department `
            -Title $Employee.Title `
            -Company $CompanyName `
            -Path $OU.DistinguishedName `
            -AccountPassword $InitialPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true `
            -ErrorAction Stop

        Write-Host "User created: $($Employee.SamAccountName)" -ForegroundColor Green

        # Add employee to department group
        Add-ADGroupMember `
            -Identity $DepartmentGroup `
            -Members $Employee.SamAccountName `
            -ErrorAction Stop

        Write-Host "Added to group: $($Employee.DepartmentGroup)" -ForegroundColor Cyan

    }
    catch {
        Write-Warning "Failed: $($Employee.SamAccountName) - $($_.Exception.Message)"
    }
}


# Project 03: Identity Lifecycle Management | Joiner, Mover and Leaver Processes

## 1. Project Overview

This project demonstrates the implementation of Identity Lifecycle Management (ILM) within a hybrid identity environment using on-premises Active Directory Domain Services (AD DS) and Microsoft Entra ID.

Identity Lifecycle Management is the process of managing a user's identity and access throughout their relationship with an organisation. It covers the creation of user accounts, changes to employee roles and responsibilities, and the removal or disabling of accounts when employees leave the organisation.

This project uses a fictional organisation, **Adetutu Technologies**, to demonstrate the three main stages of the identity lifecycle:

- **Joiner:** Creating and provisioning accounts for new employees.
- **Mover:** Updating employee identities and access when they change departments, roles, or responsibilities.
- **Leaver:** Disabling accounts and removing access when employees leave the organisation.

For this project, on-premises Active Directory remains the primary source of authority for synchronised employee identities. Changes are made in Active Directory and then validated in Microsoft Entra ID after Cloud Sync processes them.

### Project Objectives

- Understand the three stages of Identity Lifecycle Management.
- Establish a structured employee onboarding process.
- Automate user account creation using PowerShell.
- Assign employees to the appropriate departmental organisational units and security groups.
- Update employee identities when they change departments or job roles.
- Manage access changes during employee transfers.
- Implement a secure employee offboarding process.
- Disable employee accounts when they leave the organisation.
- Remove employees from relevant security groups.
- Validate identity lifecycle changes in Active Directory and Microsoft Entra ID.
- Demonstrate how automation can improve identity administration and reduce manual errors.

---

## 2. Business Scenario

Adetutu Technologies is a growing technology company with employees working across six departments. The organisation uses on-premises Active Directory to manage employee identities and Microsoft Entra ID to provide access to Microsoft cloud services.

As the organisation grows, the HR and IT departments need a structured process for managing employee identities from recruitment through to termination.

Previously, IT administrators performed identity management tasks manually. This created the possibility of inconsistent user information, incorrect group membership, delayed access provisioning, and accounts remaining active after employees had left the organisation.

The organisation wants to establish a more structured identity lifecycle process.

### Business Requirements

| Business Requirement | Proposed Solution |
|---|---|
| Create accounts for new employees | Active Directory Users and Computers and PowerShell |
| Automate employee onboarding | PowerShell and CSV |
| Assign employees to the correct departments | Active Directory Organisational Units |
| Provide appropriate departmental access | Active Directory security groups |
| Update employee details after internal transfers | PowerShell and Active Directory |
| Remove outdated departmental access | Security group membership management |
| Disable accounts when employees leave | Active Directory account disablement |
| Synchronise identity changes to Microsoft Entra ID | Microsoft Entra Cloud Sync |
| Validate identity changes | Active Directory PowerShell and Microsoft Entra admin center |

---

## 3. Understanding the Identity Lifecycle

Identity Lifecycle Management covers the entire period during which an employee has an identity within an organisation.

This project focuses on three key lifecycle events.

### 3.1 Joiner Process

A Joiner is a new employee who has been recruited by the organisation and requires an identity and appropriate access to perform their duties.

### 3.2 Mover Process

A Mover is an existing employee whose job role, department, or responsibilities have changed. For example, an employee may move from the IT department to the Finance department.

### 3.3 Leaver Process

A Leaver is an employee who has resigned, retired, or otherwise left the organisation.

---

## 4. Existing Hybrid Identity Environment

This project builds on the infrastructure established in:

`02-hybrid-identity/`

The following components were configured in Project 02.

### 4.1 Existing Environment

| Component | Configuration |
|---|---|
| Organisation | Adetutu Technologies |
| Server operating system | Windows Server 2025 |
| Active Directory domain | `adetutu.local` |
| Domain Controller | `AD-DS01` |
| Cloud Sync Server | `AD-SYNC01` |
| Directory service | Active Directory Domain Services |
| Synchronisation solution | Microsoft Entra Cloud Sync |
| Cloud directory | Microsoft Entra ID |
| Tenant domain | `oluxxxxxxxxxx.onmicrosoft.com` |
| Provisioning agent | Microsoft Entra provisioning agent |
| PowerShell | Active Directory PowerShell module |

### 4.2 Organisational Unit Structure

For this project, I will create an additional `Disabled-Users` OU under the existing `Users` OU to hold disabled employee accounts.

The new structure will be:

```text
Adetutu-Technologies
│
└── Users
    │
    ├── HR
    ├── IT
    ├── Finance
    ├── Operations
    ├── Sales
    ├── Management
    └── Disabled-Users
```


## 5.0 Create the Disabled-Users Organisational Unit

To support the employee offboarding process, I created a dedicated OU for disabled employee accounts. This provides a central location for retaining disabled accounts while they are subject to the organisation's retention and review procedures.

Execute:

```powershell
New-ADOrganizationalUnit `
    -Name "Disabled-Users" `
    -Path "OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local" `
    -ProtectedFromAccidentalDeletion $true
```

Verify the OU:

```powershell
Get-ADOrganizationalUnit -Identity $DisabledOU |
    Select-Object Name, DistinguishedName
```


## 6.0 Joiner Process - New Employee Onboarding

### Business Scenario

Adetutu Technologies has recruited several employees across different departments. Rather than creating each employee account manually, the HR department provides a structured employee information file to the IT department. The IT department uses PowerShell to process the employee records and create the corresponding Active Directory accounts.

### Implementation Steps

I created the employee CSV file named `joiner.csv` and developed the bulk onboarding PowerShell script named  `bulk-joiner-provisioning.ps1`. I prepared the script to automate the provisioning of multiple employee accounts in Active Directory using the employee information contained in the CSV file.

I opened PowerShell as an administrator, navigated to the project directory, and configured the execution policy for the current process to allow the script to run. I then executed the bulk onboarding script and entered the temporary password when prompted.

After executing the script, I validated the bulk onboarding process by retrieving the newly created Active Directory user accounts from the specified Users Organizational Unit (OU). I reviewed the employees' names, usernames, departments, job titles, and User Principal Names (UPNs) to confirm that the accounts were provisioned correctly.


## 7.0  Mover Process - Employee Department or Role Change

### Business Scenario

Adetutu Technologies approved an internal employee transfer for **Alexander Reed**, who previously worked in the IT department as an **IT Project Coordinator**. The organisation approved his transfer to the Management department, where he would assume a new position as **Chief Technology Officer (CTO)**.

I carried out the employee mover process in Active Directory to ensure that his identity information, departmental organisational unit (OU), and group memberships reflected his new responsibilities. I first verified his existing account and group memberships before updating his department, job title, OU location, and departmental security group.

### Employee Change Details

| Attribute | Before | After |
|---|---|---|
| Employee | Alexander Reed | Alexander Reed |
| Username | alexander.reed | alexander.reed |
| Department | IT | Management |
| Job Title | IT Project Coordinator | Chief Technology Officer |
| OU | IT | Management |
| Departmental Group | GG-IT | GG-Management |

### Verify the Employee's Existing Account

I began by checking whether Alexander Reed's account existed in Active Directory. I retrieved his department, job title, User Principal Name (UPN), and Distinguished Name to establish his existing account details.

I executed the following PowerShell command:

```powershell
Get-ADUser -Identity "alexander.reed" `
    -Properties Department,Title,UserPrincipalName,DistinguishedName |
    Select-Object Name,SamAccountName,Department,Title,UserPrincipalName,DistinguishedName
```

I also checked his existing security group memberships to identify the departmental groups he belonged to before the transfer.

```powershell
Get-ADPrincipalGroupMembership -Identity "alexander.reed" |
    Select-Object Name
```

### Update the Employee's Department and Job Title

After confirming that Alexander Reed's account existed, I updated his department from IT to Management and changed his job title from IT Project Coordinator to Chief Technology Officer.

I executed the following command:

```powershell
Set-ADUser -Identity "alexander.reed" `
    -Department "Management" `
    -Title "Chief Technology Officer"
```

I then verified that the department and job title had been updated successfully.

```powershell
Get-ADUser -Identity "alexander.reed" `
    -Properties Department,Title |
    Select-Object Name,Department,Title
```

### Move the Employee to the New Departmental OU

I moved Alexander Reed's Active Directory account from the IT Organisational Unit (OU) to the Management OU to reflect his new departmental position.

I executed the following PowerShell command:

```powershell
Move-ADObject `
    -Identity (Get-ADUser "alexander.reed").DistinguishedName `
    -TargetPath "OU=Management,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local"
```

After moving the account, I verified its new location by retrieving the Distinguished Name.

```powershell
Get-ADUser -Identity "alexander.reed" `
    -Properties DistinguishedName |
    Select-Object Name,DistinguishedName
```

### Update the Employee's Departmental Group Membership

I updated Alexander Reed's departmental security group membership to ensure that his access reflected his new responsibilities in the Management department.

First, I removed him from the previous IT departmental group:

```powershell
Remove-ADGroupMember `
    -Identity "GG-IT" `
    -Members "alexander.reed" `
    -Confirm:$false
```

I then added him to the Management departmental group:

```powershell
Add-ADGroupMember `
    -Identity "GG-Management" `
    -Members "alexander.reed"
```

Finally, I verified his updated group memberships using:

```powershell
Get-ADPrincipalGroupMembership -Identity "alexander.reed" |
    Select-Object Name
```

![Identity Lifecycle](./screenshots/00.JPG)


## 8.0 Leaver Process - Employee Offboarding

### Business Scenario
An employee, Noah Williams, has submitted his resignation from Adetutu Technologies. HR has confirmed his departure and instructed the IT department to disable his account on his approved last working day.

The IT department must ensure that her access is removed and that his identity is appropriately managed in both the on-premises and cloud environments.

### Employee Details

| Attribute | Value |
|---|---|
| Employee | Noah Williams |
| Username | noah.williams |
| Department | HR|
| Job Title | Benefits Specialist  |
| AD DS Domain | adetutu.local |
| Action | Employee offboarding |

## Verify the Employee's Existing Account

I first verified that Noah Williams's account existed in Active Directory before beginning the offboarding process.

I executed the following PowerShell command to retrieve the employee's account information, including the department, job title, User Principal Name and account status.

```powershell
Get-ADUser -Identity "noah.williams" `
    -Properties Department,Title,Enabled,UserPrincipalName |
    Select-Object Name,SamAccountName,Department,Title,UserPrincipalName,Enabled
```

I also checked the employee's existing security group memberships to identify the groups and resources the employee had access to.

```powershell
Get-ADPrincipalGroupMembership -Identity "noah.williams" |
    Select-Object Name
```

---

## Disable the Employee's Active Directory Account

After confirming the employee's account and receiving the approved offboarding instruction from HR, I proceeded to disable the Active Directory account.

I executed the following PowerShell command:

```powershell
Disable-ADAccount -Identity "noah.williams"
```

I then verified the account status by checking whether the Enabled property had changed to False.

```powershell
Get-ADUser -Identity "noah.williams" `
    -Properties Enabled |
    Select-Object Name,SamAccountName,Enabled
```

This action prevented the employee from using the disabled Active Directory account to authenticate to the on-premises environment.

> **Note:** The employee's account was disabled instead of permanently deleted to prevent further access while preserving the employee's identity, audit history and associated organisational resources. This also allows IT to transfer data ownership, complete compliance checks and retain necessary records before permanent deletion in accordance with company policy.

---

## Remove the Employee from Departmental Security Groups

After disabling the account, I reviewed the employee's existing group memberships to identify departmental and other access groups that were no longer required.

I executed the following command:

```powershell
Get-ADPrincipalGroupMembership -Identity "noah.williams" |
    Select-Object Name
```

I then removed the employee from the relevant HR departmental security group using the following command:

```powershell
Remove-ADGroupMember `
    -Identity "GG-HR" `
    -Members "noah.williams" `
    -Confirm:$false
```

I also reviewed other application and security group memberships and removed access according to the approved offboarding instructions.

After removing the employee from the relevant groups, I verified the remaining group memberships.

```powershell
Get-ADPrincipalGroupMembership -Identity "noah.williams" |
    Select-Object Name
```

---

## Move the Disabled Account to the Disabled-Users OU

After disabling the account and reviewing its group memberships, I moved Noah Williams's account from the active Users OU to the Disabled-Users OU.

I executed the following PowerShell command:

```powershell
Move-ADObject `
    -Identity (Get-ADUser "noah.williams").DistinguishedName `
    -TargetPath "OU=Disabled-Users,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local"
```

I then verified that the account had been moved successfully by retrieving its Distinguished Name and Enabled status.

```powershell
Get-ADUser -Identity "noah.williams" `
    -Properties DistinguishedName,Enabled |
    Select-Object Name,Enabled,DistinguishedName
```

This allowed me to confirm that the account was disabled and stored in the appropriate Disabled-Users Organizational Unit for administrative management.

![Identity Lifecycle](./screenshots/01.JPG)

---

## Validate the Leaver Account in Microsoft Entra ID

After completing the on-premises Active Directory changes, I allowed Microsoft Entra Cloud Sync to process the changes.

I signed in to the Microsoft Entra admin center and navigated to:

**Entra ID > Users > All users**

I searched for the employee's username:

```text
noah.williams
```

It showed that the employees account has been disabled.

![Identity Lifecycle](./screenshots/02.JPG)

### Revoke Microsoft Entra Sessions

I logged in to the Microsoft Entra admin center using an administrator account with the required permissions. I navigated to the employee's account and revoked their sign-in sessions to prevent continued access to cloud resources.

![Identity Lifecycle](./screenshots/03.JPG)

### Review and Remove Licences 

I reviewed the employee's assigned Microsoft Entra licences and cloud application access. I checked which licences needed to be removed or reassigned according to the organisation's offboarding procedures.

![Identity Lifecycle](./screenshots/04.JPG)



# Project 02: Hybrid Identity | Synchronise On-Premises Active Directory with Microsoft Entra ID Using Cloud Sync

## 1. Project Overview

This project demonstrates the implementation of a hybrid identity environment by synchronising identities from an on-premises Active Directory Domain Services (AD DS) environment to Microsoft Entra ID using **Microsoft Entra Cloud Sync**.

Microsoft Entra Cloud Sync is Microsoft's cloud-managed identity synchronisation solution. It is designed to support hybrid identity requirements by synchronising users, groups, and contacts from Active Directory to Microsoft Entra ID through the Microsoft Entra provisioning agent.

Unlike the traditional Microsoft Entra Connect Sync application, Cloud Sync uses lightweight provisioning agents installed on domain-joined servers. Synchronisation configuration and management are performed through the Microsoft Entra admin center.

This project uses a fictional organisation, **Adetutu Technologies**, to demonstrate how an organisation can maintain its on-premises Active Directory environment while extending identity management to Microsoft Entra ID.

## 2. Project Objective

The HR department at Adetutu Technologies regularly recruits new employees.

Previously, the IT department had to create employee accounts separately in different environments, resulting in duplicated administrative work and inconsistent identity information.

The organization wants to establish a centralized identity provisioning process where:

- Employee identities are created in on-premises Active Directory.
- Bulk employee onboarding are automated using PowerShell and CSV files.
- Employees are assigned to the appropriate Organizational Units.
- Users receive the correct User Principal Name (UPN) and departmental attributes.
- Newly created identities are synchronized to Microsoft Entra ID.
- Users can use their synchronized credentials to authenticate to supported cloud services.

---

## 3. Business Requirements

| Business Requirement | Proposed Solution |
|---|---|
Synchronize on-premises employee identities with Microsoft Entra ID | Microsoft Entra Cloud Sync |
Maintain a consistent identity across both environments | UPN and attribute synchronization |
Support individual employee onboarding | Active Directory Users and Computers |
Support bulk employee onboarding | PowerShell and CSV |
Organize employees by department | Active Directory Organizational Units |
Synchronize only approved employee accounts | Scoping filtering |
Allow employees to use their on-premises password in the cloud | Password Hash Synchronization |
Validate synchronization and identify errors | Synchronization Service Manager and Entra admin center |
Maintain control over identity creation and modification | On-premises Active Directory as the source of authority for synchronized attributes |

---

## 4. Architecture Diagram

```mermaid
flowchart TB

    subgraph COMPANY["ADETUTU TECHNOLOGIES"]
        HR["HR Department"]
        IT["IT Department"]
    end

    subgraph ONPREM["ON-PREMISES ENVIRONMENT"]
        DC["Windows Server 2025"]
        AD["Active Directory Domain Services"]
        OU["Adetutu-Technologies OU"]
        USERS["Employee Accounts"]
        GROUPS["Security Groups"]

        DC --> AD
        AD --> OU
        OU --> USERS
        OU --> GROUPS
    end

    subgraph SYNC["HYBRID IDENTITY"]
        CONNECT["Microsoft Entra Cloud Sync"]
        PHS["Password Hash Synchronization"]
    end

    subgraph CLOUD["MICROSOFT CLOUD"]
        ENTRA["Microsoft Entra ID"]
        CLOUDUSERS["Synchronized User Accounts"]
        M365["Microsoft 365 / Cloud Applications"]
    end

    HR --> USERS
    IT --> USERS

    USERS --> CONNECT
    GROUPS --> CONNECT
    CONNECT --> PHS
    PHS --> ENTRA
    ENTRA --> CLOUDUSERS
    CLOUDUSERS --> M365
```

## 4.1 Organizational Units

```text
Adetutu Technologies
│
├── Users
│   ├── HR
│   ├── IT
│   ├── Finance
│   ├── Operations
│   ├── Sales
│   └── Management
│
├── Groups
│   ├── Department-Groups
│   ├── Security-Groups
│   └── Application-Groups
│
├── Computers
│   ├── Workstations
│   └── Servers
│
└── Administrative-Accounts
    ├── IT-Administrators
    └── Privileged-Accounts
```
---

## 5. Environment and Prerequisites

### 5.1 Existing Environment

This project builds on the environment established in:

`environment-setup/`

The following components should already be configured:

| Component | Configuration |
|---|---|
| Organization | Adetutu Technologies |
| Active Directory Domain | adetutu.local |
| Domain Controller | AD-DS01 |
| Directory Service | Active Directory Domain Services |
| DNS | Active Directory-integrated DNS |
| Organizational Units | Departmental OU structure |
| Cloud Directory | Microsoft Entra ID tenant |
| PowerShell | Active Directory PowerShell module |

### 5.2 Additional Requirements

| Component | Requirement |
|---|---|
| Windows Server | Supported Windows Server version |
| Entra Connect Server | Domain-joined Windows Server |
| Microsoft Entra ID | Accessible tenant with an appropriate administrator account |
| Active Directory | Writable domain controller |
| Network | Internet connectivity and internal DNS resolution |
| RAM | At least 4 GB for the Entra Connect server |
| .NET | Supported .NET Framework version |
| TLS | TLS 1.2 enabled |
| PowerShell | Windows PowerShell |
| Entra Connect | Latest supported Microsoft Entra Connect Sync release |

Microsoft recommends Windows Server 2022 or Windows Server 2025 for new Entra Connect Sync installations.

A dedicated domain-joined member server is preferred for the synchronization service rather than installing it on the domain controller.

### 5.3 Required Administrative Accounts

Two administrative identities are required for the initial setup:

**On-premises Active Directory:**
- An account with the required Enterprise Admin permissions for the installation scenario.

**Microsoft Entra ID:**
- A non-guest organizational account with the Hybrid Identity Administrator role or the appropriate required permissions.


---

## 6. Implementation Steps

## Step 1: Review the Existing Active Directory Environment

Before introducing directory synchronization, I verified that the on-premises Active Directory environment was functioning correctly by performing the following validation checks using PowerShell.

### PowerShell Validation

```powershell
# Import the Active Directory module
Import-Module ActiveDirectory

# Verify the domain configuration
Get-ADDomain

# Verify the forest configuration
Get-ADForest

# List all domain controllers
Get-ADDomainController -Filter *

# List all Organizational Units
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName
```

---

## Step 2: Configure an Alternative UPN Suffix

I identified that my on-premises Active Directory currently uses the internal domain `adetutu.local`, which is not an appropriate publicly verified cloud sign-in domain.

I therefore configured an alternative UPN suffix using my verified Microsoft Entra ID domain, to enable a consistent user sign-in identity and prepare my Active Directory environment for Hybrid Identity synchronization.

### Implementation Steps

**Add your alternate UPN suffix**

- Open Server Manager. Click Tools in the top-right corner. Select Active Directory Domains and Trusts
- In the left-hand navigation pane, locate Active Directory Domains and Trusts. Right-click it (not your individual domain name). Select Properties.
- Locate the box labelled Alternative UPN suffixes. Enter your verified domain.
- Click Add. Click Apply. Click OK.

 ![Hybrid Identity](./screenshots/01.JPG)

**To Change a user's UPN suffix**

- Open Server Manager → Tools. Select Active Directory Users and Computers.
- Find the user account you want to update.
- Right-click the user. Select Properties.
- Open the Account tab. Find the User logon name section.
- Open the suffix dropdown. Select the Microsoft Entra Domain

> **NOTE: Why an Alternative UPN Suffix Is Needed**
>
> An Alternative User Principal Name (UPN) suffix is needed to allow on-premises Active Directory users to use a sign-in name that matches a verified domain in Microsoft Entra ID.
>
> This helps maintain a consistent user identity across the on-premises Active Directory and cloud environment during Hybrid Identity synchronization.
>
> By adding an alternative UPN suffix, administrators can assign users a cloud-recognized sign-in name without changing the existing Active Directory domain name.
>
> This prepares user accounts for synchronization through Microsoft Entra Connect and allows users to use a consistent identity when accessing Microsoft cloud services.


## Step 3: Create Employee Accounts Individually & Using Powershell

I used two provisioning methods which are the manual approach to create individual employee accounts through Active Directory Users and Computers (ADUC), and also PowerShell commands to automate the creation of employee accounts.

This allowed me to understand both manual and automated user provisioning methods in preparation for Hybrid Identity synchronization with Microsoft Entra ID.

### Business Scenario

Adetutu Technologies has recruited two new employees:

- Ada Okafor – HR Manager.
- Daniel James – IT Support Analyst.

The IT department needs to create their identities in Active Directory and ensure that they are assigned to the correct departments.

### Manual User Creation

- Open Active Directory Users and Computers.
- Expand the `adetutu.local` domain.
- Navigate to the Adetutu-Technologies OU. Open the Users OU.
- Select the appropriate departmental OU. Right-click the OU. Select New. Select User.
- Enter the employee's first name and surname. Configure the logon name.
- Ensure the correct UPN suffix is selected (the Microsoft Entra ID domain)
- Configure the initial password.
- Select the appropriate password options.
- Complete the account creation process.

 ![Hybrid Identity](./screenshots/02.JPG)

### User Creation using Powershell

```powershell
New-ADUser `
    -Name "Daniel James" `
    -GivenName "Daniel" `
    -Surname "James" `
    -SamAccountName "daniel.james" `
    -UserPrincipalName "daniel.james@xxxxxxx.onmicrosoft.com" `
    -Department "IT" `
    -Title "IT Support Analyst" `
    -Path "OU=IT,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local" `
    -Enabled $true `
    -AccountPassword (Read-Host "Enter a test password" -AsSecureString) `
    -ChangePasswordAtLogon $true
```

### Configure Additional Attributes

After creating each account:

1. Open the user properties.
2. Select the General tab.
3. Populate the relevant employee information.
4. Open the Organization tab.
5. Configure Department and Job Title.
6. Open the Account tab.
7. Confirm the UPN.
8. Confirm that the account is enabled.

---

## Step 4: Create Employee Accounts in Bulk Using CSV and PowerShell

### Business Scenario

Adetutu Technologies is expanding its workforce and needs to onboard several employees across different departments. Creating accounts individually would increase administrative workload. The IT department therefore wants to automate the provisioning process using a CSV file containing employee information.

### 4.1 Create the CSV File

I created a `employees.csv` file containing 43 employees with unique names across all six departments.


### 4.2 Create the PowerShell Script

I created a PowerShell script named `bulk-user-provisioning.ps1` to automate the bulk creation of employee accounts in Active Directory using employee records imported from a CSV file.

The script validates existing user accounts, verifies that the destination Organizational Units and department security groups exist, creates employee accounts with the appropriate attributes, places them in their respective departmental OUs, enables the accounts, requires a password change at first sign-in, and automatically adds each employee to their corresponding department security group.


### 4.3 Execute the Script

I opened PowerShell as an administrator, navigated to the scripts folder, and executed the `bulk-user-provisioning.ps1` script after temporarily bypassing the execution policy for the current session.

I entered the temporary password when prompted. The script then processed each employee record and created the corresponding Active Directory account, ensuring that the initial password met the domain's password policy.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\bulk-user-provisioning.ps1
```

 ![Hybrid Identity](./screenshots/03.JPG)

### 4.4 Validate Bulk Provisioning

After executing the script, I verified that the employee accounts had been successfully created in their respective departmental Organizational Units by running the following PowerShell command:

```powershell
Get-ADUser -Filter * `
    -SearchBase "OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local" `
    -Properties Department,Title,UserPrincipalName |
Select-Object Name,SamAccountName,Department,Title,UserPrincipalName
```

 ![Hybrid Identity](./screenshots/04.JPG)

---

## Business Scenario

Adetutu Technologies is a growing organisation and wants to modernise its identity management infrastructure by integrating its on-premises Active Directory environment with Microsoft Entra ID. The organisation requires a reliable and secure method of synchronising user identities, groups, and other directory objects between its local Active Directory domain and the Microsoft cloud.

To achieve this, I prepared a separate Windows Server 2025 virtual machine named `AD-SYNC01` in Oracle VirtualBox to host the Microsoft Entra Cloud Sync provisioning agent. I configured the server's network settings, established communication with the existing domain controller (`AD-DS01`), and joined it to the `adetutu.local` domain.

I also verified network connectivity, DNS resolution, internet access, and the necessary Windows Server configurations to ensure that the server was ready for the provisioning agent installation. Deploying the agent on a dedicated server rather than directly on the domain controller helps separate synchronization services from core Active Directory services and improves the organisation's infrastructure management.


## Step 5: Prepare the Environment for Microsoft Entra Cloud Sync

## 5.1 Create the AD-SYNC01 Virtual Machine in VirtualBox

I created a new virtual machine named `AD-SYNC01` using Oracle VirtualBox Manager. I selected Microsoft Windows as the operating system and configured the virtual machine to use the Windows Server 2025 installation ISO.

I allocated between 4 GB and 8 GB of RAM, assigned 2 virtual processors, and created a virtual hard disk with a minimum capacity of 60 GB. I also reviewed the virtual machine's system and storage settings to ensure that the resources were sufficient for hosting the Microsoft Entra Cloud Sync provisioning agent.

## 5.2 Configure VirtualBox Networking

I configured the network adapter of the `AD-SYNC01` virtual machine to communicate with the existing domain controller, `AD-DS01`.

I ensured that both virtual machines were connected to the same Active Directory lab network so that `AD-SYNC01` could communicate with the domain controller and access the required domain services.

This configuration established the network foundation required for domain communication and directory synchronisation.

## 5.3 Install Windows Server 2025

I installed Windows Server 2025 on the `AD-SYNC01` virtual machine using the installation ISO.

I selected the appropriate language, time, and keyboard settings and installed a Desktop Experience edition to provide a graphical management interface. I accepted the licence terms, selected the custom installation option, and installed the operating system on the allocated virtual hard disk.

After completing the installation, I configured the local Administrator password and successfully signed in to the server.

## 5.4 Configure the Server Name

I ensured that the server was identified as `AD-SYNC01` within the lab environment. This naming convention distinguishes the provisioning agent server from the existing domain controller, `AD-DS01`.

The separate server name also makes it easier to identify and manage the synchronization infrastructure.

## 5.5 Configure the Static IP Address and DNS

I configured a static IPv4 address on the `AD-SYNC01` server to ensure consistent network communication with the existing Active Directory environment.

I accessed the Ethernet adapter properties, selected Internet Protocol Version 4 (TCP/IPv4), and configured the IP address and DNS settings.

The following static network configuration was applied:

| Setting | SYNC01 Configuration |
|---|---|
| IPv4 address | `10.10.1.20` |
| Prefix length | `24` |
| Subnet mask | `255.255.255.0` |
| Preferred DNS | `10.10.1.10` |

I configured the preferred DNS server to point to the domain controller (`AD-DS01`) because it hosts the DNS services required for resolving the `adetutu.local` domain.

I also connected the virtual machine to the `AD-DS01` NAT network.

After configuring the network settings, I verified the configuration by running:

```powershell
ipconfig /all
```

I confirmed that the AD-facing network adapter displayed the correct static IP address and DNS server information.

 ![Hybrid Identity](./screenshots/05.JPG)


## 5.6 Test Connectivity to AD-DS01 and Domain DNS

I tested network connectivity between `AD-SYNC01` and the existing domain controller (`AD-DS01`) to confirm that both servers could communicate successfully.

I first tested basic IP connectivity using:

```powershell
ping 10.10.1.10
```

I also verified that the domain DNS records could be resolved by running the following commands:

```powershell
nslookup adetutu.local
nslookup -type=SRV _ldap._tcp.dc._msdcs.adetutu.local
```

To confirm that the server could discover the domain controller, I executed:

```powershell
nltest /dsgetdc:adetutu.local
```

I further tested the availability of essential Active Directory communication ports using:

```powershell
Test-NetConnection 10.10.1.10 -Port 53
Test-NetConnection 10.10.1.10 -Port 88
Test-NetConnection 10.10.1.10 -Port 389
Test-NetConnection 10.10.1.10 -Port 445
```

These tests helped me verify connectivity to the DNS, Kerberos, LDAP, and SMB services required for communication with the Active Directory domain controller.

![Hybrid Identity](./screenshots/06.JPG)

![Hybrid Identity](./screenshots/07.JPG)

## 5.7 Join SYNC01 to adetutu.local

I joined the `AD-SYNC01` server to the existing `adetutu.local` Active Directory domain.

I accessed the computer's domain membership settings through Server Manager and changed the membership from Workgroup to Domain. I entered `adetutu.local` and supplied an authorised domain account to complete the domain-joining process.

After receiving confirmation that the server had successfully joined the domain, I restarted the virtual machine.

Following the restart, I signed in using a domain account and verified the computer's domain membership by executing:

```powershell
Get-ComputerInfo |
  Select-Object CsName, CsDomain, CsPartOfDomain
```

I expected the following configuration:

```text
CsName         : SYNC01
CsDomain       : adetutu.local
CsPartOfDomain : True
```

I also executed the following command to confirm the currently signed-in account:

```powershell
whoami
```

This verification confirmed that `AD-SYNC01` was recognised as a member server within the `adetutu.local` domain.

 ![Hybrid Identity](./screenshots/08.JPG)

## 5.8 Test Internet Connectivity

I tested the internet connectivity of the `AD-SYNC01` server to ensure that it could reach the Microsoft online services required by the Microsoft Entra Cloud Sync provisioning agent.

I first verified DNS resolution for Microsoft's sign-in service using:

```powershell
Resolve-DnsName login.microsoftonline.com
```

I then tested outbound HTTPS connectivity over TCP port 443 using:

```powershell
Test-NetConnection login.microsoftonline.com -Port 443
```

I checked the test results to confirm that the server could establish an HTTPS connection to Microsoft's online services.

The expected successful result was:

```text
TcpTestSucceeded : True
```

This verification helped establish that the server had the necessary outbound network connectivity to proceed with the Microsoft Entra Cloud Sync provisioning agent installation.

![Hybrid Identity](./screenshots/09.JPG)

![Hybrid Identity](./screenshots/10.JPG)

---

## 5.9 Verify Microsoft Entra Cloud Sync Agent Prerequisites

Prerequisites for Microsoft Entra Cloud Sync Installation:

- Supported domain-joined Windows Server operating system (Windows Server 2025).
- Minimum of 4 GB RAM.
- .NET Framework 4.7.1 or later.
- Windows Credential Manager service (`VaultSvc`) not disabled.
- PowerShell execution policy set to `Undefined` or `RemoteSigned`.
- TLS 1.2 enabled.
- Outbound connectivity to Microsoft Entra service endpoints.
- A non-guest Microsoft Entra account assigned the Hybrid Identity Administrator role.
- Domain Administrator or Enterprise Administrator credentials for creating the group Managed Service Account (gMSA) during agent installation.


### Verify Domain Administrator Credentials

I ensured that I was signed in to the `AD-SYNC01` server using the domain Administrator account, `ADETUTU\Administrator`, with the corresponding domain Administrator password. This ensured that I had the necessary administrative credentials and permissions required to create the group Managed Service Account (gMSA) during the Microsoft Entra Cloud Sync agent installation.

### Install Required Active Directory and Entra Cloud Sync Components

I also installed the Active Directory PowerShell module by executing:

```powershell
Install-WindowsFeature RSAT-AD-PowerShell
```

After installing the feature, I imported the Active Directory module using:

```powershell
Import-Module ActiveDirectory
```

I also installed the Microsoft Entra Provisioning Agent and Microsoft Entra Connect Agent Updater on the `AD-SYNC01` server to prepare the environment for cloud synchronization.

![Hybrid Identity](./screenshots/34.JPG)

### Verify .NET Framework Version

I checked the installed .NET Framework version to confirm that the server met the minimum software requirement.

I executed:

```powershell
Get-ItemProperty `
  "HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" |
  Select-Object Release, Version
```

### Verify Windows Credential Manager Service

I checked the status of the Windows Credential Manager service (`VaultSvc`) to ensure that it was not disabled, as the service is required by the provisioning agent.

I executed:

```powershell
Get-Service -Name VaultSvc
```

Where necessary, I configured the service to use the Manual startup type and started it using:

```powershell
Set-Service -Name VaultSvc -StartupType Manual
Start-Service -Name VaultSvc
```

### Verify PowerShell Execution Policy

I checked the PowerShell execution policy configurations to ensure that the server permitted the scripts required for the provisioning agent installation.

I executed:

```powershell
Get-ExecutionPolicy -List
```

Where the LocalMachine execution policy was set to `Restricted`, and the security policy permitted the change, I configured it to `RemoteSigned` using:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope LocalMachine
```

I then rechecked the execution policy to verify the configuration:

```powershell
Get-ExecutionPolicy -List
```

### Enable TLS 1.2

I created a PowerShell script named `Enable-TLS12` and executed it on the `AD-SYNC01` server. The script configured the TLS 1.2 Schannel client and server registry settings and enabled strong cryptography for .NET Framework 4.x.

After applying the TLS 1.2 configuration, I restarted the server to ensure that the changes were properly applied.

This configuration prepared the server to establish secure TLS 1.2 connections with the Microsoft Entra services required by the Cloud Sync provisioning agent.


### Create a Microsoft Entra ID User and Assign the Hybrid Identity Administrator Role

I created a dedicated user account, `deborah.oladunjoye@xxxxxxx.onmicrosoft.com`, in my Microsoft Entra ID tenant to support the Microsoft Entra Cloud Sync configuration.

After creating the user account, I assigned the **Hybrid Identity Administrator** role to the user to provide the necessary administrative permissions for managing hybrid identity services and configuring Microsoft Entra Cloud Sync.

This role assignment ensured that the account had the appropriate administrative privileges required to participate in the Cloud Sync agent configuration and registration process.

---

# Step 6: Install and Configure the Microsoft Entra Provisioning Agent

## Business Scenario

Adetutu Technologies required a reliable connection between its on-premises Active Directory environment and Microsoft Entra ID to enable automated identity synchronisation.

To achieve this, I installed and configured the Microsoft Entra Provisioning Agent on the dedicated, domain-joined Windows Server 2025 virtual machine, `AD-SYNC01`. 

## 6.1 Prepare the Microsoft Entra Administrator Account

I downloaded and installed the Google Chrome browser on the `AD-SYNC01` virtual machine to access the Microsoft Entra admin center. I signed in using the Microsoft Entra account that I had previously created and assigned the Hybrid Identity Administrator role.

## 6.2 Download the Microsoft Entra Provisioning Agent

I accessed the Microsoft Entra admin center and navigated to the Cloud Sync Agents section under:

**Entra ID > Entra Connect > Cloud sync > Agents**

I downloaded the on-premises provisioning agent installation package. I located the downloaded installer on the `AD-SYNC01` server, launched it with administrative privileges, accepted the licence terms, and completed the initial installation wizard.

![Hybrid Identity](./screenshots/12.JPG)

![Hybrid Identity](./screenshots/13.JPG)

## 6.3 Authenticate with Microsoft Entra ID

I authenticated using the Microsoft Entra account assigned the Hybrid Identity Administrator role. I also completed the required authentication prompts, including multifactor authentication where requested This established the required administrative connection between the provisioning agent and my Microsoft Entra ID tenant.

![Hybrid Identity](./screenshots/14.JPG)

## 6.4 Configure the On-Premises Active Directory Connection and gMSA

I configured the on-premises Active Directory connection by supplying the Domain Administrator credentials for the `adetutu.local` domain. I then added the `adetutu.local` Active Directory domain to the provisioning agent configuration and authenticated again using the domain Administrator credentials.

![Hybrid Identity](./screenshots/15.JPG)

![Hybrid Identity](./screenshots/16.JPG)


The installer created and configured the provisioning agent group Managed Service Account:

`adetutu.local\provAgentgMSA$`

I reviewed the agent configuration and confirmed the settings to proceed with the installation.

This configured the required service account and established the connection between the Microsoft Entra provisioning agent and the on-premises Active Directory environment.

![Hybrid Identity](./screenshots/18.JPG)


## 6.5 Verify the Provisioning Agent Service on AD-SYNC01

After completing the installation, I verified the provisioning agent services on the `AD-SYNC01` server to confirm that the relevant services were installed and running.

I opened PowerShell with administrative privileges and executed:

```powershell
Get-Service |
  Where-Object {
    $_.DisplayName -match "Provisioning|Azure AD Connect"
  } |
  Format-Table Status, Name, DisplayName -AutoSize
```

I also inspected the installed applications to confirm that the provisioning agent was present on the server.

I executed:

```powershell
Get-ItemProperty `
  "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" |
  Where-Object {
    $_.DisplayName -match "Provisioning Agent"
  } |
  Select-Object DisplayName, DisplayVersion
```

![Hybrid Identity](./screenshots/20.JPG)


## 6.6 Verify Agent Registration in Microsoft Entra ID

After completing the provisioning agent installation, I returned to the Microsoft Entra admin center and navigated to:

**Entra ID > Entra Connect > Cloud sync > Agents**

I located the provisioning agent registered from the `AD-SYNC01` server and checked its registration and health status. I verified that the agent appeared in the Microsoft Entra admin center and reviewed its reported status to confirm that it was healthy and active. 

This confirmed that the provisioning agent had successfully registered with my Microsoft Entra ID tenant.

![Hybrid Identity](./screenshots/19.JPG)

---


# Step 7: Create the Cloud Sync Configuration


## 7.1 Create the Cloud Sync Configuration

I accessed the Microsoft Entra admin center using the Hybrid Identity Administrator account. I navigated to the Cloud Sync Configurations section under:

**Entra ID > Entra Connect > Cloud sync > Configurations**

I selected **New configuration** and chose **AD to Microsoft Entra ID sync** as the synchronization type. I selected the active agent which was the `adetutu.local` Active Directory domain.

I also enabled Password Hash Synchronization to support the synchronization of user password hashes between the on-premises Active Directory environment and Microsoft Entra ID. Then, I created the Cloud Sync configuration.

![Hybrid Identity](./screenshots/21.JPG)

![Hybrid Identity](./screenshots/21b.JPG)

![Hybrid Identity](./screenshots/22.JPG)

![Hybrid Identity](./screenshots/23.JPG)

---

# Step 8: Review Attribute Mappings and Scoping Filters

## 8.1 Review Default Attribute Mappings

I reviewed the default attribute mappings in the Microsoft Entra Cloud Sync configuration to understand how user information from the on-premises Active Directory environment would be represented in Microsoft Entra ID.

I retained the default attribute mappings after reviewing the source and target attributes.

I also checked the user objects in the on-premises Active Directory environment to ensure that the required attributes, including User Principal Names (UPNs) and other identity information, were appropriately represented.

This review helped ensure that the relevant user attributes could be transferred correctly during the synchronization process.

![Hybrid Identity](./screenshots/25.JPG)

## 8.2 Configure Scoping Filters

I configured the Cloud Sync scoping filters to include **All Users and Groups**.

This configuration was intended to ensure that all eligible users and groups within the selected synchronization scope would be considered for provisioning from the on-premises Active Directory environment to Microsoft Entra ID.

![Hybrid Identity](./screenshots/26.JPG)

---

# Step 9: Verify Organizational Units and Users

## 9.1 Verify Organizational Unit Distinguished Names on AD-DS01

I verified the Organizational Units (OUs) configured in the on-premises Active Directory environment on the `AD-DS01` domain controller.

I used the Active Directory PowerShell module to retrieve the names and Distinguished Names (DNs) of the available Organizational Units.

I executed the following commands:

```powershell
Import-Module ActiveDirectory

Get-ADOrganizationalUnit -Filter * |
  Select-Object Name, DistinguishedName |
  Format-Table -AutoSize
```

![Hybrid Identity](./screenshots/24.JPG)

I also inspected the specific IT Organizational Unit to verify its Distinguished Name:

```powershell
Get-ADOrganizationalUnit `
  -Identity "OU=IT,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local"
```

I used the same verification process for the HR, Finance, Operations, and Sales Organizational Units.

## 9.2 Inspect and Count Users in Each Organizational Unit

I inspected the user accounts within the IT Organizational Unit to verify their names, SamAccountNames, and User Principal Names.

I executed:

```powershell
Get-ADUser -Filter * `
  -SearchBase "OU=IT,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local" |
  Select-Object Name, SamAccountName, UserPrincipalName
```

I also counted the number of user accounts within the IT Organizational Unit using:

```powershell
(Get-ADUser -Filter * `
  -SearchBase "OU=IT,OU=Users,OU=Adetutu-Technologies,DC=adetutu,DC=local").Count
```

These commands helped me inspect the existing user accounts and establish the number of users within the selected Organizational Unit.

---

# Step 10: Test and Enable Synchronization

## 10.1 Create a Test User in the IT Organizational Unit

Before enabling synchronization for the selected directory scope, I created a test user account in the IT Organizational Unit on the `AD-DS01` domain controller.

I used the test account to validate the synchronization configuration and confirm that the user was correctly represented in the on-premises Active Directory environment.

I verified the test account's Distinguished Name and User Principal Name using:

```powershell
Get-ADUser -Identity "test.user" `
  -Properties DistinguishedName,UserPrincipalName |
  Select-Object Name, DistinguishedName, UserPrincipalName
```

## 10.2 Test User Provisioning Using Provision on Demand

I used the **Provision on demand** feature in the Microsoft Entra admin center to test the synchronization of the newly created test user. I reviewed the provisioning stages and the result displayed in the Microsoft Entra admin center.

![Hybrid Identity](./screenshots/27.JPG)

![Hybrid Identity](./screenshots/29.JPG)


## 10.3 Enable the Cloud Sync Configuration

After reviewing the configuration and performing the provisioning test, I proceeded to enable the Microsoft Entra Cloud Sync configuration. I selected **Review and Enable** in the Microsoft Entra admin center.

After enabling the configuration, I reviewed its status to confirm that it was activated and ready to perform synchronization.

![Hybrid Identity](./screenshots/30.JPG)

![Hybrid Identity](./screenshots/31.JPG)

## 10.4 Verify Users Synchronised from Active Directory to Microsoft Entra ID

Next, I accessed the Microsoft Entra admin center to verify the user accounts appearing in the cloud directory.

I navigated to:

**Entra ID > Users > All users**

I reviewed the available user accounts and inspected their identity details and on-premises synchronization properties. I used this verification to check whether the expected on-premises Active Directory users were represented in Microsoft Entra ID following the synchronization process.


![Hybrid Identity](./screenshots/32.JPG)

## 10.5 Review Provisioning Logs

I reviewed the provisioning logs in the Microsoft Entra admin center to monitor the synchronization activities and identify the results of the provisioning operations.

I reviewed the available provisioning records to examine the synchronization activities, provisioning results, and any reported errors. This helped me monitor the Cloud Sync process and identify whether any issues required further investigation.

![Hybrid Identity](./screenshots/33.JPG)

---

# Problems Encountered and Troubleshooting

During the installation and configuration of the Microsoft Entra Cloud Sync provisioning agent on the AD-SYNC01 server, I encountered three major issues. These issues were related to configuring the Group Managed Service Account (gMSA), registering the provisioning agent with Microsoft Entra ID, and completing the authentication process.

The following sections explain each problem, its cause, and the steps I took to resolve it. 

## Problem 1: Error While Configuring gMSA Permissions

### Error Message

During the provisioning agent installation, I encountered the following error:

```text
Error while configuring permissions on gMSA.

Error: Current security context is not associated with an Active Directory domain or forest.
```

### Cause of the Problem

The error occurred because I was logged into the AD-SYNC01 server using a local administrator account instead of an Active Directory domain account. As a result, the installer could not properly identify the current security context as belonging to the adetutu.local domain.

### What I did to rectify the issue 

To resolve the issue, I logged out of the server and signed back in using the domain Administrator account:

`ADETUTU\Administrator`

I also verified that the server could communicate with the domain controller (`AD-DS01`) and resolve the `adetutu.local` domain.

I used the following PowerShell commands to verify the domain configuration:

```powershell
whoami
```

```powershell
Get-ComputerInfo |
  Select-Object CsName, CsDomain, CsPartOfDomain
```

I also checked the domain controller discovery process using:

```powershell
nltest /dsgetdc:adetutu.local
```

After confirming that the server was connected to the domain and that I was using the correct domain administrator account, I restarted the provisioning agent configuration.


## Problem 2: Provisioning Agent Registration Failed

### Error Message

During another installation attempt, I encountered the following error:

```text
We encountered an unexpected error when configuring the provisioning agent.
Please try again. If this issue persists, please contact support with relevant logs.

Error message:
The registration request failed.
Make sure you are an administrator of the AD directory you are trying to register the Connector with.
```

### Cause of the Problem

After reviewing the installation logs, I discovered that the on-premises Active Directory authentication was successful.

The installer was able to:
- Connect to the adetutu.local domain.
- Recognise ADETUTU\Administrator as an Enterprise Admin.
- Create or reuse the provisioning agent gMSA account.
- Grant the required Active Directory permissions.
- Obtain a Microsoft Entra sign-in token.
This indicated that the problem was not with the on-premises Active Directory credentials or gMSA configuration.

The failure occurred later, when the provisioning agent attempted to register the connector with Microsoft Entra ID.

I discovered that the wrong Microsoft Entra administrator account was being used during authentication. 

### What I did to rectify the issue

To resolve the issue, I first confirmed that I was working in the correct Microsoft Entra tenant.

 I opened the Microsoft Entra admin center and checked that the tenant matched the one where the Hybrid Identity Administrator role was assigned. After confirming the tenant, I ensured that I used the correct Microsoft Entra account with the Hybrid Identity Administrator role during the authentication process.

I then retried the provisioning agent registration. This resolved the authentication issue and allowed me to proceed with registering the provisioning agent.


## Problem 3: Microsoft Entra Authentication and Browser Compatibility Issues

### Problem encountered:

I also experienced difficulties authenticating the Microsoft user account during the provisioning agent installation.

The authentication process automatically opened an Internet Explorer-based browser window, which caused difficulties completing the Microsoft Entra sign-in process.

The authentication process automatically opened an Internet Explorer-based browser window. This caused problems when trying to complete the Microsoft Entra sign-in process and Multi-Factor Authentication (MFA).

### What I did to resolve it:

To resolve this issue, I downloaded and installed Google Chrome on the AD-SYNC01 server.

Since the installer had already opened the authentication page in the Internet Explorer-based browser, I copied the authentication URL from that window and pasted it into Google Chrome.

I then continued the sign-in process using Chrome and successfully completed the Microsoft Entra authentication and MFA verification.

This allowed me to continue with the provisioning agent configuration.























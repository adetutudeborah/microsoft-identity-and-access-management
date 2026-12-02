
# Environment Setup | Microsoft Entra ID & Active Directory 

## 1. Background

### Business Scenario

Adetutu Technologies is a growing technology and IT consulting company with approximately 50 employees distributed across different departments and geographical locations.

As part of its digital transformation and security improvement initiatives, the company wants to establish a centralized Identity and Access Management (IAM) environment. The organization currently requires an identity infrastructure that can support employee identity management, authentication, authorization, access control, and identity governance across on-premises and cloud environments.

The IT department has therefore been tasked with establishing a hybrid identity lab using Microsoft Active Directory and Microsoft Entra ID. This environment will serve as the foundation for implementing and testing various IAM capabilities before considering their application in a real enterprise environment.

## 2. Project Scope

The environment will include:

- Microsoft Entra ID tenant preparation.
- Windows Server installation and configuration.
- Active Directory Domain Services deployment.
- DNS and network configuration.
- Domain and Organizational Unit configuration.
- PowerShell and Microsoft Graph setup.

## 3. Architecture and Design

### 3.1 Proposed Lab Architecture

The lab environment will consist of an on-premises infrastructure connected to a Microsoft Entra ID cloud tenant. The on-premises environment will host Active Directory Domain Services, which will manage fictional employee identities, security groups, and organizational units.

Microsoft Entra ID will serve as the cloud identity platform. Microsoft Entra Cloud Sync will be introduced in the Hybrid Identity project to synchronize selected on-premises identities with the cloud directory.

### 3.2 Architecture Diagram

```mermaid
flowchart TB

    subgraph LOCAL["LOCAL / VIRTUALIZED LAB ENVIRONMENT"]

        VM["Windows Server VM"]

        subgraph AD["ACTIVE DIRECTORY ENVIRONMENT"]
            ADDS["Active Directory Domain Services"]
            DNS["DNS Server"]
            OU["Organizational Units"]
            USERS["Users and Security Groups"]
        end

        VM --> ADDS
        ADDS --> DNS
        ADDS --> OU
        OU --> USERS

        CLIENT["Windows 10/11 Test Client"]
        CLIENT --> DNS
        CLIENT --> ADDS

    end

    subgraph CLOUD["MICROSOFT CLOUD ENVIRONMENT"]
        TENANT["Microsoft Entra ID Tenant"]
        M365["Microsoft 365 / Cloud Applications"]
        GRAPH["Microsoft Graph"]
    end

    subgraph FUTURE["HYBRID IDENTITY - NEXT PROJECT"]
        CONNECT["Microsoft Entra Cloud Sync"]
    end

    USERS --> CONNECT
    CONNECT <--> TENANT

    TENANT --> M365
    TENANT --> GRAPH

    ADMIN["Lab Administrator"]
    ADMIN --> VM
    ADMIN --> TENANT
```

*Note: This diagram represents the intended environment. The hybrid synchronization component will be implemented and validated in the separate Hybrid Identity project.*

### 3.3 Infrastructure Design Decisions

| Component | Design Decision | Reason |
|---|---|---|
| Windows Server | Virtual machine | Provides an isolated environment for Active Directory administration. |
| Active Directory | Windows Server AD DS | Supports traditional on-premises identity management. |
| Internal Domain | `adetu​tu.local` | Provides an internal namespace for the lab. Use `adetutu.local` in the actual configuration. |
| DNS | Active Directory-integrated DNS | Supports domain name resolution and Active Directory services. |
| Microsoft Entra ID | Personal lab tenant | Provides the cloud identity environment. |
| Microsoft Entra Cloud Sync| Planned for the Hybrid Identity project | Enables synchronization between on-premises AD and Entra ID. |
| PowerShell | Windows PowerShell and Microsoft Graph PowerShell SDK | Supports administration and automation. |
| Virtualization | VirtualBox | Provides the infrastructure for virtual machines. |

### 3.4 Domain Naming Considerations

The internal Active Directory domain uses `adetutu.local`. This is intended for the project use only. Because `.local` is not a publicly routable domain, it will not be used as the cloud sign-in domain for synchronized users.

For hybrid identity, an appropriate verified domain or the tenant's verified `onmicrosoft.com` domain was configured as an alternative UPN suffix in Active Directory. The actual cloud UPN match the verified domain in the Microsoft Entra tenant.


## 4. Environment Setup

### 4.1 Prerequisites

The following components are required to establish the lab.

#### Hardware Requirements

The recommended resources below are planning estimates for a small lab, not strict Microsoft minimum requirements.

| Component | Recommended Resources |
|---|---|
| Host Computer | 16 GB RAM or more |
| Processor | 4 CPU cores or more |
| Storage | 100 GB available storage or more |
| Network | Internet connectivity |
| Virtualization | Hyper-V, VMware, or VirtualBox |

Actual resource requirements will depend on the number of virtual machines and workloads being tested.

#### Software Requirements

- Windows Server 2025 or a supported Windows Server release.
- Windows 10/11 test workstation (optional).
- VirtualBox.
- Microsoft Entra ID tenant.
- Windows PowerShell.
- Microsoft Graph PowerShell SDK.
- Active Directory PowerShell module.
- Internet connectivity.

#### Cloud Requirements

- Access to a Microsoft Entra ID tenant.
- Administrative access sufficient for the configurations being performed.
- Appropriate Microsoft Entra licensing for advanced features.
- A verified domain or suitable tenant domain configuration for hybrid identity synchronization.

---

### 4.2 Step 1: Prepare the Microsoft Entra ID Tenant

**Objective:** Establish the cloud identity environment for Adetutu Technologies.

#### Implementation Steps

1. Sign in to the Microsoft Entra Admin Center.
2. Access the existing personal Microsoft Entra ID tenant.
3. Review the tenant overview.
4. Record the tenant's initial configuration.
5. Identify the available verified domains.
6. Review existing users and administrative roles.
7. Identify the administrative account that will be used for lab activities.
8. Review the available subscriptions and licensing.
9. Document the tenant configuration.

![Environment Setup](./screenshots/01.JPG)

Confirm the following details on the Microsoft Entra ID overview page:

| Field | What to Check |
|---|---|
| **Tenant name** | Reflects your account or organisation name. |
| **Tenant ID** | A unique GUID (Globally Unique Identifier). Note this down, as you will reference it throughout the lab. |
| **Primary domain** | Ends in `.onmicrosoft.com`. |
| **Licence** | Shows **Microsoft Entra ID Free**. |


> **Note:** Since this project uses a personal Microsoft Entra ID account, the existing tenant will be used as the cloud environment. For the purpose of this fictional lab, the tenant will represent **Adetutu Technologies**.


### 4.3 Step 2: Create and configure the Windows Server Virtual Machine

**Objective:** Establish a Windows Server virtual machine that will host Active Directory Domain Services (AD DS).


**Download Windows Server 2025**

1. Open a web browser on your host computer.
2. Visit the official [Microsoft Windows Server 2025 download page](https://www.microsoft.com/en-us/evalcenter/download-windows-server-2025).
3. Select the English ISO download 64-bit ISO file.
6. Save the downloaded file in an accessible location, such as the Downloads folder.

**Create a New Virtual Machine**

1. Open Oracle VM VirtualBox Manager.
2. Click **New** to create a virtual machine.
3. Enter `AD-DS01` as the virtual machine name.
4. Mount the Windows Server 2025 ISO file
5. Configure the operating system type as Microsoft Windows.
6. Select Windows Server 2025 (64-bit), if available.
7. Allocate the required hardware resources.
8. Create a virtual hard disk with at least 60 GB of storage.
9. Review the configuration and finish creating the virtual machine.

**Configure Virtual Machine Resources**

Allocate the following resources to the Windows Server virtual machine:

| Configuration | Value |
| :--- | :--- |
| Virtual Machine Name | AD-DS01 |
| Operating System | Windows Server 2025 |
| Installation Image | Windows Server 2025 ISO |
| RAM | 4 GB (4096) or more |
| CPU | 2 virtual processors or more |
| Storage | 60 GB or more |

![Environment Setup](./screenshots/02.JPG)

![Environment Setup](./screenshots/03.JPG)


**Install Windows Server 2025**

- Select the newly created `AD-DS` virtual machine.
- Click **Start** to launch the virtual machine.
- Wait for the Windows Server installation screen to appear.
- Select the preferred language, time and currency format, and keyboard layout.
- Click **Install now**.
- Select **Windows Server 2025 Standard Evaluation (Desktop Experience)**.
- Accept the license terms, Click Next.
- Click Disk 0 Unallocated Space, Click Next. (If there are any existing partitions, remove them). Windows Server will install.This may take some time.
- After Server reboots > go to Devices > Optical Drives > Remove disk from virtual drive.
- The installation will continue.


![Environment Setup](./screenshots/04.JPG)

**Configure Windows Server**

- Set the new Administrator password.
- Open **Server Manager**. Click **Local Server**.
- Click the current server name to open **System Properties**. Click **Change**.
- Change the computer name to `AD-DS01`.  Click **OK** twice. Restart the server to apply the changes.
- Change the timezone to your timezone.
- In VirtualBox, click **Devices → Insert Guest Additions CD**.
- Install the VirtualBox Guest Additions.

---

### 4.4 Step 3: Configure Network and DNS Settings

**Objective:** Establish network connectivity and name resolution for the Active Directory environment.

- In the Server Manager dashboard, click on **local server**, then **Ethernet**
- Right click on **Etherent Network**, and click on **Properties** from the options listed.
- Select **Internet Protocol Version 4 (TCP/IPV4)** and Click on **Properties**.
- Check the box **Use the following IP Address** and **Use the following DNS Server Address**
- Fill the fields with information below

### Static IP Address Configuration

| Configuration | Value |
| :--- | :--- |
| IP Address | `10.10.1.10` |
| Subnet Mask | `255.255.255.0` |
| Default Gateway | `10.10.1.1` |
| Preferred DNS Server | `8.8.8.8` |

![Environment Setup](./screenshots/05.JPG)

---

### To Add Internet Access to your Internal Network:

Configure the VirtualBox internal network to provide internet access to the virtual machines.

**Create a NAT Network**

1. Open **Oracle VM VirtualBox Manager**.
2. Navigate to **File → Tools → Network Manager**.
3. Click **Create** to create a new network.
4. Configure the NAT network using the following settings:

| Configuration | Value |
| :--- | :--- |
| Name | `AD-DS01` |
| Network CIDR | `10.10.1.0/24` |
| Supports DHCP | Unchecked (Disabled) |

5. Click **OK** to save the network configuration.
6. Click **OK** again to close the Network Manager.

![Environment Setup](./screenshots/06.JPG)

**Connect Each Virtual Machine to the NAT Network**

1. In Oracle VM VirtualBox Manager, right-click on the virtual machine.
2. Select **Settings**.
3. Navigate to **Network**.
4. Under **Attached to**, select **NAT Network**.
5. Under **Name**, select `AD-DS01`. Click **Okay**.

![Environment Setup](./screenshots/07.JPG)

---

### 4.5 Step 4: Install and Configure Active Directory Domain Services

### Installation Steps

1. Log on to **AD-DS01**. Open **Server Manager**, if it is not already open.
2. Ensure that **Dashboard** is selected in the left pane.
3. In the right pane, click **Add roles and features**.
![Environment Setup](./screenshots/08.JPG)
4. If you see the **Before You Begin** window, click **Next**.
5. In the **Select Installation Type** window, ensure that **Role-based or feature-based installation** is selected. Click **Next**.
6. Ensure that **AD-DS01** is selected in the **Select Destination Server** window. Click **Next**.
![Environment Setup](./screenshots/09.JPG)
7. Select the checkboxes for:
   - **Active Directory Domain Services**
   - **DHCP Server**
   - **DNS Server**
   ![Environment Setup](./screenshots/10.JPG)
8. In the **Add Roles and Features Wizard** dialog box, review the tools to be installed with Active Directory. Click **Add Features**.
![Environment Setup](./screenshots/11.JPG)
9. Make sure the checkboxes for **Active Directory Domain Services** and **DNS Server** are checked. Click **Next**.
10. In the **Select Features** window, notice that **Group Policy Management** is checked. Click **Next**.
11. Read the information about Active Directory Domain Services.
12. **Question:** How many domain controllers are recommended as a minimum for a single domain?

    **Answer:** Two domain controllers are recommended for redundancy and fault tolerance.

13. Click **Next**.
14. Read the information about DNS. Click **Next**.
15. In the **Confirm Installation Selections** window, click **Install**.
![Environment Setup](./screenshots/12.JPG)
16. Wait a few minutes until the installation is completed.
18. Review the information in the Installation Progress window, which shows whether the installation succeeded.
19. Click **Close**.
![Environment Setup](./screenshots/13.JPG)
20. Restart **AD-DS01**.

---

### Configure Active Directory

**Description:**  After the Active Directory Domain Services role is installed, the server will be promoted to a domain controller and configure the AD DS role.

### Configuration Steps

1. Restart **AD-DS01** if you did not restart it in the last activity.
2. Return to **Server Manager**. Notice the exclamation point inside a yellow caution symbol to the left of **Manage**, just under the title bar.
   - Click the exclamation point.
   - Click **Promote this server to a domain controller**.

   ![Environment Setup](./screenshots/14.JPG)

   The Active Directory Domain Services Configuration Wizard opens.

3. Select **Add a new forest**. Enter the following root domain name:

   **adetutu.local**

   Click **Next**.

4. Enter the password for the Directory Services Restore Mode (DSRM), which is used to restore Active Directory if needed. Confirm the password and click **Next**.

![Environment Setup](./screenshots/15.JPG)

5. Do not specify DNS delegation. Click **Next**.

6. In the **Additional Options** window, verify the NetBIOS domain name:

   **ADETUTU**

   Click **Next**.

7. In the **Paths** window, leave the database, log files, and SYSVOL folder paths as the defaults. Click **Next**.

8. Review the selections you have made. Click **Next**.

9. The wizard performs a prerequisite check to verify your configuration against Microsoft's recommended best practices.

   For example:
   - If the server is not connected to a network, an error message is displayed, and the installation process is stopped until the issue is resolved.
   - If the server does not have a static IP address, the prerequisite check displays a warning.
   - You may also see a warning that DNS delegation cannot be created if the installed DNS server is not fully configured.

   If you see warnings, you can continue with the Active Directory installation and make a note to fix any associated problems later, if necessary.

   **Important:** If you see an error, you cannot continue with the Active Directory Domain Services installation until the error is corrected.

10. Click **Install**. The installation process will take a few minutes to complete. The Installation window will open again. Review any warnings.

11. Wait for the computer to reboot.

12. Sign in after the computer has rebooted.

---

#### PowerShell Validation

```powershell
Get-ADDomain

Get-ADForest

Get-ADDomainController -Filter *
```

---

### 4.6 Step 5: Create Active Directory Organizational Units

**Objective:** To organize Adetutu Technologies identities according to their business departments and administrative responsibilities.

- Created a PowerShell script named `Create-AD-OrganizationalUnits.ps1` to automate OU creation.
- Executed the script in **Windows PowerShell ISE as Administrator** on AD-DS01:

  ```powershell
  .\Create-AD-OrganizationalUnits.ps1
  ```

- Successfully created the following OUs under `adetutu.local`:
  - Adetutu-Technologies
  - Users
  - Groups
  - Computers
  - Administrative-Accounts

- In the Server Manager Dashboard, go to **Tools > Active Directory Users and Computers (ADUC)** verify the OU structure.

![Environment Setup](./screenshots/15.JPG)


#### Organizational Unit Structure

```text
adetutu.local
└── Adetutu-Technologies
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
    │   │   ├── GG-HR
    │   │   ├── GG-IT
    │   │   ├── GG-Finance
    │   │   ├── GG-Sales
    │   │   ├── GG-Operations
    │   │   └── GG-Management
    │   │
    │   ├── Security-Groups
    │   │   ├── SG-File-Read
    │   │   ├── SG-File-Modify
    │   │   ├── SG-Server-Admins
    │   │   └── SG-Printer-Users
    │   │
    │   └── Application-Groups
    │       ├── APP-SAP-Users
    │       ├── APP-Office365-Users
    │       ├── APP-CRM-Users
    │       ├── APP-Accounting-Users
    │       └── APP-HR-Users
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

### 4.7 Step 6: Prepare PowerShell and Microsoft Graph

**Objective:** To establish the administration tools required for managing on-premises and cloud identities.

#### Active Directory PowerShell Module

On Windows Server, verify the Active Directory PowerShell module:

```powershell
Get-Module -ListAvailable ActiveDirectory
```

Import the module:

```powershell
Import-Module ActiveDirectory
```

#### Microsoft Graph PowerShell SDK

Install the Microsoft Graph PowerShell SDK:

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
```

Import the module:

```powershell
Import-Module Microsoft.Graph
```

Connect to Microsoft Graph:

```powershell
Connect-MgGraph -Scopes "User.Read.All", "Group.Read.All"
```

Check the connection:

```powershell
Get-MgContext
```

---

## 5. What I Built 

I started by examining my Microsoft Entra ID tenant and preparing it for the configuration and integration of the Active Directory environment. I then proceeded to create and configure a Windows Server virtual machine, ensuring that it was properly set up to support the required server roles and services.

Next, I configured the network and DNS settings to establish proper network connectivity and ensure that the server could communicate effectively within the environment. After that, I installed and configured Active Directory Domain Services (AD DS) to enable centralized domain management and authentication.

Finally, I created Active Directory Organizational Units (OUs) to organize users, computers, and other domain resources for easier administration and management.

---

## 6. What I Found

I discovered that Organizational Units (OUs) were used to organize user accounts based on their respective departments, such as HR, IT, and Finance, making administration and management easier.

I also found that Security Groups were used to manage users' access to shared folders, servers, printers, and other network resources.

Furthermore, I learned that creating or placing a user account in a departmental OU does not automatically make the user a member of the corresponding security group. Group membership must be assigned separately using Active Directory Users and Computers or PowerShell.

For example, I found that an employee created under the `Users/HR` Organizational Unit must also be manually added to the `GG-HR` security group before gaining membership in the HR department group.

---

## 7. What I Would Do Differently in a Real Environment

Although I understood that the lab simulated an enterprise environment, I realized that a real production deployment would require additional infrastructure, security, governance, and operational considerations. I would ensure that a properly registered and verified organizational domain was used to establish a professional identity environment.

I would also deploy multiple domain controllers to provide redundancy and ensure that authentication services remained available in the event of a server failure. Furthermore, I would implement appropriate Active Directory backup and recovery procedures to protect organizational data and support business continuity.

I would separate production, testing, and development environments to minimize risks and prevent experimental changes from affecting live systems. Finally, I would ensure that all identity configurations complied with the organization's security policies, standards, and regulatory requirements.

---




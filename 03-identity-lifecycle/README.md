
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
| Maintain accountability | Identity lifecycle logs and documentation |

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

---


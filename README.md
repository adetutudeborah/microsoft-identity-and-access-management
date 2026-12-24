
# Identity and Access Management | Microsoft Entra ID & Active Directory

### Hands-on Enterprise IAM Projects

## Brief Description

Hands-on Identity and Access Management (IAM) projects using Microsoft Entra ID and Active Directory, built around a fictional company's real-world identity security requirements.

This repository demonstrates the design, implementation, configuration, automation, and management of enterprise identity and access management solutions.

Projects cover hybrid identity, Joiner-Mover-Leaver (JML) lifecycle management, authentication, Multi-Factor Authentication (MFA), Conditional Access, Risk-Based Access Control, Role-Based Access Control (RBAC), Privileged Access Management (PAM), Single Sign-On (SSO), Self-Service Password Reset (SSPR), and Identity Governance.

Each project includes implementation documentation, architecture diagrams where applicable, PowerShell scripts, screenshots demonstrating actual lab configurations, testing and validation, findings, and security recommendations.

The objective is to demonstrate practical IAM administration and security engineering skills through realistic, scenario-based implementations.

---

## Table of Contents

- [1. Project Overview](#1-project-overview)
- [2. Fictional Company Background](#2-fictional-company-background)
- [3. Business Challenges and Objectives](#3-business-challenges-and-objectives)
- [4. Overall IAM Architecture](#4-overall-iam-architecture)
- [5. Technologies Used](#5-technologies-used)
- [6. Project Portfolio](#6-project-portfolio)
- [7. Skills Demonstrated](#7-skills-demonstrated)
- [8. Licensing Requirements](#8-licensing-requirements)
- [9. Repository Structure](#9-repository-structure)
- [10. Disclaimer](#10-disclaimer)

---

## 1. Project Overview

Identity and Access Management is a fundamental component of enterprise cybersecurity. Organizations need to ensure that the right individuals have the right access to the right resources at the right time.

This project simulates the implementation of an enterprise Identity and Access Management environment for a fictional organization, **Adetutu Technologies**.

The environment combines traditional on-premises Active Directory with Microsoft Entra ID to demonstrate how identities, authentication, authorization, and access governance can be managed across hybrid and cloud environments.

Rather than implementing isolated technical configurations, each project addresses a specific business challenge experienced by the fictional organization.

Each project follows a structured implementation approach:

1. Identify the business problem and requirements.
2. Design an appropriate identity security solution.
3. Establish the required lab environment.
4. Implement the solution using Microsoft Entra ID, Active Directory, and PowerShell where applicable.
5. Test and validate the implementation.
6. Capture screenshots and supporting evidence.
7. Document findings, challenges, and troubleshooting.
8. Provide security recommendations and identify opportunities for improvement.

**Project Goal:** Build a practical, scenario-based IAM portfolio demonstrating the ability to design, implement, administer, automate, and secure enterprise identities and access using Microsoft technologies.

---

## 2. Fictional Company Background

### Adetutu Technologies

| Company Information | Details |
|---|---|
| Company Name | Adetutu Technologies |
| Industry | Technology and IT Consulting |
| Business Type | Fictional Organization |
| Headquarters | Lagos, Nigeria |
| Estimated Employees | 50 |
| Identity Environment | Hybrid Identity |
| On-Premises Directory | Microsoft Active Directory |
| Cloud Identity Platform | Microsoft Entra ID |
| Productivity Platform | Microsoft 365 |

### Company Overview

Adetutu Technologies is a growing technology and IT consulting company with approximately 50 employees distributed across multiple geographical locations. The organization relies on technology to support its daily operations, employee collaboration, and delivery of services to customers.

Its IT infrastructure consists of an on-premises Microsoft Active Directory environment used to manage employee identities, computers, organizational units, and internal resources. The organization also uses Microsoft Entra ID to manage cloud identities and control access to Microsoft 365 and other cloud-based applications.

As the organization expands, the IT department recognizes the need to improve its identity management processes, strengthen authentication security, implement least-privilege access controls, and establish better visibility into user activities. The company therefore seeks to improve its Identity and Access Management capabilities by implementing a centralized, secure, and scalable hybrid identity environment.

---

## 3. Business Challenges and Objectives

### 3.1 Business Challenges

Adetutu Technologies is experiencing several identity and access management challenges as its workforce and IT infrastructure grow.

| No. | Business Challenge | Potential Security or Operational Impact |
|---|---|---|
| 1 | Manual employee onboarding and offboarding | Delayed provisioning and inconsistent access removal |
| 2 | Inconsistent access management during departmental transfers | Employees may retain unnecessary permissions |
| 3 | Excessive user privileges | Increased risk of unauthorized access |
| 4 | Permanent administrative privileges | Increased exposure to privileged account compromise |
| 5 | Inconsistent MFA enforcement | Increased risk of compromised credentials |
| 6 | Limited access restrictions for cloud applications | Unauthorized or risky access |
| 7 | Frequent password reset requests | Increased helpdesk workload |
| 8 | Multiple authentication experiences across applications | Poor user experience and increased credential exposure |
| 9 | Limited visibility into identity-related activities | Difficulty detecting suspicious authentication and access events |
| 10 | Inadequate access reviews | Accumulation of unnecessary permissions |
| 11 | Uncontrolled application permissions and consent | Potential exposure of organizational data |
| 12 | Separate on-premises and cloud identity management processes | Increased administrative complexity |

### 3.2 Project Objectives

The primary objective is to design and implement an identity and access management environment that addresses these challenges using Microsoft Entra ID and Active Directory.

The specific objectives are to:

1. Establish a hybrid identity environment by integrating on-premises Active Directory with Microsoft Entra ID.
2. Implement Joiner-Mover-Leaver processes to manage employee identity lifecycles.
3. Strengthen authentication through MFA and appropriate authentication methods.
4. Implement Conditional Access policies to control access based on identity, location, device, and risk.
5. Apply Role-Based Access Control to enforce least-privilege access.
6. Implement Privileged Identity Management to manage elevated administrative permissions.
7. Configure Single Sign-On to simplify and centralize application authentication.
8. Implement Self-Service Password Reset to reduce helpdesk dependency.
9. Implement Identity Governance through Access Packages and Access Reviews.
10. Manage application identities, API permissions, and consent.
11. Improve visibility into identity-related activities through sign-in logs, audit logs, and security monitoring.
12. Automate repetitive identity administration tasks using PowerShell and Microsoft Graph.

### 3.3 Expected Outcomes

By the end of the project, the lab should demonstrate:

- Centralized identity management across on-premises and cloud environments.
- Structured employee provisioning, modification, and deprovisioning.
- Stronger authentication and access security.
- Reduced unnecessary permissions.
- Controlled administrative access.
- Improved identity governance and access accountability.
- Better visibility into authentication and identity-related activities.
- Increased efficiency through identity management automation.

---

## 4. Overall IAM Architecture

### 4.1 Architecture Overview

The proposed architecture combines an on-premises Active Directory environment with Microsoft Entra ID to demonstrate hybrid identity management.

On-premises Active Directory serves as the traditional directory service for managing domain users, groups, computers, and organizational units.

Microsoft Entra Cloud Sync synchronizes selected identity information between the on-premises directory and Microsoft Entra ID.

Microsoft Entra ID provides cloud identity management, authentication, authorization, and access control for supported cloud applications and services.

Additional identity security capabilities are implemented to strengthen authentication, enforce least privilege, manage privileged access, and govern access to organizational resources.

### 4.2 Architecture Diagram

```mermaid
flowchart TB
    subgraph COMPANY["ADETUTU TECHNOLOGIES"]
        HR["HR Department"]
        IT["IT Department"]
        FIN["Finance Department"]
        OPS["Operations Department"]
        SALES["Sales and Marketing"]
    end

    subgraph ONPREM["ON-PREMISES ENVIRONMENT"]
        AD["Windows Server"]
        ADDS["Active Directory Domain Services"]
        OU["Organizational Units"]
        USERS["Users and Security Groups"]

        AD --> ADDS
        ADDS --> OU
        OU --> USERS
    end

    subgraph HYBRID["HYBRID IDENTITY"]
        CONNECT["Microsoft Entra Cloud Sync"]
    end

    subgraph CLOUD["MICROSOFT ENTRA ID"]
        ENTRA["Cloud Identity Directory"]

        AUTH["Authentication and MFA"]
        CA["Conditional Access"]
        RBAC["Role-Based Access Control"]
        PIM["Privileged Identity Management"]
        GOV["Identity Governance"]
        SSPR["Self-Service Password Reset"]
        APP["Application Identity and SSO"]
        MON["Identity Monitoring and Audit Logs"]
    end

    subgraph RESOURCES["CLOUD RESOURCES"]
        M365["Microsoft 365"]
        APPS["Enterprise Applications"]
        OTHER["Other Cloud Resources"]
    end

    HR --> ADDS
    IT --> ADDS
    FIN --> ADDS
    OPS --> ADDS
    SALES --> ADDS

    USERS --> CONNECT
    CONNECT <--> ENTRA

    ENTRA --> AUTH
    ENTRA --> CA
    ENTRA --> RBAC
    ENTRA --> PIM
    ENTRA --> GOV
    ENTRA --> SSPR
    ENTRA --> APP
    ENTRA --> MON

    AUTH --> M365
    CA --> M365
    RBAC --> OTHER
    PIM --> OTHER
    GOV --> APPS
    APP --> APPS
    MON --> ENTRA
```

### 4.3 Identity Management Approach

The proposed solution follows these security principles:

- **Least Privilege:** Users and administrators should only receive the permissions necessary to perform their responsibilities.
- **Zero Trust:** Access decisions should consider identity, device, location, risk, and other relevant signals rather than automatically trusting a user based on network location.
- **Separation of Duties:** Critical administrative responsibilities should be appropriately separated.
- **Identity Lifecycle Management:** Access should be provisioned, modified, and revoked based on changes in employment status and business responsibilities.
- **Continuous Verification:** Authentication and access activities should be monitored and evaluated.
- **Identity Governance:** Access permissions should be periodically reviewed to ensure they remain appropriate.

---

## 5. Technologies Used

The following Microsoft technologies and tools will be used throughout the project.

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Cloud identity and access management |
| Microsoft Entra Admin Center | Cloud identity administration |
| Microsoft 365 Admin Center | Microsoft 365 administration |
| Windows Server | On-premises infrastructure |
| Active Directory Domain Services | Traditional directory services |
| Microsoft Entra Cloud Sync | Hybrid identity synchronization |
| Microsoft Graph | Programmatic access to Microsoft cloud services |
| Microsoft Graph PowerShell SDK | Identity administration and automation |
| Windows PowerShell | Scripting and administration |
| Active Directory PowerShell Module | On-premises directory administration |
| Microsoft Entra Conditional Access | Context-aware access control |
| Microsoft Entra Identity Protection | Identity risk detection and remediation |
| Microsoft Entra Privileged Identity Management | Privileged role management |
| Microsoft Entra ID Governance | Access governance and entitlement management |
| Mermaid | Architecture and workflow diagrams |
| Git and GitHub | Version control and project documentation |

Additional tools and technologies may be introduced as individual projects require them.

---

## 6. Project Portfolio

The repository is organized into capability-based projects. Each project addresses a specific business scenario within Adetutu Technologies.

| No. | Project | Description |
|---|---|---|
| 01 | [Environment Setup](./01-environment-setup/) | Establish the Microsoft Entra ID and on-premises lab environment. |
| 02 | [Hybrid Identity](./02-hybrid-identity/)| Synchronize on-premises Active Directory with Microsoft Entra ID using Entra Connect Sync. |
| 03 | [Identity Lifecycle](./03-identity-lifecycle/) | Implement Joiner, Mover, and Leaver processes. |
| 04 | [Authentication](./04-authentication/)  | Configure and test authentication methods and Multi-Factor Authentication. |
| 05 | [Conditional Access](./05-conditional-access/) | Implement policies to control access to cloud applications. |
| 06 | [Access Control](./06-access-control/) | Implement role-based permissions and least-privilege access. |
| 08 | [Privileged Access Management](./07-privileged-access-management/)| Manage administrative privileges using PIM and related security controls. |
| 09 | [Single Sign-On](./08-single-sign-on/) | Configure SAML and OpenID Connect authentication for applications. 
| 09 | [Identity Governance](./09-identity-governance/) | Implement Access Packages, Access Reviews, and entitlement management. 

*Project implementation status will be updated as each lab is completed.*

---

## 7. Skills Demonstrated

This portfolio is designed to demonstrate practical technical skills across several areas of Identity and Access Management and enterprise security.

### Identity and Directory Administration

- Microsoft Entra ID administration.
- Active Directory Domain Services administration.
- User and group management.
- Organizational Unit management.
- Hybrid identity synchronization.
- Identity lifecycle management.

### Authentication and Access Security

- Multi-Factor Authentication configuration.
- Authentication methods management.
- Conditional Access policy implementation.
- Risk-based access control.
- Self-Service Password Reset.
- Single Sign-On configuration.
- SAML and OpenID Connect fundamentals.

### Identity Governance and Privileged Access

- Role-Based Access Control.
- Least-privilege implementation.
- Privileged Identity Management.
- Just-in-time administrative access.
- Access Packages and entitlement management.
- Access Reviews.
- Guest identity governance.

### Scripting and Automation

- PowerShell scripting.
- Microsoft Graph PowerShell SDK.
- Identity provisioning automation.
- User and group management automation.
- Administrative reporting.
- Identity configuration and monitoring.

### Security Operations and Troubleshooting

- Authentication troubleshooting.
- Sign-in log investigation.
- Audit log analysis.
- Identity risk investigation.
- Access policy validation.
- Security configuration assessment.
- Documentation and security recommendations.

---

## 8. Licensing Requirements

Microsoft Entra features have different licensing requirements. Availability will depend on the subscriptions, trial entitlements, and licenses assigned to the lab tenant.

The following is a general planning guide:

| Capability | Licensing Consideration |
|---|---|
| Basic Microsoft Entra ID administration | Free capabilities available |
| Hybrid identity synchronization | Depends on the selected synchronization solution and environment |
| MFA | Basic security defaults are available; advanced configurations have additional licensing considerations |
| Conditional Access | Microsoft Entra ID P1 generally required |
| Identity Protection and risk-based policies | Microsoft Entra ID P2 capabilities required |
| Privileged Identity Management | Microsoft Entra ID P2 or qualifying governance licensing required |
| Access Packages and Entitlement Management | Microsoft Entra ID Governance licensing required |
| Access Reviews | Licensing depends on the review scenario and users involved |
| Self-Service Password Reset | Basic capabilities available; advanced and hybrid features have additional requirements |
| Microsoft Graph | API permissions and consent are required; licensing depends on the feature being accessed |
| Single Sign-On | Availability depends on the application and authentication scenario |

Licensing will be verified before implementing each feature.

Where a capability is unavailable, its licensing requirement and proposed implementation will be documented transparently.

---

## 09. Repository Structure

The repository is organized into capability-based folders to make each project easy to navigate and understand.

```text
identity-access-management-microsoft-entra-id/
│
├── README.md
│
├── environment-setup/
│
├── hybrid-identity/
│
├── identity-lifecycle/
│   ├── joiner/
│   ├── mover/
│   └── leaver/
│
├── authentication/
│   ├── mfa/
│   └── self-service-password-reset/
│
├── conditional-access/
│   ├── baseline-policies/
│   ├── risk-based-access/
│   ├── location-based-access/
│   └── device-based-access/
│
├── access-control/
│   └── role-based-access-control/
│
├── privileged-access-management/
│   └── privileged-identity-management/
│
├── single-sign-on/
│   ├── saml-sso/
│   └── oidc-sso/
│
├── identity-governance/
│   ├── entitlement-management-access-packages/
│   └── access-reviews/
│
```

*Still in Progress*

Each project folder will contain its own README documenting:

- Business background and scenario.
- Problem statement and requirements.
- Architecture and design decisions.
- Environment setup and prerequisites.
- Tools and technologies.
- Implementation steps.
- Testing and validation.
- Findings and troubleshooting.
- Security recommendations.
- What I would do differently in a real enterprise environment.
- Screenshots and supporting evidence.
- Relevant PowerShell scripts.

---

## 10. Disclaimer

This repository is a personal learning and portfolio project developed using a lab environment.

Adetutu Technologies is a fictional organization created to simulate realistic enterprise Identity and Access Management requirements and demonstrate practical Microsoft Entra ID and Active Directory administration and security implementation.

The company, employees, organizational structure, business scenarios, and associated data are fictional.

The implementations are carried out in a personal Microsoft Entra ID tenant and a controlled lab environment. They are intended for educational, demonstration, and professional development purposes.

Configurations demonstrated in this repository should not automatically be considered production-ready. Real enterprise deployments require additional considerations, including organizational policies, security assessments, licensing, compliance obligations, change management, business continuity, and operational requirements.

Screenshots and scripts are provided to demonstrate actual lab activities where applicable. Features that are proposed but not implemented will be clearly identified as such.

---

**Author:** Adetutu Oluwasanmi

**Focus Areas:** Identity and Access Management | Microsoft Entra ID | Active Directory | Identity Security | PowerShell Automation

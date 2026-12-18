
# Project 07: Privileged Access Management in Microsoft Entra ID

## 1. Project Overview

This project demonstrates how privileged access is managed in Microsoft Entra ID using Privileged Identity Management (PIM). The project builds on the Role-Based Access Control (RBAC) implementation completed in Project 06. Instead of assigning another permanent administrative role, an existing employee account is given an eligible privileged role that must be activated when required.

## 2. Project Objective

Adetutu Technologies has implemented hybrid identity synchronisation, authentication security, Conditional Access, and Role-Based Access Control. In Project 06, I assigned the built-in Helpdesk Administrator role to Daniel James, an employee whose job title is IT Support Analyst. Although this allows Daniel to perform appropriate helpdesk administrative tasks, the organisation wants to improve how privileged access is managed.

The organisation wants to:
- Reduce unnecessary permanent administrative access
- Allow administrators to activate privileged roles only when required.

## 3. Existing Environment and Licensing

This project builds on the infrastructure established in the previous projects:

- `environment-setup/`
- `hybrid-identity/`
- `identity-lifecycle/`
- `authentication/`
- `conditional-access/`
- `access-control/role-based-access-control/`

### 3.3 Existing Administrative Role Assignment

In Project 06, I assigned the Helpdesk Administrator role to an existing employee account.

| Employee | Job Title | Assigned Role |
|---|---|---|
| Daniel James | IT Support Analyst | Helpdesk Administrator |

For this project, I used Daniel's existing account to demonstrate Privileged Identity Management.

> **Note:** Departmental group membership and Microsoft Entra directory-role assignments are different. Membership of `GG-IT` does not automatically grant administrative permissions. The Helpdesk Administrator role is a separate directory-role assignment.

### 3.5 Licensing Requirements

| Feature | Requirement |
|---|---|
| Privileged Identity Management | Microsoft Entra ID P2 or Microsoft Entra ID Governance |

## 4. Project Structure

```text
privileged-access-management/
│
├── privileged-identity-management
│
└── README.md
```

## PRIVILEGED IDENTITY MANAGEMENT (PIM)

## Business Scenario

Adetutu Technologies has several employees with different job responsibilities and access privileges. One of these employees is Daniel James, an IT Support Analyst previously assigned the Helpdesk Administrator role in Project 06.

Daniel sometimes needs to assist employees with authentication-related issues, such as helping them resolve problems with their registered authentication methods. To support this responsibility, the IT department wants Daniel to have access to the Authentication Administrator role only when required.

The organisation therefore decides to use Microsoft Entra Privileged Identity Management (PIM) to assign Daniel the Authentication Administrator role as an eligible assignment rather than a permanent one.

## Step 1: Verify Daniel James's Existing Account

I accessed the Microsoft Entra admin centre and verified Daniel James's existing employee account to ensure that his current identity details and administrative permissions were maintained.

1. Navigated to **Identity → Users → All users**.
2. Searched for and opened Daniel James's user profile.
3. Verified his display name as **Daniel James**.
4. Confirmed his job title as **IT Support Analyst**.
5. Verified that he was using an existing employee account.
6. Confirmed that the **Helpdesk Administrator** role remained assigned to his account without removing or replacing the existing assignment.

## Step 2: Open Privileged Identity Management

I accessed Microsoft Entra Privileged Identity Management (PIM) to manage privileged role assignments and configure temporary administrative access for Daniel James.

1. Navigated to **Identity Governance → Privileged Identity Management**.
2. Selected **Microsoft Entra roles**.
3. Opened the role management section.
4. Located the **Authentication Administrator** role.

![PAM](./screenshots/01.JPG)

## Step 3: Assign Authentication Administrator as Eligible

I assigned the Authentication Administrator role to Daniel James as an eligible assignment rather than a permanent active assignment, allowing him to activate the role only when administrative access was required.

1. Selected the **Authentication Administrator** role.
2. Opened the assignment options and selected **Add assignments**.
3. Selected **Members**.
4. Searched for and selected **Daniel James**.
5. Set the assignment type to **Eligible**.
6. Configured the assignment duration.
7. Reviewed the assignment details and selected **Assign** to complete the process.

![PAM](./screenshots/02.JPG)

![PAM](./screenshots/03.JPG)

![PAM](./screenshots/04.JPG)

## Step 4: Configure PIM Role Settings

I configured the Privileged Identity Management role settings to enforce additional security requirements and ensure that privileged access was granted for a limited period.

1. Opened the **Authentication Administrator** role settings in PIM.
2. Configured the maximum activation duration to **30 minutes**.
3. Enabled **Require MFA on activation**.
4. Enabled **Require justification**.
5. Set **Require approval** to No.
6. Enabled notifications where available.
7. Saved the role settings.

![PAM](./screenshots/05.JPG)
![PAM](./screenshots/06.JPG)
![PAM](./screenshots/07.JPG)
![PAM](./screenshots/08.JPG)

## Step 5: Sign in as Daniel James

I signed in using Daniel James's existing employee account to verify that the eligible Authentication Administrator assignment was available through the Privileged Identity Management portal.

1. Opened a private or incognito browser window.
2. Signed in using Daniel James's existing employee account.
3. Navigated to **Identity Governance → Privileged Identity Management → My roles**.
4. Selected **Microsoft Entra roles**.
5. Located **Authentication Administrator**.
6. Confirmed that the role appeared as an eligible assignment.

![PAM](./screenshots/09.JPG)

## Step 6: Activate the Authentication Administrator Role

I initiated the activation of the Authentication Administrator role using Daniel James's account to demonstrate just-in-time privileged access through Microsoft Entra PIM.

1. Selected **Activate** beside the Authentication Administrator role.
2. Selected the permitted activation duration.
3. Entered the business justification
4. Submitted the activation request.
5. Confirmed that the activation was completed successfully.

![PAM](./screenshots/10.JPG)
![PAM](./screenshots/11.JPG)
![PAM](./screenshots/12.JPG)
![PAM](./screenshots/13.JPG)
![PAM](./screenshots/14.jpeg)



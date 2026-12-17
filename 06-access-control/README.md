# Project 06: Access Control in Microsoft Entra ID | Role-Based Access Control (RBAC)

## 1. Project Overview

This project demonstrates how to implement Role-Based Access Control (RBAC) in Microsoft Entra ID. RBAC allows organisations to assign administrative permissions based on an employee's job responsibilities rather than giving every administrator unrestricted access. For this project, I configured a built-in Microsoft Entra directory role for an IT support account.

The implementation focuses on:

- Understanding Microsoft Entra built-in directory roles.
- Creating a dedicated IT support administrator account.
- Assigning the Helpdesk Administrator role.
- Verifying the permissions assigned to the account.
- Applying the principle of least privilege.

The implementation is intentionally kept simple and uses the Microsoft Entra admin center.

## 2. Project Objective

Adetutu Technologies has implemented hybrid identity synchronisation, authentication security, and Conditional Access policies. However, the organisation also needs to control what employees and IT administrators can do after successfully signing in.

Previously, administrative permissions were not clearly separated according to job responsibilities. Giving every IT employee Global Administrator permissions would introduce unnecessary security risks.

The organisation therefore wants to introduce Role-Based Access Control to ensure that:

- IT support personnel receive only the permissions required for their responsibilities.
- Administrative permissions are assigned using built-in Microsoft Entra roles.
- Unnecessary Global Administrator assignments are avoided.
- Administrative access can be reviewed and removed when no longer required.

## 3. Existing Environment

This project builds on the infrastructure established in the previous projects:

- `environment-setup/`
- `hybrid-identity/`
- `identity-lifecycle/`
- `authentication/`
- `conditional-access/`

---

## 4. Project Structure

```text
access-control/
│
└── role-based-access-control/
    │
    ├── screenshots/
    │
    └── README.md
```

## 5. Implementation Steps

## Business Scenario

Adetutu Technologies has an IT support employee responsible for assisting other employees with basic account-related issues. The organisation wants this employee to perform appropriate helpdesk tasks without giving them unrestricted administrative permissions. To achieve this, I assigned the Helpdesk Administrator role to a company's IT support employee.

## Assign the Helpdesk Administrator Role and Verify the Role Assignment

I identified Daniel James as the employee responsible for IT support at Adetutu Technologies and assigned him the built-in Helpdesk Administrator role in Microsoft Entra ID to enable him to perform appropriate helpdesk responsibilities, including permitted password reset operations, without granting unrestricted administrative privileges.

### Implementation

1. Confirmed the employee assigned to the IT Support Analyst role.
2. Navigated to **Entra ID → Roles & admins → All roles**.
3. Searched for and selected **Helpdesk Administrator**.
4. Opened **Assignments** and selected **Add assignments**.
5. Searched for the user **Daniel James** and selected his account.
6. Confirmed the role assignment.
7. Navigated to **Entra ID → Roles & admins → Helpdesk Administrator**.
8. Reviewed the assigned administrators list and confirmed that Daniel James appeared in the role assignments.
9. Recorded the role assignment as implementation evidence.

![Access Control](./screenshots/01.JPG)

![Access Control](./screenshots/02.JPG)


## 6. What I Found

1. Microsoft Entra has built-in roles for different administrative tasks.
2. Each role has different levels of permissions.
3. Helpdesk Administrator can perform basic IT support tasks, such as certain password resets.
4. Not every IT support employee needs Global Administrator access.
5. Assigning the right roles helps improve security and prevent unnecessary access. This follows the principle of least privilege.